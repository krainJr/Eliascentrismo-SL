kuma:="uptimekuma"

kuma-create:
	#!/bin/bash
	export mode=generated var_unattended=yes
	export var_unprivileged=1
	var_hostname='kuma' \
	var_brg='Elias-NET' \
	var_net='10.67.33.5/24' \
	var_gateway='10.67.33.1' \
	bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/Incus/main/ct/uptimekuma.sh)"