#!/bin/bash
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Enable password auth for bastion access
echo "ec2-user:TechCorpAdmin123!" | chpasswd
sed -i "s/PasswordAuthentication no/PasswordAuthentication yes/" /etc/ssh/sshd_config
systemctl restart sshd

# Create a simple HTML page showing the instance ID
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
cat > /var/www/html/index.html <<EOF
<html>
<head><title>TechCorp Web Server</title></head>
<body>
<h1>TechCorp Web Application</h1>
<p>Instance ID: $INSTANCE_ID</p>
<p>Status: Running</p>
</body>
</html>
EOF
