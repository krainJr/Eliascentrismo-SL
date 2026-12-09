<img width="1152" height="1347" alt="diagrama-red-corregido" src="https://github.com/user-attachments/assets/17e20fb5-f653-4402-ac14-4a2314ff1768" /># Eliascentrismo-SL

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
proyecto](!<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="1152" height="1347" viewBox="0 0 1152 1347" role="img" aria-labelledby="title desc">
  <title id="title">Diagrama de red corregido</title>
  <desc id="desc">Diagrama de red 10.67.33.0/24. Las conexiones de Joomla y db-joomla son independientes y RT Incus tiene una sola conexión al switch.</desc>
  <defs>
    <linearGradient id="cardFill" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="#fff"/>
      <stop offset="1" stop-color="#e8edf1"/>
    </linearGradient>
    <linearGradient id="serverFill" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="#d7dce0"/>
      <stop offset="1" stop-color="#9ba5ad"/>
    </linearGradient>
    <filter id="shadow" x="-15%" y="-15%" width="130%" height="140%">
      <feDropShadow dx="1" dy="2" stdDeviation="2" flood-color="#000" flood-opacity=".28"/>
    </filter>
    <marker id="arrow" viewBox="0 0 6 6" refX="5.2" refY="3" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
      <path d="M0 0L6 3L0 6Z" fill="#050505"/>
    </marker>
    <marker id="routerArrow" viewBox="0 0 4 4" refX="3.6" refY="2" markerWidth="4" markerHeight="4" orient="auto-start-reverse">
      <path d="M0 0L4 2L0 4Z" fill="#087ba6"/>
    </marker>
    <symbol id="serverIcon" viewBox="0 0 78 100">
      <rect x="2" y="2" width="54" height="91" rx="5" fill="url(#serverFill)" stroke="#1265a9" stroke-width="3"/>
      <path d="M5 18H53M5 26H53" stroke="#edf2f5" stroke-width="3"/>
      <circle cx="11" cy="10" r="2.5" fill="#fff"/>
      <circle cx="20" cy="10" r="2.5" fill="#fff"/>
      <rect x="30" y="39" width="42" height="32" rx="3" fill="#d9efff" stroke="#1265a9" stroke-width="3"/>
      <rect x="35" y="44" width="32" height="22" fill="#b9def7"/>
      <path d="M48 71V78M39 80H58" stroke="#1265a9" stroke-width="4" stroke-linecap="round"/>
      <path d="M27 89L38 85L48 89" fill="none" stroke="#1265a9" stroke-width="3" stroke-linecap="round"/>
    </symbol>
    <style>
      .card { fill: url(#cardFill); stroke: #1768ad; stroke-width: 3.5; }
      .cardRule { stroke: #d3dce2; stroke-width: 1.5; }
      .line { fill: none; stroke: #050505; stroke-width: 4; stroke-linecap: square; stroke-linejoin: miter; }
      .title { font: 700 22px Arial, Helvetica, sans-serif; fill: #101820; text-anchor: middle; }
      .smallTitle { font: 700 20px Arial, Helvetica, sans-serif; fill: #101820; text-anchor: middle; }
      .detail { font: 20px Arial, Helvetica, sans-serif; fill: #101820; text-anchor: middle; }
      .port { font: 18px Arial, Helvetica, sans-serif; fill: #101820; text-anchor: middle; }
      .compactPort { font: 16px Arial, Helvetica, sans-serif; fill: #101820; text-anchor: middle; }
    </style>
  </defs>

  <!-- Fondo y área de la red -->
  <rect width="1152" height="1347" fill="#050505"/>
  <rect x="2" y="69" width="1148" height="1095" fill="#fff" stroke="#111" stroke-width="3"/>

  <!-- Subred -->
  <g filter="url(#shadow)">
    <rect x="394" y="2" width="365" height="70" rx="7" fill="#fff" stroke="#31536b" stroke-width="4"/>
    <text x="576" y="51" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="30" font-weight="700" fill="#15191d">10.67.33.0/24</text>
  </g>

  <!-- Conexiones superiores independientes -->
  <path class="line" d="M381 230V388H532V537" marker-end="url(#arrow)"/>
  <path class="line" d="M654 230V340H610V537" marker-end="url(#arrow)"/>
  <path class="line" d="M969 230V388H635V537" marker-end="url(#arrow)"/>

  <!-- Conexiones laterales -->
  <path class="line" d="M272 512H355V588H482" marker-end="url(#arrow)"/>
  <path class="line" d="M272 708H355V662H482" marker-end="url(#arrow)"/>
  <path class="line" d="M875 587H665" marker-end="url(#arrow)"/>
  <path class="line" d="M870 761H769V725H665" marker-end="url(#arrow)"/>
  <path class="line" d="M445 987H492V713" marker-end="url(#arrow)"/>

  <!-- Única conexión de RT Incus al switch; se eliminó la línea derecha -->
  <path class="line" d="M576 1110V713" marker-end="url(#arrow)"/>

  <!-- Uptime Kuma -->
  <g filter="url(#shadow)">
    <rect class="card" x="211" y="90" width="284" height="139" rx="11"/>
    <rect x="218" y="163" width="270" height="29" rx="4" fill="#eef2f5"/>
    <rect x="218" y="193" width="270" height="29" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="214" y="91" width="78" height="99"/>
    <text class="title" x="380" y="127">Uptime Kuma</text>
    <text class="detail" x="380" y="151">uptimekuma</text>
    <text class="detail" x="380" y="185">10.67.33.5</text>
    <text class="port" x="380" y="215">3001/TCP — Monitorización</text>
  </g>

  <!-- Joomla -->
  <g filter="url(#shadow)">
    <rect class="card" x="523" y="91" width="258" height="138" rx="11"/>
    <rect x="530" y="163" width="244" height="29" rx="4" fill="#eef2f5"/>
    <rect x="530" y="193" width="244" height="29" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="526" y="92" width="76" height="98"/>
    <text class="title" x="661" y="126">Joomla</text>
    <text class="detail" x="661" y="151">jml / joomla</text>
    <text class="detail" x="661" y="185">10.67.33.10</text>
    <text class="port" x="661" y="215">80/TCP — Web HTTP</text>
  </g>

  <!-- Base de datos Joomla -->
  <g filter="url(#shadow)">
    <rect class="card" x="812" y="91" width="320" height="138" rx="11"/>
    <rect x="819" y="163" width="306" height="29" rx="4" fill="#eef2f5"/>
    <rect x="819" y="193" width="306" height="29" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="815" y="92" width="76" height="98"/>
    <text class="smallTitle" x="1008" y="122">Base de datos de</text>
    <text class="smallTitle" x="1008" y="145">Joomla</text>
    <text class="detail" x="1008" y="171">db-joomla</text>
    <text class="detail" x="1008" y="197">10.67.33.15</text>
    <text class="port" x="1008" y="219">3306/TCP — MySQL</text>
  </g>

  <!-- Nextcloud -->
  <g filter="url(#shadow)">
    <rect class="card" x="11" y="446" width="261" height="134" rx="10"/>
    <rect x="18" y="516" width="247" height="27" rx="4" fill="#eef2f5"/>
    <rect x="18" y="544" width="247" height="27" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="13" y="447" width="76" height="96"/>
    <text class="title" x="171" y="487">Nextcloud</text>
    <text class="detail" x="171" y="512">nxcl / nextcloud</text>
    <text class="detail" x="171" y="538">10.67.33.30</text>
    <text class="port" x="171" y="567">80/TCP — Web HTTP</text>
  </g>

  <!-- Base de datos Nextcloud -->
  <g filter="url(#shadow)">
    <rect class="card" x="11" y="632" width="261" height="148" rx="10"/>
    <rect x="18" y="713" width="247" height="27" rx="4" fill="#eef2f5"/>
    <rect x="18" y="741" width="247" height="31" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="13" y="633" width="76" height="101"/>
    <text class="title" x="171" y="663">Base de datos de</text>
    <text class="title" x="171" y="687">Nextcloud</text>
    <text class="detail" x="171" y="712">db-nxcl</text>
    <text class="detail" x="171" y="738">10.67.33.35</text>
    <text class="port" x="171" y="766">3306/TCP — MariaDB</text>
  </g>

  <!-- Switch central -->
  <g filter="url(#shadow)">
    <rect x="483" y="539" width="181" height="174" rx="12" fill="#fff" stroke="#1382aa" stroke-width="6"/>
    <path d="M515 605L550 586V598H581V612H550V624Z" fill="#087ba6"/>
    <path d="M650 572L615 591V579H584V565H615V553Z" fill="#087ba6"/>
    <path d="M650 641L615 660V648H584V634H615V622Z" fill="#087ba6"/>
    <path d="M500 675L535 656V668H566V682H535V694Z" fill="#087ba6"/>
  </g>

  <!-- GLPI -->
  <g filter="url(#shadow)">
    <rect class="card" x="876" y="511" width="267" height="137" rx="10"/>
    <rect x="883" y="582" width="253" height="27" rx="4" fill="#eef2f5"/>
    <rect x="883" y="610" width="253" height="29" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="878" y="512" width="76" height="97"/>
    <text class="title" x="1030" y="550">GLPI</text>
    <text class="detail" x="1030" y="576">glpi</text>
    <text class="detail" x="1030" y="603">10.67.33.20</text>
    <text class="port" x="1030" y="633">80/TCP — Web HTTP</text>
  </g>

  <!-- Nginx Proxy Manager -->
  <g filter="url(#shadow)">
    <rect class="card" x="871" y="695" width="272" height="165" rx="10"/>
    <rect x="878" y="781" width="258" height="29" rx="4" fill="#eef2f5"/>
    <rect x="878" y="811" width="258" height="42" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="873" y="696" width="76" height="100"/>
    <text class="title" x="1043" y="725">Nginx Proxy</text>
    <text class="title" x="1043" y="747">Manager</text>
    <text class="detail" x="1043" y="773">npm / NPM</text>
    <text class="detail" x="1043" y="799">10.67.33.40</text>
    <text class="compactPort" x="1043" y="825">80/TCP y 443/TCP — Web</text>
    <text class="compactPort" x="1043" y="849">81/TCP — Admin</text>
  </g>

  <!-- DNS -->
  <g filter="url(#shadow)">
    <rect class="card" x="188" y="915" width="257" height="148" rx="10"/>
    <rect x="195" y="992" width="243" height="29" rx="4" fill="#eef2f5"/>
    <rect x="195" y="1022" width="243" height="34" rx="4" fill="#e2e8ed"/>
    <use xlink:href="#serverIcon" x="190" y="916" width="76" height="100"/>
    <text class="title" x="342" y="961">DNS</text>
    <text class="detail" x="342" y="986">dns</text>
    <text class="detail" x="342" y="1015">10.67.33.100</text>
    <text class="port" x="342" y="1048">53/UDP y 53/TCP — DNS</text>
  </g>

  <!-- RT Incus: se conserva solo la conexión vertical central -->
  <g filter="url(#shadow)">
    <rect x="394" y="1162" width="365" height="180" rx="3" fill="url(#cardFill)" stroke="#31536b" stroke-width="4"/>
    <circle cx="576" cy="1168" r="59" fill="#fff" stroke="#1685aa" stroke-width="3"/>
    <path d="M552 1144L573.5 1165.5" fill="none" stroke="#087ba6" stroke-width="4.5" stroke-linecap="round" marker-start="url(#routerArrow)"/>
    <path d="M578.5 1170.5L600 1192" fill="none" stroke="#087ba6" stroke-width="4.5" stroke-linecap="round" marker-end="url(#routerArrow)"/>
    <path d="M552 1192L573.5 1170.5" fill="none" stroke="#087ba6" stroke-width="4.5" stroke-linecap="round" marker-start="url(#routerArrow)"/>
    <path d="M578.5 1165.5L600 1144" fill="none" stroke="#087ba6" stroke-width="4.5" stroke-linecap="round" marker-end="url(#routerArrow)"/>
    <text x="576" y="1260" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="28" font-weight="700" fill="#111">RT Incus</text>
    <text x="576" y="1291" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="26" fill="#111">10.67.33.1</text>
    <text x="576" y="1323" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="24" font-weight="700" fill="#111">(Enrutamiento y NAT)</text>
  </g>
</svg>
[Uploading diagrama-red-corregido.svg…]()
)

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
