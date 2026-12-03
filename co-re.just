
crear-copias:
	#!/bin/bash
	for maquina in db-joomla db-nxcl dns glpi jml nginxproxymanager nxcl;
	do 
		incus export $maquina "backups/$maquina.tar.gz"
	done


retaurar contenedor='vm':
	#!/bin/bash



restaurar_todos:
