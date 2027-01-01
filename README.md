Sí. Te preparo el `README.md` centrado exclusivamente en el procedimiento correcto seguido hasta dejar validada la clonación **SQL Server → MariaDB**, pensado para subirlo junto con los scripts Python al repositorio GitHub.

# Migración SQL Server a MariaDB

## Clonación relacional de la base de datos de Minerales

Este proyecto contiene las herramientas utilizadas para realizar una migración fiel de una base de datos Microsoft SQL Server a MariaDB como primera fase de la reconstrucción del sistema **Minerales**.

El objetivo de esta fase es disponer de una copia relacional completa de la base de datos original en MariaDB, conservando:

- Tablas.
- Columnas.
- Tipos de datos equivalentes.
- Registros.
- Identificadores originales.
- Claves primarias.
- Índices.
- Claves foráneas.
- Relaciones existentes.
- Valores almacenados.

La base de datos SQL Server se mantiene como **fuente de verdad** durante el proceso de validación.

---

## 1. Arquitectura

La arquitectura utilizada en esta fase es:

```text
┌───────────────────────────────┐
│     SQL Server original       │
│                               │
│    minerales_original         │
│                               │
│    80 tablas                  │
└───────────────┬───────────────┘
                │
                │ Migración
                ▼
┌───────────────────────────────┐
│          MariaDB 11.4         │
│                               │
│    minerales_migracion        │
│                               │
│    80 tablas                  │
└───────────────┬───────────────┘
                │
                │ Próxima fase
                ▼
┌───────────────────────────────┐
│          WordPress            │
│                               │
│ Nueva capa de aplicación      │
└───────────────────────────────┘
```

En esta primera fase **no se transforma la información directamente a `wp_posts`, `wp_postmeta` ni a otros objetos propios de WordPress**.

Primero se realiza una clonación relacional de la base de datos original.

---

# 2. Requisitos

El entorno utilizado está compuesto por:

- Ubuntu Linux.
- Docker.
- SQL Server 2022.
- MariaDB 11.4.
- Python 3.
- `pyodbc`.
- `PyMySQL`.
- ODBC Driver 18 for SQL Server.

El SQL Server contiene la base de datos restaurada:

```text
minerales_original
```

MariaDB contiene:

```text
minerales_migracion
```

---

# 3. Estructura del proyecto

La estructura de trabajo utilizada es:

```text
migracion_minerales_mariadb/
│
├── .venv/
│
├── inventario/
│   ├── registros.txt
│   └── objetos.txt
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   └── 03_create_indexes_fk.sql
│
├── mariadb/
│   └── docker-compose.yml
│
├── generar_schema.sh
├── generar_indexes_fk.sh
│
├── migrar_sqlserver_mariadb.py
├── probar_migracion.py
└── auditar_migracion.py
```

---

# 4. Restauración de SQL Server

La base de datos original se restaura a partir del backup:

```text
minerales_backup_2025_04_27_030004_3900000.bak
```

SQL Server se ejecuta en Docker utilizando:

```text
mcr.microsoft.com/mssql/server:2022-latest
```

El contenedor utilizado es:

```text
sqlserver-minerales
```

El puerto publicado es:

```text
14333:1433
```

La base de datos restaurada se denomina:

```text
minerales_original
```

Una vez restaurada, se comprueba que la base de datos se encuentra en estado:

```text
ONLINE
```

---

# 5. Inventario de la base de datos

Antes de realizar la migración se obtiene un inventario completo de la estructura y de los datos.

Se identifican:

- Tablas.
- Número de registros.
- Columnas.
- Tipos de datos.
- Claves primarias.
- Índices.
- Claves foráneas.
- Valores por defecto.
- Columnas Identity.
- Relaciones entre tablas.

El inventario permite conocer exactamente qué debe reproducirse en MariaDB.

El sistema original contiene:

```text
80 tablas de usuario
```

y un total de:

```text
825 columnas
```

La base de datos contiene, entre otros, los siguientes tipos SQL Server:

