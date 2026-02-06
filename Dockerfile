# ============================================
# DOCKERFILE - SERVIDOR DE AUTOMATIZACIÓN
# Asignatura: Automatización de Infraestructura Digital II
# Alumno: Luis Angel Espinosa Guillen
# ============================================

# Usar imagen oficial de Nginx Alpine (más ligera)
FROM nginx:alpine

# METADATA - Información sobre la imagen
LABEL maintainer="Luis Angel Espinosa Guillen"
LABEL version="1.0"
LABEL description="Servidor de automatización para la materia de Automatización de Infraestructura Digital II"
LABEL carrera="Ingeniería en Redes Inteligentes y Ciberseguridad"

# ACTUALIZAR SISTEMA e instalar herramientas útiles
RUN apk update && \
    apk upgrade && \
    apk add --no-cache curl wget

# ELIMINAR configuración por defecto de Nginx
RUN rm -f /etc/nginx/conf.d/default.conf

# COPIAR configuración personalizada de Nginx
COPY nginx-config/default.conf /etc/nginx/conf.d/automatizacion.conf

# COPIAR archivos HTML al directorio de Nginx
COPY html/ /usr/share/nginx/html/

# CREAR directorios para logs si no existen
RUN mkdir -p /var/log/nginx && \
    chown -R nginx:nginx /var/log/nginx

# PERMISOS adecuados para archivos HTML
RUN chown -R nginx:nginx /usr/share/nginx/html && \
    chmod -R 755 /usr/share/nginx/html

# EXPONER puerto 80 (HTTP)
EXPOSE 80

# HEALTH CHECK - Verifica que el servidor funciona
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s --retries=3 \
  CMD curl -f http://localhost/ || exit 1

# COMANDO para ejecutar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]

# ============================================
# INSTRUCCIONES DE USO:
# 1. Construir imagen: docker build -t servidor-automatizacion .
# 2. Ejecutar contenedor: docker run -d -p 8080:80 --name mi-servidor servidor-automatizacion
# 3. Acceder: http://localhost:8080
# ============================================
