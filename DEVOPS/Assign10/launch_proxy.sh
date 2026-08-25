#!/bin/bash

source network.env
source proxy.env

AMI_ID=$(aws ec2 describe-images \
    --owners 099720109477 \
    --filters "Name=name,Values=ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*" \
              "Name=state,Values=available" \
    --query 'Images | sort_by(@, &CreationDate)[-1].ImageId' \
    --output text)

INSTANCE_ID=$(aws ec2 run-instances \
    --image-id "$AMI_ID" \
    --instance-type t3.micro \
    --subnet-id "$PUBLIC_SUBNET" \
    --security-group-ids "$PROXY_SG" \
    --key-name webserverkp \
    --user-data file://proxy-user-data.sh \
    --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=proxy-server}]' \
    --query 'Instances[0].InstanceId' \
    --output text)

echo "Proxy Server Instance ID: $INSTANCE_ID"

aws ec2 wait instance-running --instance-ids "$INSTANCE_ID"

PUBLIC_IP=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --query 'Reservations[0].Instances[0].PublicIpAddress' \
    --output text)

PRIVATE_IP=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --query 'Reservations[0].Instances[0].PrivateIpAddress' \
    --output text)

echo "Proxy Private IP: $PRIVATE_IP"
echo "Proxy Public IP: $PUBLIC_IP"

echo "PROXY_INSTANCE=$INSTANCE_ID" >> proxy.env
echo "PROXY_PRIVATE_IP=$PRIVATE_IP" >> proxy.env
echo "PROXY_PUBLIC_IP=$PUBLIC_IP" >> proxy.env
