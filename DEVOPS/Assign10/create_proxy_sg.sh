#!/bin/bash

VPC_ID=$(aws ec2 describe-vpcs \
    --filters "Name=tag:Name,Values=Assignment9-VPC" \
    --query 'Vpcs[0].VpcId' \
    --output text)

PROXY_SG=$(aws ec2 create-security-group \
    --group-name proxy-sg \
    --description "Security group for NGINX proxy server" \
    --vpc-id "$VPC_ID" \
    --query 'GroupId' \
    --output text)

aws ec2 create-tags \
    --resources "$PROXY_SG" \
    --tags Key=Name,Value=proxy-sg

echo "PROXY_SG=$PROXY_SG" > proxy.env

echo "Proxy Security Group created: $PROXY_SG"
