################
# Aplicaciones WEB - Servicios de virtualizacion - Base construccion 
###############

set dotenv-load := true
#set dotenv-required := true
NETWORK_NUMBER:="10.67.33"
NETWORK_NAME:= "Elias-NET"
PROJECT_NAME:= "Eliascentrismo-SL"
fichero:= "WEB.just"
ROOT := justfile_directory()


#importar funciones de otros documentos
import './DNS/DNS.just'
import './GLPI/GLPI.just'
import './GLPI/DB_GLPI.just'
import './JOOMLA/JOOMLA.just'
import './JOOMLA/DB_JOOMLA.just'
import './NEXTCLOUD/NEXTCLOUD.just'
import './NEXTCLOUD/DB_NEXTCLOUD.just'
import './NPM/NPM.just'


start: base machines conf
	incus list
	incus project list {{PROJECT_NAME}}
	incus network list {{NETWORK_NAME}}

base:
	#!/bin/bash 
	#Creamos un projecto
	incus project create {{PROJECT_NAME}} --config limits.containers=10 || true
	#Copiamos el perfil por defecto
	incus profile show default --project default | incus profile edit default --project {{PROJECT_NAME}} || true
	incus project switch {{PROJECT_NAME}}
	#Creamos Network
	incus network create {{NETWORK_NAME}} \
			ipv4.address={{NETWORK_NUMBER}}.1/24 \
			ipv6.address=none \
			ipv4.nat=true \
			ipv4.dhcp.ranges={{NETWORK_NUMBER}}.150-{{NETWORK_NUMBER}}.200 || true
machines: 
	#!/bin/bash
	#Creamos las maquinas para JOOMLA
	incus launch images:ubuntu/resolute {{JOOMLA}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.10
	incus launch images:ubuntu/resolute {{DB_JOOMLA}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.15
	#Creamos las maquinas para GLPI
	incus launch images:ubuntu/resolute {{GLPI}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.20
	incus launch images:ubuntu/resolute {{DB_GLPI}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.25
	#Creamos las maquinas para NEXTCLOUD
	incus launch images:ubuntu/resolute {{NEXTCLOUD}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.30
	incus launch images:ubuntu/resolute {{DB_NEXTCLOUD}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.35
	#Creamos la maquina NPM
	if incus list --format csv | grep -q "^nginxproxymanager,"; then
		echo "La máquina nginxproxymanager existe"
	else
		just -f {{fichero}} npm-create
	fi
	#Creamos el DNS
	incus launch images:ubuntu/resolute {{DNS}} --network={{NETWORK_NAME}} --device eth0,ipv4.address={{NETWORK_NUMBER}}.100

conf: dns-conf joomla-db install-joomla configure-joomla
	#!/bin/bash
	echo "configuracion"
	just -f {{fichero}} npm-conf "{{justfile_directory()}}/NPM" sede-eliascentrismo-com

cliente: #crea un cliente para comprobaciones internas


destroy:
	#!/bin/bash
	incus project delete {{PROJECT_NAME}} --force
	incus network delete {{NETWORK_NAME}}
