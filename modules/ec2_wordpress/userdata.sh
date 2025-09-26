#!/bin/bash
# Update and install Apache
sudo yum update -y
sudo yum install -y httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd

# Get instance metadata
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s http://169.254.169.254/latest/meta-data/placement/availability-zone)
REGION=$(curl -s http://169.254.169.254/latest/dynamic/instance-identity/document | jq -r .region)

# Create index.html with instance info
cat <<EOF | sudo tee /var/www/html/index.html
<h1>Welcome to the Scalable Web Application</h1>
<p>This page is being served by instance: <b>$INSTANCE_ID</b></p>
<p>Availability Zone: <b>$AZ</b></p>
<p>Region: <b>$REGION</b></p>
<p>Reload this page to see a different instance!</p>
EOF
