CREATE TABLE `Actividad` (
  `IdActividad` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `Direccion` VARCHAR(255) NULL,
  `Sugerencia` VARCHAR(255) NULL,
  `Fuente` VARCHAR(255) NULL,
  `FechaIni` DATETIME(3) NULL,
  `FechaFin` DATETIME(3) NULL,
  `Tipo` DECIMAL(18,0) NULL DEFAULT 0,
  `Fichero` DECIMAL(18,0) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0
);
CREATE TABLE `Actividad_ç_Fichero` (
  `IdActividad` DECIMAL(18,0) NOT NULL,
  `IdArchivo` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `ApartadoForo` (
  `IdApartadoForo` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(8000) NULL,
  `Apartados` DECIMAL(18,0) NULL,
  `Seleccion` TINYINT(1) NOT NULL DEFAULT 0,
  `Abierto` TINYINT(1) NOT NULL DEFAULT 0,
  `FechaCreacion` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NOT NULL DEFAULT 0,
  `PendPublicar` BIGINT NOT NULL DEFAULT 0,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `IdArbol` DECIMAL(18,0) NULL,
  `Principal` TINYINT(1) NULL DEFAULT 0
);
CREATE TABLE `Archivos` (
  `IdArchivo` DECIMAL(18,0) NOT NULL,
  `Version` INT NOT NULL DEFAULT 1,
  `Nombre` VARCHAR(255) NOT NULL,
  `NombreHD` VARCHAR(255) NOT NULL,
  `Extension` VARCHAR(20) NULL,
  `FechaCarga` DATETIME(3) NULL,
  `FechaMod` DATETIME(3) NULL,
  `Url` VARCHAR(255) NOT NULL,
  `Activo` INT NOT NULL DEFAULT 0,
  `IdUsuario` DECIMAL(18,0) NULL DEFAULT 0,
  `Tamanyo` DOUBLE NULL DEFAULT 0,
  `EsZip` TINYINT NULL DEFAULT 0,
  `Titulo` VARCHAR(1000) NULL,
  `Descripcion` VARCHAR(4000) NULL
);
CREATE TABLE `Atributos` (
  `IdAtributo` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NULL,
  `Nombre` VARCHAR(50) NULL,
  `NombreInterno` VARCHAR(50) NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdTipoDato` DECIMAL(18,0) NOT NULL,
  `longitud` DECIMAL(18,0) NULL,
  `EnlaceElemento` DECIMAL(18,0) NOT NULL DEFAULT 0,
  `EsObligatorio` TINYINT(1) NULL DEFAULT 0,
  `EsMultiple` TINYINT(1) NULL DEFAULT 0,
  `Orden` DECIMAL(18,0) NULL,
  `EsOculto` TINYINT(1) NULL DEFAULT 0,
  `EsBorrable` TINYINT(1) NULL DEFAULT 1,
  `EsEditable` TINYINT(1) NULL DEFAULT 1,
  `EsListable` TINYINT(1) NULL DEFAULT 0,
  `IdUsuario` DECIMAL(18,0) NULL,
  `ReadAtributo` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Version` DECIMAL(18,0) NULL
);
CREATE TABLE `CatConCatElem` (
  `IdConexion` DECIMAL(18,0) NOT NULL,
  `IdCategoria` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `Categorias` (
  `idCategoria` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NULL,
  `Descripcion` LONGTEXT NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `Version` DECIMAL(18,0) NULL
);
CREATE TABLE `Conexion` (
  `IdConexion` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Inicio` DATETIME(3) NOT NULL,
  `Fin` DATETIME(3) NULL,
  `Tiempo` DECIMAL(18,0) NULL,
  `IdGrupo` DECIMAL(18,0) NULL,
  `SessionId` DECIMAL(18,0) NULL
);
CREATE TABLE `Contenido` (
  `IdContenido` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `Direccion` VARCHAR(255) NULL,
  `Sugerencia` VARCHAR(255) NULL,
  `Fuente` VARCHAR(255) NULL,
  `Fichero` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0
);
CREATE TABLE `Contenido_ç_Fichero` (
  `IdContenido` DECIMAL(18,0) NOT NULL,
  `IdArchivo` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `ConWeb` (
  `IdConWeb` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Descripcion` LONGTEXT NULL,
  `Fichero` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `Fuente` VARCHAR(255) NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `SicFoto` DECIMAL(18,0) NULL
);
CREATE TABLE `Cronica` (
  `IdCronica` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Fichero` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `Fuente` VARCHAR(255) NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `SicFoto` DECIMAL(18,0) NULL
);
CREATE TABLE `Cronica_ç_FotosCronica` (
  `IdCronica` DECIMAL(18,0) NOT NULL,
  `FotosCronica` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `Elementos` (
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NULL,
  `NombreInterno` VARCHAR(50) NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `ChaElemento` BIGINT NOT NULL DEFAULT 0,
  `NewAtributo` BIGINT NOT NULL DEFAULT 0,
  `NewEjemplar` BIGINT NOT NULL DEFAULT 0,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadElemento` BIGINT NOT NULL DEFAULT (9223372036854775807),
  `PendPublicar` BIGINT NOT NULL DEFAULT 0,
  `FechaCreacion` DATETIME(3) NULL,
  `Version` DECIMAL(18,0) NULL,
  `icono` VARCHAR(255) NULL
);
CREATE TABLE `Enlace` (
  `IdEnlace` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Enlace` VARCHAR(255) NULL
);
CREATE TABLE `Escenarios` (
  `IdEscenarios` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Imagen` DECIMAL(18,0) NULL
);
CREATE TABLE `Eventos` (
  `IdEventos` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Fecha` DATETIME(3) NULL,
  `HoraIni` DATETIME(3) NULL,
  `HoraFin` DATETIME(3) NULL,
  `Aforo` INT NULL,
  `Fichero` DECIMAL(18,0) NULL,
  `FechaAct` DATETIME(3) NULL,
  `FechaDes` DATETIME(3) NULL
);
CREATE TABLE `FilConFiltroArbol` (
  `IdFiltro` DECIMAL(18,0) NOT NULL,
  `IdArbol` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `FilConFiltroEjem` (
  `IdFiltro` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `IdEjemplar` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE `FilFiltros` (
  `IdFiltro` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NOT NULL DEFAULT 0,
  `PendPublicar` BIGINT NOT NULL DEFAULT 0,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Version` DECIMAL(18,0) NULL
);
CREATE TABLE `Foro` (
  `IdForo` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(8000) NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `IdPrincipal` DECIMAL(18,0) NULL,
  `IdArbol` DECIMAL(18,0) NULL,
  `Seleccion` TINYINT(1) NULL DEFAULT 0,
  `Abierto` TINYINT(1) NULL DEFAULT 0,
  `Obligatorio` TINYINT(1) NULL DEFAULT 0,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NOT NULL DEFAULT 0,
  `PendPublicar` BIGINT NOT NULL DEFAULT 0
);
CREATE TABLE `Foro_ç_ApartadoForo` (
  `IdForo` DECIMAL(18,0) NOT NULL,
  `ApartadoForo` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `FotoCronica` (
  `IdFotoCronica` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Foto` DECIMAL(18,0) NULL
);
CREATE TABLE `isAvisosEntrada` (
  `idisMsgEntrada` DECIMAL(18,0) NOT NULL,
  `idisMsgSystem` DECIMAL(18,0) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaLeido` DATETIME(3) NULL,
  `FechaMostrado` DATETIME(3) NULL,
  `FechaBorrado` DATETIME(3) NULL,
  `Leido` INT NULL,
  `Mostrado` INT NULL,
  `FechaCreacion` DATETIME(3) NULL,
  `DelEjemplar` BIGINT NULL,
  `ChaEjemplar` BIGINT NULL,
  `ReadEjemplar` BIGINT NULL,
  `PendPublicar` BIGINT NULL
);
CREATE TABLE `isAvisosSystem` (
  `idisMsgSystem` DECIMAL(18,0) NOT NULL,
  `Asunto` VARCHAR(255) NULL,
  `Contenido` VARCHAR(4000) NULL,
  `NivelAviso` DECIMAL(18,0) NULL,
  `Mostrado` TINYINT(1) NULL DEFAULT 0,
  `Leido` TINYINT(1) NULL DEFAULT 0,
  `TipoAviso` DECIMAL(18,0) NULL DEFAULT 0,
  `Remitente` DECIMAL(18,0) NULL DEFAULT 0,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Fichero` DECIMAL(18,0) NULL,
  `Registro` TINYINT(1) NULL
);
CREATE TABLE `isRelEjem` (
  `IdElemOrigen` DECIMAL(18,0) NOT NULL,
  `IdEjeOrigen` DECIMAL(18,0) NOT NULL,
  `IdElemAsociado` DECIMAL(18,0) NOT NULL,
  `IdEjeAsociado` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `isRelElem2Ejem` (
  `IdElemOrigen` DECIMAL(18,0) NULL,
  `IdElemDestino` DECIMAL(18,0) NULL,
  `IdEjeDestino` DECIMAL(18,0) NULL,
  `Multiple` TINYINT NULL,
  `Orden` DECIMAL(18,0) NULL,
  `Obligatorio` TINYINT NULL
);
CREATE TABLE `Itinerario` (
  `IdItinerario` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Imagen` DECIMAL(18,0) NULL,
  `Sonido` DECIMAL(18,0) NULL,
  `Elemento` INT NULL,
  `Ejemplar` INT NULL,
  `Orden` INT NULL,
  `Escala` VARCHAR(255) NULL,
  `Zona` INT NULL
);
CREATE TABLE `Localidad` (
  `IdLocalidad` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Fichero` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `Fuente` VARCHAR(255) NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `SicFoto` DECIMAL(18,0) NULL
);
CREATE TABLE `LstActividadTipo` (
  `IdTipo` DECIMAL(18,0) NOT NULL,
  `Tipo` VARCHAR(255) NOT NULL
);
CREATE TABLE `LstisAvisosSystemNivelAviso` (
  `IdNivelAviso` DECIMAL(18,0) NOT NULL,
  `NivelAviso` VARCHAR(255) NULL
);
CREATE TABLE `LstisAvisosSystemTipoAviso` (
  `IdTipoAviso` DECIMAL(18,0) NOT NULL,
  `TipoAviso` VARCHAR(255) NULL
);
CREATE TABLE `LstRegTareaEstado` (
  `IdEstado` DECIMAL(18,0) NOT NULL,
  `Estado` VARCHAR(255) NULL
);
CREATE TABLE `LstTareaTipo` (
  `IdTipo` DECIMAL(18,0) NOT NULL,
  `Tipo` VARCHAR(255) NOT NULL
);
CREATE TABLE `LsttesttestEstadisticas` (
  `IdEstadisticas` DECIMAL(18,0) NOT NULL,
  `Tipo` VARCHAR(255) NULL
);
CREATE TABLE `LsttesttestTipo` (
  `IdTipo` DECIMAL(18,0) NOT NULL,
  `Tipo` VARCHAR(255) NOT NULL
);
CREATE TABLE `Mensaje` (
  `IdMensaje` DECIMAL(18,0) NOT NULL,
  `Mensaje` VARCHAR(4000) NULL,
  `Fecha` DATETIME(3) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0
);
CREATE TABLE `MensajeForo` (
  `IdMensajeForo` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Mensaje` VARCHAR(8000) NULL,
  `Archivo` VARCHAR(255) NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NOT NULL DEFAULT 0,
  `PendPublicar` BIGINT NOT NULL DEFAULT 0
);
CREATE TABLE `MINBORRAR` (
  `id` DECIMAL(18,0) NOT NULL,
  `nombre` VARCHAR(200) NULL,
  `Localidad` VARCHAR(255) NULL,
  `idprov` DECIMAL(18,0) NULL,
  `idEtiprov` DECIMAL(18,0) NULL,
  `idPadre` DECIMAL(18,0) NULL,
  `idEtiqueta` DECIMAL(18,0) NULL,
  `IdGen` DECIMAL(18,0) NULL,
  `IdPar` DECIMAL(18,0) NULL
);
CREATE TABLE `MINCOVER` (
  `Codigo` DECIMAL(18,0) NOT NULL,
  `IdEtiProvincia` INT NULL,
  `IdEtiComunidad` INT NULL
);
CREATE TABLE `Minerales de muro en Vitrina` (
  `Mineral principal` VARCHAR(50) NULL,
  `Variedad` VARCHAR(50) NULL,
  `Mina o cantera` VARCHAR(50) NULL,
  `Municipio` VARCHAR(50) NULL,
  `Provincia` VARCHAR(50) NULL,
  `Región` VARCHAR(50) NULL,
  `País` VARCHAR(50) NULL,
  `Vitrina` VARCHAR(50) NULL,
  `Estante` VARCHAR(50) NULL,
  `Código` VARCHAR(50) NULL,
  `id` DECIMAL(18,0) NULL
);
CREATE TABLE `mineralesETSIMinas` (
  `Medida en mm` DOUBLE NULL,
  `Medida en mm1` DOUBLE NULL,
  `Medida en mm2` DOUBLE NULL,
  `Clasificación química` VARCHAR(255) NULL,
  `Código` DOUBLE NULL,
  `Colección` VARCHAR(255) NULL,
  `Mina o cantera` VARCHAR(255) NULL,
  `Mineral principal` VARCHAR(255) NULL,
  `Minerales asociados` VARCHAR(255) NULL,
  `Municipio` VARCHAR(255) NULL,
  `Municipio antiguo` VARCHAR(255) NULL,
  `Museo` VARCHAR(255) NULL,
  `País` VARCHAR(255) NULL,
  `Provincia` VARCHAR(255) NULL,
  `Región` VARCHAR(255) NULL,
  `Región antigua` VARCHAR(255) NULL,
  `Sistema crist` VARCHAR(255) NULL,
  `Variedad` VARCHAR(255) NULL,
  `Vitrina` VARCHAR(255) NULL
);
CREATE TABLE `MineralGen` (
  `IdMineralGen` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `name` VARCHAR(255) NULL,
  `Formula` VARCHAR(255) NULL,
  `Clasificacion` VARCHAR(255) NULL,
  `Aplicacion` LONGTEXT NULL,
  `peso` DOUBLE NULL,
  `Dureza` DOUBLE NULL,
  `Etimologia` LONGTEXT NULL,
  `Variedades` LONGTEXT NULL,
  `Yacimiento` LONGTEXT NULL
);
CREATE TABLE `MineralPar` (
  `IdMineralPar` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` LONGTEXT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Foto` DECIMAL(18,0) NULL,
  `Lugar` LONGTEXT NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `FecFoto` DATETIME(3) NULL,
  `AutorFoto` VARCHAR(255) NULL,
  `Procedencia` VARCHAR(255) NULL
);
CREATE TABLE `MineralPar2` (
  `IdMineralPar` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` LONGTEXT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Foto` DECIMAL(18,0) NULL,
  `Lugar` LONGTEXT NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `FecFoto` DATETIME(3) NULL,
  `AutorFoto` VARCHAR(255) NULL,
  `Procedencia` VARCHAR(255) NULL
);
CREATE TABLE `MINGEN$` (
  `NOMBRE` VARCHAR(255) NULL,
  `INGLES` VARCHAR(255) NULL,
  `CLASIFICAC` VARCHAR(255) NULL,
  `SISTEMA` DOUBLE NULL,
  `FORMULA` VARCHAR(255) NULL,
  `COLOR` DOUBLE NULL,
  `COLOR2` DOUBLE NULL,
  `COLOR3` DOUBLE NULL,
  `COLOR4` DOUBLE NULL,
  `COLOR5` DOUBLE NULL,
  `COLOR6` DOUBLE NULL,
  `COLOR7` DOUBLE NULL,
  `HABITO` DOUBLE NULL,
  `HABITO2` DOUBLE NULL,
  `HABITO3` DOUBLE NULL,
  `HABITO4` DOUBLE NULL,
  `HABITO5` DOUBLE NULL,
  `HABITO6` DOUBLE NULL,
  `BRILLO` DOUBLE NULL,
  `BRILLO2` DOUBLE NULL,
  `BRILLO3` DOUBLE NULL,
  `BRILLO4` DOUBLE NULL,
  `EXFOLIACIO` DOUBLE NULL,
  `RAYA` DOUBLE NULL,
  `RAYA2` DOUBLE NULL,
  `DUREZA` DOUBLE NULL,
  `PESOESPEC` DOUBLE NULL,
  `DIAGNOSTIC` VARCHAR(255) NULL,
  `ETIMOLOGIA` VARCHAR(255) NULL,
  `VARIEDADES` VARCHAR(255) NULL,
  `YACIMIENT1` VARCHAR(255) NULL,
  `YACIMIENT2` VARCHAR(255) NULL,
  `YACIMIENT3` VARCHAR(255) NULL,
  `MINASOCIA1` VARCHAR(255) NULL,
  `MINASOCIA2` VARCHAR(255) NULL,
  `MINASOCIA3` VARCHAR(255) NULL,
  `MINASOCIA4` VARCHAR(255) NULL,
  `MINASOCIA5` VARCHAR(255) NULL,
  `APLICACIO1` VARCHAR(255) NULL,
  `APLICACIO2` VARCHAR(255) NULL,
  `APLICACIO3` VARCHAR(255) NULL,
  `RAREZA` DOUBLE NULL,
  `LOCALESP1` VARCHAR(255) NULL,
  `LOCALESP2` VARCHAR(255) NULL,
  `LOCALESP3` VARCHAR(255) NULL,
  `LOCALESP4` VARCHAR(255) NULL,
  `LOCALESP5` VARCHAR(255) NULL,
  `PROVINCIA1` DOUBLE NULL,
  `PROVINCIA2` DOUBLE NULL,
  `PROVINCIA3` DOUBLE NULL,
  `PROVINCIA4` DOUBLE NULL,
  `PROVINCIA5` DOUBLE NULL,
  `LOCALEXTR1` VARCHAR(255) NULL,
  `LOCALEXTR2` VARCHAR(255) NULL,
  `LOCALEXTR3` VARCHAR(255) NULL,
  `PAIS1` DOUBLE NULL,
  `PAIS2` DOUBLE NULL,
  `PAIS3` DOUBLE NULL,
  `CODIGO` VARCHAR(255) NULL
);
CREATE TABLE `Museo` (
  `IdMuseo` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Fichero` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL,
  `Fuente` VARCHAR(255) NULL,
  `SicResumen` VARCHAR(4000) NULL,
  `SicFoto` DECIMAL(18,0) NULL
);
CREATE TABLE `MUSEOSborrar` (
  `MUSEO` VARCHAR(255) NULL,
  `DEPENDE` VARCHAR(255) NULL,
  `DIR_CALLE` VARCHAR(255) NULL,
  `SITUACION` VARCHAR(255) NULL,
  `HORARIO` VARCHAR(255) NULL,
  `RESPONSABL` VARCHAR(255) NULL,
  `TELEFONO` VARCHAR(255) NULL,
  `CAPAC_PERS` DOUBLE NULL,
  `DESCRIPCIO` VARCHAR(255) NULL,
  `CODIGO` VARCHAR(255) NULL
);
CREATE TABLE `Papeles` (
  `IdPapeles` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Imagen` DECIMAL(18,0) NULL,
  `Escenario` DECIMAL(18,0) NULL,
  `Orden` INT NULL,
  `Transparencia` INT NULL,
  `Transicion` INT NULL,
  `EnLista` TINYINT(1) NULL,
  `ConZonaEjemplares` TINYINT(1) NULL
);
CREATE TABLE `PlaArbol` (
  `IdArbol` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NOT NULL DEFAULT 0,
  `IdEjemplar` DECIMAL(18,0) NOT NULL DEFAULT 0,
  `Nombre` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `Estructura` DECIMAL(18,0) NOT NULL DEFAULT 1,
  `ChaEjemplar` BIGINT NOT NULL DEFAULT 0,
  `DelEjemplar` BIGINT NOT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NOT NULL DEFAULT 0,
  `NewRama` BIGINT NOT NULL DEFAULT 0,
  `DelRama` BIGINT NOT NULL DEFAULT (9223372036854775807),
  `PendPublicar` BIGINT NOT NULL DEFAULT 0,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Version` DECIMAL(18,0) NULL DEFAULT 1,
  `Proceso` VARCHAR(600) NULL
);
CREATE TABLE `PlaCoRamaElem` (
  `IdColabora` DECIMAL(18,0) NOT NULL,
  `IdRama` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `IdEjemplar` DECIMAL(18,0) NOT NULL,
  `Validar` TINYINT(1) NOT NULL
);
CREATE TABLE `PlaEstructura` (
  `IdEstructura` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NULL
);
CREATE TABLE `PlaRama` (
  `IdRama` DECIMAL(18,0) NOT NULL,
  `IdPadre` DECIMAL(18,0) NOT NULL,
  `IdArbol` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `IdEjemplar` DECIMAL(18,0) NOT NULL,
  `Tipo` INT NOT NULL,
  `Orden` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Version` DECIMAL(18,0) NULL DEFAULT 1,
  `Proceso` VARCHAR(600) NULL,
  `ReadEjemplar` BIGINT NULL DEFAULT (-1),
  `DelEjemplar` BIGINT NULL,
  `ChaEjemplar` BIGINT NULL,
  `PendPublicar` BIGINT NULL,
  `Publico` BIGINT NULL
);
CREATE TABLE `RegCorreo` (
  `IdRegCorreo` DECIMAL(18,0) NOT NULL,
  `Asunto` VARCHAR(255) NULL,
  `Para` VARCHAR(4000) NULL,
  `De` VARCHAR(4000) NULL,
  `Fichero` DECIMAL(18,0) NULL,
  `Texto` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0
);
CREATE TABLE `RegCorreo_ç_ParaUsr` (
  `IdRegCorreo` DECIMAL(18,0) NOT NULL,
  `ParaUsr` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `RegEjemplarUsr` (
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `IdEjemplar` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Visitas` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `RegEjemplarUsrFecha` (
  `IdReg` DECIMAL(18,0) NOT NULL,
  `IdElemento` DECIMAL(18,0) NULL,
  `IdEjemplar` DECIMAL(18,0) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE `ReglaAviso` (
  `IdReglaAviso` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(200) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `IdGrupo` DECIMAL(18,0) NULL,
  `Activo` TINYINT(1) NULL,
  `Tipo` DECIMAL(18,0) NULL,
  `GrupoOUsuario` TINYINT(1) NULL,
  `Medio` DECIMAL(18,0) NULL,
  `Etiqueta` DECIMAL(18,0) NULL,
  `IdElemento` DECIMAL(18,0) NULL,
  `IdAtributo1` DECIMAL(18,0) NULL,
  `IdAtributo2` DECIMAL(18,0) NULL,
  `IdAtributo3` DECIMAL(18,0) NULL,
  `Valor1` VARCHAR(200) NULL,
  `Valor2` VARCHAR(200) NULL,
  `Valor3` VARCHAR(200) NULL
);
CREATE TABLE `RegTarea` (
  `IdRegTarea` DECIMAL(18,0) NOT NULL,
  `IdTarea` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Paso` DECIMAL(18,0) NOT NULL DEFAULT 1,
  `Comentario` VARCHAR(4000) NULL,
  `Estado` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0
);
CREATE TABLE `RegTareas` (
  `IdRegTareas` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `IdTarea` INT NULL
);
CREATE TABLE `SegAcciones` (
  `IdAccion` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NOT NULL
);
CREATE TABLE `SegCambioPermisos` (
  `IdElemento` DECIMAL(18,0) NOT NULL,
  `IdGrupo` DECIMAL(18,0) NOT NULL,
  `NivelPublicar` INT NOT NULL DEFAULT 0
);
CREATE TABLE `SegConGrupoUsr` (
  `IdGrupo` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `IdRol` DECIMAL(18,0) NOT NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Perfil` VARCHAR(4000) NULL
);
CREATE TABLE `SegGrupos` (
  `IdGrupo` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NULL,
  `Descripcion` VARCHAR(1000) NULL,
  `NoVisible` TINYINT NOT NULL DEFAULT 0,
  `NoDel` TINYINT NOT NULL DEFAULT 0,
  `EsAdmin` TINYINT NOT NULL DEFAULT 0,
  `Existe` TINYINT NOT NULL DEFAULT 0,
  `Panel` VARCHAR(2000) NULL,
  `Icono` VARCHAR(255) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `FechaActiv` DATETIME(3) NULL,
  `FechaDesactiv` DATETIME(3) NULL,
  `LimitUser` DECIMAL(18,0) NULL DEFAULT 0,
  `LimitResource` DECIMAL(18,0) NULL DEFAULT 0,
  `Orden` INT NULL,
  `Activado` TINYINT NULL DEFAULT 1
);
CREATE TABLE `SegNivelPub` (
  `IdNivelPublicar` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NOT NULL
);
CREATE TABLE `SegObjetos` (
  `IdObjeto` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NOT NULL
);
CREATE TABLE `SegRol` (
  `IdRol` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `NoVisible` TINYINT NOT NULL DEFAULT 0,
  `NoDel` TINYINT NOT NULL DEFAULT 0,
  `IdNivelPublicar` DECIMAL(18,0) NOT NULL DEFAULT 1,
  `AdminGrup` INT NULL DEFAULT 0,
  `CambContrasena` INT NULL DEFAULT 0,
  `EnviaCorreo` INT NULL DEFAULT 0,
  `OpcionA` INT NULL DEFAULT 0,
  `OpcionB` INT NULL DEFAULT 0,
  `OpcionC` INT NULL DEFAULT 0,
  `OpcionD` INT NULL DEFAULT 0
);
CREATE TABLE `SegRolAccion` (
  `IdRol` DECIMAL(18,0) NOT NULL,
  `IdObjeto` DECIMAL(18,0) NOT NULL,
  `IdAccion` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `SegUsuarios` (
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `NombreEntrada` VARCHAR(50) NOT NULL,
  `NombreCompleto` VARCHAR(50) NULL,
  `Clave` VARCHAR(50) NOT NULL,
  `Correo` VARCHAR(255) NULL,
  `IP` VARCHAR(20) NULL,
  `Validar` VARCHAR(20) NULL,
  `Conectado` INT NOT NULL DEFAULT 0,
  `NoVisible` TINYINT NOT NULL DEFAULT 0,
  `NoDel` TINYINT NOT NULL DEFAULT 0,
  `Activo` TINYINT NULL DEFAULT 1,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Foto` DECIMAL(18,0) NULL,
  `Observaciones` VARCHAR(255) NULL,
  `Movil` DECIMAL(18,0) NULL,
  `FechaNacimiento` DATETIME(3) NULL,
  `Direccion` VARCHAR(255) NULL,
  `CCAA` VARCHAR(255) NULL,
  `Localidad` VARCHAR(255) NULL,
  `Empresa` VARCHAR(255) NULL,
  `CodPostal` VARCHAR(255) NULL,
  `Sexo` VARCHAR(255) NULL,
  `Web` VARCHAR(255) NULL,
  `Panel` VARCHAR(2000) NULL DEFAULT ('<Principal><Panel id="Panel1"><Titulo/><IdElemento>0</IdElemento><Orden>A1</Orden><Registros>10</Registros><Icono>inforgentrans.gif</Icono><Etiquetas/></Panel><Panel id="Panel2"><Titulo/><IdElemento>0</IdElemento><Orden>A1</Orden><Registros>10</Registros><Icono>nottrans.gif</Icono><Etiquetas/></Panel><Panel id="Panel3"><Titulo/><IdElemento>0</IdElemento><Orden>A1</Orden><Registros>5</Registros><Icono>activtrans.gif</Icono><Etiquetas/></Panel><Panel id="Panel4"><Titulo/><IdElemento>0</IdElemento><Orden>A1</Orden><Registros>10</Registros><Icono>activtrans.gif</Icono><Etiquetas/></Panel><Panel id="PanelIndices"><Automatico id="PanelIndices"><Activado>1</Activado><Panel id="Automatico"><Titulo>Indices</Titulo><Orden>D1</Orden><Registros>10</Registros><Etiquetas/><IdElemento>6</IdElemento></Panel></Automatico><Manual id="PanelIndices"><Activado/><Panel id="Manual"><Titulo/><IdEjemplar/><IdElemento>6</IdElemento><X/></Panel></Manual></Panel></Principal>'),
  `MiPortal` TINYINT NULL DEFAULT 0
);
CREATE TABLE `sysdiagrams` (
  `name` LONGTEXT NOT NULL,
  `principal_id` INT NOT NULL,
  `diagram_id` INT NOT NULL,
  `version` INT NULL,
  `definition` LONGBLOB NULL
);
CREATE TABLE `Tarea` (
  `IdTarea` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaIni` DATETIME(3) NULL,
  `FechaFin` DATETIME(3) NULL,
  `Tipo` DECIMAL(18,0) NULL,
  `Fichero` DECIMAL(18,0) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0
);
CREATE TABLE `Tareas` (
  `IdTareas` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `FechaInicio` DATETIME(3) NULL,
  `FechaFin` DATETIME(3) NULL
);
CREATE TABLE `testCo_RespuestaCorrecta` (
  `IdPregunta` DECIMAL(18,0) NOT NULL,
  `IdRespuesta` DECIMAL(18,0) NOT NULL
);
CREATE TABLE `testco_test_pre_res` (
  `idtest` DECIMAL(18,0) NOT NULL,
  `idpregunta` DECIMAL(18,0) NOT NULL,
  `idrespuesta` DECIMAL(18,0) NOT NULL,
  `peso` DECIMAL(18,0) NULL,
  `orden` DECIMAL(18,0) NULL
);
CREATE TABLE `testNotaFinal` (
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `IdTest` DECIMAL(18,0) NOT NULL,
  `Nvez` DECIMAL(18,0) NOT NULL,
  `Nota` DOUBLE NULL,
  `EnviaProfesor` DECIMAL(18,0) NULL
);
CREATE TABLE `testPregunta` (
  `IdPregunta` DECIMAL(18,0) NOT NULL,
  `Texto` VARCHAR(255) NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(19,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `ReadEjemplar` BIGINT NULL DEFAULT (9223372036854775807),
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0,
  `MultipleSeleccion` DECIMAL(18,0) NULL
);
CREATE TABLE `testRespuesta` (
  `IdRespuesta` DECIMAL(18,0) NOT NULL,
  `Texto` VARCHAR(255) NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(19,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `ReadEjemplar` BIGINT NULL DEFAULT (9223372036854775807),
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0
);
CREATE TABLE `testResultado` (
  `IdResultado` DECIMAL(18,0) NOT NULL,
  `IdTest` DECIMAL(18,0) NULL,
  `IdPregunta` DECIMAL(18,0) NULL,
  `IdRespuesta` DECIMAL(18,0) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `Resultado` DECIMAL(10,0) NULL,
  `FechaRealizacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `NVez` DECIMAL(10,0) NULL
);
CREATE TABLE `testTest` (
  `IdTest` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `IdUsuario` DECIMAL(18,0) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `Puntuacion` DECIMAL(18,0) NOT NULL,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `Publico` BIGINT NULL DEFAULT 0,
  `NavegacionLibre` DECIMAL(18,0) NULL DEFAULT 0,
  `EnviarProfesor` DECIMAL(18,0) NULL DEFAULT 0,
  `VerResultado` DECIMAL(18,0) NULL DEFAULT 0,
  `RespuestasBlanco` DECIMAL(18,0) NULL DEFAULT 0,
  `TamPagina` DECIMAL(18,0) NOT NULL,
  `Tipo` DECIMAL(18,0) NULL DEFAULT 0,
  `NumeroVez` DECIMAL(18,0) NULL DEFAULT 1,
  `FechaInicio` DATETIME(3) NULL,
  `FechaFin` DATETIME(3) NULL,
  `AvanceNota` DECIMAL(18,0) NULL DEFAULT 0,
  `SaltarPantallaInicial` DECIMAL(18,0) NULL DEFAULT 0,
  `Estadisticas` BIGINT NULL DEFAULT 0,
  `tiepagina` DECIMAL(18,0) NULL,
  `salpagina` TINYINT(1) NULL
);
CREATE TABLE `TiposDatos` (
  `IdTipoDato` DECIMAL(18,0) NOT NULL,
  `Nombre` VARCHAR(50) NOT NULL,
  `Descripcion` LONGTEXT NULL,
  `Desde` DECIMAL(18,0) NULL,
  `Hasta` DECIMAL(18,0) NULL,
  `Fecha` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `NombreInterno` CHAR(50) NULL
);
CREATE TABLE `Zonas` (
  `IdZonas` DECIMAL(18,0) NOT NULL,
  `IdUsuario` DECIMAL(18,0) NOT NULL,
  `Titulo` VARCHAR(255) NOT NULL,
  `Descripcion` VARCHAR(4000) NULL,
  `FechaCreacion` DATETIME(3) NULL DEFAULT CURRENT_TIMESTAMP,
  `DelEjemplar` BIGINT NULL DEFAULT 0,
  `ChaEjemplar` BIGINT NULL DEFAULT 0,
  `ReadEjemplar` BIGINT NULL DEFAULT 0,
  `PendPublicar` BIGINT NULL DEFAULT 0,
  `X` INT NULL,
  `y` INT NULL,
  `Ancho` INT NULL,
  `Alto` INT NULL,
  `Busqueda` VARCHAR(4000) NULL,
  `Elemento` INT NULL,
  `Ejemplar` INT NULL,
  `Papel` INT NULL,
  `Imagen` DECIMAL(18,0) NULL,
  `Sonido` DECIMAL(18,0) NULL,
  `DireccionWeb` VARCHAR(255) NULL
);
