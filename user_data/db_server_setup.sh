#!/bin/bash
sudo yum update -y
sudo amazon-linux-extras enable postgresql14
sudo yum install -y postgresql-server
sudo postgresql-setup initdb
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create techcorpdb user and db.
sudo -u postgres psql -c "CREATE USER techadmin WITH PASSWORD 'techpassword123';"
sudo -u postgres psql -c "CREATE DATABASE techcorpdb OWNER techadmin;"

# Set up access for the dev/tech user with password
sudo useradd -m techadmin
echo "techadmin:techpassword123" | sudo chpasswd
sudo sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sudo systemctl restart sshd

# Configure PostgreSQL to accept connections from Web Servers
sudo sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/g" /var/lib/pgsql/data/postgresql.conf
echo "host    all             all             10.0.0.0/16               md5" | sudo tee -a /var/lib/pgsql/data/pg_hba.conf
sudo systemctl restart postgresql