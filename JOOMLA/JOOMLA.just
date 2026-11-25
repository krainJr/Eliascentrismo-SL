################
# Aplicaciones WEB - Servicios de virtualizacion - JOOMLA
###############
JOOMLA:="jml"

install-joomla:
	#!/bin/bash
	incus exec {{ JOOMLA }} -- bash -c 'apt-get update && apt-get install -y apache2 php libapache2-mod-php php-mysql php-xml php-mbstring php-zip php-gd php-curl unzip'