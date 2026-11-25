-- ==========================================================
-- 03_create_indexes_fk.sql
-- Generado desde SQL Server minerales_original
-- ==========================================================
 
ALTER TABLE `Actividad` ADD CONSTRAINT `PK_Actividad` PRIMARY KEY (`IdActividad`);
ALTER TABLE `Actividad_ç_Fichero` ADD CONSTRAINT `PK_Actividad_ç_Fichero` PRIMARY KEY (`IdActividad`, `IdArchivo`);
ALTER TABLE `ApartadoForo` ADD CONSTRAINT `PK_CategoriaForo` PRIMARY KEY (`IdApartadoForo`);
ALTER TABLE `Archivos` ADD CONSTRAINT `PK_Archivos` PRIMARY KEY (`IdArchivo`, `Version`);
ALTER TABLE `Atributos` ADD CONSTRAINT `PK_Atributos` PRIMARY KEY (`IdAtributo`);
ALTER TABLE `CatConCatElem` ADD CONSTRAINT `PK_CatConCatElem` PRIMARY KEY (`IdConexion`);
ALTER TABLE `Categorias` ADD CONSTRAINT `PK_Categorias` PRIMARY KEY (`idCategoria`);
ALTER TABLE `Conexion` ADD CONSTRAINT `PK_Conexion` PRIMARY KEY (`IdConexion`);
ALTER TABLE `Contenido` ADD CONSTRAINT `PK_Contenido` PRIMARY KEY (`IdContenido`);
ALTER TABLE `Contenido_ç_Fichero` ADD CONSTRAINT `PK_Contenido_ç_Fichero` PRIMARY KEY (`IdContenido`, `IdArchivo`);
ALTER TABLE `Elementos` ADD CONSTRAINT `PK_Elementos` PRIMARY KEY (`IdElemento`);
ALTER TABLE `FilConFiltroArbol` ADD CONSTRAINT `PK_FilConFiltroArbol` PRIMARY KEY (`IdFiltro`, `IdArbol`);
ALTER TABLE `FilConFiltroEjem` ADD CONSTRAINT `PK_FilConFiltroEjem` PRIMARY KEY (`IdFiltro`, `IdElemento`, `IdEjemplar`);
ALTER TABLE `FilFiltros` ADD CONSTRAINT `PK_FilFiltros` PRIMARY KEY (`IdFiltro`);
ALTER TABLE `Foro` ADD CONSTRAINT `PK_Foro` PRIMARY KEY (`IdForo`);
ALTER TABLE `Foro_ç_ApartadoForo` ADD CONSTRAINT `PK_ApartadoForo_ç_Apartados` PRIMARY KEY (`IdForo`, `ApartadoForo`);
ALTER TABLE `isAvisosEntrada` ADD CONSTRAINT `PK_isAvisosEntrada` PRIMARY KEY (`idisMsgEntrada`);
ALTER TABLE `isAvisosSystem` ADD CONSTRAINT `PK_isMsgSystem` PRIMARY KEY (`idisMsgSystem`);
ALTER TABLE `isRelEjem` ADD CONSTRAINT `PK_isRelEjem` PRIMARY KEY (`IdElemOrigen`, `IdEjeOrigen`, `IdElemAsociado`, `IdEjeAsociado`);
ALTER TABLE `LstActividadTipo` ADD CONSTRAINT `PK_LstTipoActividad` PRIMARY KEY (`IdTipo`);
ALTER TABLE `LstisAvisosSystemNivelAviso` ADD CONSTRAINT `PK_LstisAvisoSystemNivelAviso` PRIMARY KEY (`IdNivelAviso`);
ALTER TABLE `LstisAvisosSystemTipoAviso` ADD CONSTRAINT `PK_LstisAvisosSystemTipoAviso` PRIMARY KEY (`IdTipoAviso`);
ALTER TABLE `LsttesttestEstadisticas` ADD CONSTRAINT `PK_LsttesttestEstadisticas` PRIMARY KEY (`IdEstadisticas`);
ALTER TABLE `LsttesttestTipo` ADD CONSTRAINT `PK_LsttesttestTipo` PRIMARY KEY (`IdTipo`);
ALTER TABLE `Mensaje` ADD CONSTRAINT `PK_Mensaje` PRIMARY KEY (`IdMensaje`);
ALTER TABLE `MensajeForo` ADD CONSTRAINT `PK_MensajeForo` PRIMARY KEY (`IdMensajeForo`);
ALTER TABLE `PlaArbol` ADD CONSTRAINT `PK_PlaArbol` PRIMARY KEY (`IdArbol`);
ALTER TABLE `PlaCoRamaElem` ADD CONSTRAINT `PK_PlaCoRamaElem` PRIMARY KEY (`IdColabora`);
ALTER TABLE `PlaEstructura` ADD CONSTRAINT `PK_PlaEstructura` PRIMARY KEY (`IdEstructura`);
ALTER TABLE `PlaRama` ADD CONSTRAINT `PK_PlaRama` PRIMARY KEY (`IdRama`);
ALTER TABLE `RegCorreo` ADD CONSTRAINT `PK_RegCorreo` PRIMARY KEY (`IdRegCorreo`);
ALTER TABLE `RegEjemplarUsr` ADD CONSTRAINT `PK_RegEjemplarUsr` PRIMARY KEY (`IdElemento`, `IdEjemplar`, `IdUsuario`);
ALTER TABLE `RegEjemplarUsrFecha` ADD CONSTRAINT `PK__RegEjemplarUsrFe__65E11278` PRIMARY KEY (`IdReg`);
ALTER TABLE `ReglaAviso` ADD CONSTRAINT `PK_ReglaAviso` PRIMARY KEY (`IdReglaAviso`);
ALTER TABLE `RegTarea` ADD CONSTRAINT `PK_RegTarea` PRIMARY KEY (`IdTarea`, `IdUsuario`, `Paso`);
ALTER TABLE `SegAcciones` ADD CONSTRAINT `PK_SegAcciones` PRIMARY KEY (`IdAccion`);
ALTER TABLE `SegCambioPermisos` ADD CONSTRAINT `PK_SegCambioPermisos` PRIMARY KEY (`IdElemento`, `IdGrupo`);
ALTER TABLE `SegConGrupoUsr` ADD CONSTRAINT `PK_SegConGrupoUsr` PRIMARY KEY (`IdGrupo`, `IdUsuario`, `IdRol`);
ALTER TABLE `SegGrupos` ADD CONSTRAINT `PK_SegGrupos` PRIMARY KEY (`IdGrupo`);
ALTER TABLE `SegNivelPub` ADD CONSTRAINT `PK_SegNivelPub` PRIMARY KEY (`IdNivelPublicar`);
ALTER TABLE `SegObjetos` ADD CONSTRAINT `PK_SegObjetos` PRIMARY KEY (`IdObjeto`);
ALTER TABLE `SegRol` ADD CONSTRAINT `PK_SegRol` PRIMARY KEY (`IdRol`);
ALTER TABLE `SegRolAccion` ADD CONSTRAINT `PK_SegRolAccion` PRIMARY KEY (`IdRol`, `IdObjeto`, `IdAccion`);
ALTER TABLE `SegUsuarios` ADD CONSTRAINT `PK_SegUsuarios` PRIMARY KEY (`IdUsuario`);
ALTER TABLE `Tarea` ADD CONSTRAINT `PK_Tarea` PRIMARY KEY (`IdTarea`);
ALTER TABLE `testco_test_pre_res` ADD CONSTRAINT `PK_testco_test_pre_res` PRIMARY KEY (`idtest`, `idpregunta`, `idrespuesta`);
ALTER TABLE `testNotaFinal` ADD CONSTRAINT `PK_testNotaFinal` PRIMARY KEY (`IdUsuario`, `IdTest`, `Nvez`);
ALTER TABLE `testPregunta` ADD CONSTRAINT `PK_testPregunta` PRIMARY KEY (`IdPregunta`);
ALTER TABLE `testRespuesta` ADD CONSTRAINT `PK_testRespuesta` PRIMARY KEY (`IdRespuesta`);
ALTER TABLE `testResultado` ADD CONSTRAINT `PK_testResultado` PRIMARY KEY (`IdResultado`);
ALTER TABLE `testTest` ADD CONSTRAINT `PK_testTest` PRIMARY KEY (`IdTest`);
ALTER TABLE `TiposDatos` ADD CONSTRAINT `PK_TiposDatos` PRIMARY KEY (`IdTipoDato`);
 
 
CREATE INDEX `IX_RegEjemplarUsr` ON `RegEjemplarUsr` (`IdElemento`);
CREATE INDEX `IX_RegEjemplarUsr_1` ON `RegEjemplarUsr` (`IdEjemplar`);
CREATE INDEX `IX_RegEjemplarUsr_2` ON `RegEjemplarUsr` (`IdUsuario`);
 
