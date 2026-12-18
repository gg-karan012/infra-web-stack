#!/bin/bash

set -e

echo "Starting Database Server Provisioning..."

# Update package list
apt-get update

# Install MariaDB and UFW
DEBIAN_FRONTEND=noninteractive apt-get install -y mariadb-server ufw

# Configure MariaDB to accept private network connections
sed -i 's/^bind-address.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf

# Restart MariaDB
systemctl enable mariadb
systemctl restart mariadb

# Reset UFW firewall
ufw --force reset

# Set default firewall policies
ufw default deny incoming
ufw default allow outgoing

# Rate-limit SSH connections
ufw limit 22/tcp

# Deny database connections from all sources initially
ufw deny 3306/tcp

# Allow database connections ONLY from the web server
ufw insert 1 allow from 192.168.56.41 to any port 3306 proto tcp

# Enable firewall without asking for confirmation
ufw --force enable

# Reload firewall
ufw reload

echo "Database Server Provisioning Completed!"

# Display firewall rules
ufw status numbered
