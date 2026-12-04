
copiar-todos: #se guarda en la carpeta actual
	#!/bin/bash
	incus stop --all -f
	for maquina in db-joomla db-nxcl dns glpi jml nginxproxymanager nxcl;
	do 
		incus export $maquina
	done

copiar contenedor='vm': #se guarda en la carpeta actual
	#!/bin/bash
	incus stop {{contenedor}} -f
	incus export {{contenedor}}

restaurar contenedor='vm':
	#!/bin/bash
	incus import {{contenedor}}.tar.gz


restaurar-todos:
	#!/bin/bash
	for maquina in db-joomla db-nxcl dns glpi jml nginxproxymanager nxcl;
	do 
		incus import $maquina.tar.gz
	done
