#!/bin/bash

# Arrête le script si une commande échoue
set -e



# Récupère les dernières modifications depuis GitHub
git pull origin main

# Reconstruit l'image Docker du projet
docker build -t projet-final .

# Supprime l'ancien conteneur s'il existe
docker rm -f site 2>/dev/null || true

# Lance un nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final


exit 1
fi