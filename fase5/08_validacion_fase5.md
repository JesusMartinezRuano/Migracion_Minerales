# FASE 5.8 — VALIDACIÓN FINAL DE LA FASE 5

## 1. Objetivo

La Fase 5 tiene como objetivo documentar y validar el modelo funcional de Minerales 2.0 y establecer su correspondencia con el modelo WordPress de destino, preservando árboles, ramas, filtros, relaciones, navegación y trazabilidad.

Las validaciones se han realizado directamente sobre la base de datos MariaDB de la migración.

## 2. Inventario validado

| Objeto | Registros |
|---|---:|
| Elementos | 32 |
| FilFiltros | 1.217 |
| PlaArbol | 102 |
| PlaRama | 1.940 |
| FilConFiltroArbol | 448 |
| FilConFiltroEjem | 21.797 |
| ConWeb | 1.250 |
| Archivos | 3.516 |
| Contenido | 73 |
| MineralGen | 152 |
| MineralPar | 2.901 |
| isRelEjem | 645 |
| isRelElem2Ejem | 21 |

## 3. Clasificación de árboles

Los 102 árboles funcionales se clasifican principalmente por el elemento asociado.

| Tipo | Árboles | Con ramas | Sin ramas |
|---|---:|---:|---:|
| Filtro | 66 | 62 | 4 |
| Menú / navegación | 31 | 26 | 5 |
| Foro | 5 | 2 | 3 |

Esta clasificación confirma que PlaArbol es una estructura transversal y no debe transformarse directamente en una única taxonomía WordPress.

## 4. Integridad de los árboles de filtros

Las consultas de validación identifican 66 árboles de tipo filtro y 1.102 ramas pertenecientes a dichos árboles.

| Validación | Resultado |
|---|---:|
| Ramas de árboles de filtro | 1.102 |
| Ramas con filtro válido | 1.102 |
| Ramas sin filtro | 0 |
| Ramas con padre | 433 |
| Padres inexistentes | 0 |

Todas las ramas de filtro analizadas tienen correspondencia con un registro de FilFiltros mediante IdEjemplar = IdFiltro.
## 5. Discrepancias de nombres

Se han identificado 6 discrepancias entre el nombre de una rama y el nombre del filtro asociado.

Estas discrepancias no se consideran errores de integridad. Pueden representar diferencias históricas, etiquetas contextuales, cambios de denominación o diferencias semánticas.

Por este motivo, la migración no debe utilizar el nombre como identificador ni corregir automáticamente estas diferencias.

## 6. Reutilización de filtros

Se han identificado 3 filtros utilizados en varios árboles y 5 filtros reutilizados en varias ramas dentro de un mismo árbol.

Esto demuestra que IdFiltro representa una identidad funcional independiente de la posición que ocupa una rama dentro de un árbol.

El modelo de migración debe conservar separadamente:

- PlaArbol: árbol funcional.
- PlaRama: posición contextual dentro del árbol.
- FilFiltros: identidad del filtro.
- FilConFiltroEjem: asociación del filtro con objetos.

Por tanto, no deben fusionarse ramas únicamente porque compartan IdFiltro o nombre.

## 7. Filtros sin objetos asociados

Se han identificado 196 filtros de FilFiltros que actualmente no tienen registros asociados en FilConFiltroEjem.

Estos registros deben conservarse durante la migración porque forman parte del modelo histórico y su ausencia de asociaciones no implica que puedan eliminarse automáticamente.

## 8. Caso especial: árbol 626

El árbol 626, Nombre del mineral, presenta 195 ramas y 195 filtros asociados.

Las 195 ramas tienen correspondencia con FilFiltros y todas disponen de asociaciones con objetos. Se registraron 1.601 asociaciones filtro-objeto, con un mínimo de 1 objeto, un máximo de 87 y una media aproximada de 8,21 objetos por filtro.

Este árbol constituye un ejemplo de estructura plana de filtros.

## 9. Caso especial: árbol 640

El árbol 640, Población, presenta 452 ramas.

Su estructura es jerárquica: 19 ramas raíz y 433 ramas con padre. No se han detectado padres inexistentes.

Se han identificado 5 filtros sin objetos asociados dentro de este árbol:

- Bisarri
- Cármenes
- Valladolid
- Sierra de los Filabres
- Peñamellera

Estos casos se conservan como situaciones válidas del sistema origen y no se eliminan durante la migración.
## 10. Modelo funcional confirmado

La evidencia obtenida confirma el siguiente modelo:

PLAARBOL
  | IdArbol
  v
PLARAMA
  | IdRama, IdPadre, Orden, Nombre
  | IdEjemplar = IdFiltro
  v
FILFILTROS
  | IdFiltro
  v
FILCONFILTROEJEM

Este modelo debe preservarse conceptualmente en WordPress, aunque su implementación física pueda utilizar CPT, taxonomías, metadatos y tablas relacionales específicas.

## 11. Criterios de migración

1. Los identificadores SIC se conservarán para garantizar trazabilidad.
2. Los nombres no se utilizarán como identificadores únicos.
3. Las ramas se conservarán independientemente de los filtros que reutilicen.
4. Los filtros reutilizados no se duplicarán artificialmente.
5. Las asociaciones filtro-objeto se conservarán como relaciones independientes.
6. Los árboles vacíos no se eliminarán durante la fase de análisis.
7. Las discrepancias detectadas se documentarán y no se corregirán automáticamente.
8. La navegación se mantendrá separada del modelo de filtros.
9. La estructura funcional deberá poder validarse posteriormente contra la base de datos origen.

## 12. Resultado de la validación

Resultado: VALIDACIÓN FUNCIONAL SUPERADA.

No se han detectado referencias huérfanas entre las ramas de los árboles de filtro y FilFiltros, ni padres inexistentes en la jerarquía de ramas de filtro analizada.

Las discrepancias y reutilizaciones encontradas han sido identificadas y documentadas como características del sistema origen.
## 13. Artefactos de la Fase 5

- fase5/01_modelo_funcional.md
- fase5/02_mapeo_sic_wordpress.md
- fase5/03_filtros_wordpress.md
- fase5/04_relaciones_wordpress.md
- fase5/05_navegacion_wordpress.md
- fase5/06_api_wordpress.md
- fase5/07_consultas_validacion.md
- fase5/08_validacion_fase5.md
- consultas/14_modelo_funcional.sql
- consultas/15_relaciones_wordpress.sql
- consultas/16_validacion_fase5.sql

## 14. Conclusión

La Fase 5 establece el modelo funcional necesario para continuar la migración de Minerales 2.0 a WordPress sin perder la semántica del sistema original.

La estructura de árboles, ramas, filtros y relaciones queda suficientemente caracterizada para abordar las siguientes fases de implementación y validación sobre WordPress.
