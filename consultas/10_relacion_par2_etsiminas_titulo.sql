
SELECT
    COUNT(*) AS MineralPar2
FROM MineralPar2;

SELECT
    COUNT(*) AS ETSIMinas
FROM mineralesETSIMinas;


SELECT
    COUNT(*) AS CoincidenciasExactas
FROM MineralPar2 mp2
INNER JOIN mineralesETSIMinas e
    ON UPPER(TRIM(mp2.Titulo))
     = UPPER(TRIM(e.`Mineral principal`));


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
INNER JOIN mineralesETSIMinas e
    ON UPPER(TRIM(mp2.Titulo))
     = UPPER(TRIM(e.`Mineral principal`))
ORDER BY mp2.IdMineralPar
LIMIT 200;


SELECT
    mp2.Titulo,
    COUNT(*) AS RegistrosMineralPar2,
    COUNT(e.`Código`) AS RegistrosETSIMinas
FROM MineralPar2 mp2
LEFT JOIN mineralesETSIMinas e
    ON UPPER(TRIM(mp2.Titulo))
     = UPPER(TRIM(e.`Mineral principal`))
GROUP BY mp2.Titulo
ORDER BY RegistrosMineralPar2 DESC, mp2.Titulo;


SELECT
    e.`Mineral principal`,
    COUNT(*) AS RegistrosETSIMinas,
    COUNT(mp2.IdMineralPar) AS RegistrosMineralPar2
FROM mineralesETSIMinas e
LEFT JOIN MineralPar2 mp2
    ON UPPER(TRIM(mp2.Titulo))
     = UPPER(TRIM(e.`Mineral principal`))
GROUP BY e.`Mineral principal`
ORDER BY RegistrosETSIMinas DESC, e.`Mineral principal`;

