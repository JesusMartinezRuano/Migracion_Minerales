# FASE 2 — Reingeniería y extracción controlada de un sitio DSED

**Proyecto:** DSED_Minerales / Migración Minerales  
**Objetivo:** documentar un procedimiento reproducible para estudiar un sitio DSED antiguo, identificar su modelo de datos y preparar una migración a una plataforma WordPress actual sin depender de la aplicación DSED durante la extracción definitiva.

> Esta guía recoge únicamente los procedimientos que han resultado válidos o suficientemente verificados durante la Fase 2. Los intentos fallidos no forman parte del procedimiento operativo.

---

## 1. Objetivo de la Fase 2

La Fase 2 comienza cuando ya se dispone de una copia de la base de datos del sitio DSED y consiste en:

1. levantar la base de datos antigua en un entorno controlado;
2. comprobar que la base es accesible;
3. identificar los elementos DSED y sus tablas;
4. localizar la estructura de atributos, ejemplares y relaciones;
5. identificar fotografías, documentos y repositorios;
6. estudiar la seguridad y los permisos cuando sea necesario;
7. analizar el comportamiento del motor DSED cuando la estructura SQL no sea suficiente;
8. capturar las consultas SQL reales ejecutadas por el componente COM;
9. convertir los resultados en un modelo de extracción reutilizable para otros sitios DSED.

La finalidad no es conservar el servidor antiguo como plataforma de producción. La finalidad es **entenderlo lo suficiente para extraer sus datos y migrarlos**.

---

## 2. Arquitectura de trabajo validada

La arquitectura utilizada para el análisis es:

```text
Windows / herramientas antiguas
        │
        │ COM DSED19P / ODBC
        │
        ▼
   túnel SSH
        │
        ▼
Linux / Docker
        │
        ▼
SQL Server 2022
contenedor: sqlserver-<sitio>
        │
        ▼
base de datos DSED original
```

Para Minerales:

```text
DSED19P.Principal
        │
        ▼
ODBC
        │
        ▼
minerales_tunel11
        │
        ▼
127.0.0.1:<puerto-local>
        │
   túnel SSH
        │
        ▼
SQL Server Docker
        │
        ▼
minerales_original
```

El uso de Docker permite aislar la base antigua y evitar modificar el servidor histórico.

---

## 3. Paso 1 — Recuperar y aislar la base de datos

### 3.1. Obtener una copia

Trabajar siempre sobre una copia del `.bak` o sobre una copia restaurada de la base.

No modificar directamente la única copia disponible.

### 3.2. Crear el SQL Server de trabajo

Ejemplo general:

```bash
docker run -d \
  --name sqlserver-<sitio> \
  -p <puerto-host>:1433 \
  -v /ruta/sqlserver/data:/var/opt/mssql \
  -v /ruta/sqlserver/backup:/backup \
  mcr.microsoft.com/mssql/server:2022-latest
```

La contraseña de `sa` debe proporcionarse mediante el mecanismo de configuración utilizado por el entorno. **Nunca debe quedar escrita en esta documentación.**

### 3.3. Comprobar el servidor

Dentro del contenedor:

```bash
docker exec -it sqlserver-<sitio> \
  /opt/mssql-tools18/bin/sqlcmd \
  -S localhost \
  -U sa \
  -d master \
  -C
```

Comprobar:

```sql
SELECT @@VERSION;
SELECT name, state_desc
FROM sys.databases
ORDER BY name;
GO
```

---

## 4. Paso 2 — Crear un usuario de trabajo

Para la exploración se utilizó un usuario SQL específico para la base, evitando depender del usuario administrativo durante el trabajo normal.

Ejemplo:

```sql
CREATE LOGIN <usuario> WITH PASSWORD = '<contraseña-segura>';
GO

USE <base>;
GO

CREATE USER <usuario> FOR LOGIN <usuario>;
GO

ALTER ROLE db_owner ADD MEMBER <usuario>;
GO
```

En una migración real, los privilegios deben reducirse cuando se haya determinado exactamente qué necesita el extractor.

