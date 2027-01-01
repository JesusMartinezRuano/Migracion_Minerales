# Fase 8. Navegación frontend

## 1. Objetivo

Implementar en WordPress la navegación histórica DSED correspondiente al
árbol de población, manteniendo la estructura jerárquica original y
resolviendo los minerales asociados a cada filtro mediante las relaciones
migradas.

Árbol utilizado para la validación:

- `IdArbol = 640`
- Nombre histórico: `Población`

## 2. Modelo utilizado

La navegación se obtiene de:

- `wp_dsed_navegacion`
- `wp_dsed_filtro_relaciones`
- `wp_postmeta`
- `wp_posts`

La relación de navegación utiliza:

- `wp_dsed_navegacion.id_rama_sic`
- `wp_dsed_navegacion.id_padre_rama_sic`
- `wp_dsed_navegacion.id_ejemplar_sic`

En `wp_dsed_navegacion`, `id_ejemplar_sic` corresponde al
`id_filtro_sic` del filtro.

Para obtener minerales se utilizan exclusivamente las relaciones con:

- `id_elemento_sic = 28`

El elemento 28 corresponde a `MineralGen`.

La resolución hacia WordPress se realiza mediante:

`id_ejemplar_sic (MineralGen)`
→ `_dsed_id_mineralgen`
→ `wp_posts.ID`

No se utiliza directamente `id_ejemplar_sic` como ID del post WordPress.

## 3. API implementada

Endpoint:

`GET /wp-json/dsed/v1/navegacion/640`

La API devuelve:

- árbol
- ramas
- relación padre-hijo
- filtro asociado
- orden
- tipo
- nombre
- descripción
- minerales WordPress asociados a cada rama

La identidad de cada rama se mantiene mediante `id_rama_sic`.

No se deduplican ramas por nombre ni por filtro, ya que un mismo filtro
histórico puede aparecer en varias ramas.

## 4. Optimización

La primera implementación realizaba una consulta independiente de minerales
para cada rama.

Para 452 ramas esto implicaba:

- 1 consulta para obtener las ramas
- hasta 452 consultas adicionales para resolver los minerales

La implementación definitiva utiliza:

1. Una consulta para obtener las ramas.
2. Una única consulta para obtener todos los minerales asociados al árbol.
3. Agrupación en PHP por `id_filtro_sic`.

De esta forma se mantiene el mismo resultado funcional reduciendo
drásticamente el número de consultas SQL.

## 5. Validación

Resultado de la API para el árbol 640:

- Ramas: 452
- Ramas raíz: 19
- Ramas con minerales: 444
- Ramas sin minerales: 8
- Asociaciones de minerales: 1.922
- MineralGen distintos: 148

Las ocho ramas sin minerales son:

- Soria
- Valladolid
- Peñamellera
- Sierra de los Filabres
- Bisarri
- Cármenes
- Navasfrías
- Albuñuelas

Estas ramas se mantienen porque forman parte de la navegación histórica y
no deben eliminarse automáticamente.

## 6. Comparación con baseline

Se conservó una respuesta JSON del endpoint anterior como baseline:

`fase8_navegacion_640_api.json`

La respuesta de la implementación optimizada se comparó con dicho baseline,
normalizando el orden de los minerales.

Resultado:

`Contenido funcional idéntico: True`

Por tanto, la optimización no modifica:

- número de ramas
- jerarquía
- filtros
- nombres
- relaciones
- minerales asociados
- posts WordPress resueltos

## 7. Código

Archivos principales:

- `wordpress-fase3/wordpress/wp-content/plugins/dsed-minerales/includes/navegacion-db.php`
- `wordpress-fase3/wordpress/wp-content/plugins/dsed-minerales/api/navegacion-api.php`
- `wordpress-fase3/wordpress/wp-content/plugins/dsed-minerales/dsed-minerales.php`

La función anterior de consulta individual por filtro fue eliminada después
de validar la equivalencia funcional de la implementación optimizada.
