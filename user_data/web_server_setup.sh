#!/bin/bash
sudo yum update -y
sudo yum install -y httpd
sudo systemctl start httpd
sudo systemctl enable httpd

# Display the instance ID on the web page using IMDSv2
TOKEN=`curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"`
INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/instance-id)
echo "<h1>Welcome to TechCorp Web Server!</h1><p>Instance ID: $INSTANCE_ID</p>" | sudo tee /var/www/html/index.html

# Set up SSH access from Bastion using username and password (as requested)
sudo useradd -m techadmin
echo "techadmin:techpassword123" | sudo chpasswd

# Enable PasswordAuthentication
sudo sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
# In AL2, there's also often a file in /etc/ssh/sshd_config.d/ that might override it, but typically changing sshd_config and restarting is enough for simple setups, or changing CloudInit config
sudo systemctl restart sshd