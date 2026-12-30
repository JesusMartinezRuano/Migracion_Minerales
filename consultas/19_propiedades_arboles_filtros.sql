SELECT
    a.IdArbol,
    a.Nombre AS arbol,
    a.IdElemento,
    a.IdEjemplar,
    a.Descripcion,
    a.Estructura,
    a.ChaEjemplar,
    a.DelEjemplar,
    a.ReadEjemplar,
    a.NewRama,
    a.DelRama,
    a.PendPublicar,
    a.IdUsuario,
    a.FechaCreacion,
    a.Version,
    a.Proceso,
    COUNT(DISTINCT r.IdRama) AS ramas_totales
FROM PlaArbol a
LEFT JOIN PlaRama r
    ON r.IdArbol = a.IdArbol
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
    a.IdEjemplar,
    a.Descripcion,
    a.Estructura,
    a.ChaEjemplar,
    a.DelEjemplar,
    a.ReadEjemplar,
    a.NewRama,
    a.DelRama,
    a.PendPublicar,
    a.IdUsuario,
    a.FechaCreacion,
    a.Version,
    a.Proceso
ORDER BY a.IdArbol;
