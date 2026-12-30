SELECT
    x.IdArbol,
    a.Nombre AS Arbol,
    COUNT(*) AS Filtros
FROM FilConFiltroArbol AS x
LEFT JOIN PlaArbol AS a
    ON a.IdArbol = x.IdArbol
GROUP BY
    x.IdArbol,
    a.Nombre
ORDER BY
    x.IdArbol;
