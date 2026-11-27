#!/usr/bin/env bash

 # /etc/yum.repos.d/epel.repo
sudo dnf -y install epel-release
sudo cp /etc/yum.repos.d/epel.repo /etc/yum.repos.d/epel.repo-orig
sudo dnf config-manager --setopt=epel.excludepkgs="zabbix*" --save
sudo diff -u /etc/yum.repos.d/epel.repo /etc/yum.repos.d/epel.repo-orig

# Install RPM meta package
#sudo rpm -Uvh https://repo.zabbix.com/zabbix/8.0/release/centos/10/noarch/zabbix-release-latest-8.0.el10.noarch.rpm
sudo rpm -Uvh https://repo.zabbix.com/zabbix/8.0/release/centos/9/noarch/zabbix-release-latest-8.0.el9.noarch.rpm
sudo dnf clean all 
#sudo dnf -y update

# Instalace databaze
sudo dnf -y install -y mariadb-server

# Restart MariaDB
sudo systemctl enable mariadb.service
sudo systemctl restart mariadb.service

# Konfigurace databáze pro Zabbix
sudo mysql -e "CREATE DATABASE zabbix CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;"
sudo mysql -e "CREATE USER 'zabbix'@'localhost' IDENTIFIED BY 'SmEjDiL_OSY_2026';"
sudo mysql -e "GRANT ALL PRIVILEGES ON zabbix.* TO 'zabbix'@'localhost';"
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 1;"
sudo mysql -e "FLUSH PRIVILEGES;"

# Install zabbix balicku
sudo dnf -y install zabbix-server-mysql zabbix-web-mysql zabbix-apache-conf zabbix-sql-scripts zabbix-selinux-policy zabbix-agent2

# Import Zabbix DB schema
sudo zcat /usr/share/zabbix/sql-scripts/mysql/server.sql.gz | mysql --default-character-set=utf8mb4 -uzabbix -pSmEjDiL_OSY_2026 zabbix

# Nastaveni trust_function_creators On
sudo mysql -e "set global log_bin_trust_function_creators = 1;"

# Konfigurace 
sudo cp -v /etc/zabbix/zabbix_server.conf /etc/zabbix/zabbix_server.conf-orig
sudo sed -i "s/# DBPassword=/DBPassword=SmEjDiL_OSY_2026/g" /etc/zabbix/zabbix_server.conf

# Restart Zabbix komponent
sudo systemctl restart zabbix-server zabbix-agent2 httpd php-fpm
sudo systemctl enable zabbix-server zabbix-agent2 httpd php-fpm

# Konfigure Zabbix frontend
sudo cp -v /vagrant/zabbix.conf.php /etc/zabbix/web/
sudo chmod 400 /etc/zabbix/web/zabbix.conf.php
sudo chown www-data:www-data /etc/zabbix/web/zabbix.conf.php

    centos: cp: cannot create regular file '/etc/zabbix/web/': No such file or directory
    centos: chmod: cannot access '/etc/zabbix/web/zabbix.conf.php': No such file or directory
    centos: chown: invalid user: ‘www-data:www-data’

# EOF