Comprobar:

```sql
SELECT
    DB_NAME() AS BaseDatos,
    SUSER_SNAME() AS Login,
    USER_NAME() AS Usuario;
GO
```

---

## 5. Paso 3 — Inventariar la estructura SQL

Antes de interpretar los datos, obtener el inventario de tablas:

```sql
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
ORDER BY TABLE_SCHEMA, TABLE_NAME;
```

Después, localizar columnas relevantes:

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME LIKE '%Elemento%'
   OR COLUMN_NAME LIKE '%Ejemplar%'
   OR COLUMN_NAME LIKE '%Mineral%'
   OR COLUMN_NAME LIKE '%Foto%'
   OR COLUMN_NAME LIKE '%Archivo%'
   OR COLUMN_NAME LIKE '%Usuario%'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
```

Este inventario es fundamental para descubrir la arquitectura de un DSED que no esté documentado.

---

## 6. Paso 4 — Identificar los elementos DSED

La tabla central es `Elementos`.

Consulta mínima:

```sql
SELECT
    IdElemento,
    Nombre,
    NombreInterno
FROM Elementos
ORDER BY IdElemento;
```

En Minerales se verificó, entre otros:

```text
28  MineralGen
29  MineralPar
```

Además, la aplicación DSED devuelve para `Aplicacion.Elementos`:

```sql
SELECT IdElemento
FROM Elementos
WHERE IdUsuario<>1;
```

Esto demuestra que la tabla `Elementos` no es una tabla auxiliar cualquiera: es parte del modelo que utiliza el motor para descubrir los tipos de contenido disponibles.

---

## 7. Paso 5 — Identificar atributos de cada elemento

Consultar:

```sql
SELECT
    IdAtributo,
    IdElemento,
    Nombre,
    NombreInterno,
    IdTipoDato,
    EnlaceElemento,
    EsMultiple,
    EsListable,
    Orden
FROM Atributos
WHERE IdElemento IN (<elementos>)
ORDER BY IdElemento, Orden, IdAtributo;
```

La tabla `Atributos` permite reconstruir la definición del elemento antes de migrar sus registros.

Esto es preferible a deducir la estructura exclusivamente a partir de los datos existentes.

---

## 8. Paso 6 — Identificar ejemplares y relaciones

En DSED hay que distinguir:

```text
Elemento
   │
   └── Ejemplar
```

Por tanto, no debe confundirse el identificador de un elemento con el identificador de un ejemplar.

Durante la investigación se localizaron estructuras con:

```text
IdElemento
IdEjemplar
IdRama
IdArbol
IdPadre
```

entre otras.

Las tablas relacionadas deben localizarse mediante:

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME IN ('IdElemento','IdEjemplar','IdRama','IdArbol')
ORDER BY TABLE_NAME, COLUMN_NAME;
```

---

## 9. Paso 7 — No asumir las relaciones

Una relación aparente entre dos ejemplares no debe darse por existente porque sus nombres coincidan.

En Minerales se comprobó expresamente la relación:

```text
MineralGen
  elemento = 28
  ejemplar = 61

MineralPar
  elemento = 29
  ejemplar = 78
```

y se investigaron:

```text
isRelEjem
PlaArbol
PlaRama
PlaCoRamaElem
RegEjemplarUsr
RegEjemplarUsrFecha
FilConFiltroEjem
```

La conclusión de la comprobación realizada fue que **no debía suponerse una relación directa entre esos dos ejemplares sin evidencia adicional**.

Este principio es importante para otras migraciones DSED: las relaciones deben extraerse de las tablas que realmente las representan o de la lógica del motor.

---

## 10. Paso 8 — Localizar fotografías y archivos

Las fotografías y documentos no deben buscarse únicamente por el nombre visible en la web.

Hay que localizar:

```text
tabla de contenido
        │
        ├── campo de fotografía
        ├── identificador de archivo
        └── repositorio físico
```

Consultas útiles:

