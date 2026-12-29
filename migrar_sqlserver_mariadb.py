import os
import re
import sys
import time
from decimal import Decimal
from datetime import datetime, date, time as dtime

import pyodbc
import pymysql


SQLSERVER = {
    "server": "127.0.0.1,14333",
    "database": "minerales_original",
    "user": "sa",
    "password": os.environ["Migracion_Minerales_Maria_SA_Pwd"],
}

MARIADB = {
    "host": "127.0.0.1",
    "port": 33306,
    "database": "minerales_migracion",
    "user": "root",
    "password": os.environ["Migracion_Minerales_MariaDB_Root_Pwd"],
}

BATCH_SIZE = 500

# Tablas internas de SQL Server que no forman parte del modelo
EXCLUIDAS = {
    "sysdiagrams",
    "dtproperties",
}


def conectar_sqlserver():
    return pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        f"SERVER={SQLSERVER['server']};"
        f"DATABASE={SQLSERVER['database']};"
        f"UID={SQLSERVER['user']};"
        f"PWD={SQLSERVER['password']};"
        "TrustServerCertificate=yes;"
    )


def conectar_mariadb():
    return pymysql.connect(
        host=MARIADB["host"],
        port=MARIADB["port"],
        user=MARIADB["user"],
        password=MARIADB["password"],
        database=MARIADB["database"],
        charset="utf8mb4",
        autocommit=False,
    )


def quote_mysql(nombre):
    return "`" + nombre.replace("`", "``") + "`"


def obtener_tablas(cur):
    cur.execute("""
        SELECT t.name
        FROM sys.tables t
        WHERE t.is_ms_shipped = 0
        ORDER BY t.name
    """)

    tablas = []

    for fila in cur.fetchall():
        nombre = fila[0]

        if nombre not in EXCLUIDAS:
            tablas.append(nombre)

    return tablas


def obtener_columnas_sqlserver(cur, tabla):
    cur.execute("""
        SELECT
            c.name,
            c.column_id
        FROM sys.columns c
        INNER JOIN sys.tables t
            ON t.object_id = c.object_id
        WHERE t.name = ?
        ORDER BY c.column_id
    """, tabla)

    return [(fila[0], fila[1]) for fila in cur.fetchall()]


def normalizar_columnas(columnas):
    """
    El esquema MariaDB se generó eliminando espacios finales
    de nombres de columnas. Por tanto:

        'Medida en mm ' -> 'Medida en mm'
    """

    resultado = []
    usadas = set()

    for nombre, posicion in columnas:
        destino = nombre.strip()

        if destino in usadas:
            raise RuntimeError(
                f"Colisión de columnas en {nombre!r}: "
                f"el nombre normalizado {destino!r} está repetido."
            )

        usadas.add(destino)
        resultado.append((nombre, destino))

    return resultado


def convertir_valor(valor):
    """
    Normalización mínima de valores recibidos desde pyodbc.
    PyMySQL acepta directamente la mayoría de tipos.
    """

    if valor is None:
        return None

    if isinstance(valor, memoryview):
        return bytes(valor)

    if isinstance(valor, bytearray):
        return bytes(valor)

    if isinstance(valor, (bytes, str, int, float, Decimal)):
        return valor

    if isinstance(valor, (datetime, date, dtime)):
        return valor

    return valor


