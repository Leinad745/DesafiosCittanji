#!/bin/sh
# Genera una flag nueva en cada arranque y luego baja a usuario soporte.
set -e
FLAG="CTI{3ncu3n7r4m3-Si-Pu3d3s-$(cat /proc/sys/kernel/random/uuid | head -c 5)}"
ARCHIVO=/var/cache/apk/.meta/sys/config.bak
echo "$FLAG" > "$ARCHIVO"
chown 5ub4k3m1:5ub4k3m1 "$ARCHIVO"
(umask 077; echo "$FLAG" > /root/.flag)
exec su-exec soporte "$@"
