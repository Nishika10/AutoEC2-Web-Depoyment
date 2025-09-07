#!/bin/bash

# Update system
sudo yum update -y

# Install Apache
sudo yum install -y httpd

# Start and enable Apache
sudo systemctl start httpd
sudo systemctl enable httpd

# Copy index.html to web root
sudo cp /home/ec2-user/project/index.html /var/www/html/index.html

# Set permissions
sudo chmod 644 /var/www/html/index.html

# Restart Apache
sudo systemctl restart httpd

# Success message
echo "Website deployed successfully!"
echo "Open in browser using your EC2 Public IPv4 address."
