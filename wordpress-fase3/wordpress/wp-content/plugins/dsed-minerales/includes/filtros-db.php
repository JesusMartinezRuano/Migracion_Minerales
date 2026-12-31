<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Acceso a las tablas propias de filtros DSED.
 *
 * Modelo migrado desde SIC:
 *
 * wp_dsed_filtros
 *   └── id_filtro_sic
 *
 * wp_dsed_filtro_relaciones
 *   ├── id_filtro_sic
 *   ├── id_elemento_sic
 *   └── id_ejemplar_sic
 */
function dsed_filtros_tablas() {
    global $wpdb;

    return [
        'filtros'    => $wpdb->prefix . 'dsed_filtros',
        'relaciones' => $wpdb->prefix . 'dsed_filtro_relaciones',
    ];
}
