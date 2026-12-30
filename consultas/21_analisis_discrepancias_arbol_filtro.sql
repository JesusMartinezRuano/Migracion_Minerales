SELECT
    r.IdArbol,
    r.IdEjemplar AS IdFiltro,
    r.Nombre AS NombreRama,
    COUNT(fc.IdFiltro) AS RelacionesFiltro
FROM PlaRama AS r
LEFT JOIN FilConFiltroArbol AS x
    ON x.IdArbol = r.IdArbol
   AND x.IdFiltro = r.IdEjemplar
LEFT JOIN FilConFiltroEjem AS fc
    ON fc.IdFiltro = r.IdEjemplar
WHERE x.IdFiltro IS NULL
GROUP BY
    r.IdArbol,
    r.IdEjemplar,
    r.Nombre
ORDER BY
    r.IdArbol,
    r.IdEjemplar;