```text
bigint
bit
char
datetime
decimal
float
image
int
ntext
numeric
nvarchar
tinyint
varbinary
varchar
```

---

# 6. Generación del esquema MariaDB

El esquema de MariaDB se genera a partir de la información obtenida directamente de SQL Server.

Se generan tres scripts SQL:

```text
sql/01_create_database.sql
sql/02_create_tables.sql
sql/03_create_indexes_fk.sql
```

## 6.1. Creación de la base de datos

El primer script crea:

```text
minerales_migracion
```

utilizando `utf8mb4`.

---

## 6.2. Creación de las tablas

El segundo script genera las tablas manteniendo los nombres originales.

Se realiza una equivalencia entre los tipos de SQL Server y MariaDB.

Algunos ejemplos:

| SQL Server | MariaDB |
|---|---|
| `bigint` | `BIGINT` |
| `int` | `INT` |
| `tinyint` | `TINYINT` |
| `bit` | `TINYINT(1)` |
| `varchar` | `VARCHAR` |
| `nvarchar` | `VARCHAR`/`TEXT` según tamaño |
| `ntext` | `LONGTEXT` |
| `datetime` | `DATETIME(3)` |
| `decimal` | `DECIMAL(p,s)` |
| `numeric` | `DECIMAL(p,s)` |
| `float` | `DOUBLE` |
| `image` | `LONGBLOB` |
| `varbinary` | `VARBINARY` |

Los nombres e identificadores originales se conservan siempre que resulta posible.

---

# 7. Conservación de identificadores

Los identificadores originales son importantes para mantener las relaciones existentes entre las tablas.

Por este motivo, la migración no genera nuevos identificadores para los registros.

Los valores originales de:

```text
IdElemento
IdMineralPar
IdArchivo
IdEjemplar
IdUsuario
IdRama
...
```

se conservan.

De esta forma, las relaciones entre las tablas permanecen basadas en los mismos identificadores que en el sistema original.

---

# 8. Claves primarias e índices

Una vez creadas las tablas se generan las claves primarias e índices definidos en la base de datos original.

El objetivo es conservar la estructura relacional y permitir que las consultas posteriores utilicen una estructura equivalente.

Se identificaron:

```text
52 claves primarias
```

además de los índices adicionales existentes.

---

# 9. Claves foráneas

Se identificaron y reprodujeron:

```text
26 claves foráneas
```

Entre ellas:

```text
Atributos.IdElemento
    -> Elementos.IdElemento

Atributos.IdTipoDato
    -> TiposDatos.IdTipoDato

FilConFiltroEjem.IdElemento
    -> Elementos.IdElemento

FilConFiltroEjem.IdFiltro
    -> FilFiltros.IdFiltro

PlaRama.IdElemento
    -> Elementos.IdElemento

PlaRama.IdArbol
    -> PlaArbol.IdArbol

RegEjemplarUsr.IdElemento
    -> Elementos.IdElemento

RegEjemplarUsr.IdUsuario
    -> SegUsuarios.IdUsuario

SegConGrupoUsr.IdGrupo
    -> SegGrupos.IdGrupo

SegConGrupoUsr.IdRol
    -> SegRol.IdRol

SegConGrupoUsr.IdUsuario
    -> SegUsuarios.IdUsuario
```

La lista completa se genera en:

```text
sql/03_create_indexes_fk.sql
```

---

# 10. Configuración de MariaDB

MariaDB se ejecuta mediante Docker.

El contenedor utilizado es:

```text
mariadb-minerales
```

Imagen:

```text
mariadb:11.4
```

Puerto:

```text
33306:3306
```

Base de datos:

```text
minerales_migracion
```

El volumen Docker mantiene los datos de MariaDB de forma persistente.

La configuración se encuentra en:

```text
mariadb/docker-compose.yml
```

---

# 11. Entorno Python

Se utiliza un entorno virtual:

```bash
python3 -m venv .venv
```

Activación:

```bash
source .venv/bin/activate
```

Dependencias:

