
#!/bin/bash
set -euo pipefail

# AI-assisted initial version
# Project: Advanced CloudWatch Monitoring
# Purpose: Create S3 bucket for project artifacts

REGION="us-east-1"
PROJECT="Advanced-CloudWatch-Monitoring"
OWNER="NguyenDuyKhang"

ACCOUNT_ID=$(aws sts get-caller-identity \
    --query Account \
    --output text)

BUCKET_NAME="acw-artifacts-${ACCOUNT_ID}-${REGION}"

echo "Creating S3 Bucket..."

aws s3api create-bucket \
    --bucket "$BUCKET_NAME" \
    --region "$REGION"

echo "Adding resource tags..."

aws s3api put-bucket-tagging \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --tagging "TagSet=[{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]"

echo "Blocking public access..."

aws s3api put-public-access-block \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

echo "Configuring encryption..."

aws s3api put-bucket-encryption \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

echo "================================="
echo "S3 Bucket created successfully"
echo "Bucket: $BUCKET_NAME"
echo "Region: $REGION"
echo "================================="
