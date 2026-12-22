# Fase 3. Preparación de WordPress

## Objetivo

Preparar una instalación limpia y actualizada de WordPress conectada a MariaDB como destino de la migración de Minerales.

Esta fase deja reproducible el entorno WordPress. La reconstrucción semántica de las relaciones entre las tablas de Minerales corresponde a la fase de migración posterior.

## Arquitectura

```text
MariaDB
  │
  │ red Docker: mariadb_default
  ▼
WordPress
  │
  ├── imagen: wordpress:php8.3-apache
  ├── contenedor: wordpress-minerales-fase3
  ├── puerto: 3180
  └── datos: ./wordpress
La red Docker externa mariadb_default conecta WordPress con el servidor MariaDB utilizado por la migración.

## Requisitos

- Docker.
- Docker Compose.
- Red Docker externa mariadb_default.
- Servidor MariaDB accesible desde dicha red.
- Base de datos destinada a WordPress.
- Archivo .env en este directorio.

Comprobar la red:

    docker network inspect mariadb_default --format '{{.Name}}'

Debe devolver:

    mariadb_default

## Configuración

El despliegue se define en docker-compose.yml.

La configuración utiliza:

- Imagen wordpress:php8.3-apache.
- Contenedor wordpress-minerales-fase3.
- Puerto HTTP 3180.
- Red externa mariadb_default.
- Volumen ./wordpress:/var/www/html.
- Variables de entorno para la conexión con MariaDB.

Crear wordpress-fase3/.env con:

    WORDPRESS_DB_HOST=...
    WORDPRESS_DB_NAME=...
    WORDPRESS_DB_USER=...
    WORDPRESS_DB_PASSWORD=...

Los valores reales son específicos del entorno y no deben almacenarse en Git.

## Despliegue

Desde la raíz del repositorio:

    cd wordpress-fase3
    docker compose up -d

Comprobar el contenedor:

    docker ps --filter name=wordpress-minerales-fase3

Comprobar los logs si fuese necesario:

    docker logs wordpress-minerales-fase3

## Comprobación de WordPress

Comprobar la versión instalada:

    docker exec wordpress-minerales-fase3 wp core version --allow-root

La instalación preparada para esta migración utiliza WordPress 7.1.3.

También puede comprobarse el acceso HTTP:

    curl -I http://localhost:3180

## Comprobación de la conexión con MariaDB

La conexión se realiza mediante la red Docker externa mariadb_default y las variables definidas en .env.

Comprobar que WordPress está conectado a la base de datos:

    docker exec wordpress-minerales-fase3 wp db check --allow-root

El resultado esperado es una comprobación correcta de la base de datos.

## Persistencia

Los archivos de WordPress se almacenan en:

    wordpress-fase3/wordpress/

El directorio contiene la instalación desplegada y no se versiona en Git.

El repositorio contiene únicamente la configuración necesaria para reproducir el despliegue:

    wordpress-fase3/
    ├── docker-compose.yml
    └── README.md

El archivo .env tampoco se versiona.

## Relación con la migración de Minerales

Esta fase proporciona el destino WordPress para la migración.

El origen de los datos se encuentra en MariaDB, donde se ha reproducido la estructura relacional procedente del SQL Server original.

La transformación posterior debe respetar las relaciones reconstruidas del modelo de Minerales, incluyendo:

    MineralGen
        │
        │ relación N:M
        ▼
    MineralPar
        │
        ├── MineralPar2
        │
        └── Archivos

La definición y validación de estas relaciones pertenece a la fase de reconstrucción/migración de datos y no se modifica durante la preparación de WordPress.

## Resultado

Al finalizar esta fase se dispone de:

- WordPress actualizado y limpio.
- MariaDB preparado como base de datos del entorno WordPress.
- Conectividad entre WordPress y MariaDB mediante Docker.
- Configuración reproducible mediante docker-compose.yml.
- Credenciales separadas en .env.
- Entorno preparado para ejecutar la migración funcional de Minerales.
