#!/bin/bash

set -e

BASE="$HOME/migracion_minerales_mariadb"
SQL="$BASE/sql"

mkdir -p "$SQL"

echo "Generando 01_create_database.sql..."

cat > "$SQL/01_create_database.sql" <<'SQL'
DROP DATABASE IF EXISTS minerales_migracion;
CREATE DATABASE minerales_migracion
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE minerales_migracion;
SQL

echo "Generando 02_create_tables.sql..."

docker exec sqlserver-minerales /opt/mssql-tools18/bin/sqlcmd \
-S localhost \
-U sa \
-P "${Migracion_Minerales_Maria_SA_Pwd:?Falta Migracion_Minerales_Maria_SA_Pwd}" \
-C \
-d minerales_original \
-Q "
SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;

DECLARE @sql NVARCHAR(MAX);

SELECT
    'CREATE TABLE \`' +
    REPLACE(t.name,'\`','\`\`') +
    '\` (' + CHAR(10) +

    STUFF((
        SELECT
            ',' + CHAR(10) + '  \`' +
            REPLACE(LTRIM(RTRIM(c.name)),'\`','\`\`') +
            '\` ' +

            CASE
                WHEN ty.name IN ('nvarchar','nchar') AND c.max_length = -1 THEN
                    'LONGTEXT'
                WHEN ty.name = 'nvarchar' THEN
                    'VARCHAR(' + CAST(c.max_length / 2 AS VARCHAR(10)) + ')'
                WHEN ty.name = 'nchar' THEN
                    'CHAR(' + CAST(c.max_length / 2 AS VARCHAR(10)) + ')'
                WHEN ty.name IN ('varchar','char') AND c.max_length = -1 THEN
                    'LONGTEXT'
                WHEN ty.name IN ('varchar','char') THEN
                    UPPER(ty.name) + '(' + CAST(c.max_length AS VARCHAR(10)) + ')'
                WHEN ty.name IN ('decimal','numeric') THEN
                    'DECIMAL(' +
                    CAST(c.precision AS VARCHAR(10)) + ',' +
                    CAST(c.scale AS VARCHAR(10)) + ')'
                WHEN ty.name = 'float' THEN
                    'DOUBLE'
                WHEN ty.name = 'real' THEN
                    'FLOAT'
                WHEN ty.name = 'bit' THEN
                    'TINYINT(1)'
                WHEN ty.name = 'tinyint' THEN
                    'TINYINT'
                WHEN ty.name = 'smallint' THEN
                    'SMALLINT'
                WHEN ty.name = 'int' THEN
                    'INT'
                WHEN ty.name = 'bigint' THEN
                    'BIGINT'
                WHEN ty.name = 'datetime' THEN
                     'DATETIME(3)'
                WHEN ty.name = 'smalldatetime' THEN
                    'DATETIME'
                WHEN ty.name = 'date' THEN
                    'DATE'
                WHEN ty.name = 'time' THEN
                    'TIME'
                WHEN ty.name = 'text' THEN
                    'LONGTEXT'
                WHEN ty.name = 'ntext' THEN
                    'LONGTEXT'
                WHEN ty.name = 'image' THEN
                    'LONGBLOB'
                WHEN ty.name = 'varbinary' AND c.max_length = -1 THEN
                    'LONGBLOB'
                WHEN ty.name = 'varbinary' THEN
                    'VARBINARY(' + CAST(c.max_length AS VARCHAR(10)) + ')'
                WHEN ty.name = 'binary' THEN
                    'BINARY(' + CAST(c.max_length AS VARCHAR(10)) + ')'
                WHEN ty.name = 'uniqueidentifier' THEN
                    'CHAR(36)'
                ELSE
                    'LONGTEXT'
            END +

            CASE
                WHEN ic.column_id IS NOT NULL THEN
                    ' NOT NULL'
                WHEN c.is_nullable = 1 THEN
                    ' NULL'
                ELSE
                    ' NOT NULL'
            END +

            CASE
                WHEN dc.definition IS NOT NULL
                     AND ic.column_id IS NULL
                THEN
                    ' DEFAULT ' +
                    CASE
                        WHEN dc.definition LIKE '(getdate())'
                            THEN 'CURRENT_TIMESTAMP'
                        WHEN dc.definition LIKE '(getutcdate())'
                            THEN 'CURRENT_TIMESTAMP'
                        WHEN dc.definition LIKE '((0))'
                            THEN '0'
                        WHEN dc.definition LIKE '(0)'
                            THEN '0'
                        WHEN dc.definition LIKE '((1))'
                            THEN '1'
                        WHEN dc.definition LIKE '(1)'
                            THEN '1'
                        ELSE
                            REPLACE(
                                REPLACE(
                                    REPLACE(dc.definition,'((' ,'('),
                                '))',')'),
                            'N''','''')
                    END
                ELSE ''
            END

        FROM sys.columns c
        JOIN sys.types ty
          ON c.user_type_id = ty.user_type_id
        LEFT JOIN sys.identity_columns ic
          ON c.object_id = ic.object_id
         AND c.column_id = ic.column_id
        LEFT JOIN sys.default_constraints dc
          ON c.default_object_id = dc.object_id

        WHERE c.object_id = t.object_id

        ORDER BY c.column_id

        FOR XML PATH(''), TYPE
    ).value('.','NVARCHAR(MAX)'),1,2,'') +

    CHAR(10) + ');'

FROM sys.tables t
JOIN sys.schemas s
  ON t.schema_id = s.schema_id

WHERE s.name = 'dbo'
  AND t.is_ms_shipped = 0

ORDER BY t.name;
" \
-s "" \
-y 0 \
> "$SQL/02_create_tables.sql"
echo "Eliminando líneas auxiliares..."

sed -i \
    -e '/^[[:space:]]*$/d' \
    -e '/rows affected/d' \
    -e '/^[[:space:]-]*$/d' \
    "$SQL/02_create_tables.sql"

echo
echo "Archivos generados:"
ls -lh "$SQL/01_create_database.sql" \
       "$SQL/02_create_tables.sql"

echo
echo "Número de CREATE TABLE:"
grep -c '^CREATE TABLE' "$SQL/02_create_tables.sql" || true

echo
echo "Primeras tablas:"
grep '^CREATE TABLE' "$SQL/02_create_tables.sql" | head -10

