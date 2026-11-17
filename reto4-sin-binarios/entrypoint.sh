#!/bin/bash
# Genera una flag nueva en cada arranque y luego baja a usuario ctf.
# Solo usa builtins: aquí no queda ningún otro binario. su-exec vive en /root, fuera del alcance de ctf.
set -e
read -r UUID < /proc/sys/kernel/random/uuid
FLAG="CTI{3sta-b13n-7u-g4n4s-:(-${UUID:0:5}}"
echo "$FLAG" > /opt/secreto/flag.txt
(umask 077; echo "$FLAG" > /root/.flag)
exec /root/su-exec mantenimiento "$@"
