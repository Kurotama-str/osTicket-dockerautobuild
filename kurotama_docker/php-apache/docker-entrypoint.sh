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

i18n_dir=/var/www/html/include/i18n
loc_dir=/var/www/i18n
find "$i18n_dir" -maxdepth 1 -type l -delete
for pack in "$loc_dir"/*.phar "$loc_dir"/*/; do
  [ -e "$pack" ] || continue
  ln -sfn "${pack%/}" "$i18n_dir/$(basename "$pack")"
done

chown -R www-data:www-data "$conf_dir" /var/www/html/attachments

exec docker-php-entrypoint "$@"
