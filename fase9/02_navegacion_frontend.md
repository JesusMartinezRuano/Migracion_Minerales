# Fase 9.2 - Navegación frontend histórica

## Objetivo

Integrar en el frontend de WordPress la navegación histórica del árbol
640 (`Población`) reconstruido en Fase 8.

La navegación se implementa sobre el índice `/minerales/` y utiliza la
identidad histórica `id_rama_sic` para conservar exactamente las ramas
del sistema original.

## Implementación

La plantilla:

`wordpress-fase3/wordpress/wp-content/plugins/dsed-minerales/frontend/archive-mineral.php`

incorpora:

- navegación por las 19 raíces del árbol;
- navegación por las ramas hijas;
- breadcrumb de la ruta actual;
- identificación inequívoca mediante `id_rama_sic`;
- listado de minerales asociados directamente a cada rama;
- conservación de ramas históricas sin minerales;
- enlace de retorno al índice general;
- número de subramas y minerales asociados;
- acceso a la ficha WordPress de cada mineral.

La plantilla reutiliza la capa de datos implementada en Fase 8 y no
reconstruye las relaciones directamente desde las tablas históricas.

## Modelo de identidad

La identidad de una rama se basa exclusivamente en:

`id_rama_sic`

No se utiliza el nombre de la rama como identificador.

Esto permite conservar correctamente casos como:

- `Burguillos del Cerro` 7693
- `Burguillos del Cerro` 7992

aunque tengan el mismo nombre y pertenezcan a ramas históricas
diferentes.

## Datos del árbol 640

La API de Fase 8 proporciona:

- 452 ramas;
- 19 raíces;
- 444 ramas con minerales;
- 8 ramas sin minerales;
- 1.922 asociaciones MineralGen;
- 148 MineralGen distintos.
## Validación funcional

### Índice general

```text
/minerales/
HTTP 200
152 minerales
```

### Andalucía

```text
rama = 7497
HTTP 200
104 minerales
```

### Burguillos del Cerro 7693

```text
HTTP 200
7 minerales
```

### Valladolid 7619

```text
HTTP 200
0 minerales
```

La rama histórica sin minerales se mantiene visible y navegable.

### Burguillos del Cerro 7992

```text
HTTP 200
7 minerales
```

Los dos registros con el mismo nombre permanecen separados.

## Validación de asociaciones

Se compararon las asociaciones mostradas por el frontend con las
asociaciones devueltas por la API histórica.

Resultado:

```text
Andalucía 7497       104/104  True
Burguillos 7693        7/7   True
Valladolid 7619        0/0   True
Burguillos 7992        7/7   True

VALIDACIÓN COMPLETA: True
```
## Validación global

Se realizaron peticiones frontend a las 452 ramas del árbol 640 y se
comparó el número de `MineralGen` mostrado con el número de asociaciones
históricas de cada rama.

Resultado:

```text
TOTAL RAMAS: 452
CORRECTAS: 452
ERRORES: 0

VALIDACIÓN GLOBAL: True
```

## Conclusión

La navegación histórica del árbol 640 queda integrada en el frontend de
WordPress.

Las 452 ramas son accesibles individualmente, mantienen su identidad
histórica y muestran exactamente las asociaciones de minerales
correspondientes a cada rama.

No se han detectado errores de HTTP ni discrepancias en las asociaciones
durante la validación completa de las 452 ramas.
