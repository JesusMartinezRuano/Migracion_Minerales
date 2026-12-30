SELECT
    COUNT(*) AS ramas,
    SUM(r.Descripcion IS NULL) AS sic_null,
    SUM(r.Descripcion = '') AS sic_vacia,
    SUM(n.descripcion IS NULL) AS wp_null,
    SUM(n.descripcion = '') AS wp_vacia,
    SUM(
        NOT (
            (CONVERT(r.Descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci)
            <=>
            (CONVERT(n.descripcion USING utf8mb4) COLLATE utf8mb4_unicode_ci)
        )
    ) AS diferentes,
    MIN(CHAR_LENGTH(r.Descripcion)) AS sic_long_min,
    MAX(CHAR_LENGTH(r.Descripcion)) AS sic_long_max,
    MIN(CHAR_LENGTH(n.descripcion)) AS wp_long_min,
    MAX(CHAR_LENGTH(n.descripcion)) AS wp_long_max
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640;

SELECT
    CASE
        WHEN r.Descripcion IS NULL AND n.descripcion IS NULL
            THEN 'AMBAS_NULL'
        WHEN r.Descripcion IS NULL
            THEN 'SIC_NULL'
        WHEN n.descripcion IS NULL
            THEN 'WP_NULL'
        WHEN r.Descripcion = '' AND n.descripcion = ''
            THEN 'AMBAS_VACIAS'
        WHEN r.Descripcion = ''
            THEN 'SIC_VACIA'
        WHEN n.descripcion = ''
            THEN 'WP_VACIA'
        ELSE 'AMBAS_CON_CONTENIDO'
    END AS situacion,
    COUNT(*) AS cantidad
FROM minerales_migracion.PlaRama r
INNER JOIN wordpress_minerales.wp_dsed_navegacion n
    ON n.id_rama_sic = r.IdRama
WHERE r.IdArbol = 640
GROUP BY situacion
ORDER BY situacion;