```bash
pip install pyodbc PyMySQL
```

Las conexiones utilizadas son:

## SQL Server

```python
pyodbc.connect(
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=127.0.0.1,14333;"
    "DATABASE=minerales_original;"
    "UID=sa;"
    "PWD=<PASSWORD>;"
    "TrustServerCertificate=yes;"
)
```

## MariaDB

```python
pymysql.connect(
    host="127.0.0.1",
    port=33306,
    user="root",
    password="<PASSWORD>",
    database="minerales_migracion",
    charset="utf8mb4"
)
```

Las contraseñas reales no deben almacenarse en GitHub.

---

# 12. Migración de datos

El script:

```text
migrar_sqlserver_mariadb.py
```

realiza la migración completa.

El proceso es:

```text
1. Conectar a SQL Server
2. Obtener las tablas
3. Obtener las columnas
4. Leer los registros
5. Convertir los tipos necesarios
6. Insertar los datos en MariaDB
7. Comprobar el número de registros
8. Restaurar las restricciones de integridad
```

Durante la carga se deshabilita temporalmente la comprobación de claves foráneas para permitir cargar las tablas independientemente del orden de sus relaciones.

Una vez terminada la carga, las restricciones se vuelven a activar.

---

# 13. Tamaño de las cargas

Los registros se procesan por lotes.

El tamaño utilizado es:

```text
500 registros
```

Esto permite trabajar con tablas grandes sin cargar todo su contenido en memoria.

El script también realiza conversiones necesarias para valores binarios obtenidos mediante `pyodbc`.

---

# 14. Ejecución de la migración

Con SQL Server y MariaDB funcionando:

```bash
cd ~/migracion_minerales_mariadb
source .venv/bin/activate
```

Ejecutar:

```bash
python migrar_sqlserver_mariadb.py
```

El script muestra el número de tablas procesadas y los registros transferidos.

El resultado esperado es:

```text
Tablas SQL Server: 80
```

y:

```text
RESULTADO: OK
```

---

# 15. Comprobación inicial

Después de la migración se puede realizar una comprobación rápida mediante:

```text
probar_migracion.py
```

Por ejemplo, se comprueba `MineralGen`:

```text
SQL Server: 152
MariaDB:   152
```

La comprobación rápida sirve como verificación inicial antes de realizar la auditoría completa.

---

# 16. Auditoría completa

La validación definitiva se realiza mediante:

```text
auditar_migracion.py
```

Ejecutar:

```bash
python auditar_migracion.py
```

La auditoría realiza cuatro grupos de comprobaciones.

## 16.1. Tablas

Comprueba que las tablas de SQL Server estén presentes en MariaDB.

Resultado:

```text
80/80
```

---

## 16.2. Columnas

Comprueba:

- Nombre.
- Orden.
- Tipo.
- Estructura.

Resultado:

```text
COLUMNAS: OK
```

---

## 16.3. Número de registros

Se compara el número de registros de cada tabla.

Resultado:

```text
REGISTROS: OK
```

Ejemplos:

```text
Archivos       3516 = 3516
MineralGen      152 = 152
MineralPar     2901 = 2901
RegEjemplarUsr 11770 = 11770
SegUsuarios    3082 = 3082
```

---

# 17. Comprobación de contenido

La auditoría no se limita a comprobar el número de registros.

Para cada tabla se calcula una representación hash del contenido después de normalizar las diferencias de representación propias de cada motor.

Esto permite comprobar que los datos almacenados en MariaDB corresponden a los datos de SQL Server.

Resultado final:

```text
80/80 tablas ... OK
```

Por tanto:

```text
CONTENIDO: OK
```

---

# 18. Comprobación de Foreign Keys

La auditoría comprueba las 26 relaciones existentes.

Resultado:

```text
FK encontradas: 26
```

Las relaciones se verifican buscando registros cuyo valor de clave foránea no tenga correspondencia en la tabla referenciada.

La comprobación permite distinguir entre:

