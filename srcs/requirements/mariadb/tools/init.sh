#!/bin/bash

# create socket directory
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld
# init mysql data directory
if [ ! -d "/var/lib/mysql/mysql" ]; then
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi
# start mysql in background
mysqld --user=mysql --datadir=/var/lib/mysql &
# wait for mysql
until mysqladmin ping --silent; do
    echo "Waiting for mysql..."
    sleep 2
done
# create database and users
mysql -u root << SQL
CREATE DATABASE IF NOT EXISTS $MYSQL_DATABASE;
CREATE USER IF NOT EXISTS '$MYSQL_USER'@'%' IDENTIFIED BY '$(cat /run/secrets/mysql_password)';
GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '$(cat /run/secrets/mysql_root_password)';
FLUSH PRIVILEGES;
SQL
# stop background mysql
mysqladmin -u root -p$(cat /run/secrets/mysql_root_password) shutdown
# Start mysql in foreground
exec mysqld --user=mysql --datadir=/var/lib/mysql
