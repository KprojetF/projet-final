#!/bin/bash

# Arrête le script en cas d'erreur
set -e

# Vérifie que le conteneur existe
if ! docker inspect site >/dev/null 2>&1; then
echo "Erreur : le conteneur site n'existe pas."
exit 1
fi

# Lit les journaux du conteneur
logs=$(docker logs site 2>/dev/null)

# Vérifie qu'il y a des visites
requests=$(echo "$logs" | grep -E '"[A-Z]+ .* HTTP/[0-9.]+"' || true)

if [ -z "$requests" ]; then
echo "Aucune visite enregistrée."
exit 1
fi

# Nombre de requêtes
echo "Nombre de requêtes :"
echo "$requests" | wc -l

# Nombre d'erreurs 404
echo "Nombre d'erreurs 404 :"
echo "$requests" | grep -c '" 404 ' || true

# IP la plus active
echo "IP la plus active :"
echo "$requests" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1

# Page la plus demandée
echo "Page la plus demandée :"
echo "$requests" | cut -d'"' -f2 | cut -d' ' -f2 | sort | uniq -c | sort -rn | head -1

