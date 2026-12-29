SELECT
    CASE
        WHEN Procedencia IS NOT NULL AND TRIM(Procedencia) <> ''
            THEN CONCAT('PROCEDENCIA: ', TRIM(Procedencia))
        ELSE 'PROCEDENCIA: [VACIA]'
    END AS Familia,
    COUNT(*) AS Registros,
    COUNT(DISTINCT IdUsuario) AS Usuarios,
    COUNT(DISTINCT Lugar) AS Lugares
FROM MineralPar
GROUP BY
    CASE
        WHEN Procedencia IS NOT NULL AND TRIM(Procedencia) <> ''
            THEN CONCAT('PROCEDENCIA: ', TRIM(Procedencia))
        ELSE 'PROCEDENCIA: [VACIA]'
    END
ORDER BY Registros DESC;


SELECT
    CASE
        WHEN SicResumen IS NOT NULL AND TRIM(SicResumen) <> ''
            THEN 'CON SICRESUMEN'
        ELSE 'SIN SICRESUMEN'
    END AS Familia,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY
    CASE
        WHEN SicResumen IS NOT NULL AND TRIM(SicResumen) <> ''
            THEN 'CON SICRESUMEN'
        ELSE 'SIN SICRESUMEN'
    END
ORDER BY Registros DESC;


SELECT
    CASE
        WHEN Lugar IS NOT NULL AND TRIM(Lugar) <> ''
            THEN 'CON LUGAR'
        ELSE 'SIN LUGAR'
    END AS Familia,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY
    CASE
        WHEN Lugar IS NOT NULL AND TRIM(Lugar) <> ''
            THEN 'CON LUGAR'
        ELSE 'SIN LUGAR'
    END
ORDER BY Registros DESC;


SELECT
    CASE
        WHEN AutorFoto IS NOT NULL AND TRIM(AutorFoto) <> ''
            THEN 'CON AUTOR'
        ELSE 'SIN AUTOR'
    END AS Familia,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY
    CASE
        WHEN AutorFoto IS NOT NULL AND TRIM(AutorFoto) <> ''
            THEN 'CON AUTOR'
        ELSE 'SIN AUTOR'
    END
ORDER BY Registros DESC;


SELECT
    CASE
        WHEN mp.IdMineralPar IN (
            SELECT DISTINCT IdEjemplar
            FROM RegEjemplarUsr
            WHERE IdElemento = 29
        )
        THEN 'ELEMENTO 29 - FOTO MINERALES'
        ELSE 'SIN ELEMENTO 29'
    END AS Familia,
    COUNT(*) AS Registros
FROM MineralPar mp
GROUP BY
    CASE
        WHEN mp.IdMineralPar IN (
            SELECT DISTINCT IdEjemplar
            FROM RegEjemplarUsr
            WHERE IdElemento = 29
        )
        THEN 'ELEMENTO 29 - FOTO MINERALES'
        ELSE 'SIN ELEMENTO 29'
    END
ORDER BY Registros DESC;


SELECT
    CASE
        WHEN LOWER(TRIM(Titulo)) LIKE '%municipios donde se encuentra%'
            THEN 'MUNICIPIOS DONDE SE ENCUENTRA'
        WHEN LOWER(TRIM(Titulo)) LIKE '%al·%'
             OR LOWER(TRIM(Titulo)) LIKE '%al ·%'
            THEN 'COLECCION ALAJARIN'
        WHEN LOWER(TRIM(Titulo)) LIKE '%mina%'
            THEN 'MINA'
        WHEN LOWER(TRIM(Titulo)) LIKE '%presentacion%'
            OR LOWER(TRIM(Titulo)) LIKE '%presentación%'
            OR LOWER(TRIM(Titulo)) LIKE '%jornada%'
            OR LOWER(TRIM(Titulo)) LIKE '%visita%'
            OR LOWER(TRIM(Titulo)) LIKE '%curso%'
            OR LOWER(TRIM(Titulo)) LIKE '%feria%'
            OR LOWER(TRIM(Titulo)) LIKE '%boda%'
            OR LOWER(TRIM(Titulo)) LIKE '%senderismo%'
            THEN 'ACTIVIDAD/EVENTO'
        WHEN LOWER(TRIM(Titulo)) LIKE '%prueba%'
            OR LOWER(TRIM(Titulo)) LIKE '%borrar%'
            THEN 'PRUEBA/BORRADO'
        ELSE 'OTROS'
    END AS Familia,
    COUNT(*) AS Registros
FROM MineralPar
GROUP BY
    CASE
        WHEN LOWER(TRIM(Titulo)) LIKE '%municipios donde se encuentra%'
            THEN 'MUNICIPIOS DONDE SE ENCUENTRA'
        WHEN LOWER(TRIM(Titulo)) LIKE '%al·%'
             OR LOWER(TRIM(Titulo)) LIKE '%al ·%'
            THEN 'COLECCION ALAJARIN'
        WHEN LOWER(TRIM(Titulo)) LIKE '%mina%'
            THEN 'MINA'
        WHEN LOWER(TRIM(Titulo)) LIKE '%presentacion%'
            OR LOWER(TRIM(Titulo)) LIKE '%presentación%'
            OR LOWER(TRIM(Titulo)) LIKE '%jornada%'
            OR LOWER(TRIM(Titulo)) LIKE '%visita%'
            OR LOWER(TRIM(Titulo)) LIKE '%curso%'
            OR LOWER(TRIM(Titulo)) LIKE '%feria%'
            OR LOWER(TRIM(Titulo)) LIKE '%boda%'
            OR LOWER(TRIM(Titulo)) LIKE '%senderismo%'
            THEN 'ACTIVIDAD/EVENTO'
        WHEN LOWER(TRIM(Titulo)) LIKE '%prueba%'
            OR LOWER(TRIM(Titulo)) LIKE '%borrar%'
            THEN 'PRUEBA/BORRADO'
        ELSE 'OTROS'
    END
ORDER BY Registros DESC;
