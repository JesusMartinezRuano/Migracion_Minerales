# FASE 5.6 — API WORDPRESS

## 1. Objetivo

Esta fase define la API funcional necesaria para exponer en WordPress los datos y relaciones reconstruidos durante la migración de Minerales 2.0/SIC.

El objetivo es separar la capa de datos y lógica funcional de la presentación y permitir que las consultas puedan ser utilizadas por páginas, bloques, JavaScript u otros consumidores.

La API deberá respetar el modelo funcional definido en las fases anteriores.

---

## 2. Principios de la API

La API deberá cumplir los siguientes principios:

- utilizar identificadores estables;
- mantener trazabilidad con SIC;
- devolver relaciones cuando sean necesarias para la funcionalidad;
- permitir consultas filtradas;
- evitar depender de búsquedas textuales cuando exista una relación estructurada;
- mantener una separación clara entre datos y presentación;
- permitir validar los resultados mediante consultas reproducibles.

---

## 3. Tipos de recursos

La API podrá exponer los principales objetos funcionales del sistema:

- minerales;
- recursos;
- ejemplares;
- contenidos web;
- documentos;
- fotografías y multimedia;
- filtros;
- ramas de filtros;
- árboles funcionales;
- relaciones;
- navegación.

La exposición concreta de cada recurso dependerá de las necesidades funcionales de la aplicación.
---

## 4. API de minerales

El recurso Mineral deberá permitir obtener como mínimo:

- identificador WordPress;
- identificador SIC cuando exista;
- nombre;
- datos principales;
- relaciones;
- multimedia relacionada;
- filtros aplicables;
- recursos y ejemplares relacionados.

Conceptualmente:

```text
/wp-json/minerales/v1/minerales
/wp-json/minerales/v1/minerales/{id}
```

Las rutas anteriores representan una propuesta conceptual y no implican todavía que esos endpoints existan.

---

## 5. API de recursos y ejemplares

Los recursos y ejemplares podrán exponerse mediante endpoints específicos.

```text
/wp-json/minerales/v1/recursos
/wp-json/minerales/v1/recursos/{id}
/wp-json/minerales/v1/ejemplares
/wp-json/minerales/v1/ejemplares/{id}
```

Cuando exista una relación con un mineral, la API deberá permitir obtener dicha asociación.

---

## 6. API de contenidos web

Los contenidos web podrán consultarse mediante:

```text
/wp-json/minerales/v1/contenidos
/wp-json/minerales/v1/contenidos/{id}
```

La respuesta podrá incluir las relaciones funcionales necesarias para reconstruir la navegación contextual.

---

## 7. API multimedia

La API deberá permitir consultar fotografías y documentos asociados a objetos funcionales.

Conceptualmente:

```text
/wp-json/minerales/v1/media
/wp-json/minerales/v1/media/{id}
```

El recurso multimedia deberá distinguir entre el attachment WordPress y las relaciones funcionales con otros objetos.

---

## 8. API de filtros

Los filtros deberán poder consultarse de forma estructurada.

Se contempla conceptualmente:

```text
/wp-json/minerales/v1/filtros
/wp-json/minerales/v1/filtros/{id}
/wp-json/minerales/v1/filtros/{id}/ramas
```

Las ramas deberán conservar su jerarquía, valor, orden y relaciones con objetos.
---

## 9. API de árboles funcionales

Los árboles funcionales podrán exponerse mediante un recurso independiente.

```text
/wp-json/minerales/v1/arboles
/wp-json/minerales/v1/arboles/{id}
/wp-json/minerales/v1/arboles/{id}/ramas
```

La API deberá permitir reconstruir la estructura padre-hijo del árbol.

Los árboles no deberán reducirse a una lista plana de términos.

---

## 10. API de relaciones

Las relaciones deberán poder consultarse desde cualquiera de sus extremos cuando la funcionalidad lo requiera.

Conceptualmente:

```text
/wp-json/minerales/v1/relaciones
/wp-json/minerales/v1/relaciones?origen_tipo=mineral&origen_id={id}
/wp-json/minerales/v1/relaciones?destino_tipo=fotografia&destino_id={id}
```

La API deberá devolver el tipo de relación y los identificadores necesarios para resolver ambos extremos.

---

## 11. Consultas combinadas

La API deberá permitir combinar criterios cuando la funcionalidad del sistema lo requiera.

Por ejemplo:

```text
mineral=CUARZO
poblacion=X
filtro=Y
```

La implementación concreta de los parámetros deberá definirse cuando se haya validado el modelo físico de filtros y relaciones.

---

## 12. Paginación

Los endpoints que puedan devolver grandes volúmenes deberán utilizar paginación.

La paginación deberá permitir al menos:

- número de página;
- tamaño de página;
- total de resultados cuando sea necesario.

Esto evitará cargar grandes conjuntos de datos innecesariamente.

---

## 13. Ordenación

Cuando el orden tenga significado funcional, deberá conservarse el orden definido en el sistema original.

En particular, deberá tenerse en cuenta el campo `Orden` de las ramas de árboles y filtros.

La API no deberá sustituir un orden funcional por un orden alfabético salvo que sea una decisión explícita de presentación.

---

## 14. Trazabilidad SIC

Cuando exista un identificador del sistema original, podrá exponerse como referencia de trazabilidad.

La API deberá distinguir claramente entre:

- identificador WordPress;
- identificador SIC;
- tipo de objeto;
- relación con otros objetos.

La exposición pública de identificadores internos deberá evaluarse según las necesidades de seguridad y compatibilidad.
---

## 15. Seguridad

Los endpoints públicos deberán exponer únicamente la información necesaria.

Las operaciones de escritura o modificación deberán requerir autenticación y autorización adecuadas.

La API no deberá exponer credenciales, información sensible ni estructuras internas innecesarias de la base de datos.

---

## 16. Compatibilidad con WordPress

La implementación podrá utilizar la API REST nativa de WordPress mediante endpoints registrados específicamente para la aplicación.

También podrán utilizarse los endpoints estándar de WordPress cuando proporcionen la funcionalidad requerida.

No se duplicará en endpoints personalizados una funcionalidad que WordPress ya proporcione correctamente.

---

## 17. Validación de API

La validación deberá comprobar:

- disponibilidad de endpoints;
- códigos de respuesta;
- estructura de las respuestas;
- identificadores;
- relaciones devueltas;
- filtros;
- paginación;
- ordenación;
- resultados frente a las consultas SQL de validación.

Las pruebas de API se incorporarán progresivamente durante la implementación.

---

## 18. Criterio de éxito

La API se considerará válida cuando permita consultar los principales objetos y relaciones funcionales de Minerales 2.0 desde WordPress, manteniendo trazabilidad con el origen y proporcionando resultados reproducibles.

La API será una capa de acceso al modelo funcional y no sustituirá al modelo de datos ni a la lógica de validación.
