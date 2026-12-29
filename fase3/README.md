# Fase 3 · Reconstrucción funcional del SIC 2.0

## Objetivo

La Fase 3 reconstruye el funcionamiento del SIC 2.0 a partir de la base de datos original y de sus estructuras de navegación, clasificación y multimedia.

El objetivo no es todavía crear los CPT de WordPress. Es documentar el modelo funcional para que una migración posterior pueda repetirse sin depender de interpretaciones manuales.

## Arquitectura

```text
                    SIC 2.0
                       │
          ┌────────────┼────────────┐
          │            │            │
       DATOS       NAVEGACIÓN   CLASIFICACIÓN
          │            │            │
     entidades     PlaArbol      FilFiltros
     + relaciones   PlaRama     + relaciones
          │
          └────────────┬────────────┘
                       │
                    MEDIA
                    Archivos
```

Las capas son independientes:

**contenido ≠ navegación ≠ filtros ≠ multimedia ≠ histórico**

## Entidades principales

| Elemento | Tabla | Papel |
|---|---|---|
| Minerales | `MineralGen` | Catálogo genérico |
| Foto minerales | `MineralPar` | Ficha particular/fotográfica |
| Foto minerales histórica | `MineralPar2` | Segundo conjunto histórico |
| Contenido Web | `ConWeb` | HTML enriquecido |
| Eventos | `Eventos` | Agenda |
| Enlaces | `Enlace` | Directorio de URLs |
| Foros | `Foro` | Foros |
| Mensajes | `MensajeForo` | Conversaciones |
| Crónicas | `Cronica` | Crónicas |
| Fotos de crónica | `FotoCronica` | Fotografías |
| Escenarios | `Escenarios` | Escenarios virtuales |
| Papeles | `Papeles` | Capas de escenarios |
| Zonas | `Zonas` | Zonas activas |

## Estructuras transversales

### Navegación

```text
PlaArbol
   └── PlaRama
        ├── IdPadre
        ├── Orden
        ├── Tipo
        ├── IdElemento
        └── IdEjemplar
```

### Filtros

```text
FilFiltros
   └── FilConFiltroEjem
        ├── IdFiltro
        ├── IdElemento
        └── IdEjemplar
```

### Multimedia

`Archivos` es el catálogo histórico de recursos. Las entidades lo referencian mediante `IdArchivo`.

`ConWeb` añade una tercera capa: multimedia embebido directamente dentro de `Descripcion`.

## Principios de migración

1. Mantener IDs originales como metadatos de trazabilidad.
2. No deduplicar entidades por título.
3. No deduplicar ramas por `IdEjemplar`.
4. No usar `post_parent` como sustituto único de `PlaRama`.
5. Conservar HTML de `ConWeb`.
6. Separar Fichero, SicFoto y multimedia inline.
7. Mantener las relaciones de filtros.
8. Validar hashes de los binarios.
9. Conservar recursos históricos aunque no tengan CPT.
10. Hacer la migración repetible e idempotente.

## Fases

- Fase 1: SQL Server → MariaDB.
- Fase 2: reingeniería y extracción controlada.
- **Fase 3: reconstrucción funcional del SIC 2.0. CERRADA.**
- Fase 4: diseño e implementación WordPress.
- Fase 5: migración final y validación.

## Documentos

- `01_arquitectura_sic20.md`
- `02_modelo_datos.md`
- `03_navegacion.md`
- `04_filtros.md`
- `05_multimedia.md`
- `06_entidades_funcionales.md`
- `07_procedimiento_nueva_migracion.md`
- `08_criterios_wordpress.md`
- `09_validacion_fase3.md`
