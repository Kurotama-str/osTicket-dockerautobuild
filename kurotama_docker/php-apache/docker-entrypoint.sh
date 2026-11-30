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

for name in i18n plugins; do
  target_dir=/var/www/html/include/$name
  source_dir=/var/www/$name
  find "$target_dir" -maxdepth 1 -type l -delete
  for item in "$source_dir"/*.phar "$source_dir"/*/; do
    [ -e "$item" ] || continue
    ln -sfn "${item%/}" "$target_dir/$(basename "$item")"
  done
done

chown -R www-data:www-data "$conf_dir" /var/www/html/attachments

exec docker-php-entrypoint "$@"
