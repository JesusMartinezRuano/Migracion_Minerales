import os
import sys
import pyodbc
import pymysql
import hashlib
import json
from decimal import Decimal
from datetime import datetime, date, time

SQLSERVER = {
    "server": "127.0.0.1,14333",
    "database": "minerales_original",
    "user": "sa",
    "password": os.environ["Migracion_Minerales_Maria_SA_Pwd"],
}

MARIADB = {
    "host": "127.0.0.1",
    "port": 33306,
    "user": "root",
    "password": os.environ["Migracion_Minerales_MariaDB_Root_Pwd"],
    "database": "minerales_migracion",
}

TABLAS = [
    "Atributos",
    "Foro",
    "isAvisosSystem",
    "Papeles",
    "ReglaAviso",
]


def normalizar(v, tipo=None):
    if v is None:
        return None

    tipo = (tipo or "").upper()

    if isinstance(v, str) and tipo in ("CHAR", "NCHAR"):
        v = v.rstrip()

    if isinstance(v, memoryview):
        return ("BYTES", bytes(v).hex())

    if isinstance(v, bytearray):
        return ("BYTES", bytes(v).hex())

    if isinstance(v, bytes):
        return ("BYTES", v.hex())

    if isinstance(v, Decimal):
        return ("NUMBER", format(v.normalize(), "f"))

    if isinstance(v, float):
        return ("NUMBER", repr(v))

    if isinstance(v, int):
        return ("NUMBER", str(v))

    if isinstance(v, datetime):
        return ("DATETIME", v.strftime("%Y-%m-%d %H:%M:%S.%f"))

    if isinstance(v, date):
        return ("DATE", v.isoformat())

    if isinstance(v, time):
        return ("TIME", v.isoformat())

    if isinstance(v, str):
        return ("TEXT", v)

    return (type(v).__name__, repr(v))


def canonical(v, tipo=None):
    return normalizar(v, tipo)


def valor_texto(v, tipo=None):
    return json.dumps(
        canonical(v, tipo),
        ensure_ascii=False,
        sort_keys=True,
        default=str,
    )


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
    )


def columnas_sqlserver(cur, tabla):
    cur.execute("""
        SELECT
            c.name,
            t.name,
            c.max_length,
            c.precision,
            c.scale
        FROM sys.columns c
        JOIN sys.tables tb ON tb.object_id = c.object_id
        JOIN sys.schemas s ON s.schema_id = tb.schema_id
        JOIN sys.types t ON t.user_type_id = c.user_type_id
        WHERE s.name = 'dbo'
          AND tb.name = ?
        ORDER BY c.column_id
    """, tabla)

    return cur.fetchall()


def columnas_mariadb(cur, tabla):
    cur.execute(f"""
        SELECT
            COLUMN_NAME,
            DATA_TYPE,
            CHARACTER_MAXIMUM_LENGTH,
            NUMERIC_PRECISION,
            NUMERIC_SCALE
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = %s
        ORDER BY ORDINAL_POSITION
    """, (tabla,))

    return cur.fetchall()


def clave_fila(fila, columnas):
    valores = []
    for i, col in enumerate(columnas):
        valores.append(
            valor_texto(fila[i], col[1])
        )
    return hashlib.sha256(
        "|".join(valores).encode("utf-8")
    ).hexdigest()


def comparar(tabla):
    print()
    print("=" * 80)
    print(f"TABLA: {tabla}")
    print("=" * 80)

    sql = conectar_sqlserver()
    maria = conectar_mariadb()

    cs = sql.cursor()
    cm = maria.cursor()

    cols_s = columnas_sqlserver(cs, tabla)
    cols_m = columnas_mariadb(cm, tabla)

    nombres_s = [x[0].strip() for x in cols_s]
    nombres_m = [x[0].strip() for x in cols_m]

    print("Columnas:", len(nombres_s))

    if nombres_s != nombres_m:
        print("ERROR: las columnas no coinciden")
        print("SQL Server:", nombres_s)
        print("MariaDB:   ", nombres_m)
        return

    columnas = nombres_s

    cs.execute(f"""
        SELECT *
        FROM dbo.[{tabla}]
    """)

    cm.execute(f"""
        SELECT *
        FROM `{tabla}`
    """)

    filas_s = cs.fetchall()
    filas_m = cm.fetchall()

    print("Registros SQL Server:", len(filas_s))
    print("Registros MariaDB:   ", len(filas_m))

    if len(filas_s) != len(filas_m):
        print("ERROR: número de registros diferente")
        return

    diferencias = 0

    for numero, (fs, fm) in enumerate(zip(filas_s, filas_m), 1):

        hash_s = clave_fila(fs, cols_s)
        hash_m = clave_fila(fm, cols_m)

        if hash_s != hash_m:
            diferencias += 1

            print()
            print(f"FILA DIFERENTE: {numero}")

            for i, nombre in enumerate(columnas):

                vs = canonical(fs[i], cols_s[i][1])
                vm = canonical(fm[i], cols_m[i][1])

                if vs != vm:
                    print()
                    print(f"  COLUMNA: {nombre}")
                    print(f"    SQL Server tipo: {cols_s[i][1]}")
                    print(f"    MariaDB tipo:    {cols_m[i][1]}")
                    print(f"    SQL Server:      {repr(fs[i])}")
                    print(f"    MariaDB:         {repr(fm[i])}")
                    print(f"    Normalizado SQL: {repr(vs)}")
                    print(f"    Normalizado M:   {repr(vm)}")

            if diferencias >= 10:
                print()
                print("Se muestran como máximo 10 filas diferentes.")
                break

    print()
    if diferencias == 0:
        print("RESULTADO: SIN DIFERENCIAS")
    else:
        print(f"RESULTADO: {diferencias} filas diferentes")


if __name__ == "__main__":

    if len(sys.argv) != 2:
        print("Uso:")
        print("  python comparar_hash.py Atributos")
        sys.exit(1)

    tabla = sys.argv[1]

    if tabla not in TABLAS:
        print("Tabla no incluida en el análisis.")
        print("Tablas:", ", ".join(TABLAS))
        sys.exit(1)

    comparar(tabla)
