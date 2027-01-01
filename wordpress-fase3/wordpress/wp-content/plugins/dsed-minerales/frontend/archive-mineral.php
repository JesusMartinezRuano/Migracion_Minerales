<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Índice frontend de minerales DSED.
 *
 * Incluye la navegación histórica del árbol 640 (Población).
 *
 * La identidad de cada rama se conserva mediante id_rama_sic.
 */

$id_arbol = 640;

$ramas = dsed_navegacion_obtener_ramas($id_arbol);

$minerales_por_filtro =
    dsed_navegacion_obtener_minerales_arbol($id_arbol);

/*
 * Índice de ramas por id_rama_sic.
 */
$ramas_por_id = [];

foreach ($ramas as $rama) {
    $ramas_por_id[(int) $rama['id_rama_sic']] = $rama;
}

/*
 * Árbol de hijos.
 */
$hijos_por_padre = [];

foreach ($ramas as $rama) {

    $padre = (int) $rama['id_padre_rama_sic'];
    $id_rama = (int) $rama['id_rama_sic'];

    if (!isset($hijos_por_padre[$padre])) {
        $hijos_por_padre[$padre] = [];
    }

    $hijos_por_padre[$padre][] = $id_rama;
}

/*
 * Las ramas ya vienen ordenadas desde la capa de datos.
 */

/*
 * Rama seleccionada.
 *
 * Se utiliza exclusivamente id_rama_sic.
 */
$rama_seleccionada = isset($_GET['rama'])
    ? absint(wp_unslash($_GET['rama']))
    : 0;

$rama_actual = null;

if (
    $rama_seleccionada > 0 &&
    isset($ramas_por_id[$rama_seleccionada])
) {
    $rama_actual = $ramas_por_id[$rama_seleccionada];
}

/*
 * Ramas raíz del árbol.
 */
$raices = $hijos_por_padre[0] ?? [];

/*
 * Hijos de la rama actual.
 */
$hijos_actuales = [];

if ($rama_actual) {
    $id_rama_actual = (int) $rama_actual['id_rama_sic'];
    $hijos_actuales = $hijos_por_padre[$id_rama_actual] ?? [];
}

/*
 * Minerales asociados directamente a la rama actual.
 *
 * La asociación se realiza mediante id_filtro_sic, que es la identidad
 * histórica del filtro utilizado por la rama.
 */
$minerales_rama = [];

if ($rama_actual) {

    $id_filtro = (int) $rama_actual['id_filtro_sic'];

    $minerales_rama =
        $minerales_por_filtro[$id_filtro] ?? [];
}

/*
 * URL base del índice.
 */
$url_minerales = get_post_type_archive_link('mineral');

if (!$url_minerales) {
    $url_minerales = home_url('/minerales/');
}

/*
 * Si no hay rama seleccionada, mantenemos el índice general de los
 * 152 minerales.
 */
$minerales = null;

if (!$rama_actual) {

    $minerales = new WP_Query([
        'post_type'      => 'mineral',
        'post_status'    => 'publish',
        'posts_per_page' => -1,
        'orderby'        => 'title',
        'order'          => 'ASC',
    ]);
}

?>
<!doctype html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>
        <?php
        echo esc_html(
            $rama_actual
                ? $rama_actual['nombre'] . ' - Minerales'
                : 'Minerales'
        );
        ?>
    </title>
    <?php wp_head(); ?>
</head>

<body class="dsed-minerales-page">

