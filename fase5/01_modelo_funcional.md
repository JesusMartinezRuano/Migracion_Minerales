# FASE 5.1 — MODELO FUNCIONAL DE MINERALES 2.0 EN WORDPRESS

## 1. Objetivo

La Fase 5 define el modelo funcional que permitirá reconstruir en WordPress el
comportamiento del sistema Minerales 2.0/SIC identificado durante las fases
anteriores de análisis, extracción y migración.

El objetivo no es únicamente trasladar los registros de la base de datos
antigua, sino conservar:

- los objetos de información;
- sus relaciones;
- los filtros;
- los árboles funcionales;
- la navegación;
- las referencias multimedia;
- y el comportamiento de consulta.

La implementación en WordPress se realizará posteriormente a partir de este
modelo.

---

## 2. Principios del modelo

El modelo funcional se basa en los siguientes principios:

1. No perder información del sistema original.
2. No convertir automáticamente todas las estructuras antiguas en taxonomías de WordPress.
3. Mantener separadas clasificación, navegación y relaciones.
4. Preservar las relaciones muchos-a-muchos existentes.
5. Mantener la trazabilidad entre el origen SIC y los objetos WordPress.
6. Permitir validar los resultados de WordPress frente a los datos originales.
7. Evitar que la estructura de WordPress obligue a simplificar el modelo funcional del sistema original.

---

## 3. Objetos funcionales principales

El modelo contempla como objetos principales:

| Objeto | Función |
|---|---|
| Mineral | Información principal de cada mineral |
| Recurso | Recursos asociados al sistema |
| Ejemplar | Ejemplares físicos o registros asociados |
| Contenido Web | Contenidos editoriales relacionados |
| Documento | Documentación asociada |
| Fotografía / Multimedia | Recursos gráficos y multimedia |
| Filtro | Criterios de búsqueda y selección |
| Rama de filtro | Valor concreto dentro de un árbol funcional |
| Relación | Asociación entre objetos funcionales |
| Árbol funcional | Estructura jerárquica utilizada por el sistema |
| Navegación | Estructura utilizada para recorrer los contenidos |

---

## 4. Minerales

El mineral constituye uno de los objetos centrales del sistema.

Cada mineral puede estar relacionado con diferentes tipos de información:

- fotografías;
- ejemplares;
- documentos;
- contenidos web;
- recursos;
- filtros;
- y otros objetos relacionados.

El nombre del mineral no debe considerarse únicamente como texto de navegación. En el sistema original aparece como un árbol funcional específico.

En Fase 4 se identificó el árbol:

`Nombre del mineral`

con `IdArbol = 626`.

Las ramas contienen valores como:

- ACANTITA
- ACTINOLITA
- ANATASA
- ANDALUCITA
- ANGLESITA
- APATITO
- ARAGONITO
- AZURITA
- BARITA o BARITINA
- MALAQUITA
- BERILO
- BIOTITA

Estas ramas presentan además información sobre los elementos y relaciones que se encuentran asociados a cada valor.

Por tanto, el nombre del mineral constituye simultáneamente:

- una identificación del objeto;
- un criterio de filtrado;
- y una entrada funcional del sistema.

---

## 5. Filtros

Los filtros representan criterios funcionales mediante los cuales el usuario puede seleccionar información.

No todos los filtros deben implementarse necesariamente como taxonomías nativas de WordPress.

Cada filtro deberá analizarse atendiendo a:

- significado funcional;
- cardinalidad;
- jerarquía;
- relaciones con otros objetos;
- necesidad de selección múltiple;
- dependencia de otros filtros;
- y comportamiento observado en el sistema original.

El modelo deberá distinguir entre:

### 5.1 Filtro

Define el criterio general.

### 5.2 Rama

Representa un valor o nodo concreto dentro del filtro.

### 5.3 Relación de filtro

Determina qué objetos quedan asociados a una rama determinada.

---

## 6. Árboles funcionales

Los árboles funcionales son estructuras jerárquicas utilizadas por el sistema original para organizar determinados criterios de consulta.

No deben confundirse automáticamente con:

- menús de WordPress;
- categorías;
- taxonomías;
- o páginas jerárquicas.

Un árbol puede contener ramas que además tienen relaciones con múltiples elementos del sistema.

Por ejemplo, el árbol `Nombre del mineral` identificado en Fase 4 presenta para cada rama información de:

- `IdRama`;
- `IdPadre`;
- `IdFiltro`;
- `valor`;
- `Orden`;
- número de elementos;
- elementos relacionados;
- número de relaciones.

Esto demuestra que la rama del árbol representa una estructura funcional y no simplemente una etiqueta.

---

## 7. Relaciones

Las relaciones constituyen una parte fundamental del modelo.

Un objeto puede estar relacionado con varios objetos de otro tipo y un objeto puede recibir relaciones desde varios objetos.

Por tanto, el modelo debe soportar relaciones muchos-a-muchos.

Ejemplos funcionales:

```text
Mineral
 ├── Fotografía
 ├── Ejemplar
 ├── Documento
 ├── Contenido Web
 └── Recurso
```

También:

```text
Filtro
 └── Rama
      └── Objetos relacionados
```

Y:

```text
Contenido Web
 ├── Mineral
 ├── Fotografía
 ├── Documento
 └── otros contenidos
```

