# Fase 7.4 - Validación del frontend independiente del tema

## Objetivo

Comprobar que la funcionalidad específica de DSED Minerales está implementada en el plugin `dsed-minerales` y no depende del tema activo de WordPress.

La prueba se realiza cambiando temporalmente el tema de WordPress y verificando que la ficha de un mineral continúa mostrando los datos históricos, relaciones y fotografías migradas.

## Estado inicial

Tema activo:

- `twentytwentyfive`

Commit de implementación:

- `40a6ac4` - Fase 7: integrar frontend de minerales independiente del tema

## Prueba con Twenty Twenty-Four

Se modificaron temporalmente las opciones:

- `stylesheet = twentytwentyfour`
- `template = twentytwentyfour`

Resultados:

- Página principal: HTTP 200
- Archivo de minerales: HTTP 200
- Ficha `/minerales/oro/`: HTTP 200
- Datos específicos del mineral presentes
- 10 imágenes de ejemplares presentes
- Referencias al frontend `dsed-mineral`: 34

Elementos comprobados en la ficha:

- Fórmula
- Clasificación
- Aplicación
- Dureza
- Etimología
- Peso específico
- Variedades
- Yacimiento
- Ejemplares
- Fotografías

## Restauración del tema

Se restauraron las opciones:

- `stylesheet = twentytwentyfive`
- `template = twentytwentyfive`

Resultados posteriores:

- Ficha `/minerales/oro/`: HTTP 200
- 10 imágenes de ejemplares
- 34 referencias `dsed-mineral`

## Conclusión

La prueba confirma que la funcionalidad específica de DSED Minerales está implementada en el plugin y no en el tema.

El cambio de `Twenty Twenty-Five` a `Twenty Twenty-Four` no impidió:

- visualizar las fichas de minerales;
- recuperar los datos históricos;
- recuperar las relaciones MineralGen-MineralPar;
- localizar las fotografías mediante `IdArchivo`;
- renderizar las fotografías migradas.

Por tanto, el tema queda desacoplado de la lógica específica de DSED Minerales.

El tema proporciona la presentación general de WordPress, mientras que el plugin proporciona la funcionalidad específica de la aplicación.

## Estado

**VALIDADO**
