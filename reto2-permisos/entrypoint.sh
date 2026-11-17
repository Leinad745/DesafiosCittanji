#!/bin/sh
# Genera una flag nueva en cada arranque y luego baja a usuario operaciones.
# El orden importa: sin DAC_OVERRIDE, root no puede entrar a boveda una vez que tiene modo 000.
set -e
FLAG="CTI{5in-p3rm1505-$(cat /proc/sys/kernel/random/uuid | head -c 5)}"
echo "$FLAG" > /home/operaciones/boveda/flag.txt
chmod 000 /home/operaciones/boveda/flag.txt
chown operaciones:operaciones /home/operaciones/boveda/flag.txt
chmod 000 /home/operaciones/boveda
chown operaciones:operaciones /home/operaciones/boveda
(umask 077; echo "$FLAG" > /root/.flag)
exec su-exec operaciones "$@"
