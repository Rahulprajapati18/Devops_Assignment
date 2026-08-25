#!/bin/bash

source ../Assign9/vars.env
source webserver.env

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
    --security-group-ids "$WEBSERVER_SG" \
    --user-data file://web1-user-data.sh \
    --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=web-server-1}]' \
    --query 'Instances[0].InstanceId' \
    --output text)

echo "Web Server 1 Instance ID: $INSTANCE_ID"

aws ec2 wait instance-running --instance-ids "$INSTANCE_ID"

PRIVATE_IP=$(aws ec2 describe-instances \
    --instance-ids "$INSTANCE_ID" \
    --query 'Reservations[0].Instances[0].PrivateIpAddress' \
    --output text)

echo "Web Server 1 Private IP: $PRIVATE_IP"

echo "WEB1_INSTANCE=$INSTANCE_ID" >> webserver.env
echo "WEB1_PRIVATE_IP=$PRIVATE_IP" >> webserver.env
