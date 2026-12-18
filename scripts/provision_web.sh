
#!/bin/bash

set -e

echo "===== Updating package indexes ====="
apt-get update

echo "===== Installing NGINX and UFW ====="
apt-get install -y nginx ufw

echo "===== Deploying custom HTML webpage ====="
if [ ! -f /vagrant/infra-web-stack/html/index.html ]; then
    echo "ERROR: /vagrant/infra-web-stack/html/index.html not found"
    exit 1
fi

cp /vagrant/infra-web-stack/html/index.html /var/www/html/index.html

echo "===== Starting and enabling NGINX ====="
systemctl enable nginx
systemctl restart nginx

echo "===== Resetting UFW firewall ====="
ufw --force reset

echo "===== Setting default firewall policies ====="
ufw default deny incoming
ufw default allow outgoing

echo "===== Configuring firewall rules ====="
ufw limit 22/tcp
ufw allow 80/tcp
ufw allow 443/tcp
ufw deny 23/tcp
ufw deny from 203.0.113.50

echo "===== Enabling UFW firewall ====="
ufw --force enable

echo "===== Reloading firewall ====="
ufw reload

echo "===== Checking firewall status ====="
ufw status numbered verbose

echo "===== Provisioning completed successfully ====="
