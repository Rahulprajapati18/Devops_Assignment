#!/bin/bash

echo "=========================================="
echo "       NGINX SERVER MANAGEMENT"
echo "=========================================="

echo
echo "STEP 1: Checking whether Nginx is installed..."
if command -v nginx >/dev/null 2>&1; then
    echo "Nginx is already installed."
    nginx -v
else
    echo "Nginx is not installed. Installing Nginx..."
    sudo apt update
    sudo apt install -y nginx
    echo "Nginx installation completed."
fi

echo
echo "STEP 2: Starting Nginx..."
sudo systemctl start nginx

echo "Nginx status:"
sudo systemctl status nginx --no-pager

echo
echo "STEP 3: Contents of /var/www/html/:"
sudo ls -l /var/www/html/

echo
echo "STEP 4: Backing up existing index.html..."

if [ -f /var/www/html/index.html ]; then
    sudo cp /var/www/html/index.html /var/www/html/index.html.bak
    echo "Backup created: /var/www/html/index.html.bak"
else
    echo "No existing index.html found. Creating a new one."
fi

echo "Creating custom HTML page..."

sudo tee /var/www/html/index.html > /dev/null <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Rahul's Nginx Server</title>
</head>
<body>
    <h1>Welcome to Rahul's Nginx Server!</h1>
    <p>Nginx is running successfully on WSL Ubuntu.</p>
</body>
</html>
EOF

echo "Custom index.html created."

echo
echo "STEP 5: Reloading Nginx..."
sudo systemctl reload nginx
echo "Nginx reloaded successfully."

echo
echo "STEP 6: System Resource Usage"

echo
echo "--- CPU / Running Processes ---"
top -bn1 | head -15

echo
echo "--- Memory Usage ---"
free -h

echo
echo "--- Disk Usage ---"
df -h

echo
echo "STEP 7: Final Nginx Status"
sudo systemctl status nginx --no-pager

echo
echo "=========================================="
echo "       NGINX SETUP COMPLETED"
echo "=========================================="
