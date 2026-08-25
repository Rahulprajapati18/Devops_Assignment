#!/bin/bash

source vars.env

ROUTE_TABLE_ID=$(aws ec2 create-route-table \
    --vpc-id "$VPC_ID" \
    --query 'RouteTable.RouteTableId' \
    --output text)

aws ec2 create-tags \
    --resources "$ROUTE_TABLE_ID" \
    --tags Key=Name,Value=Public-Route-Table

aws ec2 create-route \
    --route-table-id "$ROUTE_TABLE_ID" \
    --destination-cidr-block 0.0.0.0/0 \
    --gateway-id "$IGW_ID"

aws ec2 associate-route-table \
    --route-table-id "$ROUTE_TABLE_ID" \
    --subnet-id "$PUBLIC_SUBNET"

echo "Public Route Table ID: $ROUTE_TABLE_ID"

echo "PUBLIC_ROUTE_TABLE=$ROUTE_TABLE_ID" >> vars.env
