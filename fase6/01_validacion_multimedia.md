# Fase 6 — Validación multimedia

## 1. Objetivo

Validar las referencias fotográficas de `MineralPar` relacionadas con
`MineralGen_MineralPar` y determinar si las fotografías aparentemente
ausentes de WordPress corresponden a recursos realmente no disponibles
o a duplicados históricos cuyo contenido ya ha sido recuperado.

## 2. Universo analizado

La relación `MineralGen_MineralPar` contiene 1252 relaciones.

De ellas:

- 1248 `MineralPar` tienen una fotografía distinta.
- 977 fotografías disponen de correspondencia directa mediante
  `Archivos.IdArchivo` y `_dsed_id_archivo`.
- 271 referencias no disponían de correspondencia directa.

## 3. Análisis de las 271 referencias

Las 271 referencias se dividieron en:

- 266 registros JPG con `Archivos.Tamanyo = 0`.
- 5 registros ZIP.

### 3.1. JPG con tamaño cero

Los 266 registros:

- existen en `Archivos`;
- tienen referencia fotográfica desde `MineralPar`;
- disponen de `Url` con extensión JPG;
- tienen `Tamanyo = 0`;
- no tienen correspondencia mediante `_dsed_id_archivo`;
- no existen físicamente en `/home/deadmin/RepoMinerales`;
- tampoco aparecen como contenido de ninguno de los ZIP del repositorio.

Se conservaron las listas reproducibles:

- `consultas/17_multimedia_jpg_266_ids.txt`
- `consultas/18_multimedia_jpg_266_urls.txt`
- `consultas/19_multimedia_jpg_266_encontrados_en_zip.txt`

El último fichero contiene cero registros.

### 3.2. ZIP históricos

Las cinco referencias ZIP corresponden a los `IdArchivo` 6468, 6469,
6470, 6471 y 6472.

Su contenido fue comparado mediante SHA-256 con los recursos recuperados.
Los cinco ZIP contienen el mismo recurso fotográfico que ya estaba
representado en WordPress mediante el attachment correspondiente al
`IdArchivo` 6465.

Por tanto, no se generaron cinco attachments duplicados.

## 4. Caso de control C101

El registro `C101.jpg` corresponde a:

- `Archivos.IdArchivo = 7071`
- `MineralPar.IdMineralPar = 2361`
- Mineral: `BOURNONITA`
- `MineralPar.Foto = 7071`
- `MineralPar.SicResumen = Vitrina: 9. Estante: 3. Código: C101`

La búsqueda global confirmó además la referencia `7071` en
`Minerales de muro en Vitrina`.

El fichero `C101.jpg` no existe en el repositorio físico y tampoco
aparece dentro de los ZIP disponibles.

## 5. Conclusión

Las 271 referencias que inicialmente aparecían como ausentes quedan
explicadas:

- 266 son referencias históricas JPG cuyo fichero físico no está
  disponible en el repositorio suministrado.
- 5 son referencias ZIP cuyo contenido ya estaba recuperado mediante
  otro registro histórico y no requieren attachments duplicados.

Con la evidencia disponible, no se atribuye la ausencia de los 266 JPG
a una pérdida producida por la migración WordPress.

No se considera correcto crear attachments artificiales para estos
recursos ausentes.

## 6. Criterio de migración

Antes de crear un attachment para una referencia multimedia se debe
comprobar:

1. correspondencia por `Archivos.IdArchivo`;
2. existencia física del recurso;
3. existencia dentro de archivos comprimidos;
4. coincidencia por contenido/hash cuando existan varios registros
   históricos que representen el mismo recurso.

Esto evita duplicaciones y evita fabricar recursos inexistentes.
