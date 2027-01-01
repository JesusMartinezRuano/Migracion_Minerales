<?php
/**
 * Plugin Name: DSED Minerales
 * Description: Estructura y migración del sistema DSED Minerales.
 * Version: 1.0.0
 * Author: DSED
 */

if (!defined("ABSPATH")) {
    exit;
}

require_once __DIR__ . "/includes/filtros-db.php";
require_once __DIR__ . "/includes/navegacion-db.php";
require_once __DIR__ . "/api/filtros-api.php";
require_once __DIR__ . "/api/navegacion-api.php";

/**
 * CPT Mineral
 */
function dsed_register_mineral_cpt() {

    $labels = [
        "name"                  => "Minerales",
        "singular_name"         => "Mineral",
        "menu_name"             => "Minerales",
        "name_admin_bar"        => "Mineral",
        "add_new"               => "Añadir nuevo",
        "add_new_item"          => "Añadir nuevo mineral",
        "edit_item"             => "Editar mineral",
        "new_item"              => "Nuevo mineral",
        "view_item"             => "Ver mineral",
        "search_items"          => "Buscar minerales",
        "not_found"             => "No se han encontrado minerales",
        "not_found_in_trash"    => "No hay minerales en la papelera",
        "all_items"             => "Todos los minerales",
    ];

    register_post_type("mineral", [
        "labels"             => $labels,
        "public"             => true,
        "show_ui"            => true,
        "show_in_menu"       => true,
        "show_in_rest"       => true,
        "has_archive"        => true,
        "rewrite"            => [
            "slug"       => "minerales",
            "with_front" => false,
        ],
        "supports"           => [
            "title",
            "editor",
            "thumbnail",
        ],
        "menu_position"      => 20,
        "menu_icon"          => "dashicons-database",
        "capability_type"    => "post",
        "map_meta_cap"       => true,
    ]);
}

add_action("init", "dsed_register_mineral_cpt");

/**
 * Activación del plugin.
 */
function dsed_minerales_activate() {
    dsed_register_mineral_cpt();
    flush_rewrite_rules();
}

register_activation_hook(__FILE__, "dsed_minerales_activate");

/**
 * Datos y frontend de Minerales.
 */
require_once __DIR__ . "/includes/mineral-db.php";
require_once __DIR__ . "/frontend/mineral.php";

/**
 * CSS propio del frontend de Minerales.
 *
 * El CSS pertenece al plugin, no al tema activo.
 */
function dsed_minerales_enqueue_frontend() {

    if (!is_singular('mineral')) {
        return;
    }

    wp_enqueue_style(
        'dsed-minerales',
        plugins_url(
            'frontend/mineral.css',
            __FILE__
        ),
        [],
        '1.0.0'
    );
}

add_action(
    'wp_enqueue_scripts',
    'dsed_minerales_enqueue_frontend'
);

/**
 * Plantilla independiente del tema para el índice de minerales.
 */
function dsed_minerales_archive_template($template) {

    if (!is_post_type_archive('mineral')) {
        return $template;
    }

    $plugin_template = plugin_dir_path(__FILE__) . 'frontend/archive-mineral.php';

    if (file_exists($plugin_template)) {
        return $plugin_template;
    }

    return $template;
}

add_filter(
    'template_include',
    'dsed_minerales_archive_template',
    99
);

