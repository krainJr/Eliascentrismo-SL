################
# Aplicaciones WEB - Servicios de virtualizacion - Base de datos JOOMLA
###############
DB_JOOMLA:="DB-JML"

desplegar-db:
  #!/bin/bash
  incus exec DB-JML -- \
  apt-get update && apt-get upgrade -y \
  apt install -y mysql-server mysql-client msql-common openssl \
  systemctl enable --now mysql
  
