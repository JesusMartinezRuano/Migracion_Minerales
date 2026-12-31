# FASE 5.3 — FILTROS WORDPRESS

## 1. Objetivo

Esta fase define cómo se reconstruirán en WordPress los filtros funcionales identificados en el sistema Minerales 2.0/SIC.

El objetivo es conservar el significado funcional de los filtros originales y permitir consultas equivalentes desde WordPress.

Los filtros no se transformarán automáticamente en taxonomías. Cada estructura se implementará según su comportamiento real en el sistema de origen.

---

## 2. Modelo funcional del filtro

El modelo distingue tres niveles:

### Filtro

Define el criterio general utilizado para seleccionar información.

### Rama o valor

Representa un valor concreto dentro del filtro.

### Asociación

Representa la relación entre una rama del filtro y uno o varios objetos funcionales.

La estructura puede representarse conceptualmente como:

```text
Filtro
 └── Rama / Valor
      └── Objetos relacionados
```

---

## 3. Tipos de filtros

Los filtros identificados se clasificarán según su comportamiento.

### 3.1 Filtro simple

Contiene valores independientes sin jerarquía funcional.

Puede ser candidato a una taxonomía de WordPress si su comportamiento es compatible con una taxonomía.

### 3.2 Filtro jerárquico

Contiene ramas con relaciones padre-hijo.

No deberá convertirse automáticamente en una taxonomía, ya que puede contener información funcional adicional.

### 3.3 Filtro relacional

Su valor determina un conjunto de objetos relacionados mediante asociaciones específicas.

Estos filtros requieren normalmente una estructura relacional.

### 3.4 Filtro compuesto

Combina varios criterios o depende de otros filtros.

Deberá conservarse la posibilidad de realizar consultas combinadas.

---

## 4. Árboles de filtros

Los árboles de filtros identificados en Fase 4 deberán conservar:

- identificador del árbol;
- identificador de la rama;
- identificador del padre;
- identificador del filtro;
- valor;
- orden;
- relaciones con elementos.

Estos datos permiten reconstruir la estructura jerárquica y no únicamente la lista de valores.

---

## 5. Árbol Nombre del mineral

En Fase 4 se identificó el árbol funcional `Nombre del mineral`, con `IdArbol = 626`.

Este árbol contiene ramas correspondientes a nombres de minerales y presenta información adicional sobre los elementos y relaciones asociados a cada rama.

Por tanto, el árbol debe considerarse parte del modelo funcional y no únicamente una lista de términos.

La consulta por nombre de mineral deberá poder utilizar tanto la identificación del mineral como la información funcional asociada a la rama correspondiente.

---

## 6. Población

La población constituye un ejemplo de filtro con información territorial.

El análisis realizado en Fase 4 identificó valores de población y relaciones con elementos del sistema.

Cuando exista estructura provincial, municipal o jerárquica equivalente, esta deberá conservarse en el modelo.

No se asumirá que una población debe convertirse directamente en una categoría de WordPress.

La implementación deberá permitir consultar los objetos relacionados con una población y combinar este criterio con otros filtros.

---

## 7. Implementación WordPress

La implementación deberá utilizar el mecanismo más adecuado para cada filtro.

Se contemplan tres mecanismos principales:

### Taxonomías

Para clasificaciones simples y estables cuyo comportamiento sea compatible con WordPress.

### Post Meta

Para atributos simples asociados directamente a un objeto cuando no sea necesario mantener una estructura relacional compleja.

### Tablas relacionales

Para filtros con relaciones muchos-a-muchos, jerarquías complejas, grandes volúmenes o comportamiento específico.

La elección deberá justificarse individualmente.

---

## 8. Modelo relacional propuesto

Para los filtros complejos se contempla una estructura conceptual equivalente a:

