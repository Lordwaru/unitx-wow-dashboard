FROM php:7.4-apache

RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

# Habilitamos módulos
RUN a2enmod rewrite ssl

# Copiamos una configuración limpia y forzamos las rutas
RUN cp /etc/apache2/sites-available/default-ssl.conf /etc/apache2/sites-enabled/000-default-ssl.conf

# Reemplazamos las líneas de los certificados (Asegúrate de que no haya espacios extra)
RUN sed -i 's|SSLCertificateFile.*|SSLCertificateFile /etc/ssl/certs/server.crt|g' /etc/apache2/sites-enabled/000-default-ssl.conf
RUN sed -i 's|SSLCertificateKeyFile.*|SSLCertificateKeyFile /etc/ssl/private/server.key|g' /etc/apache2/sites-enabled/000-default-ssl.conf

RUN apt-get update && apt-get install -y libgmp-dev && docker-php-ext-install gmp
