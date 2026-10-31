# Reto 2 - Aguja en el pajar
# Conceptos: find con -user, -size (sufijo c = bytes) y -name
FROM alpine:3.20

COPY setup.sh /tmp/
COPY entrypoint.sh /root/entrypoint.sh

RUN apk add --no-cache su-exec \
 && chmod 700 /root/entrypoint.sh \
 && sh /tmp/setup.sh

WORKDIR /home/soporte
ENTRYPOINT ["/root/entrypoint.sh"]
CMD ["/bin/sh", "-l"]

RUN clear
