-- FASE 5.1 / 5.3 - MODELO FUNCIONAL Y FILTROS
-- Consultas de evidencia del modelo PlaArbol -> PlaRama -> FilFiltros

-- 1. Clasificación de árboles funcionales
SELECT
    CASE
        WHEN a.IdElemento = 2 THEN 'FILTRO'
        WHEN a.IdElemento = 0 THEN 'MENU_NAVEGACION'
        WHEN a.IdElemento = 13 THEN 'FORO'
        ELSE 'OTROS'
    END AS tipo_arbol,
    COUNT(*) AS arboles,
    SUM(CASE WHEN COALESCE(x.ramas,0) = 0 THEN 1 ELSE 0 END) AS sin_ramas,
    SUM(CASE WHEN COALESCE(x.ramas,0) > 0 THEN 1 ELSE 0 END) AS con_ramas
FROM PlaArbol a
LEFT JOIN (
    SELECT IdArbol, COUNT(*) AS ramas
    FROM PlaRama
    GROUP BY IdArbol
) x ON x.IdArbol = a.IdArbol
GROUP BY CASE
    WHEN a.IdElemento = 2 THEN 'FILTRO'
    WHEN a.IdElemento = 0 THEN 'MENU_NAVEGACION'
    WHEN a.IdElemento = 13 THEN 'FORO'
    ELSE 'OTROS'
END
ORDER BY tipo_arbol;

-- 2. Correspondencia de ramas de filtro con FilFiltros
SELECT
    a.IdArbol,
    a.Nombre AS arbol,
    COUNT(r.IdRama) AS ramas,
    COUNT(f.IdFiltro) AS ramas_con_filtro,
    COUNT(CASE WHEN f.Nombre = r.Nombre THEN 1 END) AS nombres_coincidentes
FROM PlaArbol a
LEFT JOIN PlaRama r ON r.IdArbol = a.IdArbol
LEFT JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
GROUP BY a.IdArbol, a.Nombre
ORDER BY a.IdArbol;

-- 3. Filtros cuyo nombre no coincide con el nombre de la rama
SELECT
    r.IdArbol,
    a.Nombre AS arbol,
    r.IdRama,
    r.IdEjemplar AS IdFiltro,
    r.Nombre AS nombre_rama,
    f.Nombre AS nombre_filtro
FROM PlaRama r
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
WHERE a.IdElemento = 2
  AND f.Nombre <> r.Nombre
ORDER BY r.IdArbol, r.Orden, r.IdRama;

-- 4. Nombres de filtros reutilizados por varios IdFiltro
SELECT
    Nombre,
    COUNT(*) AS num_filtros,
    GROUP_CONCAT(IdFiltro ORDER BY IdFiltro SEPARATOR ',') AS ids_filtro
FROM FilFiltros
GROUP BY Nombre
HAVING COUNT(*) > 1
ORDER BY num_filtros DESC, Nombre;

-- 5. IdFiltro utilizado en varios árboles
SELECT
    r.IdEjemplar AS IdFiltro,
    f.Nombre AS nombre_filtro,
    COUNT(DISTINCT r.IdArbol) AS num_arboles,
    GROUP_CONCAT(DISTINCT CONCAT(r.IdArbol,':',a.Nombre) ORDER BY r.IdArbol SEPARATOR ' | ') AS arboles
FROM PlaRama r
JOIN FilFiltros f ON f.IdFiltro = r.IdEjemplar
JOIN PlaArbol a ON a.IdArbol = r.IdArbol
WHERE a.IdElemento = 2
GROUP BY r.IdEjemplar, f.Nombre
HAVING COUNT(DISTINCT r.IdArbol) > 1
ORDER BY num_arboles DESC, r.IdEjemplar;
