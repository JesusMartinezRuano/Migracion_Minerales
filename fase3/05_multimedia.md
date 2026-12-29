# Multimedia y Archivos

`Archivos` es el catálogo central histórico.

La identidad es `Archivos.IdArchivo`. No debe deduplicarse únicamente por nombre.

## Capas

### Multimedia estructurado

- `MineralPar.Foto`
- `MineralPar2.Foto`
- `ConWeb.Fichero`
- `ConWeb.SicFoto`
- `Eventos.Fichero`
- `Cronica.SicFoto`
- `FotoCronica.Foto`
- `Escenarios.Imagen`
- `Papeles.Imagen`
- `Zonas.Imagen`
- `Zonas.Sonido`

### Multimedia inline

`ConWeb.Descripcion` puede contener `<img>`, `<object>` y `<embed>`.

No debe mezclarse con Fichero o SicFoto.

## Recuperación

Un recurso puede proceder de:

- Archivos;
- repositorio físico;
- `_QPWEBFIC`;
- documentos históricos;
- URL histórica recuperable.

Cuando sea posible, validar SHA-256.

## WordPress

Cada attachment migrado debe conservar al menos:

```text
_dsed_id_archivo
_dsed_sha256
```

La validación se realiza contra el archivo original, no contra thumbnails `-150x150`, `-scaled` o `-rotated`.

## Regla

No descargar automáticamente todas las URLs externas de HTML. Primero clasificarlas y decidir si son recurso histórico, recurso actual, embed o referencia externa.