```sql
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME LIKE '%Foto%'
   OR COLUMN_NAME LIKE '%Archivo%'
   OR COLUMN_NAME LIKE '%Fichero%'
ORDER BY TABLE_NAME, COLUMN_NAME;
```

Después hay que contrastar los identificadores con el repositorio físico.

En Minerales se recuperaron posteriormente **1.751 fotografías** y **1.753 adjuntos de WordPress**, pero estas cifras pertenecen al proceso de migración de este sitio y no deben utilizarse como supuesto para otro DSED.

---

## 11. Paso 9 — Cuando SQL no explica el comportamiento: analizar el COM

El componente histórico puede estar haciendo trabajo que no es evidente leyendo las tablas.

En Minerales se identificó:

```text
ProgID:
DSED19P.Principal

DLL:
dsed19P.dll

TypeLib:
Inventa Soluciones DSED
```

El objeto expone métodos como:

```text
ElementoActivo
EjemplarXML
AbrirEjemplar
ListaEjemplarXML
ListaEjemplaresAgrupadosXML
ObtenerLista
ObtenerMultiple
GetMetaInformacion
PermisoEjemplar
IniciarPrivilegios
```

La estrategia correcta es **observar el SQL que ejecuta el COM**, no intentar reconstruir toda la implementación interna de la DLL.

---

## 12. Paso 10 — Capturar SQL con Extended Events

Este fue el procedimiento concluyente para conocer el SQL real utilizado por DSED.

Crear una sesión de Extended Events con:

```text
error_reported
rpc_completed
sql_batch_completed
```

y acciones:

```text
client_app_name
client_hostname
database_name
sql_text
username
```

Ejemplo conceptual:

```sql
CREATE EVENT SESSION DSED_Captura
ON SERVER
ADD EVENT sqlserver.error_reported
(
    ACTION(
        sqlserver.client_app_name,
        sqlserver.client_hostname,
        sqlserver.database_name,
        sqlserver.sql_text,
        sqlserver.username
    )
),
ADD EVENT sqlserver.rpc_completed
(
    ACTION(
        sqlserver.client_app_name,
        sqlserver.client_hostname,
        sqlserver.database_name,
        sqlserver.sql_text,
        sqlserver.username
    )
),
ADD EVENT sqlserver.sql_batch_completed
(
    ACTION(
        sqlserver.client_app_name,
        sqlserver.client_hostname,
        sqlserver.database_name,
        sqlserver.sql_text,
        sqlserver.username
    )
)
ADD TARGET package0.event_file
(
    SET filename = '/var/opt/mssql/data/DSED_Captura.xel'
);
GO
```

Iniciar:

```sql
ALTER EVENT SESSION DSED_Captura
ON SERVER
STATE = START;
GO
```

---

## 13. Paso 11 — Capturar una operación cada vez

No ejecutar varios métodos DSED durante una misma captura.

Procedimiento:

```text
1. detener/limpiar la captura;
2. iniciar Extended Events;
3. ejecutar UN método DSED;
4. detener Extended Events;
5. copiar el XEL;
6. analizar las consultas;
7. documentar la operación;
8. repetir con el siguiente método.
```

Esto evita mezclar las consultas de varias operaciones.

---

## 14. Resultado confirmado: ElementoActivo

La captura real permitió reconstruir la consulta que utiliza DSED para localizar `MineralGen` para un usuario:

```sql
SELECT IdElemento
FROM Elementos
WHERE NombreInterno='MineralGen'
  AND (
       IdUsuario=1363
       OR (ReadElemento & dbo.PermisosUsuario(1363,0,1,4))>0
  );
```

Resultado:

```text
MineralGen → 28
```

Esto confirma que `ElementoActivo()` no es una simple búsqueda del nombre: interviene el sistema de permisos.

---

## 15. Resultado confirmado: permisos de elemento

También se capturó que DSED calcula los permisos mediante:

```sql
dbo.PermisosUsuario(...)
```

y utiliza, entre otros, estos conceptos:

