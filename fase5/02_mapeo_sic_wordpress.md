# FASE 5.2 — MAPEO SIC → WORDPRESS

## 1. Objetivo

Esta fase define la correspondencia entre los objetos funcionales identificados en el sistema Minerales 2.0/SIC y las estructuras utilizadas por WordPress.

El objetivo es establecer un mapeo explícito, trazable y validable entre origen y destino, evitando transformaciones irreversibles mientras no hayan sido comprobadas.

El mapeo distingue entre estructuras confirmadas durante la migración y mecanismos de WordPress propuestos para la reconstrucción funcional.

---

## 2. Principios de mapeo

El mapeo se basa en los siguientes principios:

1. Mantener la identificación del registro original siempre que sea posible.
2. No utilizar una taxonomía de WordPress para representar automáticamente cualquier estructura SIC.
3. Utilizar Custom Post Types cuando el objeto tenga entidad propia dentro del sistema.
4. Utilizar taxonomías únicamente cuando la estructura tenga comportamiento taxonómico real.
5. Utilizar tablas relacionales para relaciones complejas o muchos-a-muchos.
6. Mantener los ficheros multimedia dentro de la Media Library conservando su trazabilidad.
7. Mantener separados contenido, clasificación, relaciones y comportamiento funcional.

---

## 3. Mapeo general

| Objeto SIC | Función | Destino WordPress previsto | Tipo de implementación | Estado |
|---|---|---|---|---|
| Mineral | Información principal del mineral | CPT Mineral | Custom Post Type | A validar |
| Recurso | Recurso asociado | CPT Recurso | Custom Post Type | A validar |
| Ejemplar | Registro de ejemplar | CPT Ejemplar | Custom Post Type | A validar |
| Contenido Web | Contenido editorial | CPT Contenido Web | Custom Post Type | A validar |
| Documento | Documento asociado | CPT Documento / adjunto | WordPress | A validar |
| Fotografía | Imagen asociada | Media Library | Attachment | Migrado / validar relaciones |
| Filtro | Criterio funcional | Estructura relacional | Tabla específica / taxonomía según caso | A diseñar |
| Rama de filtro | Valor de filtro | Estructura relacional | Tabla específica | A diseñar |
| Relación | Asociación entre objetos | Relaciones WordPress | Tabla específica | A diseñar |
| Árbol funcional | Estructura jerárquica funcional | Modelo específico | Tabla / estructura específica | A diseñar |
| Navegación | Recorrido funcional | WordPress | Menús / páginas / lógica específica | A diseñar |

---

## 4. Mineral

El mineral constituye uno de los objetos principales del sistema.

El nombre del mineral fue identificado además como un árbol funcional específico del sistema original, correspondiente al `IdArbol = 626`.

Por tanto, el objeto Mineral no deberá reducirse a una simple categoría o término de taxonomía.

El destino WordPress previsto es un objeto con identidad propia, potencialmente implementado mediante un Custom Post Type.

La correspondencia definitiva deberá conservar:

- identificador de origen;
- nombre;
- datos descriptivos;
- relaciones;
- filtros asociados;
- fotografías;
- documentos;
- contenidos web;
- y demás información disponible en el origen.

---

## 5. Recurso

Los recursos constituyen objetos diferenciados dentro del sistema de origen.

Cuando un recurso tenga contenido propio y deba ser consultable individualmente, se contempla su representación mediante un Custom Post Type.

La implementación definitiva deberá comprobar los campos y relaciones existentes antes de crear la estructura final.

---

## 6. Ejemplar

Los ejemplares constituyen registros diferenciados de los minerales.

El modelo WordPress deberá permitir conservar su identidad y sus relaciones con minerales, recursos y otros objetos del sistema.

Se contempla inicialmente un Custom Post Type específico para Ejemplar, sujeto a validación del modelo físico y de los campos migrados.

---

## 7. Contenido Web

El Contenido Web representa información editorial o funcional relacionada con otros objetos del sistema.

No deberá tratarse únicamente como texto aislado, ya que las estructuras analizadas muestran relaciones con otros elementos.

Se contempla inicialmente un Custom Post Type específico para Contenido Web.

Las relaciones con minerales, fotografías, documentos y otros objetos deberán mantenerse mediante identificadores y estructuras relacionales.

---

## 8. Documentos

Los documentos deberán conservar tanto su fichero como la relación funcional con el objeto de origen.

Cuando el documento pueda representarse directamente como adjunto de WordPress se utilizará la Media Library.

Cuando exista información funcional propia que no pueda representarse adecuadamente mediante un attachment, se podrá utilizar un objeto específico y relacionarlo con el fichero.

La decisión definitiva dependerá del análisis de los documentos migrados y de sus relaciones.

---

## 9. Fotografías y multimedia

Las fotografías recuperadas durante las fases anteriores se integrarán en la Media Library de WordPress.

El attachment no debe considerarse suficiente por sí mismo para reconstruir el modelo funcional.

Será necesario conservar la relación entre la fotografía y los objetos SIC correspondientes.

Por tanto, la migración multimedia se considera formada por dos componentes:

1. fichero físico y attachment WordPress;
2. relación funcional con el objeto de origen.

---

## 10. Filtros

Los filtros no se convertirán automáticamente en taxonomías de WordPress.

La decisión dependerá de las características de cada filtro identificadas en Fase 4.

Se analizarán especialmente:

- cardinalidad;
- jerarquía;
- relaciones;
- selección múltiple;
- dependencia entre filtros;
- volumen de valores;
- comportamiento de consulta.

Los filtros complejos podrán requerir tablas relacionales específicas.

---

## 11. Árboles funcionales

Los árboles funcionales no se mapearán directamente a menús de WordPress.

La información identificada en Fase 4 demuestra que una rama puede contener identificador, padre, filtro, valor, orden y relaciones con elementos del sistema.

Por tanto, los árboles funcionales requieren una representación específica que permita conservar su estructura y comportamiento.

La implementación concreta se definirá en las fases de reconstrucción de filtros y relaciones.

---

## 12. Relaciones

Las relaciones entre objetos constituyen una capa independiente del contenido.

No deberán depender exclusivamente de títulos, slugs o coincidencias textuales.

La implementación deberá permitir representar relaciones muchos-a-muchos y conservar los identificadores de origen necesarios para su validación.

La estructura definitiva se definirá en `fase5/04_relaciones_wordpress.md`.

---

## 13. Trazabilidad SIC → WordPress

El mapeo deberá permitir identificar el origen de cada objeto migrado.

Como criterio general se conservarán, cuando estén disponibles:

- identificador SIC;
- identificador WordPress;
- tipo de objeto origen;
- tipo de objeto destino;
- relación entre ambos;
- información necesaria para reproducir o validar la migración.

La trazabilidad será utilizada posteriormente por las consultas de validación.

---

## 14. Criterio de implementación

Este documento define el mapeo funcional previsto, pero no implica que todas las estructuras indicadas estén implementadas actualmente en WordPress.

Las estructuras marcadas como `A validar` o `A diseñar` deberán comprobarse antes de realizar cambios estructurales en la instalación.

La implementación deberá realizarse de forma progresiva y reversible.
