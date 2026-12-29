# Validación y cierre de Fase 3

## Estado

**FASE 3 CERRADA**

La fase queda cerrada como reconstrucción funcional y documental del SIC 2.0.

## Validaciones

### Base de datos

- SQL Server y MariaDB comparados.
- Los conteos de Fase 3 se basan en consultas exactas y no en `INFORMATION_SCHEMA.TABLES.TABLE_ROWS`.
- Conteos y conjuntos de identificadores verificados.
- `MineralPar` validado campo a campo.
- `MineralPar2` validado y separado funcionalmente.

### Multimedia

Validados recursos C-vitrina, JPG, no-JPG, ZIP y recursos de ConWeb, incluyendo hashes y attachments.

### ConWeb

Reconstruidos estructura, autores, fechas, HTML, Fichero, SicFoto, resumen, navegación, QPWEBFIC y multimedia inline.

### Navegación

- 22 árboles con ConWeb.
- 605 posiciones de ConWeb.
- 481 ConWeb distintos.
- Reutilización de contenidos demostrada.
- Nodos estructurales identificados.
- `Tipo` tratado como propiedad de rama.

### Filtros

- 1.217 filtros.
- 22.173 relaciones.
- Modelo polimórfico `(IdElemento, IdEjemplar)`.

### Escenarios

- 24 Escenarios.
- 26 Papeles.
- 217 Zonas.

### Eventos

- 68 Eventos.
- 3 con fichero.
- 71 relaciones de filtros.
- 58 eventos filtrados.

### Enlaces

- 354 Enlaces.
- 341 relaciones de filtros.
- 183 filtros.

### Foros

- 5 Foros.
- 16 MensajesForo.
- Relación Foro → PlaArbol → PlaRama → MensajeForo reconstruida.

## Criterio de cierre

A partir de este punto las decisiones son de diseño e implementación WordPress, no de reconstrucción del legado.

## Próxima fase

**Fase 4 · Diseño e implementación WordPress**

Objetivos:

1. matriz SIC → WordPress;
2. CPT;
3. taxonomías;
4. tablas auxiliares;
5. navegación;
6. filtros;
7. multimedia;
8. importadores;
9. validadores;
10. pruebas de migración repetible.
