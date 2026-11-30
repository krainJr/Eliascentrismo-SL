################
# Aplicaciones WEB - Servicios de virtualizacion - GLPI
###############
GLPI:="glpi"

glpi-crear:
	#!/bin/bash
	export mode=generated var_unattended=yes
	export var_unprivileged=1 \
	var_cpu=2  \
	var_ram=2048 \
	var_disk=33 \
	var_brg=Elias-NET \
	var_net=10.67.33.20/24 \
	var_gateway=10.67.33.1 \
	var_ns=10.67.33.100 \
	var_ipv6_method=none \
	var_ssh=no \
	var_apt_cacher=no \
	var_inherit_host_ca=no \
	var_fuse=no \
	var_tun=no \
	var_gpu=no \
	var_nesting=1 \
	var_keyctl=1 \
	var_mknod=0 \
	var_protection=no \
	var_timezone=Europe/Madrid \
	var_tags= \
	var_verbose=yes \
	var_hostname=glpi \
	var_searchdomain=10.67.33.100 \
	var_template_storage=default \
	var_container_storage=default
	bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/Incus/main/ct/glpi.sh)"