- Relaciones correctamente satisfechas.
- Relaciones que contienen registros huérfanos ya presentes en los datos originales.

La migración conserva los datos originales sin modificar su contenido.

---

# 19. Resultado de la migración

La clonación relacional queda validada con:

```text
80 tablas
80/80 estructuras
80/80 recuentos de registros
80/80 contenidos
26 foreign keys
```

La base MariaDB constituye una copia relacional validada de:

```text
minerales_original
```

---

# 20. Verificación de integridad respecto al origen

La integridad referencial se comprueba tanto en MariaDB como en SQL Server.

En el caso de relaciones que contienen registros huérfanos, se verifica que dichos registros también existan en la base de datos original.

Esto es importante porque el objetivo de esta fase es una **migración fiel**, no una limpieza o reinterpretación de los datos.

Por tanto, no se eliminan registros originales durante la migración.

---

# 21. Principio de conservación

Durante esta fase se mantiene el siguiente principio:

> **La base de datos original es la fuente de verdad.**

No se realizan:

- Limpiezas de datos.
- Eliminaciones.
- Correcciones manuales.
- Renumeraciones de identificadores.
- Fusión de registros.
- Transformaciones funcionales.
- Conversión directa a contenidos WordPress.

Cualquier modificación funcional se realizará posteriormente, en la capa de aplicación.

---

# 22. Próxima fase

Una vez completada la clonación SQL Server → MariaDB, comienza la fase de análisis funcional.

El objetivo será estudiar el antiguo sistema ASP y determinar:

```text
ASP clásico
     │
     ├── consultas
     ├── páginas
     ├── formularios
     ├── navegación
     ├── búsquedas
     ├── filtros
     ├── fotografías
     ├── documentos
     └── relaciones
             │
             ▼
       nueva aplicación
             │
             ▼
          WordPress
```

La nueva aplicación deberá reproducir la funcionalidad del sistema original utilizando la base MariaDB como capa de datos.

La transformación a WordPress se realizará **después de validar el modelo relacional**.

---

# 23. Orden recomendado de ejecución

Para reproducir el entorno desde cero:

```bash
# 1. Crear entorno Python
python3 -m venv .venv

# 2. Activarlo
source .venv/bin/activate

# 3. Instalar dependencias
pip install pyodbc PyMySQL

# 4. Generar esquema
./generar_schema.sh

# 5. Generar índices y claves foráneas
./generar_indexes_fk.sh

# 6. Arrancar MariaDB
cd mariadb
docker compose up -d

# 7. Ejecutar la migración
cd ..
python migrar_sqlserver_mariadb.py

# 8. Comprobación inicial
python probar_migracion.py

# 9. Auditoría completa
python auditar_migracion.py
```

El último paso debe finalizar con todas las comprobaciones de estructura, registros y contenido en estado `OK`.

---

# 24. Seguridad

No almacenar en el repositorio:

- Contraseñas.
- Cadenas de conexión con credenciales.
- Ficheros `.bak`.
- Copias completas de las bases de datos.
- Datos personales innecesarios.
- Ficheros de configuración con secretos.

Se recomienda utilizar variables de entorno para las credenciales:

```text
SQLSERVER_HOST
SQLSERVER_PORT
SQLSERVER_DATABASE
SQLSERVER_USER
SQLSERVER_PASSWORD

MARIADB_HOST
MARIADB_PORT
MARIADB_DATABASE
MARIADB_USER
MARIADB_PASSWORD
```

También se recomienda incluir en `.gitignore`:

```text
.venv/
__pycache__/
*.pyc
*.bak
.env
*.log
```

---

# 25. Estado del proyecto

## Fase 1. Clonación SQL Server → MariaDB

**COMPLETADA**

Clonación relacional validada de SQL Server a MariaDB.

- 80 tablas.
- 80/80 estructuras.
- 80/80 recuentos de registros.
- 80/80 contenidos.
- 26 foreign keys.

## Fase 2. Análisis y reconstrucción del modelo

**COMPLETADA**

