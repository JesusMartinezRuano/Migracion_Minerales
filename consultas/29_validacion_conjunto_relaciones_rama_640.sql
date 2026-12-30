SELECT
    'SIC_NO_WP' AS tipo,
    r.IdRama,
    r.IdEjemplar AS IdFiltro,
    fc.IdElemento,
    fc.IdEjemplar
FROM minerales_migracion.PlaRama r
INNER JOIN minerales_migracion.FilConFiltroEjem fc
    ON fc.IdFiltro = r.IdEjemplar
LEFT JOIN wordpress_minerales.wp_dsed_filtro_relaciones fr
    ON fr.id_filtro_sic = fc.IdFiltro
   AND fr.id_elemento_sic = fc.IdElemento
   AND fr.id_ejemplar_sic = fc.IdEjemplar
WHERE r.IdArbol = 640
  AND fr.id IS NULL

UNION ALL

SELECT
    'WP_NO_SIC' AS tipo,
    n.id_rama_sic,
    n.id_ejemplar_sic,
    fr.id_elemento_sic,
    fr.id_ejemplar_sic
FROM wordpress_minerales.wp_dsed_navegacion n
INNER JOIN wordpress_minerales.wp_dsed_filtro_relaciones fr
    ON fr.id_filtro_sic = n.id_ejemplar_sic
LEFT JOIN minerales_migracion.FilConFiltroEjem fc
    ON fc.IdFiltro = fr.id_filtro_sic
   AND fc.IdElemento = fr.id_elemento_sic
   AND fc.IdEjemplar = fr.id_ejemplar_sic
WHERE n.id_arbol_sic = 640
  AND fc.IdFiltro IS NULL

ORDER BY
    IdRama,
    IdFiltro,
    IdElemento,
    IdEjemplar;
