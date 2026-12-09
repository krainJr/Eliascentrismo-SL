################
# Aplicaciones WEB - Servicios de virtualizacion - NPM
###############

NPM:="npm"
PROJECT:="Eliascentrismo-SL"
ip :="10.67.33.182"
ruta :="$(pwd)"


npm-create:
	#!/bin/bash
	export mode=generated var_unattended=yes
	export var_unprivileged=1 \
	var_cpu=4 \
	var_ram=4192 \
	var_disk=20 \
	var_brg=Elias-NET \
	var_net=10.67.33.40/24 \
	var_gateway=10.67.33.1 \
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
	incus exec nginxproxymanager -- bash -c 'mkdir -p /etc/systemd/system/npm.service.d'
	incus exec nginxproxymanager -- bash -c 'tee > /etc/systemd/system/npm.service.d/override.conf <<EOF
	[Service]
	Environment="INITIAL_ADMIN_EMAIL=admin@eliascentrismo.com"
	Environment="INITIAL_ADMIN_PASSWORD=3Scr1b@n0"
	EOF'
	incus restart nginxproxymanager

	
npm-conf ruta script='sede-eliascentrismo-com':
	#!/bin/bash
	incus file push "{{ruta}}/{{script}}.sh" nginxproxymanager/bin/
	incus exec nginxproxymanager -- bash -c "chmod +x /bin/{{script}}.sh && bash /bin/{{script}}.sh"
npm-test:
	echo {{ruta}}

npm-selfsigned:
	#!/bin/bash
	mkdir -p $(pwd)/ssl
	openssl req -x509 -nodes -days 3650 \
	-newkey rsa:2048 \
	-keyout $(pwd)/ssl/nginx.key \
	-out $(pwd)/ssl/nginx.crt \
	-subj "/CN=localhost"


fail2ban:
	#!/bin/bash
#	incus exec nginxproxymanager -- bash -c "apt-get update && apt-get install -y fail2ban"
#	incus exec nginxproxymanager -- bash -c "mkdir -p /etc/fail2ban/filter.d"
#	incus exec nginxproxymanager -- bash -c "mkdir -p /etc/fail2ban/jail.d"
#	incus exec nginxproxymanager -- bash -c "cp fail2ban/filters/*.conf /etc/fail2ban/filter.d/"
#	incus exec nginxproxymanager -- bash -c "cp fail2ban/jails/*.local /etc/fail2ban/jail.d/"
#	incus exec nginxproxymanager -- bash -c "chmod 644 /etc/fail2ban/filter.d/*.conf"
#	incus exec nginxproxymanager -- bash -c "chmod 644 /etc/fail2ban/jail.d/*.local"
#	incus exec nginxproxymanager -- bash -c "systemctl enable fail2ban && systemctl restart fail2ban"
