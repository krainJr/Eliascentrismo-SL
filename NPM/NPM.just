################
# Aplicaciones WEB - Servicios de virtualizacion - NPM
###############

NPM:="npm"
PROJECT:="Eliascentrismo-SL"
ip :="10.67.33.182"

npm-create:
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
	incus exec nginxproxymanager -- bash -c 'mkdir -p /etc/systemd/system/npm.service.d'
	incus exec nginxproxymanager -- bash -c 'tee > /etc/systemd/system/npm.service.d/override.conf <<EOF
	[Service]
	Environment="INITIAL_ADMIN_EMAIL=admin@eliascentrismo.com"
	Environment="INITIAL_ADMIN_PASSWORD=12345678"
	EOF'
	incus restart nginxproxymanager


npm-conf:
	#!/bin/bash
	TOKEN=$(curl -s -X POST http://{{ip}}:81/api/tokens \
	-H "Content-Type: application/json" \
	-d '{"identity":"admin@eliascentrismo.com","secret":"12345678"}' | jq -r .token)
	curl -X POST http://{{ip}}:81/api/nginx/proxy-hosts   -H "Authorization: Bearer $TOKEN"   -H "Content-Type: application/json"   -d '{ \
		"domain_names": ["sede.eliascentrismo.com"],
		"forward_scheme": "http",
		"forward_host": "10.67.33.10",
		"forward_port": 80,
		"block_exploits": false,
		"allow_websocket_upgrade": false,
		"caching_enabled": false,
		"certificate_id": 0,
		"ssl_forced": false,
		"http2_support": false,
		"hsts_enabled": false,
		"hsts_subdomains": false,
		"meta": {},
		"advanced_config": "",
		"locations": [],
		"enabled": true
		}'