SELECT
    'RAMAS' AS tipo,
    (
        SELECT COUNT(*)
        FROM minerales_migracion.PlaRama
        WHERE IdArbol = 640
    ) AS sic,
    (
        SELECT COUNT(*)
        FROM wordpress_minerales.wp_dsed_navegacion
        WHERE id_arbol_sic = 640
    ) AS wordpress,
    (
        SELECT COUNT(DISTINCT IdRama)
        FROM minerales_migracion.PlaRama
        WHERE IdArbol = 640
    ) AS sic_distintas,
    (
        SELECT COUNT(DISTINCT id_rama_sic)
        FROM wordpress_minerales.wp_dsed_navegacion
        WHERE id_arbol_sic = 640
    ) AS wordpress_distintas

UNION ALL

SELECT
    'FILTROS',
    (
        SELECT COUNT(DISTINCT IdEjemplar)
        FROM minerales_migracion.PlaRama
        WHERE IdArbol = 640
    ),
    (
        SELECT COUNT(DISTINCT id_ejemplar_sic)
        FROM wordpress_minerales.wp_dsed_navegacion
        WHERE id_arbol_sic = 640
    ),
    (
        SELECT COUNT(*)
        FROM minerales_migracion.FilConFiltroArbol
        WHERE IdArbol = 640
    ),
    (
        SELECT COUNT(DISTINCT id_ejemplar_sic)
        FROM wordpress_minerales.wp_dsed_navegacion
        WHERE id_arbol_sic = 640
    )

UNION ALL

SELECT
    'RAMAS_SIN_RELACIONES',
    (
        SELECT COUNT(*)
        FROM minerales_migracion.PlaRama r
        LEFT JOIN minerales_migracion.FilConFiltroEjem fc
          ON fc.IdFiltro = r.IdEjemplar
        WHERE r.IdArbol = 640
          AND fc.IdFiltro IS NULL
    ),
    (
        SELECT COUNT(*)
        FROM wordpress_minerales.wp_dsed_navegacion n
        LEFT JOIN wordpress_minerales.wp_dsed_filtro_relaciones fr
          ON fr.id_filtro_sic = n.id_ejemplar_sic
        WHERE n.id_arbol_sic = 640
          AND fr.id IS NULL
    ),
    0,
    0;
