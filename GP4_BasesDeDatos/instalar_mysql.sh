#!/bin/bash
# Instala MariaDB (equivalente a MySQL) y phpMyAdmin en la VM. Pide la contraseña de sudo una vez.
set -e
sudo apt-get update

sudo DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-server

# phpMyAdmin configurado solo para Apache, sin preguntas
echo "phpmyadmin phpmyadmin/reconfigure-webserver multiselect apache2" | sudo debconf-set-selections
echo "phpmyadmin phpmyadmin/dbconfig-install boolean true" | sudo debconf-set-selections
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y phpmyadmin

# Usuario de MariaDB con el mismo nombre que el de Linux, sin contraseña (entra por el socket local)
sudo mysql -e "CREATE USER IF NOT EXISTS 'juancarlos'@'localhost' IDENTIFIED VIA unix_socket;
               GRANT ALL PRIVILEGES ON *.* TO 'juancarlos'@'localhost' WITH GRANT OPTION;"

echo "== INSTALACION TERMINADA =="
mysql --version
