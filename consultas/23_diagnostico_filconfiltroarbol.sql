SELECT
    'TOTAL_FILCONFILTROARBOL' AS prueba,
    COUNT(*) AS cantidad
FROM FilConFiltroArbol

UNION ALL

SELECT
    'TOTAL_PLARAMA_640',
    COUNT(*)
FROM PlaRama
WHERE IdArbol = 640

UNION ALL

SELECT
    'COINCIDENCIA_928_640',
    COUNT(*)
FROM FilConFiltroArbol
WHERE IdFiltro = 928
  AND IdArbol = 640

UNION ALL

SELECT
    'COINCIDENCIA_JOIN_640',
    COUNT(DISTINCT r.IdEjemplar)
FROM PlaRama AS r
INNER JOIN FilConFiltroArbol AS x
    ON x.IdArbol = r.IdArbol
   AND x.IdFiltro = r.IdEjemplar
WHERE r.IdArbol = 640;
