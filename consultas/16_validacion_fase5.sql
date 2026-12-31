-- FASE 5.7 - VALIDACION GLOBAL DE FASE 5
-- Consultas reproducibles de integridad funcional

-- 1. Inventario de objetos principales
SELECT 'Elementos' AS tabla, COUNT(*) AS registros FROM Elementos
UNION ALL SELECT 'FilFiltros', COUNT(*) FROM FilFiltros
UNION ALL SELECT 'PlaArbol', COUNT(*) FROM PlaArbol
UNION ALL SELECT 'PlaRama', COUNT(*) FROM PlaRama
UNION ALL SELECT 'FilConFiltroArbol', COUNT(*) FROM FilConFiltroArbol
UNION ALL SELECT 'FilConFiltroEjem', COUNT(*) FROM FilConFiltroEjem
UNION ALL SELECT 'ConWeb', COUNT(*) FROM ConWeb
UNION ALL SELECT 'Archivos', COUNT(*) FROM Archivos
UNION ALL SELECT 'Contenido', COUNT(*) FROM Contenido
UNION ALL SELECT 'MineralGen', COUNT(*) FROM MineralGen
UNION ALL SELECT 'MineralPar', COUNT(*) FROM MineralPar
UNION ALL SELECT 'isRelEjem', COUNT(*) FROM isRelEjem
UNION ALL SELECT 'isRelElem2Ejem', COUNT(*) FROM isRelElem2Ejem;

-- 2. Integridad de referencias PlaRama -> FilFiltros
SELECT
    COUNT(*) AS ramas_filtro,
    COUNT(f.IdFiltro) AS ramas_con_filtro,
    SUM(CASE WHEN f.IdFiltro IS NULL THEN 1 ELSE 0 END) AS ramas_sin_filtro
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
LEFT JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2;

-- 3. Árboles con ramas y árboles vacíos
SELECT
    COUNT(*) AS arboles_filtro,
    SUM(CASE WHEN x.ramas > 0 THEN 1 ELSE 0 END) AS con_ramas,
    SUM(CASE WHEN COALESCE(x.ramas,0) = 0 THEN 1 ELSE 0 END) AS sin_ramas
FROM PlaArbol a
LEFT JOIN (
    SELECT IdArbol, COUNT(*) AS ramas
    FROM PlaRama
    GROUP BY IdArbol
) x ON x.IdArbol = a.IdArbol
WHERE a.IdElemento = 2;

-- 4. Integridad jerárquica de las ramas de filtro
SELECT
    COUNT(*) AS ramas_con_padre,
    SUM(CASE WHEN p.IdRama IS NULL THEN 1 ELSE 0 END) AS padres_inexistentes
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
LEFT JOIN PlaRama p ON p.IdRama = r.IdPadre
WHERE a.IdElemento = 2
  AND r.IdPadre <> 0;

-- 5. Ramas de filtro con nombre diferente al filtro
SELECT
    COUNT(*) AS discrepancias_nombre
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
  AND f.Nombre <> r.Nombre;

-- 6. Filtros reutilizados en varios árboles
SELECT
    COUNT(*) AS filtros_en_varios_arboles
FROM (
    SELECT r.IdEjemplar
    FROM PlaRama r
    JOIN PlaArbol a ON a.IdArbol = r.IdArbol
    WHERE a.IdElemento = 2
    GROUP BY r.IdEjemplar
    HAVING COUNT(DISTINCT r.IdArbol) > 1
) x;

-- 7. Filtros reutilizados en varias ramas del mismo árbol
SELECT
    COUNT(*) AS filtros_reutilizados_en_mismo_arbol
FROM (
    SELECT r.IdArbol, r.IdEjemplar
    FROM PlaRama r
    JOIN PlaArbol a ON a.IdArbol = r.IdArbol
    WHERE a.IdElemento = 2
    GROUP BY r.IdArbol, r.IdEjemplar
    HAVING COUNT(*) > 1
) x;

-- 8. Filtros sin objetos asociados
SELECT
    COUNT(*) AS filtros_sin_objetos
FROM FilFiltros f
LEFT JOIN FilConFiltroEjem c ON c.IdFiltro = f.IdFiltro
WHERE c.IdFiltro IS NULL;
