# Utiliser l'image officielle PHP avec Apache
FROM php:8.4-apache

# Copier les fichiers du site dans le dossier web d'Apache
COPY site/ /var/www/html/

# Exposer le port 80
EXPOSE 80