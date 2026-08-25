#!/bin/bash

apt update -y
apt install -y nginx

cat > /etc/nginx/conf.d/loadbalancer.conf <<EOF
upstream backend_servers {
    server 10.0.1.215:80;
    server 10.0.1.249:80;
}

server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://backend_servers;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

rm -f /etc/nginx/sites-enabled/default

nginx -t
systemctl restart nginx
systemctl enable nginx
