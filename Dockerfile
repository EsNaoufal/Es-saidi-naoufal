# Utiliser l'image officielle Nginx comme base
FROM nginx:alpine

# Installer les locales pour UTF-8
RUN apk add --no-cache --update \
    && rm -rf /var/cache/apk/*

# Définir l'encodage par défaut
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Maintainer
LABEL maintainer="votre.email@example.com"

# Copier les fichiers du site web dans le répertoire de Nginx
# (On copie tout le front statique, pour éviter d'oublier des pages comme documentation.html)
COPY *.html /usr/share/nginx/html/
COPY *.css /usr/share/nginx/html/
COPY *.js /usr/share/nginx/html/
COPY images/ /usr/share/nginx/html/images/
COPY docs/ /usr/share/nginx/html/docs/
COPY documents/ /usr/share/nginx/html/documents/

# Copier la configuration Nginx personnalisée (optionnel)
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Exposer le port 80
EXPOSE 80

# Commande par défaut pour démarrer Nginx
CMD ["nginx", "-g", "daemon off;"]
