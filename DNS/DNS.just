################
# Aplicaciones WEB - Servicios de virtualizacion - DNS 
###############
DNS:="HUSS-HUSS-HUSS"


DNS:
	#!/bin/bash
	incus exec {{DNS}} -- echo hola