#!/bin/bash

#@Autor: Héctor Domínguez
#@Fecha creación: 06/12/2025
#@Descripción: Creación de loop devices y estructura de almacenamiento
#              para la CDB del proyecto final eMARKET (C0, C2, C3/FRA)

# ===========================================================
# 1. Crear estructura base de carpetas del proyecto
# ===========================================================
: "${UNAM_HOME:=/unam}"
mkdir -p ${UNAM_HOME}/bda/pf/c0/d01
mkdir -p ${UNAM_HOME}/bda/pf/c0/d02

mkdir -p ${UNAM_HOME}/bda/pf/c2/d01
mkdir -p ${UNAM_HOME}/bda/pf/c2/d02

mkdir -p ${UNAM_HOME}/bda/pf/c3/d01   # FRA

# Carpeta de imágenes de discos
mkdir -p ${UNAM_HOME}/bda/pf/disk-images

cd ${UNAM_HOME}/bda/pf/disk-images

# ===========================================================
# 2. Crear imágenes de disco de 1GB (C0, C2, C3)
# ===========================================================

dd if=/dev/zero of=disk_c0_d01.img bs=100M count=10
dd if=/dev/zero of=disk_c0_d02.img bs=100M count=10
dd if=/dev/zero of=disk_c2_d01.img bs=100M count=10
dd if=/dev/zero of=disk_c2_d02.img bs=100M count=10
dd if=/dev/zero of=disk_c3_fra.img   bs=100M count=10

du -sh disk*.img

# ===========================================================
# 3. Crear loop devices
# ===========================================================

losetup -fP disk_c0_d01.img
losetup -fP disk_c0_d02.img
losetup -fP disk_c2_d01.img
losetup -fP disk_c2_d02.img
losetup -fP disk_c3_fra.img

losetup -a   # Verificación

# ===========================================================
# 4. Dar formato EXT4 a todos los discos
# ===========================================================

mkfs.ext4 disk_c0_d01.img
mkfs.ext4 disk_c0_d02.img
mkfs.ext4 disk_c2_d01.img
mkfs.ext4 disk_c2_d02.img
mkfs.ext4 disk_c3_fra.img

# ===========================================================
# 5. Crear puntos de montaje para cada disco
# ===========================================================

mkdir -p ${UNAM_HOME}/bda/pf/c0/d01
mkdir -p ${UNAM_HOME}/bda/pf/c0/d02

mkdir -p ${UNAM_HOME}/bda/pf/c2/d01
mkdir -p ${UNAM_HOME}/bda/pf/c2/d02

mkdir -p ${UNAM_HOME}/bda/pf/c3/d01

# ===========================================================
# 6. Agregar entradas a /etc/fstab para auto-montaje
# ===========================================================

echo "${UNAM_HOME}/bda/pf/disk-images/disk_c0_d01.img   ${UNAM_HOME}/bda/pf/c0/d01   auto   loop   0 0" | sudo tee -a /etc/fstab
echo "${UNAM_HOME}/bda/pf/disk-images/disk_c0_d02.img   ${UNAM_HOME}/bda/pf/c0/d02   auto   loop   0 0" | sudo tee -a /etc/fstab

echo "${UNAM_HOME}/bda/pf/disk-images/disk_c2_d01.img   ${UNAM_HOME}/bda/pf/c2/d01   auto   loop   0 0" | sudo tee -a /etc/fstab
echo "${UNAM_HOME}/bda/pf/disk-images/disk_c2_d02.img   ${UNAM_HOME}/bda/pf/c2/d02   auto   loop   0 0" | sudo tee -a /etc/fstab

echo "${UNAM_HOME}/bda/pf/disk-images/disk_c3_fra.img     ${UNAM_HOME}/bda/pf/c3/d01   auto   loop   0 0" | sudo tee -a /etc/fstab

# ===========================================================
# 7. Montar todos los discos
# ===========================================================

mount -a

df -h | grep "${UNAM_HOME}/bda/pf"

echo "Loop devices y estructura de discos C0, C2, C3 creados correctamente"

