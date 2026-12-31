<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Acceso a los datos históricos de Minerales migrados a MariaDB.
 *
 * Las tablas de origen se mantienen como fuente histórica de consulta.
 * Las relaciones WordPress -> SIC utilizan los identificadores originales.
 */

function dsed_mineral_obtener_datos($id_mineralgen) {
    global $wpdb;

    $id_mineralgen = (int) $id_mineralgen;

    if ($id_mineralgen <= 0) {
        return null;
    }

    $tabla = 'minerales_migracion.MineralGen';

    return $wpdb->get_row(
        $wpdb->prepare(
            "SELECT
                IdMineralGen,
                Titulo,
                Descripcion,
                name,
                Formula,
                Clasificacion,
                Aplicacion,
                peso,
                Dureza,
                Etimologia,
                Variedades,
                Yacimiento
             FROM {$tabla}
             WHERE IdMineralGen = %d
             LIMIT 1",
            $id_mineralgen
        ),
        ARRAY_A
    );
}


/**
 * Obtiene los ejemplares relacionados con un mineral.
 */
function dsed_mineral_obtener_ejemplares($id_mineralgen) {
    global $wpdb;

    $id_mineralgen = (int) $id_mineralgen;

    if ($id_mineralgen <= 0) {
        return [];
    }

    $relaciones = $wpdb->prefix . 'dsed_mineral_mineralpar';

    return $wpdb->get_results(
        $wpdb->prepare(
            "SELECT
                r.id_mineralpar_sic,
                mp.Titulo,
                mp.Descripcion,
                mp.Foto,
                mp.Lugar,
                mp.SicResumen,
                mp.FecFoto,
                mp.AutorFoto,
                mp.Procedencia
             FROM {$relaciones} r
             INNER JOIN minerales_migracion.MineralPar mp
                ON mp.IdMineralPar = r.id_mineralpar_sic
             WHERE r.id_mineralgen_sic = %d
             ORDER BY r.id ASC",
            $id_mineralgen
        ),
        ARRAY_A
    );
}


/**
 * Obtiene el attachment WordPress correspondiente a un IdArchivo SIC.
 *
 * La correspondencia se realiza exclusivamente mediante
 * _dsed_id_archivo. No se utiliza el ID del attachment como
 * sustituto del identificador histórico.
 */
function dsed_mineral_obtener_attachment($id_archivo) {
    global $wpdb;

    $id_archivo = (int) $id_archivo;

    if ($id_archivo <= 0) {
        return null;
    }

    $postmeta = $wpdb->postmeta;
    $posts = $wpdb->posts;

    return $wpdb->get_row(
        $wpdb->prepare(
            "SELECT
                p.ID,
                p.post_title,
                p.guid
             FROM {$postmeta} pm
             INNER JOIN {$posts} p
                ON p.ID = pm.post_id
             WHERE pm.meta_key = '_dsed_id_archivo'
               AND CAST(pm.meta_value AS UNSIGNED) = %d
               AND p.post_type = 'attachment'
             ORDER BY p.ID ASC
             LIMIT 1",
            $id_archivo
        ),
        ARRAY_A
    );
}
