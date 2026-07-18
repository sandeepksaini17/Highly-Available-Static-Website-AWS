#!/bin/bash

# Update system packages
sudo yum update -y

# Install Apache Web Server
sudo yum install httpd -y

# Enable Apache to start on boot
sudo systemctl enable httpd

# Start Apache
sudo systemctl start httpd

# Create a sample web page
cat <<EOF | sudo tee /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>AWS High Availability Demo</title>
    <style>
        body{
            font-family: Arial, sans-serif;
            background:#1E88E5;
            color:white;
            text-align:center;
            margin-top:120px;
        }
        h1{
            font-size:42px;
        }
    </style>
</head>
<body>
    <h1>Highly Available Static Website</h1>
    <h2>Hosted on AWS EC2</h2>
    <p>Apache Web Server is Running Successfully</p>
</body>
</html>
EOF

# Restart Apache
sudo systemctl restart httpd