```text
Filtro
 ├── id
 ├── nombre
 └── tipo

Rama
 ├── id
 ├── filtro_id
 ├── padre_id
 ├── valor
 └── orden

Relación
 ├── rama_id
 ├── tipo_objeto
 └── objeto_id
```

Esta estructura es conceptual y no implica todavía la creación física de estas tablas.

---

## 9. Consultas combinadas

WordPress deberá poder combinar diferentes criterios de filtrado.

Por ejemplo:

```text
Mineral = CUARZO
+ Población = X
+ Filtro B = Y
```

La consulta deberá resolver las asociaciones existentes y devolver los objetos que cumplen los criterios seleccionados.

No deberá depender exclusivamente de búsquedas textuales sobre títulos o contenidos.

---

## 10. Valores sin correspondencia

Los valores de los filtros que no tengan todavía correspondencia en WordPress no deberán eliminarse.

Deberán mantenerse identificados para su posterior reconciliación.

Se distinguirán al menos:

- valor migrado;
- valor pendiente;
- valor sin correspondencia;
- valor duplicado;
- valor con relación incompleta.

---

## 11. Validación de filtros

La validación deberá comprobar:

- número de filtros;
- número de ramas;
- valores;
- jerarquía;
- orden;
- relaciones;
- objetos asociados;
- resultados de consultas.

Las consultas de validación se documentarán en `consultas/16_validacion_fase5.sql`.

---

## 12. Criterio de éxito

La reconstrucción de filtros se considerará válida cuando WordPress pueda reproducir las selecciones funcionales relevantes del sistema original y los resultados puedan compararse mediante consultas reproducibles.

La implementación no deberá perder ramas, valores ni relaciones por simplificar el modelo original.

## 13. Evidencias obtenidas en la base de datos

La validación de la base de datos confirma que el nombre del filtro no puede utilizarse como identificador funcional.

### 13.1. Correspondencia PlaRama → FilFiltros

En los árboles de tipo filtro (`PlaArbol.IdElemento = 2`), las ramas con contenido utilizan `PlaRama.IdEjemplar` como referencia a `FilFiltros.IdFiltro`. Esta correspondencia se mantiene incluso cuando `PlaRama.Nombre` y `FilFiltros.Nombre` no coinciden.

Se detectaron 6 discrepancias nominales. Cinco tienen objetos asociados y una no. Entre ellas existen diferencias de etiqueta, cambios semánticos, diferencias históricas y singular/plural. No se deben corregir automáticamente durante la migración.

### 13.2. Nombres de filtro no únicos

La tabla `FilFiltros` contiene nombres reutilizados por varios `IdFiltro`. Por ejemplo, `Noticias` aparece con 6 identificadores distintos, `Destacados` con 4 y `Visible` con 4. Por tanto, `FilFiltros.Nombre` es un atributo descriptivo y no una clave.

### 13.3. Reutilización de filtros en varios árboles

Se comprobó que un mismo `IdFiltro` puede aparecer en diferentes árboles. Los filtros 697, 698 y 699 aparecen tanto en el árbol 633 `Colección` como en el árbol 657 `Museos y colecciones`.

### 13.4. Reutilización de filtros dentro del mismo árbol

También existen casos en los que un mismo `IdFiltro` aparece en varias ramas del mismo árbol. En el árbol 640 `Población`, los filtros 1166, 1222, 1407 y 1451 aparecen en dos ramas distintas cada uno. Las ramas presentan diferentes padres y órdenes.

### 13.5. Asociaciones de los filtros

Las ramas que reutilizan un mismo `IdFiltro` comparten las asociaciones almacenadas en `FilConFiltroEjem`. Por ejemplo, el filtro 1166 tiene 18 asociaciones y aparece en dos ramas del árbol Población.

### 13.6. Regla de migración

La identidad funcional debe conservarse mediante identificadores, no mediante nombres. El modelo debe mantener separadas las entidades `PlaArbol`, `PlaRama`, `FilFiltros` y `FilConFiltroEjem`.
