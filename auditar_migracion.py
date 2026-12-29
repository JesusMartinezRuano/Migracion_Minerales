import os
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
    "database": "minerales_migracion",
    "user": "root",
    "password": os.environ["Migracion_Minerales_MariaDB_Root_Pwd"],
}

EXCLUIDAS = {"sysdiagrams", "dtproperties"}


def sqlserver():
    return pyodbc.connect(
        "DRIVER={ODBC Driver 18 for SQL Server};"
        f"SERVER={SQLSERVER['server']};"
        f"DATABASE={SQLSERVER['database']};"
        f"UID={SQLSERVER['user']};"
        f"PWD={SQLSERVER['password']};"
        "TrustServerCertificate=yes;"
    )


def mariadb():
    return pymysql.connect(
        host=MARIADB["host"],
        port=MARIADB["port"],
        user=MARIADB["user"],
        password=MARIADB["password"],
        database=MARIADB["database"],
        charset="utf8mb4",
    )


def qsql(s):
    return "[" + s.replace("]", "]]") + "]"


def qmysql(s):
    return "`" + s.replace("`", "``") + "`"


def normalizar(v, tipo=None):
    if v is None:
        return None

    tipo = (tipo or "").upper()

    # CHAR/NCHAR:
    # SQL Server rellena con espacios. MariaDB no necesariamente.
    if isinstance(v, str) and tipo in ("CHAR", "NCHAR"):
        v = v.rstrip()

    # Binarios
    if isinstance(v, memoryview):
        return ("BYTES", bytes(v).hex())

    if isinstance(v, bytearray):
        return ("BYTES", bytes(v).hex())

    if isinstance(v, bytes):
        return ("BYTES", v.hex())

    # Valores booleanos
    # SQL Server BIT llega como bool mediante pyodbc.
    # MariaDB TINYINT(1) llega normalmente como int.
    if isinstance(v, bool):
    	return ("NUMBER", "1" if v else "0")

    # Valores numéricos
    if isinstance(v, Decimal):
        # Eliminamos diferencias de representación como 1.0 / 1.00
        # cuando el tipo SQL es numérico.
    	return ("NUMBER", format(v.normalize(), "f"))

    if isinstance(v, float):
        return ("NUMBER", repr(v))

    if isinstance(v, int):
       return ("NUMBER", str(v))
    # Fechas y horas
    if isinstance(v, datetime):
        return ("DATETIME", v.strftime("%Y-%m-%d %H:%M:%S.%f"))

    if isinstance(v, date):
        return ("DATE", v.isoformat())

    if isinstance(v, time):
        return ("TIME", v.isoformat())

    # Texto
    if isinstance(v, str):
        return ("TEXT", v)

    return (type(v).__name__, repr(v))

def valor_canonico(v, tipo=None):
    return json.dumps(
        normalizar(v, tipo),
        ensure_ascii=False,
        sort_keys=True,
        separators=(",", ":"),
    )

def hash_tabla_sqlserver(cur, tabla):
    cur.execute("""
        SELECT
            c.name,
            ty.name
        FROM sys.columns c
        JOIN sys.tables t
            ON t.object_id = c.object_id
        JOIN sys.types ty
            ON ty.user_type_id = c.user_type_id
        WHERE t.name = ?
        ORDER BY c.column_id
    """, tabla)

    columnas = [(r[0], r[1]) for r in cur.fetchall()]

    select = ", ".join(qsql(c) for c, _ in columnas)

    cur.execute(
        f"SELECT {select} FROM {qsql(tabla)}"
    )

    hashes = []

    for fila in cur:
        contenido = "\x1f".join(
            valor_canonico(v, columnas[i][1])
            for i, v in enumerate(fila)
        ).encode("utf-8")

        hashes.append(
            hashlib.sha256(contenido).digest()
        )

    hashes.sort()

    final = hashlib.sha256()

    for h in hashes:
        final.update(h)

    return final.hexdigest()


def obtener_columnas_maria(cur, tabla):
    cur.execute("""
        SELECT COLUMN_NAME
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = %s
        ORDER BY ORDINAL_POSITION
    """, (tabla,))

    return [r[0] for r in cur.fetchall()]


