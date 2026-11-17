#!/bin/sh

set -e
FLAG="CTI{s7d1n-0cul70-$(cat /proc/sys/kernel/random/uuid | head -c 5)}"
echo "$FLAG" > /home/soporte/.secreto/-
(umask 077; echo "$FLAG" > /root/.flag)
exec su-exec soporte "$@"
