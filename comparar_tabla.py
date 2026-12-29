import os
import pyodbc
import pymysql
import sys
from decimal import Decimal
from datetime import datetime, date, time as dtime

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


def qsql(s):
    return "[" + s.replace("]", "]]") + "]"


def qmysql(s):
    return "`" + s.replace("`", "``") + "`"


def normalizar(v):
    if v is None:
        return None

    if isinstance(v, memoryview):
        return bytes(v)

    if isinstance(v, bytearray):
        return bytes(v)

    if isinstance(v, bytes):
        return ("BYTES", v.hex())

    if isinstance(v, Decimal):
        return ("DECIMAL", str(v))

    if isinstance(v, datetime):
        return ("DATETIME", v.isoformat(sep=" "))

    if isinstance(v, date):
        return ("DATE", v.isoformat())

    if isinstance(v, dtime):
        return ("TIME", v.isoformat())

    if isinstance(v, float):
        return ("FLOAT", repr(v))

    if isinstance(v, int):
        return ("INT", v)

    if isinstance(v, str):
        return ("TEXT", v)

    return (type(v).__name__, repr(v))


tabla = sys.argv[1] if len(sys.argv) > 1 else "MineralGen"

sql = pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    f"SERVER={SQLSERVER['server']};"
    f"DATABASE={SQLSERVER['database']};"
    f"UID={SQLSERVER['user']};"
    f"PWD={SQLSERVER['password']};"
    "TrustServerCertificate=yes;"
)

maria = pymysql.connect(
    host=MARIADB["host"],
    port=MARIADB["port"],
    user=MARIADB["user"],
    password=MARIADB["password"],
    database=MARIADB["database"],
    charset="utf8mb4",
)

try:
    cs = sql.cursor()
    cm = maria.cursor()

    cs.execute("""
        SELECT
            c.name,
            ty.name,
            c.max_length,
            c.precision,
            c.scale
        FROM sys.columns c
        JOIN sys.tables t
            ON t.object_id = c.object_id
        JOIN sys.types ty
            ON ty.user_type_id = c.user_type_id
        WHERE t.name = ?
        ORDER BY c.column_id
    """, tabla)

    columnas_sql = cs.fetchall()

    nombres_sql = [r[0] for r in columnas_sql]
    nombres_maria = [r[0].strip() for r in columnas_sql]

    print("=" * 70)
    print(f"TABLA: {tabla}")
    print("=" * 70)

    print("\nTIPOS SQL SERVER:")
    for nombre, tipo, longitud, precision, escala in columnas_sql:
        print(
            f"  {nombre!r:35} "
            f"{tipo:10} "
            f"len={longitud} "
            f"prec={precision} "
            f"scale={escala}"
        )

    select_sql = ", ".join(qsql(c) for c in nombres_sql)

    cs.execute(
        f"SELECT {select_sql} FROM {qsql(tabla)}"
    )

    filas_sql = cs.fetchall()

    select_maria = ", ".join(
        qmysql(c) for c in nombres_maria
    )

    cm.execute(
        f"SELECT {select_maria} FROM {qmysql(tabla)}"
    )

    filas_maria = cm.fetchall()

    print()
    print(f"Filas SQL Server: {len(filas_sql)}")
    print(f"Filas MariaDB:    {len(filas_maria)}")

    diferencias = 0

    for numero, (fila_sql, fila_maria) in enumerate(
        zip(filas_sql, filas_maria), 1
    ):

        for i, (vs, vm) in enumerate(zip(fila_sql, fila_maria)):

            ns = normalizar(vs)
            nm = normalizar(vm)

            if ns != nm:

                print()
                print("-" * 70)
                print(f"DIFERENCIA EN FILA {numero}")
                print(f"COLUMNA: {nombres_sql[i]}")
                print()
                print(f"SQL Server : {vs!r}")
                print(f"Tipo       : {type(vs).__name__}")
                print()
                print(f"MariaDB    : {vm!r}")
                print(f"Tipo       : {type(vm).__name__}")
                print()
                print(f"Normalizado SQL : {ns!r}")
                print(f"Normalizado MAR : {nm!r}")

                diferencias += 1

                if diferencias >= 20:
                    print()
                    print("Se muestran las primeras 20 diferencias.")
                    sys.exit(1)

    print()
    print("=" * 70)

    if diferencias:
        print(f"DIFERENCIAS ENCONTRADAS: {diferencias}")
    else:
        print("NO SE ENCONTRARON DIFERENCIAS DE VALORES")

finally:
    sql.close()
    maria.close()