def hash_tabla_mariadb(cur, tabla):
    cur.execute("""
        SELECT
            COLUMN_NAME,
            DATA_TYPE
        FROM information_schema.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = %s
        ORDER BY ORDINAL_POSITION
    """, (tabla,))

    columnas = [(r[0], r[1]) for r in cur.fetchall()]

    select = ", ".join(qmysql(c) for c, _ in columnas)

    cur.execute(
        f"SELECT {select} FROM {qmysql(tabla)}"
    )

    hashes = []

    for fila in cur:
        contenido = "\x1f".join(
            valor_canonico(v, columnas[i][1])
            for i, v in enumerate(fila)
        ).encode("utf-8")

        hashes.append(
            hashlib.sha256(contenido).digest()
        )

    hashes.sort()

    final = hashlib.sha256()

    for h in hashes:
        final.update(h)

    return final.hexdigest()


def obtener_fks(cur):
    cur.execute("""
        SELECT
            TABLE_NAME,
            COLUMN_NAME,
            REFERENCED_TABLE_NAME,
            REFERENCED_COLUMN_NAME
        FROM information_schema.KEY_COLUMN_USAGE
        WHERE CONSTRAINT_SCHEMA = DATABASE()
          AND REFERENCED_TABLE_NAME IS NOT NULL
        ORDER BY TABLE_NAME, CONSTRAINT_NAME
    """)

    return cur.fetchall()


def comprobar_fk(cur, tabla, columna, ref_tabla, ref_columna):
    sql = f"""
        SELECT COUNT(*)
        FROM {qmysql(tabla)} h
        LEFT JOIN {qmysql(ref_tabla)} p
          ON h.{qmysql(columna)} = p.{qmysql(ref_columna)}
        WHERE h.{qmysql(columna)} IS NOT NULL
          AND p.{qmysql(ref_columna)} IS NULL
    """

    cur.execute(sql)
    return int(cur.fetchone()[0])