```text
ChaElemento
NewAtributo
NewEjemplar
DelEjemplar
ReadElemento
PendPublicar
ReadAtributo
```

Además utiliza:

```sql
dbo.PermisosPublicar(...)
```

Por tanto, una migración que necesite conservar permisos debe estudiar estas funciones y tablas de seguridad antes de eliminar el sistema antiguo.

---

## 16. Uso de cursores DSED

Las operaciones de consulta del COM pueden aparecer en SQL Server como:

```sql
sp_cursoropen
sp_cursorfetch
sp_cursorclose
```

Esto no debe interpretarse como tablas o procedimientos propios de DSED.

Son mecanismos de acceso utilizados por el cliente.

Ejemplo capturado:

```sql
exec sp_cursoropen ...
```

con una consulta equivalente a:

```sql
SELECT IdElemento
FROM Elementos
WHERE IdUsuario<>1;
```

---

## 17. Acceso Windows mediante ODBC

Cuando el programa antiguo depende de ODBC, la forma más estable de mantenerlo operativo durante la investigación es conservar su DSN y cambiar únicamente el destino.

Ejemplo:

```text
DSN = minerales_tunel11
Servidor = 127.0.0.1,<puerto-local>
Base = minerales_original
Driver = SQL Server Native Client 11.0
```

Comprobación mediante .NET ODBC:

```powershell
$conn = New-Object System.Data.Odbc.OdbcConnection
$conn.ConnectionString = "DSN=<DSN>;UID=<usuario>;PWD=$env:<VARIABLE_PASSWORD>;"
$conn.Open()

$cmd = $conn.CreateCommand()
$cmd.CommandText = "SELECT @@SERVERNAME, DB_NAME(), SUSER_SNAME()"

$r = $cmd.ExecuteReader()
while ($r.Read()) {
    $r[0]
    $r[1]
    $r[2]
}

$conn.Close()
```

Para la investigación de Minerales esta vía fue la que permitió demostrar que el acceso Windows → túnel SSH → SQL Server era correcto.

---

## 18. Túnel SSH validado

La solución utilizada para exponer temporalmente SQL Server al entorno Windows fue un reverse tunnel:

```bash
ssh \
  -o ServerAliveInterval=30 \
  -o ServerAliveCountMax=10 \
  -o ExitOnForwardFailure=yes \
  -N \
  -R <puerto-local>:<ip-contenedor>:1433 \
  <usuario-windows>@<servidor-windows>
```

La variante finalmente utilizada en Minerales apuntaba directamente a la IP del contenedor SQL Server, evitando una segunda redirección:

```text
Windows
   │ 127.0.0.1:<puerto>
   ▼
OpenSSH Windows
   ▲
   │ reverse SSH
   ▼
Linux
   │
   ▼
SQL Server container:1433
```

La conectividad se verificó además mediante captura TCP, confirmando SYN/SYN-ACK y tráfico entre el host Docker y el contenedor SQL Server.

---

## 19. Diagnóstico de problemas de cliente

Un punto importante para futuras migraciones:

Si:

```text
SQL Server responde
        +
ODBC funciona
        +
COM funciona
```

pero un `sqlcmd` antiguo falla, **no debe concluirse que el túnel o SQL Server están mal**.

En Minerales se identificó que el `sqlcmd` disponible en Windows era:

```text
SQLCMD 10.50.1600.1
```

y utilizaba componentes antiguos de SQL Server.

En cambio, la conexión ODBC mediante el DSN funcionaba correctamente.

La regla operativa es:

```text
Primero probar conectividad TCP.
Después ODBC.
Después COM.
Solo después diagnosticar el cliente concreto.
```

---

## 20. Qué NO hacer

Los siguientes enfoques no forman parte del procedimiento final:

- intentar deducir todas las relaciones únicamente por nombres;
- asumir que dos ejemplares están relacionados porque pertenecen a elementos relacionados;
- intentar reconstruir toda la DLL COM mediante wrappers propios;
- utilizar reflexión .NET sobre una DLL COM nativa como si fuera un ensamblado .NET;
- concluir que una consulta falla porque `sqlcmd` antiguo no conecta cuando ODBC sí funciona;
- mezclar varias operaciones DSED en una única captura XEL;
- documentar como hechos las hipótesis que todavía no hayan sido verificadas con SQL, COM o datos.