def sanitizar_mineralpar_descripcion(texto):
    """
    Sanitización universal de contenido HTML heredado en MineralPar.

    No depende de IdMineralPar. Las reglas se aplican exclusivamente
    cuando el contenido contiene alguno de los patrones heredados
    identificados durante la limpieza del sistema antiguo.

    La función trabaja sobre el contenido de Descripcion antes de
    insertarlo en MariaDB.
    """

    if texto is None or not isinstance(texto, str):
        return texto

    original = texto

    # ------------------------------------------------------------------
    # 1. Imágenes/referencias locales del antiguo editor
    # ------------------------------------------------------------------

    # Referencias file:///C:/... o similares.
    texto = re.sub(
        r'<img\b[^>]*\bsrc\s*=\s*["\']file:///[^"\']*["\'][^>]*>',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # Recursos del antiguo TinyMCE.
    texto = re.sub(
        r'<img\b[^>]*\bsrc\s*=\s*["\'][^"\']*jscript/tiny_mce/[^"\']*["\'][^>]*>',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # Imágenes antiguas alojadas en Google/GGPHT.
    texto = re.sub(
        r'<img\b[^>]*\bsrc\s*=\s*["\'][^"\']*lh6\.ggpht\.com[^"\']*["\'][^>]*>',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # Referencia de imagen histórica blendajpg.
    texto = re.sub(
        r'<img\b[^>]*\bsrc\s*=\s*["\'][^"\']*blendajpg[^"\']*["\'][^>]*>',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # ------------------------------------------------------------------
    # 2. Enlaces de la antigua Wiki
    #
    # Se elimina solamente el atributo href, conservando el texto y
    # la etiqueta <a>, para no destruir contenido editorial.
    # ------------------------------------------------------------------

    texto = re.sub(
        r'\s+href\s*=\s*["\'](?:/wiki/|\.\./\.\./wiki/)[^"\']*["\']',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # ------------------------------------------------------------------
    # 3. Enlaces al antiguo servidor IP
    # ------------------------------------------------------------------

    texto = re.sub(
        r'\s+href\s*=\s*["\']http://82\.223\.210\.121/[^"\']*["\']',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # ------------------------------------------------------------------
    # 4. Enlaces de mineral-s.com
    # ------------------------------------------------------------------

    texto = re.sub(
        r'\s+href\s*=\s*["\']https?://(?:www\.)?mineral-s\.com/[^"\']*["\']',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # ------------------------------------------------------------------
    # 5. Contenedor editorial heredado
    # ------------------------------------------------------------------

    texto = re.sub(
        r'<div\s+class\s*=\s*["\']ed_verContenido["\']\s*>',
        '',
        texto,
        flags=re.IGNORECASE,
    )

    # No modificar texto si no ha coincidido ninguna regla.
    return texto if texto != original else original


def sanitizar_fila(tabla, nombres_origen, fila):
    """
    Aplica las sanitizaciones específicas de contenido a una fila.

    Actualmente MineralPar.Descripcion es el único campo sometido
    a sanitización.
    """

    if tabla != "MineralPar":
        return fila

    datos = list(fila)

    try:
        indice = next(
            i for i, nombre in enumerate(nombres_origen)
            if nombre.strip().lower() == "descripcion"
        )
    except StopIteration:
        return fila

    datos[indice] = sanitizar_mineralpar_descripcion(datos[indice])

    return tuple(datos)


def obtener_tablas_destino(cur):
    cur.execute("""
        SELECT TABLE_NAME
        FROM information_schema.TABLES
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_TYPE = 'BASE TABLE'
        ORDER BY TABLE_NAME
    """)

    return {fila[0] for fila in cur.fetchall()}


def migrar_tabla(cur_sql, cur_maria, tabla):
    columnas_origen = obtener_columnas_sqlserver(cur_sql, tabla)
    columnas = normalizar_columnas(columnas_origen)

    nombres_origen = [x[0] for x in columnas]
    nombres_destino = [x[1] for x in columnas]

    columnas_sql = ", ".join(
        quote_mysql(nombre)
        for nombre in nombres_destino
    )

    placeholders = ", ".join(
        ["%s"] * len(nombres_destino)
    )

    sentencia = f"""
        INSERT INTO {quote_mysql(tabla)}
        ({columnas_sql})
        VALUES ({placeholders})
    """

    select_columns = ", ".join(
        "[" + nombre.replace("]", "]]") + "]"
        for nombre in nombres_origen
    )

    consulta = f"""
        SELECT {select_columns}
        FROM [{tabla.replace("]", "]]")}]
    """

    cur_sql.execute(consulta)

    total = 0
    sanitizados = 0

    while True:
        filas = cur_sql.fetchmany(BATCH_SIZE)

        if not filas:
            break

        datos = []

        for fila in filas:
            fila_convertida = tuple(
                convertir_valor(v) for v in fila
            )

            fila_sanitizada = sanitizar_fila(
                tabla,
                nombres_origen,
                fila_convertida,
            )

            if fila_sanitizada != fila_convertida:
                sanitizados += 1

            datos.append(fila_sanitizada)

        cur_maria.executemany(sentencia, datos)

        total += len(datos)

    return total, sanitizados


def contar_sqlserver(cur, tabla):
    cur.execute(
        f"SELECT COUNT_BIG(*) FROM [{tabla.replace(']', ']]')}]"
    )
    return int(cur.fetchone()[0])


def contar_mariadb(cur, tabla):
    cur.execute(
        f"SELECT COUNT(*) FROM {quote_mysql(tabla)}"
    )
    return int(cur.fetchone()[0])


def main():

    inicio = time.time()

    print("=" * 70)
    print("MIGRACIÓN SQL SERVER -> MARIADB")
    print("=" * 70)

    sql = conectar_sqlserver()
    maria = conectar_mariadb()

    try:

        cur_sql = sql.cursor()
        cur_maria = maria.cursor()

        tablas = obtener_tablas(cur_sql)
        destino = obtener_tablas_destino(cur_maria)

        print()
        print(f"Tablas SQL Server: {len(tablas)}")
        print(f"Tablas MariaDB:    {len(destino)}")
        print()

        faltantes = sorted(set(tablas) - destino)

        if faltantes:
            print("ERROR: faltan tablas en MariaDB:")
            for tabla in faltantes:
                print(f"  - {tabla}")
            sys.exit(1)

        print("Desactivando comprobación temporal de FK...")
        cur_maria.execute("SET FOREIGN_KEY_CHECKS=0")
        maria.commit()

        resultados = []

        for numero, tabla in enumerate(tablas, 1):

            print(
                f"[{numero:02d}/{len(tablas):02d}] "
                f"{tabla} ... ",
                end="",
                flush=True
            )

            # Limpiar destino para permitir repetir la migración.
            cur_maria.execute(
                f"DELETE FROM {quote_mysql(tabla)}"
            )

            total, sanitizados = migrar_tabla(
                cur_sql,
                cur_maria,
                tabla
            )

            maria.commit()

            destino_count = contar_mariadb(
                cur_maria,
                tabla
            )

            origen_count = contar_sqlserver(
                cur_sql,
                tabla
            )

            if total != origen_count:
                raise RuntimeError(
                    f"{tabla}: se leyeron {total}, "
                    f"pero SQL Server tiene {origen_count}"
                )

            if destino_count != origen_count:
                raise RuntimeError(
                    f"{tabla}: SQL Server={origen_count}, "
                    f"MariaDB={destino_count}"
                )

            resultados.append(
                (tabla, origen_count, destino_count, sanitizados)
            )

            if sanitizados:
                print(
                    f"OK ({destino_count}) "
                    f"[sanitizados: {sanitizados}]"
                )
            else:
                print(f"OK ({destino_count})")

        print()
        print("Activando comprobación de FK...")
        cur_maria.execute("SET FOREIGN_KEY_CHECKS=1")
        maria.commit()

        print()
        print("=" * 70)
        print("COMPROBACIÓN DE REGISTROS")
        print("=" * 70)

        errores = 0
        total_sanitizados = 0

        for tabla, origen, destino_count, sanitizados in resultados:

            total_sanitizados += sanitizados

            if origen != destino_count:
                print(
                    f"ERROR {tabla}: "
                    f"SQL Server={origen} MariaDB={destino_count}"
                )
                errores += 1

        print()
        print(f"Tablas comprobadas: {len(resultados)}")
        print(f"Errores de registros: {errores}")
        print(f"Registros sanitizados: {total_sanitizados}")

        if errores:
            raise RuntimeError(
                "La migración terminó con errores de registros."
            )

        duracion = time.time() - inicio

        print()
        print("=" * 70)
        print("MIGRACIÓN COMPLETADA")
        print("=" * 70)
        print(f"Tablas migradas: {len(resultados)}")
        print(f"Registros sanitizados: {total_sanitizados}")
        print(f"Tiempo: {duracion:.1f} segundos")
        print()
        print("RESULTADO: OK")

    except Exception:

        try:
            cur_maria.execute(
                "SET FOREIGN_KEY_CHECKS=1"
            )
            maria.commit()
        except Exception:
            pass

        raise

    finally:
        sql.close()
        maria.close()


if __name__ == "__main__":
    main()
