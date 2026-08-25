#!/bin/bash

VPC_ID=$(aws ec2 describe-vpcs \
    --filters "Name=tag:Name,Values=Assignment9-VPC" \
    --query 'Vpcs[0].VpcId' \
    --output text)

PROXY_SG=$(cat proxy.env | cut -d= -f2)

WEBSERVER_SG=$(aws ec2 create-security-group \
    --group-name webserver-sg \
    --description "Security group for backend web servers" \
    --vpc-id "$VPC_ID" \
    --query 'GroupId' \
    --output text)

aws ec2 create-tags \
    --resources "$WEBSERVER_SG" \
    --tags Key=Name,Value=webserver-sg

echo "WEBSERVER_SG=$WEBSERVER_SG" > webserver.env

echo "Web Server Security Group created: $WEBSERVER_SG"
