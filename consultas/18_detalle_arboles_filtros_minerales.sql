SELECT
    r.IdArbol,
    a.Nombre AS arbol,
    r.IdRama,
    r.IdPadre,
    r.Orden,
    r.IdEjemplar AS IdFiltro,
    r.Nombre AS rama,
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
FROM PlaRama r
INNER JOIN PlaArbol a
    ON a.IdArbol = r.IdArbol
LEFT JOIN FilConFiltroEjem fc
    ON fc.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
  AND EXISTS (
      SELECT 1
      FROM FilConFiltroEjem fx
      WHERE fx.IdFiltro = r.IdEjemplar
        AND fx.IdElemento IN (28,29)
  )
GROUP BY
    r.IdArbol,
    a.Nombre,
    r.IdRama,
    r.IdPadre,
    r.Orden,
    r.IdEjemplar,
    r.Nombre
ORDER BY
    r.IdArbol,
    r.IdPadre,
    r.Orden,
    r.IdRama;
