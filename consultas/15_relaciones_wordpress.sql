-- FASE 5.4 - RELACIONES FUNCIONALES
-- Consultas de evidencia de reutilización y asociaciones

-- 1. Filtros utilizados por varias ramas dentro del mismo árbol
SELECT
    r.IdArbol,
    a.Nombre AS arbol,
    r.IdEjemplar AS IdFiltro,
    f.Nombre AS nombre_filtro,
    COUNT(*) AS num_ramas,
    GROUP_CONCAT(CONCAT(r.IdRama,':',COALESCE(r.Nombre,'\)) ORDER BY r.IdRama SEPARATOR ' | ') AS ramas
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
GROUP BY r.IdArbol, a.Nombre, r.IdEjemplar, f.Nombre
HAVING COUNT(*) > 1
ORDER BY num_ramas DESC, r.IdArbol, r.IdEjemplar;

-- 2. Contexto de las ramas que reutilizan un mismo filtro
SELECT
    r.IdArbol,
    a.Nombre AS arbol,
    r.IdRama,
    r.IdPadre,
    r.Orden,
    r.IdEjemplar AS IdFiltro,
    r.Nombre AS nombre_rama,
    f.Nombre AS nombre_filtro
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
  AND r.IdEjemplar IN (1551,1166,1222,1407,1451)
ORDER BY r.IdArbol, r.IdEjemplar, r.IdRama;

-- 3. Asociaciones de objetos por filtro
SELECT
    c.IdFiltro,
    f.Nombre AS nombre_filtro,
    COUNT(*) AS asociaciones,
    COUNT(DISTINCT c.IdElemento) AS elementos,
    COUNT(DISTINCT c.IdEjemplar) AS ejemplares
FROM FilConFiltroEjem c
JOIN FilFiltros f ON f.IdFiltro = c.IdFiltro
GROUP BY c.IdFiltro, f.Nombre
ORDER BY c.IdFiltro;

-- 4. Filtros sin asociaciones con objetos
SELECT
    f.IdFiltro,
    f.Nombre
FROM FilFiltros f
LEFT JOIN FilConFiltroEjem c ON c.IdFiltro = f.IdFiltro
WHERE c.IdFiltro IS NULL
ORDER BY f.IdFiltro;
