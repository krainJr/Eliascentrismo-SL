################
# Aplicaciones WEB - Servicios de virtualizacion - JOOMLA
###############
JOOMLA:="jml"
DB_IP       := "10.67.33.15"
DB_PREFIX   := "jml_"
SITE_NAME   := "Mi Joomla"
ADMIN_USER  := "Administrador"
ADMIN_LOGIN := "admin"
ADMIN_EMAIL := "admin@ejemplo.com"

install-joomla:
	#!/bin/bash
	incus exec {{ JOOMLA }} -- bash -c 'apt-get update && apt-get install -y mariadb-client apache2 php libapache2-mod-php php-mysql php-xml php-mbstring php-zip php-gd php-curl unzip'
	incus exec {{ JOOMLA }} -- bash -c 'cd /tmp && curl -LO https://downloads.joomla.org/cms/joomla6/6-2-1/Joomla_6-2-1-Stable-Full_Package.zip?format=zip && unzip -q Joomla_*.zip -d /var/www/html && chown -R www-data:www-data /var/www/html && systemctl restart apache2'
	incus exec {{ JOOMLA }} -- bash -c 'rm -f /var/www/html/index.html'

configure-joomla:
	#!/bin/bash
	: "${DB_PASS:?Define DB_PASS en .env}"
	: "${ADMIN_PASS:?Define ADMIN_PASS en .env}"

	 incus exec {{JOOMLA }} --env DB_PASS="$DB_PASS" --env ADMIN_PASS="$ADMIN_PASS" -- bash -c '
	cd /var/www/html
	php installation/joomla.php install -n \
	  --site-name="'"{{SITE_NAME}}"'" \
	  --admin-user="'"{{ADMIN_USER}}"'" \
	  --admin-username="'"{{ADMIN_LOGIN}}"'" \
	  --admin-password="$ADMIN_PASS" \
	  --admin-email="'"{{ADMIN_EMAIL}}"'" \
	  --db-type=mysqli \
	  --db-host="'"{{DB_IP}}"'" \
	  --db-user="'"{{DB_USER}}"'" \
	  --db-pass="$DB_PASS" \
	  --db-name="'"{{DB_NAME}}"'" \
	  --db-prefix="'"{{DB_PREFIX}}"'" \
	  --db-encryption=0
	rm -rf /var/www/html/installation
	chown -R www-data:www-data /var/www/html'
