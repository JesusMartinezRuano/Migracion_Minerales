# Arquitectura funcional del SIC 2.0

El SIC 2.0 no es un CMS convencional. El contenido, la navegación, la clasificación y el multimedia se almacenan en capas separadas.

## Elementos

`Elementos` define los tipos funcionales. Los principales identificados son:

| Id | Nombre | Función |
|---:|---|---|
| 12 | Mensajes de Foros | Mensajes |
| 13 | Foro | Foros |
| 14 | Apartados de foros | Categorías |
| 24 | Tareas | Tareas |
| 26 | Contenido Web | HTML |
| 27 | Eventos | Agenda |
| 28 | Minerales | Ficha genérica |
| 29 | Foto minerales | Ficha particular |
| 30 | Crónica | Crónicas |
| 31 | Localidad | Yacimientos |
| 32 | Museo | Museos |
| 33 | Foto de la crónica | Fotografías |
| 34 | Enlaces | URLs |
| 35 | Escenarios | Escenarios virtuales |
| 36 | Papeles | Capas |
| 37 | Zonas | Zonas activas |

## Identidad

```text
Entidad
  IdEjemplar
      = identidad del contenido

PlaRama
  IdRama
      = identidad de una aparición en navegación
```

La misma entidad puede aparecer varias veces, incluso en el mismo árbol.

## Estado

Campos como `DelEjemplar`, `ChaEjemplar`, `ReadEjemplar` y `PendPublicar` son estado histórico del SIC. No deben traducirse automáticamente a `publish/draft`.

## Histórico

`RegEjemplarUsr` y `RegEjemplarUsrFecha` son actividad/visitas y deben mantenerse separados del contenido.

## Regla arquitectónica

```text
contenido ≠ navegación ≠ filtros ≠ multimedia ≠ histórico
```
