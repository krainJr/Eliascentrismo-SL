
copiar-todos: #se guarda en la carpeta actual
	#!/bin/bash
	incus stop --all -f
	for maquina in $(incus list -c n --format csv,noheader);
	do 
		echo $maquina; incus export $maquina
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
	incus project set Eliascentrismo-SL restricted.containers.lowlevel=allow restricted.containers.nesting=allow
	for maquina in $(ls | grep .tar.gz);
	do 
		incus import $maquina
	done
