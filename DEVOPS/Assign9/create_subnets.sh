#!/bin/bash

source vars.env

VPC_ID="$VPC_ID"

PUBLIC_SUBNET=$(aws ec2 create-subnet \
    --vpc-id "$VPC_ID" \
    --cidr-block 10.0.1.0/24 \
    --query 'Subnet.SubnetId' \
    --output text)

PRIVATE_SUBNET=$(aws ec2 create-subnet \
    --vpc-id "$VPC_ID" \
    --cidr-block 10.0.2.0/24 \
    --query 'Subnet.SubnetId' \
    --output text)

aws ec2 create-tags \
    --resources "$PUBLIC_SUBNET" \
    --tags Key=Name,Value=Public-Subnet

aws ec2 create-tags \
    --resources "$PRIVATE_SUBNET" \
    --tags Key=Name,Value=Private-Subnet

echo "Public Subnet ID: $PUBLIC_SUBNET"
echo "Private Subnet ID: $PRIVATE_SUBNET"

echo "PUBLIC_SUBNET=$PUBLIC_SUBNET" >> vars.env
echo "PRIVATE_SUBNET=$PRIVATE_SUBNET" >> vars.env
