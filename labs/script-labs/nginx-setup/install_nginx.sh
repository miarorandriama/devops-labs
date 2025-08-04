#!/bin/bash

# Vérifie si l'utilisateur est root
if [[ $EUID -ne 0 ]]; then
   echo "Ce script doit être exécuté en tant que root." 
   exit 1
fi

# Met à jour les paquets
apt update && apt upgrade -y

# Installe nginx
apt install nginx -y

# Active et démarre nginx
systemctl enable nginx
systemctl start nginx

# Affiche l'état du service
systemctl status nginx