ALTER TABLE `Atributos` ADD CONSTRAINT `FK_Atributos_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `Atributos` ADD CONSTRAINT `FK_Atributos_TiposDatos` FOREIGN KEY (`IdTipoDato`) REFERENCES `TiposDatos` (`IdTipoDato`);
ALTER TABLE `CatConCatElem` ADD CONSTRAINT `FK_CatConCatElem_Categorias` FOREIGN KEY (`IdCategoria`) REFERENCES `Categorias` (`idCategoria`);
ALTER TABLE `CatConCatElem` ADD CONSTRAINT `FK_CatConCatElem_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `FilConFiltroArbol` ADD CONSTRAINT `FK_FilConFiltroArbol_FilFiltros` FOREIGN KEY (`IdFiltro`) REFERENCES `FilFiltros` (`IdFiltro`);
ALTER TABLE `FilConFiltroArbol` ADD CONSTRAINT `FK_FilConFiltroArbol_PlaArbol` FOREIGN KEY (`IdArbol`) REFERENCES `PlaArbol` (`IdArbol`);
ALTER TABLE `FilConFiltroEjem` ADD CONSTRAINT `FK_FilConFiltroEjem_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `FilConFiltroEjem` ADD CONSTRAINT `FK_FilConFiltroEjem_FilFiltros` FOREIGN KEY (`IdFiltro`) REFERENCES `FilFiltros` (`IdFiltro`);
ALTER TABLE `PlaArbol` ADD CONSTRAINT `FK_PlaArbol_PlaEstructura` FOREIGN KEY (`Estructura`) REFERENCES `PlaEstructura` (`IdEstructura`);
ALTER TABLE `PlaCoRamaElem` ADD CONSTRAINT `FK_PlaCoRamaElem_Elementos` FOREIGN KEY (`IdRama`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `PlaCoRamaElem` ADD CONSTRAINT `FK_PlaCoRamaElem_PlaRama` FOREIGN KEY (`IdRama`) REFERENCES `PlaRama` (`IdRama`);
ALTER TABLE `PlaRama` ADD CONSTRAINT `FK_PlaRama_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `PlaRama` ADD CONSTRAINT `FK_PlaRama_PlaArbol` FOREIGN KEY (`IdArbol`) REFERENCES `PlaArbol` (`IdArbol`);
ALTER TABLE `RegCorreo_ç_ParaUsr` ADD CONSTRAINT `FK_RegCorreo_ç_ParaUsr_RegCorreo` FOREIGN KEY (`IdRegCorreo`) REFERENCES `RegCorreo` (`IdRegCorreo`);
ALTER TABLE `RegEjemplarUsr` ADD CONSTRAINT `FK_RegEjemplarUsr_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `RegEjemplarUsr` ADD CONSTRAINT `FK_RegEjemplarUsr_SegUsuarios` FOREIGN KEY (`IdUsuario`) REFERENCES `SegUsuarios` (`IdUsuario`);
ALTER TABLE `SegCambioPermisos` ADD CONSTRAINT `FK_SegCambioPermisos_Elementos` FOREIGN KEY (`IdElemento`) REFERENCES `Elementos` (`IdElemento`);
ALTER TABLE `SegConGrupoUsr` ADD CONSTRAINT `FK_SegConGrupoUsr_SegGrupos` FOREIGN KEY (`IdGrupo`) REFERENCES `SegGrupos` (`IdGrupo`);
ALTER TABLE `SegConGrupoUsr` ADD CONSTRAINT `FK_SegConGrupoUsr_SegRol` FOREIGN KEY (`IdRol`) REFERENCES `SegRol` (`IdRol`);
ALTER TABLE `SegConGrupoUsr` ADD CONSTRAINT `FK_SegConGrupoUsr_SegUsuarios` FOREIGN KEY (`IdUsuario`) REFERENCES `SegUsuarios` (`IdUsuario`);
ALTER TABLE `SegRol` ADD CONSTRAINT `FK_SegRol_SegNivelPub` FOREIGN KEY (`IdNivelPublicar`) REFERENCES `SegNivelPub` (`IdNivelPublicar`);
ALTER TABLE `SegRolAccion` ADD CONSTRAINT `FK_SegRolAccion_SegAcciones` FOREIGN KEY (`IdAccion`) REFERENCES `SegAcciones` (`IdAccion`);
ALTER TABLE `SegRolAccion` ADD CONSTRAINT `FK_SegRolAccion_SegObjetos` FOREIGN KEY (`IdObjeto`) REFERENCES `SegObjetos` (`IdObjeto`);
ALTER TABLE `SegRolAccion` ADD CONSTRAINT `FK_SegRolAccion_SegRol` FOREIGN KEY (`IdRol`) REFERENCES `SegRol` (`IdRol`);
ALTER TABLE `testco_test_pre_res` ADD CONSTRAINT `FK_testco_test_pre_res_testPregunta` FOREIGN KEY (`idpregunta`) REFERENCES `testPregunta` (`IdPregunta`);
ALTER TABLE `testco_test_pre_res` ADD CONSTRAINT `FK_testco_test_pre_res_testRespuesta` FOREIGN KEY (`idrespuesta`) REFERENCES `testRespuesta` (`IdRespuesta`);
