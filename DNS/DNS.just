################
# Aplicaciones WEB - Servicios de virtualizacion - DNS 
###############
DNS:="HUSS-HUSS-HUSS"


DNS-conf:
	#!/bin/bash
	incus exec {{DNS}} -- bash -c 'apt install bind9 -y & apt install dnsutils -y & apt install nano -y' 
	incus exec {{DNS}} -- bash -c 'tee /etc/bind/db.eliascentrismo.com << EOF
	\$TTL 3600
	@       IN  SOA dns.eliascentrismo.com. admin.eliascentrismo.com. (
				2026102502 ; Serial
				3600       ; Refresh
				600        ; Retry
				604800     ; Expire
				300 )      ; Negative Cache TTL

	@        		IN  NS      dns.eliascentrismo.com.
	dns     		IN  A       10.67.33.100
	joomla    		IN  A       10.67.33.10
	db-joomla     	IN  A       10.67.33.15
	glpi      		IN  A       10.67.33.20
	db-glpi      	IN  A       10.67.33.25
	nextcloud      	IN  A       10.67.33.30
	db-nextcloud    IN  A       10.67.33.35
	npm 			IN  A 		10.67.33.40
	sede			IN 	CNAME 	npm.eliascentrismo.com.
	administracion	IN  CNAME 	npm.eliascentrismo.com.
	EOF'
	incus exec {{DNS}} -- bash -c 'tee /etc/bind/named.conf.local << EOF
	zone "eliascentrismo.com" {
		type master;
		file "/etc/bind/db.eliascentrismo.com";
	};
	EOF'
	incus exec {{DNS}} -- bash -c 'tee /etc/bind/named.conf.local << EOF
	options {
        directory "/var/cache/bind";
        forwarders { 8.8.8.8; 8.8.4.4; };
	};
	EOF'
	incus exec {{DNS}} -- bash -c 'systemctl restart bind9'
	
