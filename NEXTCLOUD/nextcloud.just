################
# Aplicaciones WEB - Servicios de virtualizacion - NEXTCLOUD 
###############
NEXTCLOUD:="nxcl"


create-nextcloud:
	#!/bin/bash
	incus exec {{NEXTCLOUD}} -- bash -c 'apt-get update && apt-get upgrade -y'
	incus exec {{NEXTCLOUD}} -- bash -c 'apt install -y apache2 libapache2-mod-php \
	php php-gd php-mysql php-curl php-mbstring \
	php-intl php-gmp php-bcmath php-xml php-zip \
	php-imagick php-apcu php-redis redis-server \
	unzip bzip2 curl wget
	'
	incus exec {{NEXTCLOUD}} -- bash -c 'a2enmod rewrite headers env dir mime'
	incus exec {{NEXTCLOUD}} -- bash -c 'systemctl restart apache2'
	incus exec {{NEXTCLOUD}} -- bash -c 'wget -P /tmp https://download.nextcloud.com/server/releases/latest.tar.bz2'
	incus exec {{NEXTCLOUD}} -- bash -c 'tar -xjf /tmp/latest.tar.bz2 -C /var/www'
	incus exec {{NEXTCLOUD}} -- bash -c 'chown -R www-data:www-data /var/www/nextcloud'
	incus exec {{NEXTCLOUD}} -- bash -c 'tee /etc/apache2/sites-available/nextcloud.conf << 'EOF'
	<VirtualHost *:80>
		DocumentRoot /var/www/nextcloud

		<Directory /var/www/nextcloud>
			Require all granted
			AllowOverride All
			Options FollowSymLinks MultiViews
		</Directory>

		ErrorLog ${APACHE_LOG_DIR}/nextcloud_error.log
		CustomLog ${APACHE_LOG_DIR}/nextcloud_access.log combined
	</VirtualHost>
	EOF'
	incus exec {{NEXTCLOUD}} -- bash -c 'a2dissite 000-default.conf & a2ensite nextcloud.conf & systemctl reload apache2'

