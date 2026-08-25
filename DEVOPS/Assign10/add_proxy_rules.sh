#!/bin/bash

source proxy.env

MY_IP=$(curl -s https://checkip.amazonaws.com)

aws ec2 authorize-security-group-ingress \
    --group-id "$PROXY_SG" \
    --protocol tcp \
    --port 22 \
    --cidr "$MY_IP/32"

aws ec2 authorize-security-group-ingress \
    --group-id "$PROXY_SG" \
    --protocol tcp \
    --port 80 \
    --cidr 0.0.0.0/0

echo "SSH rule added for: $MY_IP/32"
echo "HTTP rule added for: 0.0.0.0/0"
