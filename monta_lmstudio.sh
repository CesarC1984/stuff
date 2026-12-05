#!/usr/bin/env bash

# Configuración de variables (Fácil de mantener y cambiar)
# Aquí puedes centralizar tus rutas y servidores
NFS_SERVER="pi4"
NFS_PATH_SHARED="/store/shared"
NFS_PATH_FBSD="/store/music"
CIFS_SERVER="//pi4/pishare"
CIFS_USER="cesar"

# Colores para feedback visual (estilo técnico pero limpio)
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo "--- Iniciando montaje de recursos de red ---"

# Función para montar con verificación de errores
montar_recurso() {
    local comando=$1
    local descripcion=$2

    echo -n "Montando $descripcion... "
    eval $comando
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}OK${NC}"
    else
        echo -e "${RED}FALLO${NC}"
        # Aquí podrías añadir un log o una alerta si fuera necesario
    fi
}

# Ejecución de los montajes
# Usamos opciones comunes para NFS y CIFS (como nos gusta en sistemas de archivos)
montar_recurso "mount.nfs $NFS_SERVER:$NFS_PATH_SHARED /nfs" "NFS Shared"
montar_recurso "mount.nfs $NFS_SERVER:$NFS_PATH_FBSD /music" "NFS Music"

# Para CIFS, añadimos 'vers=3.0' y 'sec=ntlmssp' que son más estables en redes modernas
montar_recurso "mount.cifs -o user=$CIFS_USER,rw,uid=1000,gid=1000,vers=3.0 $CIFS_SERVER /pishare" "SMB/CIFS Share"

echo "--- Proceso finalizado ---"

