SELECT
    'ID_PADRE' AS campo,
    r.IdRama,
    r.IdEjemplar AS IdFiltro,
    CAST(r.IdPadre AS CHAR) AS sic,
    CAST(n.id_padre_rama_sic AS CHAR) AS wordpress
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (r.IdPadre <=> n.id_padre_rama_sic)

UNION ALL

SELECT
    'ORDEN',
    r.IdRama,
    r.IdEjemplar,
    CAST(r.Orden AS CHAR),
    CAST(n.orden AS CHAR)
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (r.Orden <=> n.orden)

UNION ALL

SELECT
    'ID_FILTRO',
    r.IdRama,
    r.IdEjemplar,
    CAST(r.IdEjemplar AS CHAR),
    CAST(n.id_ejemplar_sic AS CHAR)
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (r.IdEjemplar <=> n.id_ejemplar_sic)

UNION ALL

SELECT
    'NOMBRE',
    r.IdRama,
    r.IdEjemplar,
    CONVERT(r.Nombre USING utf8mb4) COLLATE utf8mb4_unicode_ci,
    CONVERT(n.nombre USING utf8mb4) COLLATE utf8mb4_unicode_ci
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (
      (CONVERT(r.Nombre USING utf8mb4) COLLATE utf8mb4_unicode_ci)
      <=>
      (CONVERT(n.nombre USING utf8mb4) COLLATE utf8mb4_unicode_ci)
  )

UNION ALL

SELECT
    'DESCRIPCION',
    r.IdRama,
    r.IdEjemplar,
    CONVERT(r.Descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci,
    CONVERT(n.descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (
      (
        NULLIF(
          CONVERT(r.Descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci,
          ''
        )
        <=>
        NULLIF(
          CONVERT(n.descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci,
          ''
        )
      )
  )

UNION ALL

SELECT
    'TIPO',
    r.IdRama,
    r.IdEjemplar,
    CAST(r.Tipo AS CHAR),
    CAST(n.tipo AS CHAR)
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
  AND NOT (r.Tipo <=> n.tipo)

ORDER BY
    IdRama,
    campo;
