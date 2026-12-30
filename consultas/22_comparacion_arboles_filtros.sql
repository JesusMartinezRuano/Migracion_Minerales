SELECT
    a.IdArbol,
    a.Nombre AS Arbol,
    COUNT(DISTINCT r.IdEjemplar) AS Filtros_PlaRama,
    COUNT(DISTINCT x.IdFiltro) AS Filtros_FilConFiltroArbol,
    COUNT(DISTINCT CASE
        WHEN x.IdFiltro IS NOT NULL THEN r.IdEjemplar
    END) AS Filtros_Comunes
FROM PlaArbol AS a
LEFT JOIN PlaRama AS r
    ON r.IdArbol = a.IdArbol
LEFT JOIN FilConFiltroArbol AS x
    ON x.IdArbol = a.IdArbol
   AND x.IdFiltro = r.IdEjemplar
WHERE EXISTS (
    SELECT 1
    FROM PlaRama rr
    WHERE rr.IdArbol = a.IdArbol
)
GROUP BY
    a.IdArbol,
    a.Nombre
ORDER BY
    a.IdArbol;
