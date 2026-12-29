# Navegación SIC 2.0: PlaArbol y PlaRama

## Modelo

```text
PlaArbol = árbol/menú
PlaRama  = aparición de un elemento dentro del árbol
```

`PlaRama` contiene `IdRama`, `IdPadre`, `IdArbol`, `IdElemento`, `IdEjemplar`, `Tipo`, `Orden`, `Nombre` y `Descripcion`.

## Reutilización

Se identificaron:

- 605 posiciones de ConWeb.
- 481 ConWeb distintos.
- 22 árboles con ConWeb.
- 188 referencias distintas de padre.

Distribución de apariciones:

- 378 ConWeb aparecen una vez.
- 86 aparecen dos veces.
- 13 aparecen tres veces.
- 4 aparecen cuatro veces.

Por tanto no debe imponerse:

```text
(IdArbol, IdEjemplar) UNIQUE
```

## Nodos estructurales

`IdElemento = 0` representa nodos estructurales.

Pueden ser padres de otros nodos y tienen nombre propio.

Un contenido puede incluso actuar como padre de nodos estructurales.

## Tipo

`Tipo` es propiedad de la rama, no del contenido. Una misma entidad puede aparecer con diferentes valores.

## Árboles municipales

Las parejas 607/676, 636/678, 635/680 y 643/681 muestran reorganizaciones de navegación. El contenido se reutiliza, pero cambian padre y orden.

## WordPress

No utilizar `post_parent` como sustituto único.

Debe conservarse una capa propia de navegación con:

- árbol SIC;
- rama SIC;
- padre;
- orden;
- tipo;
- elemento;
- ejemplar.
