#!/bin/bash

set -e

OUT="$HOME/migracion_minerales_mariadb/sql/03_create_indexes_fk.sql"

SERVER="localhost,1433"
USER="sa"
PASSWORD="${Migracion_Minerales_Maria_SA_Pwd:?Falta Migracion_Minerales_Maria_SA_Pwd}"
DB="minerales_original"

echo "Generando índices, claves primarias y claves foráneas..."

docker exec -i sqlserver-minerales /opt/mssql-tools18/bin/sqlcmd -S "$SERVER" -U "$USER" -P "$PASSWORD" -C -d "$DB" -h-1 -W <<'SQL' > "$OUT"

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET QUOTED_IDENTIFIER ON;
SET NUMERIC_ROUNDABORT OFF;

PRINT '-- ==========================================================';
PRINT '-- 03_create_indexes_fk.sql';
PRINT '-- Generado desde SQL Server minerales_original';
PRINT '-- ==========================================================';
PRINT '';

/* ============================================================
   CLAVES PRIMARIAS
   ============================================================ */

SELECT
    'ALTER TABLE `' + t.name + '` ADD CONSTRAINT `' + i.name + '` PRIMARY KEY (' +
    STUFF((
        SELECT ', `' + c.name + '`'
        FROM sys.index_columns ic2
        JOIN sys.columns c
          ON c.object_id = ic2.object_id
         AND c.column_id = ic2.column_id
        WHERE ic2.object_id = i.object_id
          AND ic2.index_id = i.index_id
          AND ic2.is_included_column = 0
        ORDER BY ic2.key_ordinal
        FOR XML PATH(''), TYPE
    ).value('.', 'nvarchar(max)'),1,2,'') + ');'
FROM sys.indexes i
JOIN sys.tables t
  ON t.object_id = i.object_id
JOIN sys.schemas s
  ON s.schema_id = t.schema_id
WHERE i.is_primary_key = 1
  AND t.is_ms_shipped = 0
  AND t.name <> 'sysdiagrams'
ORDER BY s.name, t.name;

PRINT '';
/* ============================================================
   ÍNDICES UNIQUE NO PRIMARY KEY
   ============================================================ */

SELECT
    CASE
        WHEN i.is_unique_constraint = 1 THEN
            'ALTER TABLE `' + t.name + '` ADD CONSTRAINT `' + i.name + '` UNIQUE (' +
            STUFF((
                SELECT ', `' + c.name + '`'
                FROM sys.index_columns ic2
                JOIN sys.columns c
                  ON c.object_id = ic2.object_id
                 AND c.column_id = ic2.column_id
                WHERE ic2.object_id = i.object_id
                  AND ic2.index_id = i.index_id
                  AND ic2.is_included_column = 0
                ORDER BY ic2.key_ordinal
                FOR XML PATH(''), TYPE
            ).value('.', 'nvarchar(max)'),1,2,'') + ');'
        ELSE
            'CREATE UNIQUE INDEX `' + i.name + '` ON `' + t.name + '` (' +
            STUFF((
                SELECT ', `' + c.name + '`'
                FROM sys.index_columns ic2
                JOIN sys.columns c
                  ON c.object_id = ic2.object_id
                 AND c.column_id = ic2.column_id
                WHERE ic2.object_id = i.object_id
                  AND ic2.index_id = i.index_id
                  AND ic2.is_included_column = 0
                ORDER BY ic2.key_ordinal
                FOR XML PATH(''), TYPE
            ).value('.', 'nvarchar(max)'),1,2,'') + ');'
    END
FROM sys.indexes i
JOIN sys.tables t
  ON t.object_id = i.object_id
JOIN sys.schemas s
  ON s.schema_id = t.schema_id
WHERE i.is_unique = 1
  AND i.is_primary_key = 0
  AND i.is_unique_constraint = 0
  AND t.is_ms_shipped = 0
ORDER BY s.name, t.name, i.name;

PRINT '';

/* ============================================================
   ÍNDICES NORMALES
   ============================================================ */

SELECT
    'CREATE INDEX `' + i.name + '` ON `' + t.name + '` (' +
    STUFF((
        SELECT ', `' + c.name + '`'
        FROM sys.index_columns ic2
        JOIN sys.columns c
          ON c.object_id = ic2.object_id
         AND c.column_id = ic2.column_id
        WHERE ic2.object_id = i.object_id
          AND ic2.index_id = i.index_id
          AND ic2.is_included_column = 0
        ORDER BY ic2.key_ordinal
        FOR XML PATH(''), TYPE
    ).value('.', 'nvarchar(max)'),1,2,'') + ');'
FROM sys.indexes i
JOIN sys.tables t
  ON t.object_id = i.object_id
JOIN sys.schemas s
  ON s.schema_id = t.schema_id
WHERE i.type > 0
  AND i.is_primary_key = 0
  AND i.is_unique = 0
  AND i.is_unique_constraint = 0
  AND i.is_disabled = 0
  AND t.is_ms_shipped = 0
ORDER BY s.name, t.name, i.name;

PRINT '';

/* ============================================================
   CLAVES FORÁNEAS
   ============================================================ */

SELECT
    'ALTER TABLE `' + t1.name + '` ADD CONSTRAINT `' +
    fk.name + '` FOREIGN KEY (' +
    STUFF((
        SELECT ', `' + c1.name + '`'
        FROM sys.foreign_key_columns fkc2
        JOIN sys.columns c1
          ON c1.object_id = fkc2.parent_object_id
         AND c1.column_id = fkc2.parent_column_id
        WHERE fkc2.constraint_object_id = fk.object_id
        ORDER BY fkc2.constraint_column_id
        FOR XML PATH(''), TYPE
    ).value('.', 'nvarchar(max)'),1,2,'') +
    ') REFERENCES `' + t2.name + '` (' +
    STUFF((
        SELECT ', `' + c2.name + '`'
        FROM sys.foreign_key_columns fkc3
        JOIN sys.columns c2
          ON c2.object_id = fkc3.referenced_object_id
         AND c2.column_id = fkc3.referenced_column_id
        WHERE fkc3.constraint_object_id = fk.object_id
        ORDER BY fkc3.constraint_column_id
        FOR XML PATH(''), TYPE
    ).value('.', 'nvarchar(max)'),1,2,'') +
    ');'
FROM sys.foreign_keys fk
JOIN sys.tables t1
  ON t1.object_id = fk.parent_object_id
JOIN sys.schemas s1
  ON s1.schema_id = t1.schema_id
JOIN sys.tables t2
  ON t2.object_id = fk.referenced_object_id
JOIN sys.schemas s2
  ON s2.schema_id = t2.schema_id
WHERE t1.is_ms_shipped = 0
ORDER BY s1.name, t1.name, fk.name;

SQL

echo
echo "Fichero generado:"
echo "$OUT"

echo
echo "PK:"
grep -c 'PRIMARY KEY' "$OUT" || true

echo "UNIQUE:"
grep -c 'UNIQUE' "$OUT" || true

echo "INDEX:"
grep -c '^CREATE INDEX' "$OUT" || true

echo "FK:"
grep -c 'FOREIGN KEY' "$OUT" || true
