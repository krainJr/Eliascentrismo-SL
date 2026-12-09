#!/bin/bash
	TOKEN=$(curl -s -X POST http://127.0.0.1:81/api/tokens \
	-H "Content-Type: application/json" \
	-d '{"identity":"admin@eliascentrismo.com","secret":"3Scr1b@n0"}' | jq -r .token)
	curl -X POST http://127.0.0.1:81/api/nginx/proxy-hosts   -H "Authorization: Bearer $TOKEN"   -H "Content-Type: application/json"   -d '{
		"domain_names": ["administracion.eliascentrismo.com"],
		"forward_scheme": "http",
		"forward_host": "10.67.33.20",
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
