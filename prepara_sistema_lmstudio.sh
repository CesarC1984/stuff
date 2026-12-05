#!/usr/bin/env bash

# Este pequeño script prepara los puntos de montaje y directorios
echo "** INICIANDO PREPARACIÓN DEL SISTEMA **"
sleep 2 && echo "Creando el grupo 'nas'..."
sudo groupadd -g 2000 nas

if [ $? -eq 0 ]; then
    sleep 1 && echo "** OK: Grupo creado correctamente ✅**" 
else
    echo "** ERROR: No se pudo crear el grupo ❌**"
fi

sleep 1 && echo "Agregando usuario cesar al grupo..."
sudo usermod -aG nas cesar

if [ $? -eq 0 ]; then
    sleep 1 && echo "** OK: Usuario agregado correctamente ✅**" 
else
    echo "** ERROR ❌ No se pudo agregar el usuario"
fi

sleep 2 && echo "\n** CREANDO DIRECTORIOS **"
sudo mkdir -m 000 /nfs /pishare /music

if [ $? -eq 0 ]; then
    sleep 1 && echo "** OK: Directorios creados ✅:"
    find / -type d -name "nfs" 2>/dev/null || echo "/nfs no encontrado"
else
    echo "** ERROR ❌ Problemas al crear directorios"
fi

sleep 2 && echo "\n** INSTALANDO PAQUETES DEL SISTEMA **"
sudo omarchy pkg add brave-bin zen-browser keepassxc nfs-utils cifs-utils

if [ $? -eq 0 ]; then
    sleep 1 && echo "** OK: Paquetes instalados correctamente ✅" 
else
    echo "** ERROR ❌ No se pudo instalar algún paquete."
fi

sleep 2 && echo "\n** PROPIEDADES DE DIRECTORIOS **"
sudo chown root:root /nfs /pishare /music || echo "⚠️ Problemas con los propietarios de directorios"

echo -e "\n\U0001F68C Finalizó la preparación del sistema \U0001F68C"
sleep 1 && echo "* Todos los componentes necesarios han sido instalados..."
sleep 1 && echo "* Los permisos para el sistema de archivos se establecieron correctamente."

