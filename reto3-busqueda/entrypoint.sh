#!/bin/sh
# Genera una flag nueva en cada arranque y luego baja a usuario soporte.
set -e
FLAG="CTI{$(cat /proc/sys/kernel/random/uuid)}"
ARCHIVO=/var/cache/apk/.meta/sys/config.bak
echo "$FLAG" > "$ARCHIVO"
chown 5ub4k3m1:5ub4k3m1 "$ARCHIVO"
(umask 077; echo "$FLAG" > /root/.flag)
exec su-exec soporte "$@"
