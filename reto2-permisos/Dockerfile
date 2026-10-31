# Reto 3 - Permiso denegado
# Conceptos: leer ls -l, bits r/x en directorios vs archivos, chmod
FROM alpine:3.20

COPY entrypoint.sh /root/entrypoint.sh
COPY motd /etc/motd

RUN apk add --no-cache su-exec \
 && chmod 700 /root/entrypoint.sh \
 && adduser -D -s /bin/sh operaciones \
 && mkdir /home/operaciones/boveda \
 && printf '#!/bin/sh\ncat /etc/motd\n' > /etc/profile.d/00-motd.sh

WORKDIR /home/operaciones
ENTRYPOINT ["/root/entrypoint.sh"]
CMD ["/bin/sh", "-l"]
