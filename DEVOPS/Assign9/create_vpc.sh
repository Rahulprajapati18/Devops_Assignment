#!/bin/bash

VPC_ID=$(aws ec2 create-vpc \
    --cidr-block 10.0.0.0/16 \
    --query 'Vpc.VpcId' \
    --output text)

aws ec2 create-tags \
    --resources "$VPC_ID" \
    --tags Key=Name,Value=Assignment9-VPC

echo "VPC ID: $VPC_ID"

echo "VPC_ID=$VPC_ID" > vars.env

STATUS=$(aws ec2 describe-vpcs \
    --vpc-ids "$VPC_ID" \
    --query 'Vpcs[0].State' \
    --output text)

if [ "$STATUS" = "pending" ] || [ "$STATUS" = "available" ]; then
    echo "VPC created successfully."
    echo "CIDR: 10.0.0.0/16"
    echo "Status: $STATUS"
else
    echo "VPC creation failed."
fi
