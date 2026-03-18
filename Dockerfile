FROM nginx:alpine

# Limpiar config default (opcional pero prolijo)
RUN rm -rf /usr/share/nginx/html/*

# Copiar tu HTML
COPY index.html /usr/share/nginx/html/index.html

# Exponer puerto 80
EXPOSE 80

# Ejecutar nginx
CMD ["nginx", "-g", "daemon off;"]
