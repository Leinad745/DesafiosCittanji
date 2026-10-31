# Reto 4 - Sin herramientas

FROM alpine:3.20

COPY bashrc motd /tmp/
COPY entrypoint.sh /root/entrypoint.sh

RUN apk add --no-cache bash su-exec \
 && mv "$(command -v su-exec)" /root/su-exec \
 && chmod 700 /root/su-exec /root/entrypoint.sh \
 && adduser -D -s /bin/bash mantenimiento \
 && mkdir -p /opt/secreto \
 && chmod 755 /opt/secreto \
 && mv /tmp/bashrc /home/mantenimiento/.bashrc \
 && chown root:root /home/mantenimiento/.bashrc && chmod 644 /home/mantenimiento/.bashrc \
 && mv /tmp/motd /etc/motd \
 && chown root:root /etc/motd && chmod 644 /etc/motd \
 && rm -rf /etc/apk /lib/apk /var/cache/apk /usr/share/apk \
 && for d in /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin /usr/libexec; do \
      for f in "$d"/* "$d"/.[!.]*; do \
        case "$f" in /bin/bash|/bin/busybox) ;; *) /bin/busybox rm -rf "$f" ;; esac; \
      done; \
    done \
 && exec /bin/busybox rm -f /bin/busybox

WORKDIR /home/mantenimiento
ENTRYPOINT ["/root/entrypoint.sh"]
CMD ["/bin/bash"]
