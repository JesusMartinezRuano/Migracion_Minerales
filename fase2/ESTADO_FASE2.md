# FASE 2 — Estado de la documentación

## Estado

**FASE 2: EN CURSO, con el procedimiento de análisis ya estabilizado.**

La parte metodológica principal está definida. Queda continuar capturando las operaciones DSED que todavía sean necesarias para cerrar completamente el catálogo de extracción.

## Hitos alcanzados

- Base SQL Server aislada en Docker.
- Acceso desde Windows mediante ODBC y túnel SSH.
- Identificación del COM `DSED19P.Principal`.
- Identificación de `dsed19P.dll` y su TypeLib.
- Inventario de `Elementos`.
- Identificación de `MineralGen` y `MineralPar`.
- Inventario de atributos.
- Investigación de relaciones de ejemplares.
- Identificación de estructuras de archivos/fotografías.
- Identificación del modelo de permisos.
- Configuración de Extended Events.
- Captura de SQL real ejecutado por DSED.
- Confirmación del funcionamiento de `ElementoActivo`.
- Confirmación del uso de `PermisosUsuario`.
- Confirmación del uso de cursores `sp_cursoropen`, `sp_cursorfetch` y `sp_cursorclose`.
- Estabilización del acceso mediante ODBC como vía de diagnóstico.

## Lo que queda

- Capturar y documentar las operaciones DSED necesarias para extracción.
- Completar la matriz operación → SQL → tablas → datos.
- Cerrar el modelo de extracción independiente del COM.
- Pasar a la fase ETL/migración definitiva.

## Regla documental

Los pasos que produjeron errores durante la investigación no se mantienen como procedimiento operativo. Se conservan únicamente como decisiones descartadas cuando aporten una conclusión útil para futuras migraciones.
