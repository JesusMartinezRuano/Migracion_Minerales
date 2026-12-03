# Fase 2 — Reingeniería DSED

La Fase 2 documenta el procedimiento para analizar un sitio DSED antiguo y obtener un modelo de extracción reproducible antes de realizar la migración a WordPress.

La guía está diseñada para ser reutilizable en otros sitios construidos sobre el motor DSED.

## Documentos

- [Guía de reingeniería DSED](FASE-2_GUIA_REINGENIERIA_DSED.md)
- [Estado de la Fase 2](FASE-2_ESTADO.md)
- [Procedimiento de publicación](../PUBLICAR_FASE2_GITHUB.md)

## Principio

La extracción se basa en evidencia:

```text
base de datos
     +
estructura DSED
     +
comportamiento COM
     +
SQL capturado
     =
modelo de extracción
```

No se consideran válidas las relaciones o interpretaciones que no puedan verificarse.
