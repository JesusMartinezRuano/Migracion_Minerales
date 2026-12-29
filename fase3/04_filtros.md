# Sistema de filtros SIC 2.0

## Modelo

```text
FilFiltros
   └── FilConFiltroEjem
        ├── IdFiltro
        ├── IdElemento
        └── IdEjemplar
```

El filtro define la clasificación y `FilConFiltroEjem` indica qué ejemplar de qué elemento pertenece al filtro.

## Volumen

1.217 filtros y 22.173 relaciones.

| Elemento | Relaciones | Filtros | Ejemplares |
|---|---:|---:|---:|
| Usuarios | 1181 | 5 | 599 |
| Recursos didácticos | 116 | 14 | 63 |
| Foro | 4 | 3 | 4 |
| Avisos | 3 | 2 | 3 |
| Tareas | 8 | 6 | 5 |
| Contenido Web | 2696 | 331 | 1195 |
| Eventos | 71 | 8 | 58 |
| Minerales | 3857 | 693 | 152 |
| Foto minerales | 13477 | 821 | 1432 |
| Crónica | 16 | 11 | 4 |
| Foto crónica | 4 | 3 | 2 |
| Enlaces | 341 | 183 | 341 |
| Escenarios | 11 | 11 | 2 |
| Zonas | 12 | 11 | 12 |

## Consecuencia

Un filtro puede mezclar varios tipos:

```text
Filtro
├── ConWeb
├── Mineral
├── MineralPar
├── Enlace
├── Escenario
└── Zona
```

No equivale automáticamente a una taxonomía WordPress.

La relación debe conservar `(IdElemento, IdEjemplar)`.

## Implementación futura

Se recomienda una estructura independiente, por ejemplo:

```text
wp_dsed_filtros
wp_dsed_filtro_relaciones
```
