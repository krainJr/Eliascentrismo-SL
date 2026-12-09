################
# Aplicaciones WEB - Servicios de virtualizacion - Base de datos NEXTCLOUD
###############
DB_NEXTCLOUD_CONTAINER:="db-nxcl"
DB_NEXTCLOUD:="nextcloud"
DB_NEXTCLOUD_USER:= "nextcloud"
DB_NEXTCLOUD_HOST:= "10.67.33.35" 
DB_NEXTCLOUD_PASS:= "CwUy277h50ww"

nextcloud-db:
	#!/bin/bash
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- bash -c 'apt-get update && apt-get upgrade -y'
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- bash -c 'apt install -y mariadb-server mariadb-client'
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- bash -c 'systemctl enable --now mariadb'
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- mariadb -e "CREATE DATABASE IF NOT EXISTS {{DB_NEXTCLOUD}} CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;"
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- mariadb -e "CREATE USER IF NOT EXISTS '{{DB_NEXTCLOUD_USER}}'@'10.67.33.30' IDENTIFIED BY '{{DB_NEXTCLOUD_PASS}}';"
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- mariadb -e "GRANT ALL PRIVILEGES ON {{DB_NEXTCLOUD}}.* TO '{{DB_NEXTCLOUD_USER}}'@'10.67.33.30';"
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- mariadb -e "DROP USER IF EXISTS '{{DB_NEXTCLOUD_USER}}'@'%';"
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- bash -c "sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf"
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- systemctl restart mariadb
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- apt install -y nftables
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft add table inet project_fw
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft 'add chain inet project_fw input { type filter hook input priority 10; policy accept; }'
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft add rule inet project_fw input iifname lo accept
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft add rule inet project_fw input ct state established,related accept
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft add rule inet project_fw input ip saddr 10.67.33.30 tcp dport 3306 accept
	incus exec {{DB_NEXTCLOUD_CONTAINER}} -- nft add rule inet project_fw input tcp dport 3306 drop

