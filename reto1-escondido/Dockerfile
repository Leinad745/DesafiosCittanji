# Reto 1 - Escondido a simple vista
# Conceptos: archivos ocultos (ls -a), cd, nombres de archivo problemáticos ("-")
FROM alpine:3.20

COPY entrypoint.sh /root/entrypoint.sh
COPY subakemi.txt /tmp/subakemi.txt

RUN apk add --no-cache su-exec \
 && chmod 700 /root/entrypoint.sh \
 && adduser -D -s /bin/sh soporte \
 && echo 'Aqui no es :) ... ¿seguro que miraste TODO?' > /home/soporte/flag.txt \
 && mkdir /home/soporte/.secreto \
 && touch /home/soporte/.secreto/- \
 && cat /tmp/subakemi.txt > /home/soporte/.secreto/nota.txt \
 && chown -R root:root /home/soporte/flag.txt /home/soporte/.secreto \
 && chmod 755 /home/soporte/.secreto \
 && chmod 644 /home/soporte/flag.txt /home/soporte/.secreto/- /home/soporte/.secreto/nota.txt

WORKDIR /home/soporte
ENTRYPOINT ["/root/entrypoint.sh"]
CMD ["/bin/sh", "-l"]
