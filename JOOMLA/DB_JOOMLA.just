################
# Aplicaciones WEB - Servicios de virtualizacion - Base de datos JOOMLA
###############
DB_JOOMLA:="db-joomla"
DB_NAME   := "joomla"
DB_USER   := "joomla"
DB_HOST   := "10.67.33.10" 
DB_PASS:= "CwUy277h50ww"

joomla-db:
  #!/bin/bash
  incus exec {{DB_JOOMLA}} --env DEBIAN_FRONTEND=noninteractive -- bash -c '
      set -e
      apt-get update
      apt-get upgrade -y
      apt-get install -y mysql-server mysql-client openssl
      systemctl enable --now mysql
    '

  # Bloque seguridad bloquea todos los intentos a mysql
  incus exec {{DB_JOOMLA}} -- bash -c "
      apt update
      apt install -y nftables

      nft add table inet project_fw
      nft 'add chain inet project_fw input { type filter hook input priority 10; policy accept; }'
      nft add rule inet project_fw input iifname lo accept
      nft add rule inet project_fw input ct state established,related accept
      nft add rule inet project_fw input ip saddr 10.67.33.10 tcp dport 3306 accept
      nft add rule inet project_fw input tcp dport 3306 drop
  "

  incus exec {{DB_JOOMLA}} -- bash -c "sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mysql.conf.d/mysqld.cnf"
  incus exec {{DB_JOOMLA}} -- systemctl restart mysql

  incus exec {{DB_JOOMLA}} -- mysql -u root <<SQL
  CREATE DATABASE IF NOT EXISTS {{DB_NAME}} CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
  CREATE USER IF NOT EXISTS '{{DB_USER}}'@'{{DB_HOST}}' IDENTIFIED BY '{{DB_PASS}}';
  GRANT ALL PRIVILEGES ON {{DB_NAME}}.* TO '{{DB_USER}}'@'{{DB_HOST}}';
  FLUSH PRIVILEGES;
  SQL

