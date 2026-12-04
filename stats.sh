#!/bin/bash

# Arrête le script en cas d'erreur
set -e

# Vérifie que le conteneur existe
if ! docker inspect site >/dev/null 2>&1; then
echo "Erreur : le conteneur site n'existe pas."
exit 1
fi

