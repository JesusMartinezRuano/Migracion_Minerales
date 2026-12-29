SELECT
    mp.IdMineralPar,
    mp.Titulo AS MineralPar,
    mg.IdMineralGen,
    mg.Titulo AS MineralGen,
    mp.Lugar,
    mp.SicResumen,
    mp.Procedencia,
    mp.Foto
FROM MineralPar mp
LEFT JOIN MineralGen mg
    ON LOWER(TRIM(mp.Titulo))
       LIKE CONCAT('%', LOWER(TRIM(mg.Titulo)), '%')
WHERE LOWER(mp.Titulo) LIKE '%municipios donde se encuentra%'
ORDER BY mg.IdMineralGen, mp.IdMineralPar;
