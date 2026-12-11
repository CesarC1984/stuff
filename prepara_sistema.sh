#Este pequeño script prepara los puntos de montaje y crea los directorios.

#!/usr/bin/env bash

#Crea el grupo NAS y agrega al usuario cesar al grupo NAS para el uso de NFS
echo "A continuacion se creará el grupo nas con el GID 2000 para usuario cesar y se agregará al usuario cesar a dicho grupoi. Posiblemente sea necesario reiniciar sistema"
sleep 3
sudo groupadd -aG 2000 nas
sudo usermod -aG nas $USER

echo "A continuacion se crearan los directorios /nfs /pishare /music en la raiz con permisos 000"
sudo mkdir -m 000 /nfs /pishare /music

#Prepara paquetes
sudo omarchy pkg add brave-bin zen-browser-bin keepassxc nfs-utils cifs-utils aws-cli terraform lmstudio-bin veracrypt vim virt-manager qemu-full

#Prepara a usuario para VirtManager
sudo usermod -aG libvirt $USER
id $USER

#Instala el plugin Spaces
omarchy plugin add https://github.com/tornikegomareli/omarchy-spaces.git --enable

#Instala tema Aetheria
omarchy-theme-install https://github.com/JJDizz1L/aetheria.git


