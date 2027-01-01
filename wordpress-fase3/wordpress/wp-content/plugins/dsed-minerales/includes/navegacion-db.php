<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Acceso a la navegación histórica DSED.
 *
 * Árbol 640:
 *   id_rama_sic
 *   id_padre_rama_sic
 *   id_ejemplar_sic = id_filtro_sic
 *
 * Las relaciones con minerales utilizan:
 *   id_elemento_sic = 28
 *   id_ejemplar_sic = IdMineralGen
 */

/**
 * Obtiene las ramas de un árbol DSED.
 */
function dsed_navegacion_obtener_ramas($id_arbol) {
    global $wpdb;

    $id_arbol = (int) $id_arbol;

    if ($id_arbol <= 0) {
        return [];
    }

    $tabla = $wpdb->prefix . 'dsed_navegacion';

    $resultados = $wpdb->get_results(
        $wpdb->prepare(
            "SELECT
                id,
                id_arbol_sic,
                id_rama_sic,
                id_padre_rama_sic,
                id_elemento_sic,
                id_ejemplar_sic AS id_filtro_sic,
                orden,
                tipo,
                nombre,
                descripcion
             FROM {$tabla}
             WHERE id_arbol_sic = %d
             ORDER BY
                id_padre_rama_sic ASC,
                orden ASC,
                id_rama_sic ASC",
            $id_arbol
        ),
        ARRAY_A
    );

    return $resultados ?: [];
}

/**
 * Obtiene todos los minerales WordPress asociados a los filtros
 * de un árbol en una única consulta SQL.
 *
 * Devuelve un array indexado por id_filtro_sic.
 */
function dsed_navegacion_obtener_minerales_arbol($id_arbol) {
    global $wpdb;

    $id_arbol = (int) $id_arbol;

    if ($id_arbol <= 0) {
        return [];
    }

    $navegacion = $wpdb->prefix . 'dsed_navegacion';
    $relaciones = $wpdb->prefix . 'dsed_filtro_relaciones';
    $posts = $wpdb->posts;
    $postmeta = $wpdb->postmeta;

    $resultados = $wpdb->get_results(
        $wpdb->prepare(
            "SELECT DISTINCT
                n.id_ejemplar_sic AS id_filtro_sic,
                p.ID AS post_id,
                p.post_title AS titulo,
                p.post_name AS slug,
                r.id_ejemplar_sic AS id_mineralgen
             FROM {$navegacion} n
             INNER JOIN {$relaciones} r
                ON r.id_filtro_sic = n.id_ejemplar_sic
               AND r.id_elemento_sic = 28
             INNER JOIN {$postmeta} pm
                ON pm.meta_key = '_dsed_id_mineralgen'
               AND CAST(pm.meta_value AS UNSIGNED) = r.id_ejemplar_sic
             INNER JOIN {$posts} p
                ON p.ID = pm.post_id
               AND p.post_type = 'mineral'
               AND p.post_status = 'publish'
             WHERE n.id_arbol_sic = %d
             ORDER BY
                n.id_ejemplar_sic ASC,
                p.post_title ASC,
                p.ID ASC",
            $id_arbol
        ),
        ARRAY_A
    );

    $por_filtro = [];

    foreach ($resultados ?: [] as $mineral) {

        $id_filtro = (int) $mineral['id_filtro_sic'];

        $mineral['post_id'] = (int) $mineral['post_id'];
        $mineral['id_mineralgen'] = (int) $mineral['id_mineralgen'];

        unset($mineral['id_filtro_sic']);

        if (!isset($por_filtro[$id_filtro])) {
            $por_filtro[$id_filtro] = [];
        }

        $por_filtro[$id_filtro][] = $mineral;
    }

    return $por_filtro;
}
