#!/bin/sh
# Construye la imagen y abre una shell dentro del reto (el contenedor se borra al salir).
set -e
cd "$(dirname "$0")"
IMG=reto4-sin-binarios
docker build -t "$IMG" .
exec docker run -it --rm \
  --hostname CTI-Admin \
  --network none \
  --cap-drop ALL --cap-add SETUID --cap-add SETGID \
  --security-opt no-new-privileges \
  "$IMG"
