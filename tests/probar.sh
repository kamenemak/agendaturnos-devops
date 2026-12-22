#!/bin/sh
# Pruebas de contenido y de rutas contra un servicio en ejecución
# Uso: sh tests/probar.sh http://localhost:8080
set -eu
URL="${1:-http://localhost:8080}"

curl -fsS "$URL/" | grep -q "AgendaTurnos"
curl -fsS "$URL/" | grep -q "Especialidades"
curl -fsS "$URL/" | grep -q "<form"
curl -fsS "$URL/verificacion.html" | grep -q "ESTADO=OK"
codigo=$(curl -s -o /dev/null -w '%{http_code}' "$URL/no-existe")
test "$codigo" = "404"
echo "Pruebas superadas en $URL"
