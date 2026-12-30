SELECT
    a.IdArbol,
    a.Nombre AS Arbol,
    a.IdElemento,
    a.Descripcion,
    COUNT(DISTINCT r.IdRama) AS ramas,
    COUNT(DISTINCT r.IdEjemplar) AS filtros,
    COUNT(DISTINCT CASE
        WHEN fc.IdElemento = 28 THEN
            CONCAT(fc.IdFiltro, '|', fc.IdElemento, '|', fc.IdEjemplar)
    END) AS relaciones_elemento_28,
    COUNT(DISTINCT CASE
        WHEN fc.IdElemento = 29 THEN
            CONCAT(fc.IdFiltro, '|', fc.IdElemento, '|', fc.IdEjemplar)
    END) AS relaciones_elemento_29,
    COUNT(DISTINCT CASE
        WHEN fc.IdElemento = 28 THEN fc.IdEjemplar
    END) AS ejemplares_elemento_28,
    COUNT(DISTINCT CASE
        WHEN fc.IdElemento = 29 THEN fc.IdEjemplar
    END) AS ejemplares_elemento_29
FROM PlaArbol a
LEFT JOIN PlaRama r
    ON r.IdArbol = a.IdArbol
LEFT JOIN FilConFiltroEjem fc
    ON fc.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
  AND EXISTS (
      SELECT 1
      FROM PlaRama rx
      INNER JOIN FilConFiltroEjem fx
          ON fx.IdFiltro = rx.IdEjemplar
      WHERE rx.IdArbol = a.IdArbol
        AND fx.IdElemento IN (28,29)
  )
GROUP BY
    a.IdArbol,
    a.Nombre,
    a.IdElemento,
    a.Descripcion
ORDER BY
    a.IdArbol;
