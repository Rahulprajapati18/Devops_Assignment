#!/bin/bash

source vars.env

IGW_ID=$(aws ec2 create-internet-gateway \
    --query 'InternetGateway.InternetGatewayId' \
    --output text)

aws ec2 create-tags \
    --resources "$IGW_ID" \
    --tags Key=Name,Value=Assignment9-IGW

aws ec2 attach-internet-gateway \
    --internet-gateway-id "$IGW_ID" \
    --vpc-id "$VPC_ID"

echo "Internet Gateway ID: $IGW_ID"
echo "Internet Gateway attached to VPC: $VPC_ID"

echo "IGW_ID=$IGW_ID" >> vars.env
