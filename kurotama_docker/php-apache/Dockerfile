ARG PHP_TAG=8.4-apache-bookworm
FROM php:${PHP_TAG}

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libpng-dev libjpeg-dev libfreetype-dev libicu-dev libzip-dev libxml2-dev \
      libc-client-dev libkrb5-dev libssl-dev \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install -j"$(nproc)" gd intl mysqli zip gettext \
 && (php -m | grep -qi '^zend opcache$' || docker-php-ext-install opcache) \
 && yes '' | pecl install apcu imap \
 && docker-php-ext-enable apcu imap \
 && rm -rf /var/lib/apt/lists/* /tmp/pear

COPY . /var/www/html
COPY --from=kurotama docker-entrypoint.sh /usr/local/bin/kurotama-entrypoint.sh
RUN chmod +x /usr/local/bin/kurotama-entrypoint.sh \
 && mkdir -p /var/www/config /var/www/i18n /var/www/plugins /var/www/html/attachments \
 && chown -R www-data:www-data /var/www/config /var/www/i18n /var/www/plugins /var/www/html/attachments

VOLUME ["/var/www/config", "/var/www/i18n", "/var/www/plugins", "/var/www/html/attachments"]

ENTRYPOINT ["kurotama-entrypoint.sh"]
CMD ["apache2-foreground"]
