#!/bin/bash

aws iam create-user --user-name Test1
aws iam create-user --user-name Test2

aws iam create-group --group-name testing

aws iam add-user-to-group --user-name Test1 --group-name testing
aws iam add-user-to-group --user-name Test2 --group-name testing

POLICY_ARN=$(aws iam list-policies \
    --query "Policies[?PolicyName=='Tester-Policy'].Arn" \
    --output text)

aws iam attach-group-policy \
    --group-name testing \
    --policy-arn "$POLICY_ARN"

echo "Test1 and Test2 created."
echo "Users added to testing group."
echo "Tester-Policy attached to testing group."