Estos enfoques se excluyen deliberadamente de la guía operativa.

---

## 21. Procedimiento reutilizable para otro sitio DSED

Para una nueva migración DSED, seguir este orden:

```text
FASE 2.1  Copia de la base
    ↓
FASE 2.2  SQL Server aislado
    ↓
FASE 2.3  Comprobación de acceso
    ↓
FASE 2.4  Inventario de tablas
    ↓
FASE 2.5  Inventario de Elementos
    ↓
FASE 2.6  Inventario de Atributos
    ↓
FASE 2.7  Inventario de Ejemplares
    ↓
FASE 2.8  Inventario de relaciones
    ↓
FASE 2.9  Inventario de archivos/fotografías
    ↓
FASE 2.10 Identificación del COM DSED
    ↓
FASE 2.11 Captura Extended Events
    ↓
FASE 2.12 Reconstrucción de operaciones
    ↓
FASE 2.13 Modelo de extracción
    ↓
FASE 3    ETL y migración
```

La Fase 2 termina cuando se puede contestar, para cada tipo de contenido:

```text
¿Qué es?
¿Dónde está?
¿Cómo se identifica?
¿Qué atributos tiene?
¿Cómo se relaciona?
¿Qué archivos utiliza?
¿Qué permisos tiene?
¿Cómo lo recupera DSED?
¿Cómo se puede extraer sin DSED?
```

---

## 22. Entregables de la Fase 2

Para cerrar la fase documental de cada sitio se recomienda producir:

```text
01_inventario_elementos.csv
02_inventario_atributos.csv
03_inventario_tablas.csv
04_mapa_relaciones.csv
05_inventario_archivos.csv
06_matriz_permisos.csv
07_capturas_dsed/
08_operaciones_dsed.md
09_modelo_extraccion.md
10_matriz_origen_destino.md
```

Los ficheros deben contener únicamente información necesaria para reproducir la migración. No incluir contraseñas.

---

## 23. Criterio de finalización

La Fase 2 se considera cerrada cuando:

- la base original está preservada;
- el entorno de análisis es reproducible;
- todos los elementos relevantes están identificados;
- sus atributos están inventariados;
- los ejemplares están identificados;
- las relaciones relevantes están verificadas;
- los archivos están localizados;
- se conocen las operaciones DSED necesarias para extraer los datos;
- las consultas críticas han sido capturadas o reconstruidas;
- existe un mapa claro entre origen DSED y destino;
- el extractor puede comenzar a trabajar sin depender de hipótesis no verificadas.

---

## 24. Aplicación a Minerales

En Minerales ya están verificados, entre otros:

```text
SQL Server:          SQL Server 2022 Developer
Base:                minerales_original
Contenedor:          sqlserver-minerales

Elemento 28:         MineralGen
Elemento 29:         MineralPar

COM:                 DSED19P.Principal
DLL:                 ds​ed19P.dll

Usuario de prueba:   1363

Acceso Windows:      ODBC + túnel SSH
Captura SQL:         Extended Events
```

La investigación ha confirmado además que el motor DSED utiliza `PermisosUsuario()` para resolver acceso a elementos y que las operaciones del COM pueden observarse mediante Extended Events.

Los valores concretos de credenciales, claves SSH y contraseñas quedan fuera de esta documentación.

---

## 25. Relación con la Fase 3

La Fase 2 no consiste todavía en importar definitivamente a WordPress.

Su salida es el **modelo de extracción validado**.

La Fase 3 utilizará ese modelo para:

```text
SQL Server DSED
       ↓
extracción
       ↓
normalización
       ↓
CSV/JSON/ETL
       ↓
WordPress
       ↓
validación
```

La regla fundamental es:

> No migrar una estructura que todavía no se comprende.
