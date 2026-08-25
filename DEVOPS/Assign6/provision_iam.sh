#!/bin/bash

CSV_FILE="users.csv"
REPORT="iam_report.txt"

echo "IAM Provisioning Report" > "$REPORT"
echo "=======================" >> "$REPORT"

if [ ! -f "$CSV_FILE" ]; then
    echo "Error: $CSV_FILE not found"
    exit 1
fi

tail -n +2 "$CSV_FILE" | while IFS=',' read -r username policy
do
    username=$(echo "$username" | sed 's/^ *//;s/ *$//')
    policy=$(echo "$policy" | sed 's/^ *//;s/ *$//')

    if [ -z "$username" ] || [ -z "$policy" ]; then
        echo "Invalid record" >> "$REPORT"
        continue
    fi

    echo "Processing: $username"

    if aws iam get-user --user-name "$username" >/dev/null 2>&1; then
        echo "$username : User already exists" >> "$REPORT"
    else
        if aws iam create-user --user-name "$username" >/dev/null 2>&1; then
            echo "$username : User created" >> "$REPORT"
        else
            echo "$username : User creation failed" >> "$REPORT"
            continue
        fi
    fi

    if [ "$policy" = "CustomS3Policy" ]; then

        cat > custom-s3-policy.json <<EOF
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "s3:ListAllMyBuckets",
                "s3:GetBucketLocation"
            ],
            "Resource": "*"
        }
    ]
}
EOF

        aws iam create-policy \
            --policy-name CustomS3Policy \
            --policy-document file://custom-s3-policy.json >/dev/null 2>&1

        POLICY_ARN=$(aws iam list-policies \
            --query "Policies[?PolicyName=='CustomS3Policy'].Arn" \
            --output text)

        aws iam attach-user-policy \
            --user-name "$username" \
            --policy-arn "$POLICY_ARN"

        echo "$username : CustomS3Policy attached" >> "$REPORT"

    else
        POLICY_ARN=$(aws iam list-policies \
            --scope AWS \
            --query "Policies[?PolicyName=='$policy'].Arn" \
            --output text)

        if [ -n "$POLICY_ARN" ] && [ "$POLICY_ARN" != "None" ]; then
            aws iam attach-user-policy \
                --user-name "$username" \
                --policy-arn "$POLICY_ARN"

            echo "$username : $policy attached" >> "$REPORT"
        else
            echo "$username : Policy $policy not found" >> "$REPORT"
        fi
    fi

done

echo
echo "========== FINAL REPORT =========="
cat "$REPORT"

echo
echo "========== SUMMARY =========="
echo "Users processed: $(grep -c ':' "$REPORT")"
echo "Users created: $(grep -c 'User created' "$REPORT")"
echo "Policies attached: $(grep -c 'attached' "$REPORT")"
echo "Errors: $(grep -Ei -c 'failed|not found|Invalid' "$REPORT")"
