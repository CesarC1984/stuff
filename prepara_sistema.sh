#Este pequeño script prepara los puntos de montaje y crea los directorios.

#!/usr/bin/env bash

#Crea el grupo NAS y agrega al usuario cesar al grupo NAS para el uso de NFS
echo "A continuacion se creará el grupo nas con el GID 2000 para usuario cesar y se agregará al usuario cesar a dicho grupoi. Posiblemente sea necesario reiniciar sistema"
sleep 3
sudo groupadd -aG 2000 nas
sudo usermod -aG nas cesar

echo "A continuacion se crearan los directorios /nfs /pishare /music en la raiz con permisos 000"
sudo mkdir -m 000 /nfs /pishare /music

#Prepara paquetes
sudo omarchy pkg add brave-bin zen-browser-bin keepassxc nfs-utils cifs-utils

