#!/bin/sh
# Construye la imagen y abre una shell dentro del reto (el contenedor se borra al salir).
set -e
cd "$(dirname "$0")"
IMG=reto2-busqueda
docker build -t "$IMG" .
exec docker run -it --rm \
  --hostname CTI-Backup \
  --network none \
  --cap-drop ALL --cap-add CHOWN --cap-add SETUID --cap-add SETGID \
  --security-opt no-new-privileges \
  "$IMG"
