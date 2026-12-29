# Procedimiento para repetir la migración

## 1. Fuente de verdad

SQL Server original.

MariaDB es copia relacional de trabajo. WordPress no es fuente de verdad durante la migración.

## 2. Inventario

Antes de migrar:

1. tablas;
2. registros;
3. columnas;
4. PK;
5. índices;
6. FK;
7. multimedia;
8. navegación;
9. filtros.

Guardar resultados versionados.

## 3. Clonación

```text
SQL Server → MariaDB
```

Conservar IDs, valores y relaciones.

Validar conteos, conjuntos de IDs y contenido.

## 4. Reconstrucción

Analizar entidades, navegación, filtros, multimedia e históricos antes de crear CPT.

## 5. Multimedia

Para cada `IdArchivo`:

1. localizar;
2. identificar;
3. SHA-256;
4. staging;
5. importar;
6. guardar `_dsed_id_archivo`;
7. guardar `_dsed_sha256`;
8. validar.

## 6. HTML

Conservar HTML de `ConWeb`.

Las sustituciones deben hacerse contra inventarios de URLs concretas. Nunca aplicar sustituciones globales sobre dominios sin comprobar previamente las rutas.

## 7. WordPress

Solo después del diseño:

1. CPT;
2. taxonomías;
3. tablas auxiliares;
4. contenido;
5. relaciones;
6. navegación;
7. filtros;
8. multimedia;
9. validación.

## 8. Idempotencia

Todo objeto importado debe identificarse mediante su ID SIC.

Los attachments mediante `IdArchivo` y SHA.

## 9. Validación

Una migración solo está terminada cuando se validan:

- cardinalidad;
- IDs;
- relaciones;
- navegación;
- filtros;
- multimedia;
- HTML.
