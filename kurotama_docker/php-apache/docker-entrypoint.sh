#!/bin/sh
set -e

conf_dir=/var/www/config
conf="$conf_dir/ost-config.php"
link=/var/www/html/include/ost-config.php

if [ ! -f "$conf" ]; then
  cp /var/www/html/include/ost-sampleconfig.php "$conf"
fi

if grep -q "define('OSTINSTALLED',TRUE)" "$conf"; then
  chmod 0644 "$conf"
else
  chmod 0666 "$conf"
fi

ln -sf "$conf" "$link"
chown -R www-data:www-data "$conf_dir" /var/www/html/attachments

exec docker-php-entrypoint "$@"
