<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * API REST de filtros DSED.
 */
function dsed_registrar_filtros_api() {

    register_rest_route('dsed/v1', '/filtros', [
        'methods'  => 'GET',
        'callback' => 'dsed_api_listar_filtros',
        'permission_callback' => '__return_true',
    ]);
}

/**
 * Listado completo de filtros y sus relaciones.
 *
 * Cada filtro conserva su IdFiltro original de SIC y
 * las relaciones con elemento y ejemplar.
 */
function dsed_api_listar_filtros() {
    global $wpdb;

    $tablas = dsed_filtros_tablas();

    $filtros = $wpdb->get_results(
        "SELECT
            id,
            id_filtro_sic,
            nombre,
            descripcion
         FROM {$tablas['filtros']}
         ORDER BY id_filtro_sic ASC",
        ARRAY_A
    );

    if ($filtros === null) {
        return new WP_Error(
            'dsed_filtros_db_error',
            'Error al consultar los filtros DSED.',
            ['status' => 500]
        );
    }

    if (!$filtros) {
        return [];
    }

    $relaciones = $wpdb->get_results(
        "SELECT
            id_filtro_sic,
            id_elemento_sic,
            id_ejemplar_sic
         FROM {$tablas['relaciones']}
         ORDER BY
            id_filtro_sic ASC,
            id_elemento_sic ASC,
            id_ejemplar_sic ASC",
        ARRAY_A
    );

    if ($relaciones === null) {
        return new WP_Error(
            'dsed_relaciones_db_error',
            'Error al consultar las relaciones de filtros DSED.',
            ['status' => 500]
        );
    }

    $por_filtro = [];

    foreach ($relaciones as $relacion) {
        $id_filtro = (int) $relacion['id_filtro_sic'];

        if (!isset($por_filtro[$id_filtro])) {
            $por_filtro[$id_filtro] = [];
        }

        $por_filtro[$id_filtro][] = [
            'id_elemento_sic' => (int) $relacion['id_elemento_sic'],
            'id_ejemplar_sic' => (int) $relacion['id_ejemplar_sic'],
        ];
    }

    foreach ($filtros as &$filtro) {
        $id_filtro = (int) $filtro['id_filtro_sic'];

        $filtro['id'] = (int) $filtro['id'];
        $filtro['id_filtro_sic'] = $id_filtro;
        $filtro['relaciones'] = $por_filtro[$id_filtro] ?? [];
    }

    unset($filtro);

    return $filtros;
}

add_action('rest_api_init', 'dsed_registrar_filtros_api');
