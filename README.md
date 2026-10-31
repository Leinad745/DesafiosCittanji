# CTF: Administración de sistemas Linux

Cuatro retos cortos de terminal, ordenados de menor a mayor dificultad. Cada carpeta es independiente y trae su `Dockerfile` (basado en `alpine:3.20`), su `entrypoint.sh`, un `deploy.sh` y un `README.md` con el enunciado.

## Uso
```sh
./deploy.sh      # construye la imagen y abre una shell con un usuario sin permises
```
El contenedor se elimina al salir (`--rm`). Corre sin red, con `no-new-privileges` y solo con las capabilities que necesita el arranque; al pasar al usuario `ctf`, el estudiante se queda sin ninguna.

