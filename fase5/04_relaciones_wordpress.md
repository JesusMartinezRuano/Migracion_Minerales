# FASE 5.4 — RELACIONES WORDPRESS

## 1. Objetivo

Esta fase define el modelo de relaciones necesario para reconstruir en WordPress las asociaciones existentes en el sistema Minerales 2.0/SIC.

El objetivo es conservar las relaciones entre objetos y permitir su consulta y validación de forma reproducible.

Las relaciones se consideran una capa independiente del contenido y no deberán depender exclusivamente de títulos, slugs o coincidencias textuales.

---

## 2. Principios del modelo relacional

El modelo se basa en los siguientes principios:

1. Mantener las relaciones existentes en el sistema original.
2. Soportar relaciones muchos-a-muchos.
3. Mantener la identificación del objeto origen y destino.
4. Conservar el tipo de relación cuando exista.
5. Evitar duplicidades.
6. Permitir validar las relaciones frente al origen SIC.
7. Mantener separadas las relaciones de contenido y las relaciones de clasificación.

---

## 3. Tipos de relaciones

Las relaciones pueden clasificarse funcionalmente en varias categorías.

### 3.1 Relaciones entre objetos

Asocian objetos funcionales diferentes.

Ejemplo:

```text
Mineral → Ejemplar
Mineral → Fotografía
Mineral → Documento
Mineral → Contenido Web
Mineral → Recurso
```

### 3.2 Relaciones de filtros

Asocian una rama o valor de filtro con uno o varios objetos.

```text
Filtro → Rama → Objeto
```

### 3.3 Relaciones jerárquicas

Representan relaciones padre-hijo dentro de árboles funcionales.

```text
Rama padre
 └── Rama hija
```

### 3.4 Relaciones multimedia

Relacionan fotografías o documentos con los objetos funcionales correspondientes.

---

## 4. Modelo conceptual

La relación funcional puede representarse como:

```text
Objeto origen
 ├── tipo
 ├── id
 └── id_sic
        │
        ▼
   RELACIÓN
        │
        ├── tipo_relacion
        │
        ▼
Objeto destino
 ├── tipo
 ├── id
 └── id_sic
```

Este modelo permite mantener simultáneamente la identificación WordPress y la identificación del sistema original.

---

## 5. Identificación de objetos

Cada extremo de una relación deberá poder identificar el objeto al que hace referencia.

Como mínimo se contempla:

- tipo de objeto;
- identificador WordPress;
- identificador SIC cuando exista;
- tipo de relación.

La combinación de estos datos permitirá reconstruir y validar las asociaciones.

---

## 6. Relaciones Mineral

El mineral es uno de los objetos centrales y puede mantener relaciones con diferentes objetos.

Se contemplan inicialmente:

- Mineral → Recurso;
- Mineral → Ejemplar;
- Mineral → Documento;
- Mineral → Fotografía;
- Mineral → Contenido Web;
- Mineral → Filtro;
- Mineral → otros objetos funcionales.

La existencia concreta de cada relación deberá determinarse a partir de las relaciones identificadas durante las fases de extracción y análisis.

---

## 7. Relaciones de Contenido Web

El Contenido Web puede actuar como objeto relacionado con otros elementos del sistema.

Entre las asociaciones posibles se contemplan:

- Contenido Web → Mineral;
- Contenido Web → Fotografía;
- Contenido Web → Documento;
- Contenido Web → Recurso;
- Contenido Web → otros contenidos.

Estas relaciones deberán conservarse independientemente de la presentación editorial en WordPress.

---

## 8. Relaciones multimedia

Una fotografía migrada a WordPress deberá mantener la relación funcional que tenía en el sistema original.

El attachment de WordPress identifica el fichero, pero no necesariamente expresa todas las relaciones existentes en SIC.

Por tanto, el modelo deberá distinguir entre:

```text
Attachment WordPress
        │
        ▼
Relación funcional
        │
        ▼
Objeto SIC / WordPress
```

---

## 9. Relaciones de filtros

Las ramas de los filtros pueden estar relacionadas con múltiples objetos.