<main class="dsed-minerales-archive">

    <header class="dsed-minerales-archive__header">

        <h1 class="dsed-minerales-archive__title">
            <?php
            echo esc_html(
                $rama_actual
                    ? $rama_actual['nombre']
                    : 'Minerales'
            );
            ?>
        </h1>

        <?php if ($rama_actual) : ?>

            <p class="dsed-minerales-archive__tree">
                Población
            </p>

            <?php if (!empty($rama_actual['descripcion'])) : ?>

                <p class="dsed-minerales-archive__description">
                    <?php echo esc_html($rama_actual['descripcion']); ?>
                </p>

            <?php endif; ?>

        <?php else : ?>

            <p class="dsed-minerales-archive__count">
                152 minerales
            </p>

        <?php endif; ?>

    </header>

    <nav class="dsed-minerales-navigation"
         aria-label="Navegación por población">

        <h2 class="dsed-minerales-navigation__title">
            Población
        </h2>

        <?php if ($rama_actual) : ?>

            <p class="dsed-minerales-navigation__back">
                <a href="<?php echo esc_url($url_minerales); ?>">
                    Todas las poblaciones
                </a>
            </p>

            <?php
            /*
             * Construcción del camino hacia la raíz.
             */
            $camino = [];
            $id_camino = (int) $rama_actual['id_rama_sic'];

            while (
                $id_camino > 0 &&
                isset($ramas_por_id[$id_camino])
            ) {
                $rama_camino = $ramas_por_id[$id_camino];
                $camino[] = $rama_camino;
                $id_camino =
                    (int) $rama_camino['id_padre_rama_sic'];
            }

            $camino = array_reverse($camino);
            ?>

            <?php if (count($camino) > 1) : ?>

                <div class="dsed-minerales-navigation__breadcrumb">

                    <a href="<?php echo esc_url($url_minerales); ?>">
                        Población
                    </a>

                    <?php foreach ($camino as $indice => $rama_camino) : ?>

                        <span aria-hidden="true"> / </span>

                        <?php if ($indice === count($camino) - 1) : ?>

                            <span>
                                <?php
                                echo esc_html(
                                    $rama_camino['nombre']
                                );
                                ?>
                            </span>

                        <?php else : ?>

                            <a href="<?php
                                echo esc_url(
                                    add_query_arg(
                                        'rama',
                                        (int) $rama_camino['id_rama_sic'],
                                        $url_minerales
                                    )
                                );
                            ?>">
                                <?php
                                echo esc_html(
                                    $rama_camino['nombre']
                                );
                                ?>
                            </a>

                        <?php endif; ?>

                    <?php endforeach; ?>

                </div>

            <?php endif; ?>

        <?php endif; ?>

        <?php
        $ramas_mostrar = $rama_actual
            ? $hijos_actuales
            : $raices;
        ?>

        <?php if (!empty($ramas_mostrar)) : ?>

            <ul class="dsed-minerales-navigation__list">

                <?php foreach ($ramas_mostrar as $id_rama) : ?>

                    <?php
                    $rama = $ramas_por_id[$id_rama];

                    $url_rama = add_query_arg(
                        'rama',
                        (int) $rama['id_rama_sic'],
                        $url_minerales
                    );

                    $id_filtro =
                        (int) $rama['id_filtro_sic'];

                    $cantidad_minerales =
                        count(
                            $minerales_por_filtro[$id_filtro] ?? []
                        );

                    $cantidad_hijos =
                        count(
                            $hijos_por_padre[
                                (int) $rama['id_rama_sic']
                            ] ?? []
                        );
                    ?>

                    <li class="dsed-minerales-navigation__item">

                        <a href="<?php echo esc_url($url_rama); ?>">
                            <?php echo esc_html($rama['nombre']); ?>
                        </a>

                        <span class="dsed-minerales-navigation__meta">

                            <?php if ($cantidad_hijos > 0) : ?>
                                <?php
                                echo esc_html(
                                    sprintf(
                                        '%d subramas',
                                        $cantidad_hijos
                                    )
                                );
                                ?>
                            <?php endif; ?>

                            <?php if ($cantidad_minerales > 0) : ?>

                                <?php if ($cantidad_hijos > 0) : ?>
                                    ·
                                <?php endif; ?>

                                <?php
                                echo esc_html(
                                    sprintf(
                                        '%d minerales',
                                        $cantidad_minerales
                                    )
                                );
                                ?>

                            <?php endif; ?>

                        </span>

                    </li>

                <?php endforeach; ?>

            </ul>

        <?php elseif ($rama_actual) : ?>

            <p class="dsed-minerales-navigation__empty">
                Esta población no tiene subramas.
            </p>

        <?php endif; ?>

    </nav>

    <?php if ($rama_actual) : ?>

        <section class="dsed-minerales-archive__results">

            <header>
                <h2>
                    Minerales de
                    <?php echo esc_html($rama_actual['nombre']); ?>
                </h2>

                <p>
                    <?php
                    echo esc_html(
                        sprintf(
                            '%d minerales asociados directamente',
                            count($minerales_rama)
                        )
                    );
                    ?>
                </p>
            </header>

            <?php if (!empty($minerales_rama)) : ?>

                <div class="dsed-minerales-archive__list">

                    <?php foreach ($minerales_rama as $mineral) : ?>

                        <article class="dsed-mineral-card">

                            <h3 class="dsed-mineral-card__title">
                                <a href="<?php
                                    echo esc_url(
                                        get_permalink(
                                            (int) $mineral['post_id']
                                        )
                                    );
                                ?>">
                                    <?php
                                    echo esc_html(
                                        $mineral['titulo']
                                    );
                                    ?>
                                </a>
                            </h3>

                            <div class="dsed-mineral-card__id">
                                MineralGen:
                                <?php
                                echo esc_html(
                                    (int) $mineral['id_mineralgen']
                                );
                                ?>
                            </div>

                        </article>

                    <?php endforeach; ?>

                </div>

            <?php else : ?>

                <p class="dsed-minerales-archive__empty">
                    No se han encontrado minerales asociados
                    directamente a esta población.
                </p>

            <?php endif; ?>

        </section>

    <?php elseif ($minerales && $minerales->have_posts()) : ?>

        <section class="dsed-minerales-archive__results">

            <header>
                <h2>Todos los minerales</h2>
            </header>

            <div class="dsed-minerales-archive__list">

                <?php while ($minerales->have_posts()) : $minerales->the_post(); ?>

                    <article class="dsed-mineral-card">

                        <h2 class="dsed-mineral-card__title">
                            <a href="<?php the_permalink(); ?>">
                                <?php the_title(); ?>
                            </a>
                        </h2>

                        <?php
                        $id_mineralgen = (int) get_post_meta(
                            get_the_ID(),
                            '_dsed_id_mineralgen',
                            true
                        );
                        ?>

                        <?php if ($id_mineralgen > 0) : ?>

                            <div class="dsed-mineral-card__id">
                                MineralGen:
                                <?php
                                echo esc_html($id_mineralgen);
                                ?>
                            </div>

                        <?php endif; ?>

                    </article>

                <?php endwhile; ?>

            </div>

        </section>

    <?php else : ?>

        <p class="dsed-minerales-archive__empty">
            No se han encontrado minerales.
        </p>

    <?php endif; ?>

</main>

<?php

if ($minerales) {
    wp_reset_postdata();
}

wp_footer();

?>

</body>
</html>