Las relaciones no deberán reconstruirse exclusivamente a partir del título o nombre de los contenidos. Siempre que sea posible deberán conservarse mediante identificadores y tablas de relación.

---

## 8. Elementos WordPress

La implementación deberá utilizar los mecanismos de WordPress que resulten adecuados para cada tipo de información.

Como candidatos iniciales se contemplan:

- Custom Post Types para objetos editoriales;
- taxonomías para clasificaciones que realmente tengan comportamiento taxonómico;
- post meta para atributos simples;
- tablas relacionales específicas para relaciones complejas;
- Media Library para fotografías y otros ficheros;
- REST API para exponer las consultas funcionales.

La elección definitiva se documentará en:

`fase5/02_mapeo_sic_wordpress.md`

---

## 9. Separación entre contenido y comportamiento

El contenido migrado y el comportamiento de consulta deben considerarse capas diferentes.

### Capa de datos

Contiene:

- minerales;
- recursos;
- ejemplares;
- contenidos;
- documentos;
- fotografías;
- metadatos.

### Capa relacional

Contiene:

- relaciones entre objetos;
- relaciones entre filtros y objetos;
- asociaciones de ramas;
- referencias multimedia.

### Capa funcional

Contiene:

- filtros;
- árboles;
- búsquedas;
- consultas;
- navegación;
- API.

Esta separación permitirá modificar la presentación de WordPress sin perder la estructura funcional del sistema.

---

## 10. Navegación

La navegación se tratará como una estructura independiente.

Durante Fase 4 se identificaron estructuras jerárquicas que representan categorías y recorridos funcionales del sistema.

Por tanto, no se asumirá que:

```text
árbol funcional = menú WordPress
```

ni que:

```text
filtro = menú WordPress
```

La navegación deberá reconstruirse a partir de la estructura real identificada en el sistema original.

---

## 11. Multimedia

Las fotografías y otros recursos multimedia deberán mantener su relación con los objetos originales.

La migración realizada en fases anteriores ha permitido recuperar:

- fotografías;
- documentos;
- adjuntos de WordPress;
- referencias multimedia.

En esta fase se considerará especialmente importante que una fotografía no sea únicamente un fichero dentro de WordPress, sino un recurso relacionado con los objetos correspondientes.

---

## 12. Búsqueda funcional

La búsqueda deberá permitir combinar criterios cuando el sistema original los combine.

El modelo deberá permitir consultas como:

```text
Filtro A
+ Filtro B
+ Mineral
+ Población
```

sin destruir la independencia de cada criterio.

Las consultas deberán devolver objetos y relaciones, no solamente coincidencias textuales.

---

## 13. API funcional

La implementación podrá exponer una API específica de Minerales sobre REST API de WordPress.

Como diseño inicial se contemplan recursos conceptuales como:

```text
/wp-json/minerales/v1/minerales
/wp-json/minerales/v1/filtros
/wp-json/minerales/v1/busqueda
/wp-json/minerales/v1/relaciones
```

Estos endpoints son una propuesta de diseño y no se consideran implementados hasta su desarrollo y validación.

---

## 14. Trazabilidad

Cada objeto migrado deberá poder relacionarse con su origen siempre que la información disponible lo permita.

La trazabilidad deberá facilitar:

- auditoría;
- depuración;
- repetición de la migración;
- comparación entre origen y destino;
- identificación de registros problemáticos.

La migración deberá evitar transformaciones irreversibles mientras no hayan sido validadas.

---

## 15. Validación funcional

La validación de Fase 5 deberá comprobar como mínimo:

### Datos

- número de objetos;
- identificadores;
- títulos/nombres;
- campos principales.

### Relaciones

- relaciones existentes;
- relaciones esperadas;
- relaciones perdidas;
- relaciones duplicadas.

### Filtros

- número de filtros;
- número de ramas;
- valores;
- asociaciones;
- resultados obtenidos.

### Navegación

- existencia de nodos;
- jerarquía;
- orden;
- enlaces funcionales.

### Multimedia

- referencias;
- correspondencia con objetos;
- adjuntos;
- ausencia de referencias rotas.

### Consultas

- resultados equivalentes;
- combinaciones de filtros;
- búsquedas por mineral;
- búsquedas por relaciones.

---

## 16. Criterio de éxito

La Fase 5 se considerará funcionalmente válida cuando WordPress pueda reproducir las estructuras de información relevantes del sistema original sin pérdida significativa de:

- datos;
- relaciones;
- filtros;
- navegación;
- multimedia;
- o comportamiento de consulta.

La validación deberá realizarse mediante consultas reproducibles y resultados comparables con los obtenidos en Fases 3 y 4.

---

## 17. Próximas fases

La implementación se desarrollará progresivamente:

1. **5.1 — Modelo funcional**
2. **5.2 — Mapeo SIC → WordPress**
3. **5.3 — Reconstrucción de filtros**
4. **5.4 — Reconstrucción de relaciones**
5. **5.5 — Reconstrucción de navegación**
6. **5.6 — API funcional**
7. **5.7 — Consultas de validación**
8. **5.8 — Validación integral**

Hasta completar el modelo y su correspondencia con el sistema original no se realizarán modificaciones estructurales irreversibles en WordPress.
