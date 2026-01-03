#!/bin/bash

# wait for mariadb
until mariadb -h mariadb -u$MYSQL_USER -p$(cat /run/secrets/mysql_password) $MYSQL_DATABASE -e "SELECT 1" >/dev/null 2>&1; do
    echo "Waiting for mariadb..."
    sleep 2
done

# download wordpress
if [ ! -f /var/www/html/wp-config.php ]; then
    wp core download --allow-root

    # configure wordpress
    wp config create \
        --dbname=$MYSQL_DATABASE \
        --dbuser=$MYSQL_USER \
        --dbpass=$(cat /run/secrets/mysql_password) \
        --dbhost=mariadb:3306 \
        --allow-root

    # install wordpress
    wp core install \
        --url=$DOMAIN_NAME \
        --title="Inception" \
        --admin_user=$WP_ADMIN_USER \
        --admin_password=$(cat /run/secrets/wp_admin_password) \
        --admin_email=$WP_ADMIN_EMAIL \
        --allow-root

    wp user create \
        $WP_USER \
        $WP_USER_EMAIL \
        --role=author \
        --user_pass=$(cat /run/secrets/wp_user_password) \
        --allow-root
fi

chown root:www-data /var/www/html/wp-config.php
chmod 640 /var/www/html/wp-config.php 

# start PHP-FPM in foreground
exec php-fpm8.2 -F
