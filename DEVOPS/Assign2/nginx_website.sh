#!/bin/bash

sudo apt update
sudo apt install -y nginx

sudo systemctl start nginx

echo "<!DOCTYPE html>
<html>
<head>
    <title>My Nginx Website</title>
</head>
<body>
    <h1>Welcome to My Website</h1>
    <p>Nginx is running successfully.</p>
</body>
</html>" | sudo tee /var/www/html/index.html > /dev/null

sudo systemctl restart nginx

curl http://localhost