def main():

    print("=" * 72)
    print("AUDITORÍA DE MIGRACIÓN SQL SERVER -> MARIADB")
    print("=" * 72)

    sql = sqlserver()
    maria = mariadb()

    try:
        cs = sql.cursor()
        cm = maria.cursor()

        # ------------------------------------------------------------
        # TABLAS
        # ------------------------------------------------------------

        cs.execute("""
            SELECT name
            FROM sys.tables
            WHERE is_ms_shipped = 0
              AND name NOT IN ('sysdiagrams', 'dtproperties')
            ORDER BY name
        """)

        tablas_sql = [r[0] for r in cs.fetchall()]

        cm.execute("""
            SELECT TABLE_NAME
            FROM information_schema.TABLES
            WHERE TABLE_SCHEMA = DATABASE()
              AND TABLE_TYPE = 'BASE TABLE'
              AND TABLE_NAME NOT IN ('dtproperties', 'sysdiagrams')
            ORDER BY TABLE_NAME
        """)

        tablas_maria = [r[0] for r in cm.fetchall()]

        print()
        print(f"Tablas SQL Server: {len(tablas_sql)}")
        print(f"Tablas MariaDB:    {len(tablas_maria)}")

        if set(tablas_sql) != set(tablas_maria):
            print()
            print("ERROR: las tablas no coinciden")

            print("Solo SQL Server:")
            for t in sorted(set(tablas_sql) - set(tablas_maria)):
                print("  ", t)

            print("Solo MariaDB:")
            for t in sorted(set(tablas_maria) - set(tablas_sql)):
                print("  ", t)

            raise RuntimeError("Estructura de tablas diferente")

        print("TABLAS: OK")

        # ------------------------------------------------------------
        # COLUMNAS
        # ------------------------------------------------------------

        print()
        print("Comprobando columnas...")

        errores_columnas = 0

        for tabla in tablas_sql:

            cs.execute("""
                SELECT c.name
                FROM sys.columns c
                JOIN sys.tables t ON t.object_id = c.object_id
                WHERE t.name = ?
                ORDER BY c.column_id
            """, tabla)

            origen = [r[0].strip() for r in cs.fetchall()]
            destino = obtener_columnas_maria(cm, tabla)

            if origen != destino:
                print(f"ERROR COLUMNAS: {tabla}")
                print("  SQL Server:", origen)
                print("  MariaDB:   ", destino)
                errores_columnas += 1

        if errores_columnas:
            raise RuntimeError(
                f"{errores_columnas} tablas tienen columnas diferentes"
            )

        print("COLUMNAS: OK")

        # ------------------------------------------------------------
        # REGISTROS
        # ------------------------------------------------------------

        print()
        print("Comprobando registros...")

        errores_registros = 0

        for i, tabla in enumerate(tablas_sql, 1):

            cs.execute(
                f"SELECT COUNT_BIG(*) FROM {qsql(tabla)}"
            )
            origen = int(cs.fetchone()[0])

            cm.execute(
                f"SELECT COUNT(*) FROM {qmysql(tabla)}"
            )
            destino = int(cm.fetchone()[0])

            if origen != destino:
                print(
                    f"ERROR {tabla}: "
                    f"SQL Server={origen}, MariaDB={destino}"
                )
                errores_registros += 1

            print(
                f"[{i:02d}/{len(tablas_sql):02d}] "
                f"{tabla}: {origen} = {destino}"
            )

        if errores_registros:
            raise RuntimeError(
                f"{errores_registros} tablas tienen diferente número de registros"
            )

        print("REGISTROS: OK")

        # ------------------------------------------------------------
        # HASH DE CONTENIDO
        # ------------------------------------------------------------

        print()
        print("=" * 72)
        print("COMPROBACIÓN DE CONTENIDO")
        print("=" * 72)

        errores_hash = 0

        for i, tabla in enumerate(tablas_sql, 1):

            print(
                f"[{i:02d}/{len(tablas_sql):02d}] "
                f"{tabla} ... ",
                end="",
                flush=True
            )

            h_sql = hash_tabla_sqlserver(cs, tabla)
            h_maria = hash_tabla_mariadb(cm, tabla)

            if h_sql != h_maria:
                print("ERROR")
                print(f"  SQL Server: {h_sql}")
                print(f"  MariaDB:    {h_maria}")
                errores_hash += 1
            else:
                print("OK")

        if errores_hash:
            raise RuntimeError(
                f"{errores_hash} tablas tienen contenido diferente"
            )

        # ------------------------------------------------------------
        # FOREIGN KEYS
        # ------------------------------------------------------------

        print()
        print("=" * 72)
        print("COMPROBACIÓN DE FOREIGN KEYS")
        print("=" * 72)

        fks = obtener_fks(cm)

        print(f"FK encontradas: {len(fks)}")

        errores_fk = 0

        for tabla, columna, ref_tabla, ref_columna in fks:

            huérfanos = comprobar_fk(
                cm,
                tabla,
                columna,
                ref_tabla,
                ref_columna
            )

            if huérfanos:
                print(
                    f"ERROR FK: {tabla}.{columna} -> "
                    f"{ref_tabla}.{ref_columna}: "
                    f"{huérfanos} huérfanos"
                )
                errores_fk += 1
            else:
                print(
                    f"OK: {tabla}.{columna} -> "
                    f"{ref_tabla}.{ref_columna}"
                )

        if errores_fk:
            raise RuntimeError(
                f"{errores_fk} relaciones tienen registros huérfanos"
            )

        print()
        print("=" * 72)
        print("AUDITORÍA FINALIZADA")
        print("=" * 72)
        print()
        print("TABLAS:     OK")
        print("COLUMNAS:   OK")
        print("REGISTROS:  OK")
        print("CONTENIDO:  OK")
        print(f"FOREIGN KEYS: {len(fks)} OK")
        print()
        print("RESULTADO FINAL: MIGRACIÓN ÍNTEGRA")

    finally:
        sql.close()
        maria.close()


if __name__ == "__main__":
    main()
