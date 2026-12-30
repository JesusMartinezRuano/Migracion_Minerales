SELECT
    r.IdArbol,
    r.IdRama,
    r.IdPadre,
    r.IdEjemplar AS IdFiltro,
    r.Nombre,
    r.Descripcion,
    r.Tipo,
    r.Orden,
    f.*
FROM PlaRama r
LEFT JOIN FilFiltros f
    ON f.IdFiltro = r.IdEjemplar
WHERE r.IdElemento = 2
ORDER BY r.IdArbol, r.IdPadre, r.Orden, r.IdRama;
