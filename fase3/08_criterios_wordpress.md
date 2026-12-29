# Criterios para WordPress

## CPT candidatos

La reconstrucción permite considerar:

- `mineral`
- `mineral_par`
- `contenido_web`
- `evento`
- `enlace`
- `cronica`
- `foro`
- `mensaje_foro`
- `escenario`

Papel y Zona deben permanecer inicialmente como estructuras dependientes de Escenario.

## IDs

Mantener el ID SIC original:

```text
_dsed_id_mineralgen
_dsed_id_mineralpar
_dsed_id_conweb
_dsed_id_evento
_dsed_id_enlace
```

## Navegación

Una posible tabla:

```text
wp_dsed_navegacion
```

con:

```text
id
id_arbol_sic
id_rama_sic
id_padre_rama_sic
id_elemento_sic
id_ejemplar_sic
orden
tipo
nombre
```

## Filtros

Una posible estructura:

```text
wp_dsed_filtros
wp_dsed_filtro_relaciones
```

con `id_filtro_sic`, `id_elemento_sic` e `id_ejemplar_sic`.

## Multimedia

Todo attachment debe poder trazarse a `Archivos.IdArchivo`.

## No implementar todavía

No congelar CPT, taxonomías, navegación ni filtros hasta completar la Fase 4.

La Fase 3 documenta el legado. La Fase 4 decide su implementación.
