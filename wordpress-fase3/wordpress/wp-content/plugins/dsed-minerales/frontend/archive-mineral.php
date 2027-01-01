<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Índice frontend de minerales DSED.
 *
 * Esta plantilla pertenece al plugin y no depende del tema activo.
 */

$minerales = new WP_Query([
    'post_type'      => 'mineral',
    'post_status'    => 'publish',
    'posts_per_page' => -1,
    'orderby'        => 'title',
    'order'          => 'ASC',
]);

?>
<!doctype html>
<html <?php language_attributes(); ?>>
<head>
    <meta charset="<?php bloginfo('charset'); ?>">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Minerales</title>
    <?php wp_head(); ?>
</head>

<body class="dsed-minerales-page">

<main class="dsed-minerales-archive">

    <header class="dsed-minerales-archive__header">
        <h1 class="dsed-minerales-archive__title">
            Minerales
        </h1>

        <p class="dsed-minerales-archive__count">
            <?php
            echo esc_html(
                sprintf(
                    '%d minerales',
                    (int) $minerales->found_posts
                )
            );
            ?>
        </p>
    </header>

    <?php if ($minerales->have_posts()) : ?>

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

                    if ($id_mineralgen > 0) :
                    ?>

                        <div class="dsed-mineral-card__id">
                            MineralGen: <?php echo esc_html($id_mineralgen); ?>
                        </div>

                    <?php endif; ?>

                </article>

            <?php endwhile; ?>

        </div>

    <?php else : ?>

        <p class="dsed-minerales-archive__empty">
            No se han encontrado minerales.
        </p>

    <?php endif; ?>

</main>

<?php

wp_reset_postdata();

wp_footer();

?>
</body>
</html>
