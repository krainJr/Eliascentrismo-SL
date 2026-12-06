# Eliascentrismo-SL

> Proyecto académico de 2.º de Administración de Sistemas Informáticos
> en Red (ASIR).

Eliascentrismo-SL es un laboratorio de infraestructura y servicios web
virtualizados. Automatiza mediante **Just** la creación y configuración
de un entorno basado en **Incus**, con servicios independientes,
direccionamiento privado, resolución DNS y publicación web mediante un
proxy inverso.

El proyecto sirve como práctica de administración de sistemas Linux,
virtualización, servicios web, bases de datos, redes, seguridad y
automatización.

> \[!WARNING\] Este repositorio tiene fines educativos y está en
> desarrollo. No debe desplegarse directamente en producción. Revisa los
> scripts antes de ejecutarlos y cambia todas las credenciales de
> ejemplo.
>
> **Aviso de seguridad:** se han detectado credenciales y material de
> clave privada publicados en el repositorio. Deben considerarse
> comprometidos: cambia las contraseñas, genera un nuevo par de
> claves/certificado y elimina los secretos tanto del repositorio como
> de su historial Git. No reutilices esas credenciales.

## Índice

-   [Arquitectura](#arquitectura)
-   [Servicios](#servicios)
-   [Estructura del repositorio](#estructura-del-repositorio)
-   [Requisitos](#requisitos)
-   [Despliegue](#despliegue)
-   [Automatización](#automatización)
-   [Red y direccionamiento](#red-y-direccionamiento)
-   [Copias de seguridad](#copias-de-seguridad)
-   [Seguridad](#seguridad)
-   [Equipo](#equipo)

## Arquitectura

La infraestructura se despliega en un proyecto de Incus llamado
`Eliascentrismo-SL`. Los servicios se separan en contenedores conectados
a una red privada con NAT.

El fichero `WEB.just` actúa como punto de entrada: define los parámetros
generales e importa las recetas de cada servicio. Así, las tareas de
creación, instalación y configuración pueden ejecutarse de forma
organizada y repetible.

### Diagrama de red

![Diagrama de red del
proyecto](https://github.com/user-attachments/assets/e174e696-f7ae-4e56-9b1d-1a829d246b16)

### Esquema lógico

``` text
                         Red externa
                              |
                         Host Incus
                              |
                 Eliascentrismo-SL (Incus)
                              |
                    Elias-NET 10.67.33.0/24
                              |
       +----------------------+----------------------+
       |                      |                      |
  Proxy inverso          DNS interno             Servicios
  Nginx Proxy             BIND9                independientes
  Manager (.40)           (.100)                     |
       |                                           +-- Joomla (.10)
       +-------------------------------------------+-- MySQL (.15)
                                                   +-- GLPI (.20)
                                                   +-- Nextcloud (.30)
                                                   +-- MariaDB (.35)
                                                   +-- Uptime Kuma (.5)
```

El esquema refleja las direcciones definidas en las recetas. Algunos
componentes disponen de recetas auxiliares que todavía requieren
integración o revisión antes de considerar completo el despliegue
automatizado.

## Servicios

  ------------------------------------------------------------------------
  Servicio              Función                          Dirección interna
  --------------------- --------------------- ----------------------------
  Joomla                Gestor de contenidos                 `10.67.33.10`
                        (CMS)                 

  MySQL para Joomla     Base de datos                        `10.67.33.15`
                        independiente         

  GLPI                  Gestión de activos y                 `10.67.33.20`
                        soporte TI            

  Nextcloud             Almacenamiento y                     `10.67.33.30`
                        colaboración          

  MariaDB para          Base de datos                        `10.67.33.35`
  Nextcloud             independiente         

  Nginx Proxy Manager   Proxy inverso y                      `10.67.33.40`
                        gestión de hosts      

  Uptime Kuma           Monitorización de                     `10.67.33.5`
                        disponibilidad        

  BIND9                 DNS interno y                       `10.67.33.100`
                        reenviador            
  ------------------------------------------------------------------------

### Joomla

Instalación automatizada de Joomla sobre Apache y PHP. Utiliza una
instancia MySQL separada, preparada mediante las recetas de `JOOMLA/`.

### GLPI

Servicio de gestión de activos y soporte TI. El repositorio incluye una
receta basada en el instalador comunitario de Incus (`GLPI/GLPI.just`).
Esta receta es independiente y debe revisarse su integración con el
despliegue general.

### Nextcloud

Instalación de Nextcloud sobre Apache y PHP, con MariaDB en un
contenedor separado. La receta prepara los módulos PHP, Apache y los
ficheros de la aplicación.

### Nginx Proxy Manager

Proxy inverso para publicar los servicios web mediante nombres de
dominio. El repositorio incluye recetas para crear el contenedor y
configurar un proxy host mediante la API de Nginx Proxy Manager.

### DNS (BIND9)

Servidor DNS con la zona interna `eliascentrismo.com`. Resuelve los
nombres de los servicios del laboratorio y reenvía las consultas
externas a servidores DNS públicos.

### Uptime Kuma

Servicio de monitorización para comprobar la disponibilidad de los
servicios. Su contenedor se crea mediante una receta independiente.

## Estructura del repositorio

``` text
Eliascentrismo-SL/
├── WEB.just                  # Orquestación principal
├── co-re.just                # Exportación e importación de contenedores
├── DNS/
│   └── DNS.just              # Configuración de BIND9
├── GLPI/
│   └── GLPI.just             # Creación de GLPI
├── JOOMLA/
│   ├── JOOMLA.just           # Instalación y configuración de Joomla
│   └── DB_JOOMLA.just        # Preparación de MySQL
├── NEXTCLOUD/
│   ├── nextcloud.just        # Instalación de Nextcloud
│   └── db_nextcloud.just     # Preparación de MariaDB
├── NPM/
│   ├── NPM.just              # Creación y configuración del proxy
│   └── sede-eliascentrismo-com.sh
│                             # Alta de un proxy host mediante API
├── kuma/
│   └── kuma.just             # Creación de Uptime Kuma
└── ssl/                      # Material TLS; no reutilizar claves publicadas
```

## Requisitos

El despliegue está pensado para un host Linux con:

-   **Incus** instalado y funcionando.
-   **Just** para ejecutar las recetas.
-   Acceso a Internet desde el host y los contenedores.
-   Permisos suficientes para administrar proyectos, perfiles, redes y
    contenedores de Incus.
-   Herramientas habituales como `bash`, `curl` y `openssl`. Algunas
    recetas también utilizan `jq`.

Las recetas utilizan imágenes Ubuntu y descargan componentes de sus
proveedores o del repositorio comunitario de scripts de Incus. Comprueba
las versiones y el contenido de esos instaladores antes de ejecutarlos.

## Despliegue

Clona el repositorio:

``` bash
git clone https://github.com/krainJr/Eliascentrismo-SL.git
cd Eliascentrismo-SL
```

Revisa primero los ficheros `.just`, especialmente las variables,
direcciones IP, contraseñas y comandos que ejecutan operaciones
privilegiadas.

Para iniciar el flujo principal:

``` bash
just -f WEB.just start
```

La receta `start` encadena las tareas principales:

1.  Crea el proyecto de Incus y la red `Elias-NET`.
2.  Prepara los contenedores definidos en `WEB.just`.
3.  Ejecuta las tareas declaradas en la receta `conf`.
4.  Muestra el estado de los proyectos, redes y contenedores.

> \[!NOTE\] El despliegue está en evolución. La receta principal no
> integra necesariamente todas las recetas auxiliares (por ejemplo, la
> creación alternativa de GLPI). Comprueba el resultado con `incus list`
> y revisa los errores antes de continuar.

Consultar las recetas disponibles:

``` bash
just --list -f WEB.just
```

Comprobar el estado de Incus:

``` bash
incus project list
incus network list
incus list
```

## Automatización

Las recetas se organizan por servicio y se importan desde `WEB.just`.

  -----------------------------------------------------------------------
  Fichero                             Recetas / tareas destacadas
  ----------------------------------- -----------------------------------
  `WEB.just`                          `start`, `base`, `machines`,
                                      `conf`, `cliente`, `destroy`

  `DNS/DNS.just`                      `dns-conf`

  `JOOMLA/JOOMLA.just`                `install-joomla`,
                                      `configure-joomla`

  `JOOMLA/DB_JOOMLA.just`             `joomla-db`

  `NEXTCLOUD/nextcloud.just`          `create-nextcloud`

  `NEXTCLOUD/db_nextcloud.just`       `nextcloud-db`

  `NPM/NPM.just`                      `npm-create`, `npm-conf`,
                                      `npm-selfsigned`

  `GLPI/GLPI.just`                    `glpi-crear`

  `kuma/kuma.just`                    `kuma-create`

  `co-re.just`                        `copiar-todos`, `copiar`,
                                      `restaurar`, `restaurar-todos`
  -----------------------------------------------------------------------

Ejemplos de ejecución desde el fichero principal:

``` bash
just -f WEB.just dns-conf
just -f WEB.just joomla-db
just -f WEB.just install-joomla
just -f WEB.just create-nextcloud
```

Las recetas importadas también pueden invocarse desde el fichero
principal. Consulta `just --list -f WEB.just` para comprobar los nombres
y parámetros disponibles en la versión actual.

## Red y direccionamiento

La configuración principal se encuentra al comienzo de `WEB.just`.

  Parámetro          Valor
  ------------------ -----------------------------
  Proyecto Incus     `Eliascentrismo-SL`
  Red Incus          `Elias-NET`
  Subred IPv4        `10.67.33.0/24`
  Puerta de enlace   `10.67.33.1`
  Rango DHCP         `10.67.33.150-10.67.33.200`
  DNS interno        `10.67.33.100`
  Dominio DNS        `eliascentrismo.com`

Las direcciones se asignan desde las recetas. Si cambias la subred o las
IP, actualiza también la zona DNS, las reglas de cortafuegos y las
direcciones de conexión a las bases de datos.

## Copias de seguridad

El fichero `co-re.just` incluye recetas para exportar e importar
contenedores de Incus.

Exportar todos los contenedores:

``` bash
just -f WEB.just copiar-todos
```

Exportar un contenedor concreto:

``` bash
just -f WEB.just copiar <nombre-del-contenedor>
```

Restaurar un contenedor exportado:

``` bash
just -f WEB.just restaurar <nombre-del-contenedor>
```

La restauración espera encontrar el archivo `.tar.gz` correspondiente en
el directorio de trabajo. Comprueba el nombre del archivo, el proyecto
de destino y los requisitos de almacenamiento y red.

> **Importante:** exportar un contenedor no sustituye a una estrategia
> de copias de seguridad de aplicación. Para Joomla, GLPI y Nextcloud,
> conserva también copias verificadas de sus bases de datos y datos
> persistentes. Prueba periódicamente la restauración.

## Seguridad

Este proyecto es un laboratorio académico. Antes de exponer cualquiera
de sus servicios:

-   Sustituye todas las contraseñas de ejemplo y evita almacenarlas en
    texto plano.
-   Usa un fichero `.env` local para los valores sensibles, exclúyelo
    mediante `.gitignore` y proporciona un `.env.example` sin secretos.
-   Revoca y regenera las claves privadas o certificados que hayan sido
    publicados.
-   Elimina credenciales y claves del historial Git; borrarlas del
    último commit no las elimina de los commits anteriores.
-   Revisa las reglas de `nftables`, los permisos de las bases de datos
    y los puertos publicados.
-   Configura certificados TLS válidos antes de publicar servicios en
    Internet.
-   Mantén Incus, las imágenes, los paquetes y las aplicaciones
    actualizados.
-   No ejecutes instaladores remotos sin revisar su procedencia y
    contenido.

## Equipo

Proyecto realizado como práctica académica de 2.º ASIR por:

-   Adrian Morata Tamajon
-   Elias Sverdlik Roldan
-   Cristobal Bonillo Grau

------------------------------------------------------------------------

**Eliascentrismo-SL** · Laboratorio de virtualización, servicios web y
automatización.
