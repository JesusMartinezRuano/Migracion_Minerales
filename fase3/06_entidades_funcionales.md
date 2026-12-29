# Inventario funcional

## Entidades principales

- MineralGen
- MineralPar
- MineralPar2
- ConWeb
- Eventos
- Enlace
- Cronica
- FotoCronica
- Foro
- MensajeForo
- Escenarios

## Entidades dependientes

```text
Escenario
 └── Papel
      └── Zona
```

Papel y Zona no deben convertirse inicialmente en páginas independientes.

## Subsistemas transversales

### Navegación
`PlaArbol`, `PlaRama`, `PlaCoRamaElem`, `PlaEstructura`.

### Filtros
`FilFiltros`, `FilConFiltroArbol`, `FilConFiltroEjem`.

### Actividad
`RegEjemplarUsr`, `RegEjemplarUsrFecha`.

### Seguridad
`SegUsuarios`, `SegGrupos`, `SegRol`, `SegRolAccion`, `SegObjetos`, etc.

Estos subsistemas no deben mezclarse con el modelo de contenido.
