WITH Exactas AS (
    SELECT DISTINCT
        mg.IdMineralGen,
        mp.IdMineralPar
    FROM MineralGen mg
    INNER JOIN MineralPar mp
        ON BINARY UPPER(LTRIM(RTRIM(mg.Titulo))) =
           BINARY UPPER(LTRIM(RTRIM(mp.Titulo)))
    WHERE mp.Titulo NOT LIKE '%(Municipios donde se encuentra)%'
      AND mp.Titulo NOT LIKE '%quitar%'
),
Nominales AS (
    SELECT DISTINCT
        fcg.IdEjemplar AS IdMineralGen,
        fcp.IdEjemplar AS IdMineralPar,
        f.Nombre AS Filtro
    FROM FilConFiltroEjem fcg
    INNER JOIN FilConFiltroEjem fcp
        ON fcp.IdFiltro = fcg.IdFiltro
       AND fcp.IdElemento = 29
       AND fcp.IdEjemplar > 0
    INNER JOIN FilFiltros f
        ON f.IdFiltro = fcg.IdFiltro
    INNER JOIN MineralPar mp
        ON mp.IdMineralPar = fcp.IdEjemplar
    WHERE fcg.IdElemento = 28
      AND fcg.IdFiltro NOT IN (824,916)
      AND mp.Titulo NOT LIKE '%(Municipios donde se encuentra)%'
      AND mp.Titulo NOT LIKE '%quitar%'
      AND UPPER(LTRIM(RTRIM(f.Nombre))) IN (
          'PLATINO','MILERITA','TENNANTITA','AURICALCITA',
          'GLAUBERITA','BÓRAX','WOLFRAMITA','WAVELLITA',
          'AUTUNITA','MICROCLINA','CIRCÓN','AUGITA',
          'ESPODUMENA','RODONITA','PIROFILITA','FLOGOPITA',
          'CRISOCOLA','ALBITA','ANORTITA','LAZURITA',
          'DIOPSIDO','DIOPTASA'
      )
),
Relaciones AS (
    SELECT
        e.IdMineralGen,
        e.IdMineralPar,
        CASE
            WHEN n.IdMineralGen IS NOT NULL
            THEN 'TITULO_EXACTO + FILTRO_NOMINAL'
            ELSE 'TITULO_EXACTO'
        END AS Metodo,
        n.Filtro
    FROM Exactas e
    LEFT JOIN (
        SELECT DISTINCT
            IdMineralGen,
            IdMineralPar,
            Filtro
        FROM Nominales
    ) n
      ON n.IdMineralGen = e.IdMineralGen
     AND n.IdMineralPar = e.IdMineralPar

    UNION ALL

    SELECT
        n.IdMineralGen,
        n.IdMineralPar,
        'FILTRO_NOMINAL' AS Metodo,
        n.Filtro
    FROM Nominales n
    LEFT JOIN Exactas e
      ON e.IdMineralGen = n.IdMineralGen
     AND e.IdMineralPar = n.IdMineralPar
    WHERE e.IdMineralGen IS NULL
)
SELECT
    r.IdMineralGen,
    mg.Titulo AS MineralGen,
    r.IdMineralPar,
    mp.Titulo AS MineralPar,
    r.Metodo,
    r.Filtro
FROM Relaciones r
INNER JOIN MineralGen mg
    ON mg.IdMineralGen = r.IdMineralGen
INNER JOIN MineralPar mp
    ON mp.IdMineralPar = r.IdMineralPar
ORDER BY
    r.IdMineralGen,
    r.IdMineralPar,
    r.Filtro;
