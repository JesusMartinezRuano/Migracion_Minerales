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

## 10. Inventario multimedia definitivo

La reconstrucción definitiva de multimedia sobre los 1.250 registros `ConWeb` establece:

| Concepto | Resultado |
|---|---:|
| ConWeb totales | 1.250 |
| Con multimedia inline | 399 |
| Con `Fichero` | 165 |
| Con `SicFoto` | 408 |
| Con cualquier multimedia | 646 |
| Con archivo versionado | 7 |

Las categorías son compatibles entre sí y no deben sumarse como categorías exclusivas.

### Multimedia inline

La extracción de referencias desde `ConWeb.Descripcion` produjo:

- 2.250 referencias directas.
- 937 pares únicos `(IdConWeb, URL)`.
- 805 recursos físicos locales únicos.
- 1 URL histórica externa.
- 399 ConWeb afectados.

Los 805 recursos locales fueron identificados físicamente en el repositorio histórico.

La única referencia externa histórica corresponde al `ConWeb` 1001:

`http://www.1becas.com/wp-content/uploads/2010/06/logo-universidad-politecnica-madrid.jpg`

### Fichero y SicFoto

Las 573 referencias históricas fueron recuperadas mediante coincidencia exacta:

- 165 `Fichero`.
- 408 `SicFoto`.
- 573 referencias totales.
- 573 recursos recuperados.
- 0 recursos ausentes.

La ruta maestra utilizada es:

`/home/deadmin/RepoMinerales/<Archivos.Url>`

Cuando existen varias versiones de un `IdArchivo`, se prioriza:

1. `Activo = 1`.
2. Mayor `Version`.
3. Fecha de modificación/carga más reciente.

### Inventario físico por SHA-256

El inventario global establece:

- 1.258 recursos físicos únicos.
- 99 hashes reutilizados.
- 76 recursos compartidos entre tipos multimedia.

El SHA-256 constituye la referencia para detectar reutilización física independientemente del nombre del fichero.

### Cruce con WordPress

El cruce con los attachments existentes establece:

| Estado | Recursos |
|---|---:|
| Recursos físicos globales | 1.258 |
| Ya existentes en WordPress | 821 |
| Nuevos para WordPress | 437 |

Los 437 recursos nuevos están respaldados por referencias históricas.

El manifiesto de migración contiene:

- 437 SHA únicos.
- 472 relaciones históricas.
- 25 SHA utilizados por varias referencias.
- 396 ConWeb afectados.
- 0 rutas fuera del repositorio maestro.
- 0 filas duplicadas.

Los 805 recursos inline locales ya disponen de attachment en WordPress, incluidos los cinco recursos que inicialmente no estaban registrados como attachments.

La incorporación funcional de los 437 recursos todavía pendientes, así como la resolución definitiva de sus relaciones con los contenidos WordPress, queda reservada a Fase 4.
