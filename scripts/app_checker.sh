#!/bin/bash
# Reports UP for HTTP 2xx/3xx, otherwise DOWN. -k allows a self-signed certificate.
url=${1:-https://localhost:8443}
code=$(curl -k -s -o /dev/null -w '%{http_code}' --max-time 5 "$url")
if [[ $code =~ ^[23] ]]; then echo "UP: $url (HTTP $code)"; else echo "DOWN: $url (HTTP $code)"; exit 1; fi
