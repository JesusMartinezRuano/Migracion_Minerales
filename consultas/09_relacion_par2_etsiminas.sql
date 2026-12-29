SELECT
    'MINERALPAR2' AS Tabla,
    COUNT(*) AS Registros,
    COUNT(DISTINCT IdMineralPar) AS IDs
FROM MineralPar2

UNION ALL

SELECT
    'MINERALESETSIMINAS',
    COUNT(*),
    COUNT(DISTINCT `Código`)
FROM mineralesETSIMinas;

SELECT
    COUNT(*) AS TotalMineralPar2,
    COUNT(DISTINCT IdMineralPar) AS IDsMineralPar2,
    MIN(IdMineralPar) AS MinID,
    MAX(IdMineralPar) AS MaxID
FROM MineralPar2;

SELECT
    COUNT(*) AS TotalETSIMinas,
    COUNT(DISTINCT `Código`) AS Codigos,
    MIN(`Código`) AS MinCodigo,
    MAX(`Código`) AS MaxCodigo
FROM mineralesETSIMinas;

SELECT
    mp2.IdMineralPar,
    mp2.Titulo AS MineralPar2,
    e.`Código`,
    e.`Mineral principal`,
    e.Municipio,
    e.Provincia,
    e.`País`,
    e.`Mina o cantera`,
    e.Museo,
    e.Colección,
    e.Vitrina
FROM MineralPar2 mp2
LEFT JOIN mineralesETSIMinas e
    ON CAST(mp2.IdMineralPar AS DECIMAL(18,0))
       = CAST(e.`Código` AS DECIMAL(18,0))
ORDER BY mp2.IdMineralPar
LIMIT 100;

SELECT
    COUNT(*) AS Coincidencias
FROM MineralPar2 mp2
INNER JOIN mineralesETSIMinas e
    ON CAST(mp2.IdMineralPar AS DECIMAL(18,0))
       = CAST(e.`Código` AS DECIMAL(18,0));

SELECT
    COUNT(*) AS SinCorrespondencia
FROM MineralPar2 mp2
LEFT JOIN mineralesETSIMinas e
    ON CAST(mp2.IdMineralPar AS DECIMAL(18,0))
       = CAST(e.`Código` AS DECIMAL(18,0))
WHERE e.`Código` IS NULL;
