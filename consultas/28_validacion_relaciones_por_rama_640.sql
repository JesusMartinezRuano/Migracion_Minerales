SELECT
    r.IdRama,
    r.IdEjemplar AS IdFiltro,
    r.Nombre,
    COUNT(DISTINCT CASE
        WHEN fc.IdFiltro IS NOT NULL
        THEN CONCAT(fc.IdFiltro, '|', fc.IdElemento, '|', fc.IdEjemplar)
    END) AS relaciones_sic,
    COUNT(DISTINCT CASE
        WHEN fr.id IS NOT NULL
        THEN CONCAT(fr.id_filtro_sic, '|', fr.id_elemento_sic, '|', fr.id_ejemplar_sic)
    END) AS relaciones_wordpress
FROM minerales_migracion.PlaRama r
LEFT JOIN minerales_migracion.FilConFiltroEjem fc
    ON fc.IdFiltro = r.IdEjemplar
LEFT JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
LEFT JOIN wordpress_minerales.wp_dsed_filtro_relaciones fr
    ON fr.id_filtro_sic = n.id_ejemplar_sic
WHERE r.IdArbol = 640
GROUP BY
    r.IdRama,
    r.IdEjemplar,
    r.Nombre
HAVING relaciones_sic <> relaciones_wordpress
ORDER BY r.IdRama;