El modelo deberá permitir representar asociaciones como:

```text
Filtro
 └── Rama
      ├── Mineral A
      ├── Mineral B
      └── Mineral C
```

Estas asociaciones deberán poder consultarse en ambos sentidos cuando sea necesario:

- rama → objetos;
- objeto → ramas.

---

## 10. Relaciones jerárquicas

Las relaciones padre-hijo de los árboles funcionales deberán conservarse mediante identificadores.

Cada rama podrá contener:

- identificador propio;
- identificador del padre;
- identificador del filtro;
- valor;
- orden.

La jerarquía deberá poder reconstruirse sin depender de la presentación visual de WordPress.

---

## 11. Duplicados y consistencia

La migración deberá evitar relaciones duplicadas.

Una relación se considerará potencialmente duplicada cuando represente exactamente la misma asociación entre origen, destino y tipo de relación.

Las relaciones duplicadas deberán detectarse durante la validación y no eliminarse automáticamente sin conservar la trazabilidad del proceso.

---

## 12. Modelo físico propuesto

Para relaciones complejas se contempla una tabla relacional específica con una estructura conceptual similar a:

```text
relacion
├── id
├── objeto_origen_tipo
├── objeto_origen_id
├── objeto_origen_sic_id
├── tipo_relacion
├── objeto_destino_tipo
├── objeto_destino_id
├── objeto_destino_sic_id
└── metadatos
```

Esta estructura es conceptual y no implica todavía la creación física de una tabla con estos nombres.

La estructura definitiva deberá adaptarse al esquema WordPress y a las relaciones reales identificadas.

---

## 13. Consultas de relaciones

La implementación deberá permitir consultas como:

```text
Obtener las fotografías de un mineral.
Obtener los minerales relacionados con una fotografía.
Obtener los ejemplares de un mineral.
Obtener los contenidos web relacionados con un mineral.
Obtener los objetos asociados a una rama de filtro.
Obtener las ramas asociadas a un objeto.
```

Estas consultas serán utilizadas posteriormente para validar la reconstrucción funcional.

---

## 14. Trazabilidad

Las relaciones deberán mantener la información necesaria para determinar su procedencia.

Cuando exista una relación equivalente en el sistema original deberá conservarse su referencia de origen.

Esto permitirá identificar relaciones perdidas, añadidas, duplicadas o modificadas durante la migración.

---

## 15. Validación

La validación de las relaciones deberá comprobar:

- número total de relaciones;
- relaciones por tipo;
- relaciones por objeto;
- relaciones por filtro;
- relaciones multimedia;
- duplicados;
- relaciones sin destino;
- relaciones sin origen;
- relaciones que existen en SIC pero no en WordPress.

Las consultas correspondientes se desarrollarán en `consultas/15_relaciones_wordpress.sql` y `consultas/16_validacion_fase5.sql`.

---

## 16. Criterio de éxito

La reconstrucción de relaciones se considerará válida cuando las asociaciones funcionales relevantes del sistema original puedan reproducirse en WordPress, consultarse en ambos sentidos cuando corresponda y validarse mediante consultas reproducibles.

La pérdida o modificación de relaciones deberá quedar identificada y documentada.

## 17. Evidencias de reutilización de filtros

La validación de la base de datos demuestra que las relaciones entre árboles, ramas y filtros no pueden reducirse a una relación uno a uno.

Un mismo `IdFiltro` puede aparecer en varios árboles funcionales y también puede aparecer en varias ramas del mismo árbol. Las ramas mantienen información contextual propia, incluyendo `IdRama`, `IdPadre`, `Orden` y `Nombre`.

Los objetos asociados al filtro se mantienen en `FilConFiltroEjem` mediante `IdFiltro`, independientemente de las ramas que reutilicen dicho filtro.

Por tanto, la migración debe preservar tres niveles funcionales diferenciados: árbol, rama contextual y filtro. Las asociaciones con objetos constituyen una cuarta capa independiente.

No se deben eliminar ni fusionar ramas por compartir `IdFiltro` o nombre.
