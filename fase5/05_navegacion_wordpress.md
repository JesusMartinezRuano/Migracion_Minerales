# FASE 5.5 — NAVEGACIÓN WORDPRESS

## 1. Objetivo

Esta fase define cómo se reconstruirá en WordPress la navegación funcional identificada en Minerales 2.0/SIC.

El objetivo es reproducir la navegación necesaria para acceder a minerales, recursos, ejemplares, contenidos, documentos, fotografías, filtros y estructuras funcionales.

La navegación no se considerará equivalente a los árboles funcionales ni a los filtros.

---

## 2. Principios de navegación

La reconstrucción deberá cumplir los siguientes principios:

- conservar las rutas funcionales relevantes;
- mantener la jerarquía cuando exista;
- separar navegación y clasificación;
- evitar depender de identificadores internos del WordPress;
- mantener la trazabilidad con la navegación original;
- permitir evolucionar la interfaz sin modificar el modelo de datos.

---

## 3. Elementos de navegación

Se consideran elementos de navegación:

- menús;
- páginas;
- enlaces a objetos;
- enlaces a filtros;
- enlaces a árboles funcionales;
- búsquedas;
- navegación entre objetos relacionados;
- navegación multimedia;
- navegación por contenidos web.

No todos estos elementos tienen que convertirse necesariamente en elementos nativos del menú de WordPress.

---

## 4. Navegación y árboles funcionales

Los árboles funcionales identificados durante las fases anteriores contienen información estructural y funcional.

Un árbol como `Nombre del mineral` puede utilizarse para construir una navegación o una búsqueda, pero el árbol no debe confundirse con el menú de navegación.

La implementación deberá conservar el árbol aunque la interfaz final utilice otro mecanismo de presentación.

---

## 5. Navegación por mineral

El mineral constituye uno de los puntos centrales de navegación del sistema.

Desde un mineral podrán existir accesos hacia objetos relacionados como:

- recursos;
- ejemplares;
- fotografías;
- documentos;
- contenidos web;
- filtros relacionados;
- otros objetos funcionales.

La existencia concreta de cada acceso deberá corresponder con las relaciones realmente identificadas en el sistema original.

---

## 6. Navegación por filtros

Los filtros deberán poder utilizarse como mecanismos de exploración del contenido.

La navegación podrá partir de un filtro y llegar a los objetos asociados.

Conceptualmente:

```text
Filtro
 └── Valor / Rama
      └── Resultados
           ├── Mineral
           ├── Recurso
           └── otros objetos
```

La navegación por filtros deberá utilizar las relaciones definidas en la Fase 5.3 y no depender exclusivamente de búsquedas textuales.

---

## 7. Navegación jerárquica

Cuando una estructura funcional tenga relaciones padre-hijo, WordPress deberá poder presentar la jerarquía correspondiente.

La jerarquía podrá utilizarse para:

- menús;
- árboles de selección;
- filtros desplegables;
- páginas de índice;
- navegación contextual.

La representación visual será independiente del modelo jerárquico almacenado.

---

## 8. Ejemplo: Jornadas

Durante el análisis de navegación se identificaron estructuras jerárquicas como `Jornadas`.

Entre sus categorías funcionales se identificaron ejemplos como:

- Conferencias;
- Visitas;
- Excursiones;
- Homenajes;
- Talleres;
- Concurso;
- Ferias;
- Exposiciones.

Estas estructuras deberán conservarse como navegación funcional y no asumirse automáticamente como categorías WordPress sin comprobar su comportamiento original.

---

## 9. Navegación contextual

La navegación contextual permite acceder desde un objeto a otros objetos relacionados.

Por ejemplo:

```text
Mineral
 ├── Ejemplares
 ├── Fotografías
 ├── Documentos
 ├── Recursos
 └── Contenidos Web
```

La navegación contextual deberá resolverse mediante las relaciones definidas en la Fase 5.4.

---

## 10. Navegación multimedia

Las fotografías y documentos podrán aparecer como elementos de navegación relacionados con otros objetos.

La navegación multimedia deberá distinguir entre:

- fichero físico;
- attachment WordPress;
- objeto funcional relacionado;
- relación con el objeto de origen.

La existencia de un attachment no implica por sí sola que la relación funcional esté reconstruida.

---

## 11. URLs y enlaces

La migración deberá identificar las URLs relevantes del sistema original.

Cuando sea necesario conservar compatibilidad con URLs antiguas, se podrá establecer una correspondencia entre la URL original y el recurso WordPress equivalente.

Esta correspondencia deberá documentarse y validarse.

No se deberán modificar las URLs históricas sin comprobar previamente su impacto en navegación y enlaces externos.

---

## 12. Identificación y trazabilidad

Cada elemento funcional de navegación deberá poder relacionarse con su origen cuando exista un identificador o referencia en SIC.

Se deberá conservar, cuando esté disponible:

- identificador SIC;
- tipo de objeto;
- URL original;
- objeto WordPress equivalente;
- URL WordPress;
- estado de migración.

Esto permitirá detectar enlaces sin destino, destinos incorrectos y elementos de navegación no migrados.

---

## 13. WordPress como capa de presentación

WordPress será considerado la capa de presentación y navegación, mientras que el modelo funcional conservará la estructura necesaria para reproducir el comportamiento del sistema original.

Por tanto, podrán utilizarse:

- menús WordPress;
- páginas;
- plantillas;
- consultas personalizadas;
- endpoints REST;
- bloques;
- enlaces generados dinámicamente.

La elección dependerá del comportamiento funcional que deba reproducirse.

---

## 14. Navegación dinámica

Cuando una navegación dependa de relaciones o filtros dinámicos, no deberá materializarse necesariamente como un menú estático.

Podrá generarse mediante consultas sobre el modelo funcional.

Esto permitirá mantener actualizados los resultados cuando se incorporen nuevos objetos o relaciones.

---

## 15. Validación de navegación

La validación deberá comprobar:

- elementos de navegación existentes;
- jerarquías;
- enlaces;
- URLs;
- destinos;
- navegación contextual;
- navegación por filtros;
- navegación multimedia;
- elementos sin destino;
- elementos sin correspondencia con el sistema original.

Las consultas de validación se incorporarán progresivamente a `consultas/16_validacion_fase5.sql`.

---

## 16. Criterio de éxito

La reconstrucción de navegación se considerará válida cuando el usuario pueda acceder a los principales objetos y funcionalidades del sistema mediante estructuras equivalentes a las identificadas en Minerales 2.0/SIC.

Las diferencias de presentación serán aceptables siempre que no impliquen pérdida de funcionalidad, relaciones o capacidad de consulta.
