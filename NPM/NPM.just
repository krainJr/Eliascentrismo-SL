################
# Aplicaciones WEB - Servicios de virtualizacion - NPM
###############

NPM:="NPM"

NPM-config:
	#!/bin/bash
	export mode=generated var_unattended=yes
	export var_unprivileged=1 \
	var_cpu=4 \
	var_ram=4192 \
	var_disk=20 \
	var_brg=Elias-NET \
	var_net=10.67.30.40/24 \
	var_gateway=10.67.30.1 \
	var_ipv6_method=disable \
	var_ssh=no \
	var_apt_cacher=no \
	var_http_no_proxy=localhost,127.0.0.1,.local \
	var_inherit_host_ca=no \
	var_fuse=no \
	var_tun=no \
	var_gpu=no \
	var_nesting=1 \
	var_keyctl=1 \
	var_mknod=0 \
	var_protection=no \
	var_cmode=console \
	var_timezone=Europe/Madrid \
	var_tags= \
	var_verbose=yes \
	var_hostname=npm \
	var_template_storage=default \
	var_container_storage=default
	bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/Incus/main/ct/nginxproxymanager.sh)" 
