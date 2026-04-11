FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    libpng-dev \
    libjpeg-dev \
    libxml2-dev \
    libzip-dev \
    libldap2-dev \
    libicu-dev \
    libbz2-dev \
    cron \
    mariadb-client \
    redis-tools \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

RUN docker-php-ext-install -j$(nproc) \
        mysqli \
        pdo_mysql \
        gd \
        zip \
        xml \
        intl \
        opcache \
        exif \
        bz2 \
    && docker-php-ext-configure ldap \
       --with-libdir=lib/x86_64-linux-gnu/ \
    && docker-php-ext-install -j$(nproc) ldap

RUN echo "session.cookie_httponly = on" \
  > /usr/local/etc/php/conf.d/glpi-security.ini

ARG GLPI_VERSION=10.0.16
ADD https://github.com/glpi-project/glpi/releases/download/10.0.16/glpi-10.0.16.tgz /tmp/

RUN tar -xzf /tmp/glpi-10.0.16.tgz \
    -C /var/www/html --strip-components=1 \
    && rm /tmp/glpi-10.0.16.tgz \
    && chown -R www-data:www-data /var/www/html \
    && mkdir -p /var/www/html/files /var/www/html/config \
    && chown -R www-data:www-data \
    /var/www/html/files /var/www/html/config

RUN a2enmod rewrite

RUN echo 'RewriteEngine On' \
  > /var/www/html/public/.htaccess \
  && echo 'RewriteCond %{REQUEST_FILENAME} !-f' \
  >> /var/www/html/public/.htaccess \
  && echo 'RewriteRule ^(.*)$ index.php [QSA,L]' \
  >> /var/www/html/public/.htaccess \
  && chown www-data:www-data /var/www/html/public/.htaccess

COPY glpi-apache.conf /etc/apache2/sites-available/000-default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["apache2-foreground"]
