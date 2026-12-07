
#!/bin/bash
set -Eeuo pipefail

trap 'echo "ERROR: Script failed at line $LINENO" >&2' ERR

export AWS_PAGER=""

# AI-assisted revised version
# Reviewed and modified by Nguyen Duy Khang
# Project: Advanced CloudWatch Monitoring
# Purpose: Create S3 bucket for project artifacts

# 1. Configure Region

REGION="${1:-us-east-1}"

if [[ "$REGION" != "us-east-1" && "$REGION" != "us-west-2" ]]; then
    echo "Error: Region is not permitted."
    exit 1
fi

PROJECT="Advanced-CloudWatch-Monitoring"
OWNER="NguyenDuyKhang"

# 2. Get AWS Account ID

ACCOUNT_ID=$(aws sts get-caller-identity \
    --region "$REGION" \
    --query Account \
    --output text)

BUCKET_NAME="acw-artifacts-${ACCOUNT_ID}-${REGION}"

# 3. Check existing bucket

echo "Checking existing S3 Bucket..."

EXISTING_BUCKET=$(aws s3api list-buckets \
    --region "$REGION" \
    --query "length(Buckets[?Name=='${BUCKET_NAME}'])" \
    --output text)

if [[ "$EXISTING_BUCKET" != "0" ]]; then
    echo "WARNING: S3 Bucket already exists."
    echo "Bucket: $BUCKET_NAME"
    echo "Deployment stopped to avoid duplicate resources."
    exit 1
fi

# 4. Create S3 Bucket

echo "Creating S3 Bucket..."

if [[ "$REGION" == "us-east-1" ]]; then
    aws s3api create-bucket \
        --bucket "$BUCKET_NAME" \
        --region "$REGION"
else
    aws s3api create-bucket \
        --bucket "$BUCKET_NAME" \
        --region "$REGION" \
        --create-bucket-configuration \
        LocationConstraint="$REGION"
fi

# 5. Add resource tags

echo "Adding resource tags..."

aws s3api put-bucket-tagging \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID" \
    --tagging "TagSet=[{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]"

# 6. Block public access

echo "Blocking public access..."

aws s3api put-public-access-block \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID" \
    --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

# 7. Configure encryption

echo "Configuring encryption..."

aws s3api put-bucket-encryption \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

# 8. Enable versioning

echo "Enabling bucket versioning..."

aws s3api put-bucket-versioning \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID" \
    --versioning-configuration Status=Enabled

# 9. Verify bucket configuration

echo "Verifying S3 bucket configuration..."

aws s3api get-public-access-block \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID"

aws s3api get-bucket-encryption \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID"

aws s3api get-bucket-versioning \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID"

aws s3api get-bucket-tagging \
    --bucket "$BUCKET_NAME" \
    --region "$REGION" \
    --expected-bucket-owner "$ACCOUNT_ID"

# 10. Display results

echo "================================="
echo "S3 Bucket created successfully"
echo "Bucket: $BUCKET_NAME"
echo "Region: $REGION"
echo "Account ID: $ACCOUNT_ID"
echo "Deployment time: $(date -u)"
echo "================================="
