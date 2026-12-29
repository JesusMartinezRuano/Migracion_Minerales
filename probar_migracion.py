import os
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

TABLA = "MineralGen"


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


sql = conectar_sqlserver()
maria = conectar_mariadb()

try:
    # Leer columnas desde SQL Server
    cur_sql = sql.cursor()
    cur_sql.execute(f"""
        SELECT
            c.name
        FROM sys.columns c
        JOIN sys.tables t
          ON t.object_id = c.object_id
        WHERE t.name = ?
        ORDER BY c.column_id
    """, TABLA)

    columnas = [row[0] for row in cur_sql.fetchall()]

    print(f"Tabla: {TABLA}")
    print(f"Columnas: {len(columnas)}")

    # Leer datos
    cur_sql.execute(f"SELECT * FROM [{TABLA}]")
    filas = cur_sql.fetchall()

    print(f"SQL Server: {len(filas)} registros")

    # Vaciar únicamente esta tabla de destino
    cur_maria = maria.cursor()
    cur_maria.execute(f"DELETE FROM `{TABLA}`")

    # INSERT parametrizado
    nombres = ", ".join(f"`{c.replace('`', '``')}`" for c in columnas)
    placeholders = ", ".join(["%s"] * len(columnas))

    sentencia = f"""
        INSERT INTO `{TABLA}` ({nombres})
        VALUES ({placeholders})
    """

    for fila in filas:
        cur_maria.execute(sentencia, tuple(fila))

    maria.commit()

    # Comprobar destino
    cur_maria.execute(f"SELECT COUNT(*) FROM `{TABLA}`")
    destino = cur_maria.fetchone()[0]

    print(f"MariaDB:   {destino} registros")

    if destino == len(filas):
        print("RESULTADO: OK")
    else:
        print("RESULTADO: ERROR")
        raise RuntimeError(
            f"Los registros no coinciden: SQL Server={len(filas)}, "
            f"MariaDB={destino}"
        )

finally:
    sql.close()
    maria.close()
