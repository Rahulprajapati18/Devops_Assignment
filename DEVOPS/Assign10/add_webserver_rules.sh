#!/bin/bash

WEBSERVER_SG=$(cat webserver.env | cut -d= -f2)
PROXY_SG=$(cat proxy.env | cut -d= -f2)

MY_IP=$(curl -s https://checkip.amazonaws.com)

aws ec2 authorize-security-group-ingress \
    --group-id "$WEBSERVER_SG" \
    --protocol tcp \
    --port 22 \
    --cidr "$MY_IP/32"

aws ec2 authorize-security-group-ingress \
    --group-id "$WEBSERVER_SG" \
    --protocol tcp \
    --port 80 \
    --source-group "$PROXY_SG"

echo "SSH rule added for: $MY_IP/32"
echo "HTTP rule added from proxy-sg: $PROXY_SG"
