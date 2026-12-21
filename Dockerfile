# Imagen oficial de Nginx
FROM nginx:alpine

# Se copian los archivos estáticos del portal
COPY src/ /usr/share/nginx/html/

EXPOSE 80
