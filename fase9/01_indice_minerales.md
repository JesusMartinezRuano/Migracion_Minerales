# Fase 9.1 - Índice frontend de minerales

## Objetivo

Implementar el índice frontend del CPT `mineral` en `/minerales/`
mediante una plantilla perteneciente al plugin `dsed-minerales`,
sin depender de la plantilla de archivo del tema activo.

## Implementación

Se incorpora:

`wordpress-fase3/wordpress/wp-content/plugins/dsed-minerales/frontend/archive-mineral.php`

La plantilla consulta el CPT `mineral`, recupera las publicaciones
publicadas, las ordena alfabéticamente y genera una tarjeta para cada
mineral.

Cada tarjeta incluye:

- nombre del mineral;
- enlace al permalink de su ficha;
- identificador `MineralGen` asociado mediante `_dsed_id_mineralgen`.

La plantilla es seleccionada desde el plugin mediante `template_include`
para el archivo del CPT `mineral`.

## Validación

### Twenty Twenty-Five

`/minerales/`

- HTTP 200
- 152 minerales

### Twenty Twenty-Four

Se cambió temporalmente el tema activo para comprobar la independencia
del índice respecto del tema.

Resultados:

- HOME: HTTP 200
- `/minerales/`: HTTP 200
- `/minerales/`: 152 minerales
- `/minerales/oro/`: HTTP 200
- ORO: 8 campos
- ORO: 1 galería

Posteriormente se restauró Twenty Twenty-Five.

## Estado final

- Tema activo: `twentytwentyfive`
- `/minerales/`: HTTP 200
- Minerales renderizados: 152
- Plantilla del índice perteneciente al plugin
- Sin modificaciones en los archivos de los temas

## Conclusión

El índice `/minerales/` queda implementado dentro del plugin
`dsed-minerales` y validado con dos temas WordPress distintos.

La funcionalidad del índice no depende de la estructura de plantilla
del tema activo.
