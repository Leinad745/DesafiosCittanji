#!/bin/bash
# Genera una flag nueva en cada arranque y luego baja a usuario ctf.
# Solo usa builtins: aquí no queda ningún otro binario. su-exec vive en /root, fuera del alcance de ctf.
set -e
read -r UUID < /proc/sys/kernel/random/uuid
FLAG="CTI{$UUID}"
echo "$FLAG" > /opt/secreto/flag.txt
(umask 077; echo "$FLAG" > /root/.flag)
exec /root/su-exec mantenimiento "$@"
