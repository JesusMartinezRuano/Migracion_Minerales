# Modelo de datos reconstruido

## MineralGen

Entidad maestra de minerales. 152 registros en el conjunto analizado.

La relación con fichas particulares se obtiene mediante `MineralGen_MineralPar`.

## MineralPar

Ficha particular/fotográfica.

Campos relevantes:

`IdMineralPar`, `IdUsuario`, `Titulo`, `Descripcion`, `FechaCreacion`, `Foto`, `Lugar`, `SicResumen`, `FecFoto`, `AutorFoto`, `Procedencia`.

No deduplicar por título.

## MineralPar2

Segundo conjunto histórico de fichas. No debe fusionarse automáticamente con `MineralPar`.

## ConWeb

Contenido HTML enriquecido. Puede tener:

- descripción HTML;
- resumen;
- fuente;
- fichero;
- fotografía estructurada;
- multimedia inline;
- estado de publicación.

La identidad es `IdConWeb`.

## Eventos

68 eventos en el inventario analizado.

Todos tienen fecha, hora de inicio, hora de fin, aforo, fecha de activación y fecha de desactivación.

Solo 3 tienen fichero.

`Eventos.Fichero → Archivos.IdArchivo`.

## Enlace

354 enlaces. Los 354 contienen URLs web externas según la clasificación realizada.

## Foro y MensajeForo

5 foros y 16 mensajes.

La relación no está directamente en `MensajeForo`:

```text
Foro.IdPrincipal
      ↓
PlaArbol.IdArbol
      ↓
PlaRama
      ↓
MensajeForo.IdMensajeForo
```

`PlaRama` conserva además la jerarquía de respuestas.

## Crónica

5 `Cronica`, 4 `FotoCronica` y 2 relaciones explícitas mediante `Cronica_ç_FotosCronica`.

## Escenarios

```text
Escenario
  └── Papel
        └── Zona
```

24 escenarios, 26 papeles y 217 zonas.

Las zonas pueden referenciar `MineralPar`, `Escenarios` o `Papeles`, además de tener imagen, sonido, coordenadas y URL.

## Entidades vacías

`Localidad`, `Museo`, `Itinerario`, `Actividad` y `RegTareas` no justifican por sí mismas un CPT porque no contienen registros funcionales en el conjunto analizado.
