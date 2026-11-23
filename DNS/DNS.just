################
# Aplicaciones WEB - Servicios de virtualizacion - DNS 
###############
DNS:="HUSS-HUSS-HUSS"


DNS:
	#!/bin/bash
	incus exec {{DNS}} -- apt install bind9 -y
