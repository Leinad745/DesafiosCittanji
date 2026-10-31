#!/bin/sh
# Genera el archivo real y los señuelos del reto 2. Se ejecuta una sola vez durante el build.
set -e

NOMBRE=config.bak
TAM=1337

adduser -D -s /sbin/nologin 5ub4k3m1
adduser -D -s /sbin/nologin 5ub4k3m2    # usuario con nombre casi igual (trampa)
adduser -D -s /bin/sh soporte

# crear <ruta> <dueño> <bytes> <contenido de la flag>
crear() {
    mkdir -p "$(dirname "$1")"
    {
        echo "$4"
    } | head -c "$3" > "$1"
    chown "$2:$2" "$1" 2>/dev/null || chown "$2" "$1"
    chmod 644 "$1"
}

# Mensajes de los señuelos: dicen qué criterio no se cumplió
E_TAM="Tamaño incorrecto :P"
E_DUE="No me llamo asi..."
E_NOM="Lee el nombre de nuevo :)"
E_RUI="Sigue buscando jeje..."

# --- Archivo real: lo escribe entrypoint.sh al arrancar, con una flag nueva ---
mkdir -p /var/cache/apk/.meta/sys

# --- Mismo dueño y nombre, tamaño distinto ---
crear /home/5ub4k3m1/$NOMBRE          5ub4k3m1 1336 "$E_TAM"
crear /home/5ub4k3m1/old/$NOMBRE      5ub4k3m1 1338 "$E_TAM"
crear /opt/app/etc/$NOMBRE            5ub4k3m1 1024 "$E_TAM"
crear /usr/share/misc/$NOMBRE         5ub4k3m1 2674 "$E_TAM"
crear /var/log/app/$NOMBRE            5ub4k3m1 1300 "$E_TAM"

# --- Mismo nombre y tamaño, otro dueño ---
crear /etc/app/$NOMBRE                root     $TAM "$E_DUE"
crear /srv/backup/$NOMBRE             root     $TAM "$E_DUE"
crear /home/5ub4k3m2/$NOMBRE          5ub4k3m2 $TAM "$E_DUE"
crear /var/lib/misc/$NOMBRE           5ub4k3m2 $TAM "$E_DUE"
crear /home/soporte/$NOMBRE           soporte  $TAM "Buena suerte buscando, la necesitaras >:D"

# --- Mismo dueño y tamaño, nombre parecido ---
crear /opt/app/$NOMBRE.old            5ub4k3m1 $TAM "$E_NOM"
crear /srv/backup/config.BAK          5ub4k3m1 $TAM "$E_NOM"
crear /var/tmp/.$NOMBRE               5ub4k3m1 $TAM "$E_NOM"
crear /usr/local/share/config_bak     5ub4k3m1 $TAM "$E_NOM"
crear /home/5ub4k3m1/$NOMBRE.txt      5ub4k3m1 $TAM "$E_NOM"

# --- Ruido: muchos archivos del usuario repartidos ---
for d in /opt/app/data /var/spool/app /home/5ub4k3m1/docs /usr/share/app; do
    for i in 1 2 3 4 5 6; do
        crear "$d/archivo_$i.dat" 5ub4k3m1 $(( (i * 397) % 3000 + 1 )) "$E_RUI"
    done
done

rm -f /tmp/setup.sh
