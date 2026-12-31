# FASE 5.7 — CONSULTAS DE VALIDACIÓN

## 1. Objetivo

Esta fase define las consultas necesarias para validar el modelo funcional reconstruido en WordPress frente a la información obtenida del sistema Minerales 2.0/SIC.

El objetivo es disponer de comprobaciones reproducibles que permitan detectar pérdidas, duplicidades, relaciones incompletas y diferencias entre origen y destino.

---

## 2. Principios de validación

Las consultas de validación deberán ser:

- reproducibles;
- independientes de la interfaz gráfica;
- comparables con los resultados obtenidos durante las fases anteriores;
- identificables mediante una consulta o conjunto de consultas concreto;
- suficientemente específicas para localizar discrepancias.

La validación no se limitará al número total de registros.

---

## 3. Niveles de validación

La validación se realizará en varios niveles:

1. existencia de objetos;
2. cantidades;
3. identificadores;
4. relaciones;
5. filtros;
6. árboles funcionales;
7. navegación;
8. multimedia;
9. resultados funcionales.

---

## 4. Validación de objetos

Se comprobarán los principales objetos migrados:

- minerales;
- recursos;
- ejemplares;
- contenidos web;
- documentos;
- fotografías;
- attachments WordPress.

Para cada objeto se compararán los recuentos disponibles entre origen y destino cuando exista una referencia equivalente.

---

## 5. Validación de identificadores

Cuando exista correspondencia entre identificadores SIC y WordPress, deberá comprobarse que:

- cada identificador SIC esperado tiene correspondencia;
- no existen identificadores duplicados;
- no existen objetos sin identificador de origen cuando debería existir;
- la correspondencia no apunta a objetos incorrectos.

---

## 6. Validación de relaciones

Se comprobarán las relaciones entre objetos y se identificarán:

- relaciones existentes;
- relaciones ausentes;
- relaciones duplicadas;
- relaciones huérfanas;
- relaciones con origen inexistente;
- relaciones con destino inexistente.

Las relaciones se validarán por tipo siempre que la información de origen permita realizar esa comparación.

---

## 7. Validación de filtros

Se comprobarán:

- filtros;
- ramas;
- valores;
- jerarquías;
- orden;
- asociaciones con objetos.

Los resultados deberán permitir detectar valores del sistema original que no hayan sido reconstruidos en WordPress.

---

## 8. Validación de árboles funcionales

Los árboles funcionales deberán validarse mediante:

- número de árboles;
- número de ramas;
- relaciones padre-hijo;
- valores;
- orden;
- filtros asociados;
- objetos asociados.

No será suficiente comprobar únicamente que existe el nombre del árbol.

---

## 9. Validación multimedia

La validación multimedia comprobará:

- fotografías recuperadas;
- attachments WordPress;
- correspondencia con el fichero original;
- relaciones con objetos funcionales;
- elementos sin relación;
- elementos duplicados.

Se tendrá en cuenta la recuperación multimedia documentada durante las fases anteriores.

---

## 10. Validación de navegación

La navegación se validará comprobando:

- elementos existentes;
- jerarquías;
- enlaces;
- URLs;
- destinos;
- navegación por filtros;
- navegación contextual.

Los elementos sin destino deberán quedar identificados.

---

## 11. Validación funcional

Además de las comprobaciones estructurales, se realizarán consultas funcionales representativas.

Entre ellas:

- búsqueda de un mineral concreto;
- consulta de sus objetos relacionados;
- consulta por población;
- consulta mediante un filtro;
- consulta mediante una rama de árbol;
- recuperación de fotografías relacionadas;
- navegación hacia contenidos relacionados.

Estas pruebas permitirán comprobar que la información migrada no solo existe, sino que mantiene su utilidad funcional.

---

## 12. Clasificación de discrepancias

Las diferencias detectadas deberán clasificarse como mínimo en:

- pérdida;
- duplicidad;
- correspondencia incorrecta;
- relación incompleta;
- dato pendiente;
- diferencia esperada;
- diferencia pendiente de análisis.

No se considerará automáticamente que toda diferencia representa un error de migración.

---

## 13. Evidencias

Cada validación deberá poder generar una evidencia reproducible.

La evidencia podrá consistir en:

- salida SQL;
- fichero de resultados;
- recuento;
- listado de discrepancias;
- comparación entre origen y destino.

Las evidencias relevantes deberán conservarse en el repositorio cuando resulte útil para la trazabilidad del proyecto.

---

## 14. Consultas SQL

Las consultas principales se organizarán en:

`consultas/14_modelo_funcional.sql`

`consultas/15_relaciones_wordpress.sql`

`consultas/16_validacion_fase5.sql`

Cada fichero deberá mantener consultas identificables y comentadas para facilitar su reutilización.

---

## 15. Criterio de éxito

La Fase 5.7 se considerará válida cuando las principales estructuras funcionales de la migración puedan comprobarse mediante consultas reproducibles y las discrepancias puedan identificarse y clasificarse.
