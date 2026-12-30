SELECT
    'FILCON_FALTAN_EN_PLARAMA' AS tipo,
    x.IdArbol,
    x.IdFiltro
FROM FilConFiltroArbol x
LEFT JOIN PlaRama r
    ON r.IdArbol = x.IdArbol
   AND r.IdEjemplar = x.IdFiltro
WHERE r.IdRama IS NULL

UNION ALL

SELECT
    'PLARAMA_FALTAN_EN_FILCON' AS tipo,
    r.IdArbol,
    r.IdEjemplar AS IdFiltro
FROM PlaRama r
LEFT JOIN FilConFiltroArbol x
    ON x.IdArbol = r.IdArbol
   AND x.IdFiltro = r.IdEjemplar
WHERE x.IdFiltro IS NULL

ORDER BY tipo, IdArbol, IdFiltro;
