#!/bin/bash

cat > trust-policy.json <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
EOF

aws iam create-role \
    --role-name Tester-role \
    --assume-role-policy-document file://trust-policy.json

cat > Tester-Policy.json <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:GetObject",
        "s3:ListBucket"
      ],
      "Resource": "*"
    }
  ]
}
EOF

aws iam create-policy \
    --policy-name Tester-Policy \
    --policy-document file://Tester-Policy.json

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)

aws iam attach-role-policy \
    --role-name Tester-role \
    --policy-arn arn:aws:iam::$ACCOUNT_ID:policy/Tester-Policy

echo "Tester-role created."
echo "Tester-Policy created and attached to Tester-role."
