#!/bin/bash

VM_NAME=alpine-test
VM_VDISK=/var/lib/libvirt/images/$VM_NAME-vdisk.img
VM_ISO=/var/lib/libvirt/boot/alpine-standard-3.21.0-x86_64.iso # Note: ISO must be x86_64

[[ $EUID -ne 0 ]] && { echo "Error: This script must be run as root"; exit 1;}
[[ ! -f $VM_ISO ]] && { echo "Error: ISO file '$VM_ISO' not found"; exit 1; }
[[ -f $VM_VDISK ]] && { echo "Error: Disk Image '$VM_VDISK' already exists"; exit 1; }

virt-install \
  --name "$VM_NAME" \
  --memory 512 --vcpus 2 \
  --cpu host-passthrough \
  --disk path="$VM_VDISK",size=2,format=raw,bus=virtio \
  --disk path="$VM_ISO",device=cdrom,bus=sata \
  --network user,model=virtio \
  --graphics vnc \
  --noautoconsole \
  --boot uefi \
  --osinfo detect=on,name=alpinelinux3.21
