#!/bin/sh

set -e
FLAG="CTI{$(cat /proc/sys/kernel/random/uuid)}"
echo "$FLAG" > /home/soporte/.secreto/-
(umask 077; echo "$FLAG" > /root/.flag)
exec su-exec soporte "$@"
