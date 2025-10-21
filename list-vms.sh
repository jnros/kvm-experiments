#!/bin/bash

[[ $EUID -ne 0 ]] && { echo "Error: This script must be run as root"; exit 1;}

virsh list --all
