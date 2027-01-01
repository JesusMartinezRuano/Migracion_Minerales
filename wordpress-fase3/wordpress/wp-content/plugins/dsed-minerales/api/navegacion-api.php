<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * API REST de navegación DSED.
 *
 * Ejemplo:
 *
 * GET /wp-json/dsed/v1/navegacion/640
 *
 * El árbol 640 corresponde a Población.
 */
function dsed_registrar_navegacion_api() {

    register_rest_route('dsed/v1', '/navegacion/(?P<id_arbol>[0-9]+)', [
        'methods'  => 'GET',
        'callback' => 'dsed_api_obtener_navegacion',
        'permission_callback' => '__return_true',
    ]);
}

/**
 * Devuelve la navegación completa de un árbol.
 */
function dsed_api_obtener_navegacion(WP_REST_Request $request) {

    $id_arbol = (int) $request['id_arbol'];

    if ($id_arbol <= 0) {
        return new WP_Error(
            'dsed_arbol_invalido',
            'El identificador del árbol no es válido.',
            ['status' => 400]
        );
    }

    $ramas = dsed_navegacion_obtener_ramas($id_arbol);

    if (!$ramas) {
        return [
            'arbol'  => $id_arbol,
            'ramas'  => [],
            'total'  => 0,
        ];
    }

    /*
     * Recuperamos todos los minerales del árbol en una única
     * consulta SQL y los agrupamos por filtro.
     */
    $minerales_por_filtro =
        dsed_navegacion_obtener_minerales_arbol($id_arbol);

    foreach ($ramas as &$rama) {

        $rama['id'] = (int) $rama['id'];
        $rama['id_arbol_sic'] = (int) $rama['id_arbol_sic'];
        $rama['id_rama_sic'] = (int) $rama['id_rama_sic'];
        $rama['id_padre_rama_sic'] = (int) $rama['id_padre_rama_sic'];
        $rama['id_elemento_sic'] = (int) $rama['id_elemento_sic'];
        $rama['id_filtro_sic'] = (int) $rama['id_filtro_sic'];
        $rama['orden'] = (int) $rama['orden'];
        $rama['tipo'] = (int) $rama['tipo'];

        $rama['minerales'] =
            $minerales_por_filtro[$rama['id_filtro_sic']] ?? [];
    }

    unset($rama);

    return [
        'arbol'  => $id_arbol,
        'ramas'  => $ramas,
        'total'  => count($ramas),
    ];
}

add_action(
    'rest_api_init',
    'dsed_registrar_navegacion_api'
);
