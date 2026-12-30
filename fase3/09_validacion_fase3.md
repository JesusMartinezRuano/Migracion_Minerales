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

## 10. Validación multimedia definitiva

La auditoría multimedia definitiva sobre los 1.250 registros `ConWeb` queda validada con los siguientes resultados:

| Validación | Resultado |
|---|---:|
| ConWeb totales | 1.250 |
| Con multimedia inline | 399 |
| Con Fichero | 165 |
| Con SicFoto | 408 |
| Con cualquier multimedia | 646 |
| Fichero + SicFoto recuperados | 573 |
| Recursos Fichero/SicFoto ausentes | 0 |

La recuperación de los recursos `Fichero` y `SicFoto` se realizó mediante la relación exacta entre `Archivos.IdArchivo`, `Archivos.Url` y el repositorio físico histórico.

Se validaron:

- 165 referencias `Fichero`.
- 408 referencias `SicFoto`.
- 573 referencias totales.
- 573 recursos físicos recuperados.
- 0 recursos ausentes.
- 7 casos con recurso versionado.

### Referencias inline

La extracción de `ConWeb.Descripcion` produjo:

- 2.250 referencias directas.
- 937 pares únicos `(IdConWeb, URL)`.
- 805 recursos físicos locales únicos.
- 399 ConWeb afectados.
- 1 URL histórica externa.

Los 805 recursos locales disponen de attachment en WordPress.

### Inventario físico

El cruce mediante SHA-256 establece:

- 1.258 recursos físicos únicos.
- 99 hashes reutilizados.
- 76 recursos compartidos entre tipos multimedia.

### Cruce con WordPress

El inventario global se cruza con WordPress de la siguiente forma:

| Estado | Recursos |
|---|---:|
| Recursos globales | 1.258 |
| Ya existentes en WordPress | 821 |
| Pendientes de incorporación | 437 |

Los 437 recursos pendientes tienen referencias históricas conocidas.

El manifiesto definitivo contiene 437 SHA únicos y 472 relaciones históricas, correspondientes a 396 ConWeb. Se identificaron 25 SHA utilizados por varias referencias.

No existen rutas fuera del repositorio maestro ni filas duplicadas en el manifiesto.

## 11. Cierre definitivo de Fase 3

Con las validaciones anteriores, la reconstrucción funcional del SIC 2.0 queda cerrada.

A partir de este punto:

- la estructura histórica está documentada;
- el modelo de datos está reconstruido;
- la navegación está reconstruida;
- los filtros están identificados;
- las relaciones funcionales están documentadas;
- el multimedia histórico está inventariado y validado;
- la correspondencia física de los recursos está establecida;
- la correspondencia con los attachments existentes de WordPress está identificada.

Las operaciones pendientes son de **implementación WordPress**, no de reconstrucción del sistema legado.

La siguiente fase es:

**Fase 4 · Diseño e implementación WordPress**

En Fase 4 se abordarán los CPT, taxonomías, tablas auxiliares, navegación, filtros, multimedia pendiente, importadores y validadores.
