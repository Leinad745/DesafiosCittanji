#!/bin/sh

set -e
cd "$(dirname "$0")"
IMG=reto3-permisos
docker build -t "$IMG" .
exec docker run -it --rm \
  --hostname CTI-Gateway \
  --network none \
  --cap-drop ALL --cap-add CHOWN --cap-add SETUID --cap-add SETGID \
  --security-opt no-new-privileges \
  "$IMG"
