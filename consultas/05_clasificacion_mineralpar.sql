 
SELECT
    'TOTAL' AS Analisis,
    COUNT(*) AS Registros,
    NULL AS Detalle
FROM MineralPar

UNION ALL

SELECT
    'PROCEDENCIA' AS Analisis,
    COUNT(*) AS Registros,
    COALESCE(NULLIF(TRIM(Procedencia), ''), '[NULL/VACIO]') AS Detalle
FROM MineralPar
GROUP BY COALESCE(NULLIF(TRIM(Procedencia), ''), '[NULL/VACIO]')

UNION ALL

SELECT
    'TITULOS' AS Analisis,
    COUNT(*) AS Registros,
    Titulo AS Detalle
FROM MineralPar
GROUP BY Titulo
ORDER BY Analisis, Registros DESC;

SELECT
    'FOTO' AS Analisis,
    CASE
        WHEN Foto IS NULL OR Foto = 0 THEN 'SIN FOTO'
        ELSE 'CON FOTO'
    END AS Detalle,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY
    CASE
        WHEN Foto IS NULL OR Foto = 0 THEN 'SIN FOTO'
        ELSE 'CON FOTO'
    END
ORDER BY Registros DESC;

SELECT
    'USUARIO' AS Analisis,
    IdUsuario AS Detalle,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY IdUsuario
ORDER BY Registros DESC;

SELECT
    'REGISTRO_USUARIO_ELEMENTO_29' AS Analisis,
    CASE
        WHEN r.IdEjemplar IS NULL THEN 'NO'
        ELSE 'SI'
    END AS Detalle,
    COUNT(*) AS Registros
FROM MineralPar mp
LEFT JOIN (
    SELECT DISTINCT IdEjemplar
    FROM RegEjemplarUsr
    WHERE IdElemento = 29
) r
    ON r.IdEjemplar = mp.IdMineralPar
GROUP BY
    CASE
        WHEN r.IdEjemplar IS NULL THEN 'NO'
        ELSE 'SI'
    END
ORDER BY Registros DESC;