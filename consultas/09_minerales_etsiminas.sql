SELECT
    COUNT(*) AS Registros,
    COUNT(DISTINCT Municipio) AS Municipios,
    COUNT(DISTINCT Provincia) AS Provincias,
    COUNT(DISTINCT `País`) AS Paises,
    COUNT(DISTINCT `Mineral principal`) AS Minerales,
    COUNT(DISTINCT Museo) AS Museos,
    COUNT(DISTINCT Colección) AS Colecciones,
    COUNT(DISTINCT Vitrina) AS Vitrinas
FROM mineralesETSIMinas;

SELECT *
FROM mineralesETSIMinas
ORDER BY `Mineral principal`, Municipio
LIMIT 50;

SELECT
    `Mineral principal`,
    COUNT(*) AS Registros,
    COUNT(DISTINCT Municipio) AS Municipios,
    COUNT(DISTINCT Provincia) AS Provincias
FROM mineralesETSIMinas
GROUP BY `Mineral principal`
ORDER BY Registros DESC;

SELECT
    Municipio,
    Provincia,
    `País`,
    COUNT(*) AS Registros
FROM mineralesETSIMinas
GROUP BY Municipio, Provincia, `País`
ORDER BY Registros DESC, Municipio;
