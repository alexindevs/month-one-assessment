#!/bin/bash
yum update -y

# Install PostgreSQL 14
amazon-linux-extras enable postgresql14
yum install -y postgresql-server postgresql

# Initialize and start the DB
postgresql-setup initdb
systemctl start postgresql
systemctl enable postgresql

# Enable password auth for bastion access
# TODO(security): Avoid hardcoded credentials in user-data/command history.
# Prefer fetching short-lived secrets at boot (e.g., AWS Secrets Manager + IAM role, or SSM Parameter Store).
echo "ec2-user:TechCorpAdmin123!" | chpasswd
sed -i "s/PasswordAuthentication no/PasswordAuthentication yes/" /etc/ssh/sshd_config
systemctl restart sshd

# Create a test database and user
sudo -u postgres psql -c "CREATE USER techcorp WITH PASSWORD 'techcorp123';"
sudo -u postgres psql -c "CREATE DATABASE techcorpdb OWNER techcorp;"