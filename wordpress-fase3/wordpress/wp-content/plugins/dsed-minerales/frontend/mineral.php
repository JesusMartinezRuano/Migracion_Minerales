<?php

if (!defined('ABSPATH')) {
    exit;
}

/**
 * Renderizado independiente del tema de la ficha de un mineral.
 */
function dsed_render_mineral_frontend($content) {

    if (
        !is_singular('mineral') ||
        !in_the_loop() ||
        !is_main_query()
    ) {
        return $content;
    }

    $post_id = get_the_ID();

    $id_mineralgen = (int) get_post_meta(
        $post_id,
        '_dsed_id_mineralgen',
        true
    );

    if ($id_mineralgen <= 0) {
        return $content;
    }

    $mineral = dsed_mineral_obtener_datos($id_mineralgen);
    $ejemplares = dsed_mineral_obtener_ejemplares($id_mineralgen);

    if (!$mineral) {
        return $content;
    }

    ob_start();
    ?>

    <article class="dsed-mineral">

        <header class="dsed-mineral__header">
            <h1 class="dsed-mineral__title">
                <?php echo esc_html($mineral['Titulo']); ?>
            </h1>

            <?php if (!empty($mineral['name'])) : ?>
                <p class="dsed-mineral__name">
                    <?php echo esc_html($mineral['name']); ?>
                </p>
            <?php endif; ?>
        </header>

        <section class="dsed-mineral__datos">

            <?php
            $campos = [
                'Formula'       => 'Fórmula',
                'Clasificacion' => 'Clasificación',
                'Aplicacion'    => 'Aplicación',
                'peso'          => 'Peso específico',
                'Dureza'        => 'Dureza',
                'Etimologia'    => 'Etimología',
                'Variedades'    => 'Variedades',
                'Yacimiento'    => 'Yacimiento',
            ];
            ?>

            <?php foreach ($campos as $campo => $etiqueta) : ?>

                <?php if ($mineral[$campo] !== null && $mineral[$campo] !== '') : ?>

                    <div class="dsed-mineral__campo">

                        <h2 class="dsed-mineral__label">
                            <?php echo esc_html($etiqueta); ?>
                        </h2>

                        <div class="dsed-mineral__valor">
                            <?php
                            echo wp_kses_post(
                                wpautop($mineral[$campo])
                            );
                            ?>
                        </div>

                    </div>

                <?php endif; ?>

            <?php endforeach; ?>

        </section>

        <?php if (!empty($mineral['Descripcion'])) : ?>

            <section class="dsed-mineral__descripcion">

                <h2>Descripción</h2>

                <?php
                echo wp_kses_post(
                    wpautop($mineral['Descripcion'])
                );
                ?>

            </section>

        <?php endif; ?>


        <?php if ($ejemplares) : ?>

            <section class="dsed-mineral__ejemplares">

                <h2>Ejemplares</h2>

                <div class="dsed-mineral__galeria">

                    <?php foreach ($ejemplares as $ejemplar) : ?>

                        <?php
                        $attachment = null;

                        if (!empty($ejemplar['Foto'])) {
                            $attachment = dsed_mineral_obtener_attachment(
                                $ejemplar['Foto']
                            );
                        }

                        $attachment_id = $attachment
                            ? (int) $attachment['ID']
                            : 0;
                        ?>

                        <article class="dsed-ejemplar">

                            <?php if ($attachment_id) : ?>

                                <figure class="dsed-ejemplar__imagen">

                                    <?php
                                    echo wp_get_attachment_image(
                                        $attachment_id,
                                        'large',
                                        false,
                                        [
                                            'loading' => 'lazy',
                                            'alt' => $ejemplar['Titulo']
                                                ?: $mineral['Titulo'],
                                        ]
                                    );
                                    ?>

                                </figure>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['Titulo'])) : ?>

                                <h3>
                                    <?php echo esc_html($ejemplar['Titulo']); ?>
                                </h3>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['Lugar'])) : ?>

                                <p>
                                    <strong>Lugar:</strong>
                                    <?php echo esc_html($ejemplar['Lugar']); ?>
                                </p>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['Procedencia'])) : ?>

                                <p>
                                    <strong>Procedencia:</strong>
                                    <?php echo esc_html($ejemplar['Procedencia']); ?>
                                </p>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['AutorFoto'])) : ?>

                                <p>
                                    <strong>Autor:</strong>
                                    <?php echo esc_html($ejemplar['AutorFoto']); ?>
                                </p>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['FecFoto'])) : ?>

                                <p>
                                    <strong>Fecha:</strong>
                                    <?php
                                    echo esc_html(
                                        wp_date(
                                            get_option('date_format'),
                                            strtotime($ejemplar['FecFoto'])
                                        )
                                    );
                                    ?>
                                </p>

                            <?php endif; ?>

                            <?php if (!empty($ejemplar['SicResumen'])) : ?>

                                <p>
                                    <?php echo esc_html($ejemplar['SicResumen']); ?>
                                </p>

                            <?php endif; ?>

                        </article>

                    <?php endforeach; ?>

                </div>

            </section>

        <?php endif; ?>

    </article>

    <?php

    return ob_get_clean();
}

add_filter(
    'the_content',
    'dsed_render_mineral_frontend',
    20
);