Análisis del modelo original e identificación de entidades, relaciones y
estructuras necesarias para la reconstrucción funcional del sistema.

## Fase 3. Preparación del entorno WordPress

**COMPLETADA**

Entorno WordPress actualizado y operativo sobre Docker y MariaDB,
preparado como destino de la migración.

## Fase 4. Reconstrucción semántica y migración funcional

**COMPLETADA**

Reconstrucción y validación de:

- Catálogo de filtros: 1.217.
- Relaciones de filtros: 21.797.
- Árbol de navegación 640: 452 ramas.
- Relaciones MineralGen-MineralPar: 1.252.
- Reconciliación exacta SIC → WordPress.
- API REST de filtros.

Resultado: **RECONCILIACIÓN EXACTA OK**.

La integración de la interfaz frontend específica de Minerales queda
fuera de esta fase.

## Fase 5. Modelo funcional WordPress

**COMPLETADA**

Documentación y validación del modelo funcional de Minerales 2.0 en
WordPress:

- Mapeo SIC → WordPress.
- Filtros.
- Relaciones.
- Navegación.
- API WordPress.
- Consultas reproducibles de validación.
- Reconciliación del modelo funcional.

Commit de cierre:

`7a690ba Documenta Fase 5 del modelo funcional de Minerales 2.0`

## Fase 6. Validación multimedia

**COMPLETADA**

Validación de las referencias multimedia asociadas a MineralPar:

- 1.252 relaciones MineralGen-MineralPar.
- 1.248 fotografías distintas.
- 977 correspondencias directas mediante IdArchivo.
- 271 referencias sin correspondencia directa.
- 266 JPG históricos sin fichero físico disponible.
- 5 ZIP históricos identificados como contenido duplicado ya recuperado.
- Validación mediante repositorio físico y SHA-256.
- No se generan attachments artificiales ni duplicados.

Commit de cierre:

`d6d5744 Documenta Fase 6 de validacion multimedia`

## Fase 7. Integración funcional frontend

**COMPLETADA**

Integración funcional del frontend de Minerales sobre WordPress mediante
el plugin `dsed-minerales`, manteniendo la funcionalidad independiente del
tema activo.

Se ha implementado y validado:

- Renderizado de fichas de minerales.
- Recuperación de datos históricos de `MineralGen`.
- Recuperación de ejemplares mediante las relaciones `MineralGen-MineralPar`.
- Resolución de fotografías mediante `IdArchivo` y `_dsed_id_archivo`.
- Presentación de las fotografías migradas.
- Estilos propios del plugin.
- API de filtros existente.
- Independencia respecto del tema de WordPress.

La independencia del tema se ha validado cambiando temporalmente
`Twenty Twenty-Five` por `Twenty Twenty-Four` y comprobando que la ficha
de ORO continúa funcionando, incluyendo sus 10 fotografías. Posteriormente
se restauró `Twenty Twenty-Five` y se repitió la comprobación.

Commits de Fase 7:

- `40a6ac4` - Integración frontend independiente del tema.
- `6f93d09` - Validación del frontend independiente del tema.

## Fase 8. Navegación frontend

**COMPLETADA**

Implementación de la navegación histórica DSED sobre WordPress mediante
el árbol de población `IdArbol = 640`.

Se ha implementado y validado:

- 452 ramas de navegación.
- 19 ramas raíz.
- 444 ramas con minerales.
- 8 ramas históricas sin minerales conservadas.
- 1.922 asociaciones de minerales.
- 148 `MineralGen` distintos.
- Resolución `MineralGen → WordPress`.
- API REST `/wp-json/dsed/v1/navegacion/640`.
- Conservación de la identidad histórica mediante `id_rama_sic`.
- Optimización de la resolución de minerales mediante una única consulta SQL.
- Comparación con baseline con resultado `Contenido funcional idéntico: True`.

La navegación mantiene la estructura histórica y no deduplica ramas por nombre
ni por filtro.

Commit de cierre:

`6315932 Fase 8: implementar API de navegación histórica`

