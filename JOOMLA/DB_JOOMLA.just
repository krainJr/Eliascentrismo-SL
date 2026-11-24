################
# Aplicaciones WEB - Servicios de virtualizacion - Base de datos JOOMLA
###############
DB_JOOMLA:="DB-JML"
DB_NAME   := "joomla"
DB_USER   := "joomla"
DB_HOST   := "%" 

desplegar-db:
  #!/bin/bash
  incus exec {{DB_JOOMLA}} --env DEBIAN_FRONTEND=noninteractive -- bash -c '
      set -e
      apt-get update
      apt-get upgrade -y
      apt-get install -y mysql-server mysql-client openssl
      systemctl enable --now mysql
    '

  incus exec {{DB_JOOMLA}} -- mysql <<SQL
    CREATE DATABASE IF NOT EXISTS {{DB_NAME}} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
    CREATE USER IF NOT EXISTS '{{DB_USER}}'@'{{DB_HOST}}' IDENTIFIED BY '${DB_PASS}';
    GRANT ALL PRIVILEGES ON {{DB_NAME}}.* TO '{{DB_USER}}'@'{{DB_HOST}}';
    FLUSH PRIVILEGES;
    SQL