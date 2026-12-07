
#!/bin/bash
set -euo pipefail

# AI-assisted initial version
# Project: Advanced CloudWatch Monitoring
# Purpose: Create Security Group for EC2 web servers

REGION="us-east-1"
PROJECT="Advanced-CloudWatch-Monitoring"
OWNER="NguyenDuyKhang"

VPC_NAME="acw-vpc"
SG_NAME="acw-web-sg"

# 1. Find VPC

echo "Finding VPC..."

VPC_ID=$(aws ec2 describe-vpcs \
    --region "$REGION" \
    --filters "Name=tag:Name,Values=$VPC_NAME" \
    --query "Vpcs[0].VpcId" \
    --output text)

# 2. Create Security Group

echo "Creating Security Group..."

SG_ID=$(aws ec2 create-security-group \
    --region "$REGION" \
    --group-name "$SG_NAME" \
    --description "Security Group for CloudWatch web servers" \
    --vpc-id "$VPC_ID" \
    --query "GroupId" \
    --output text)

# 3. Add resource tags

aws ec2 create-tags \
    --region "$REGION" \
    --resources "$SG_ID" \
    --tags \
    "Key=Name,Value=$SG_NAME" \
    "Key=Project,Value=$PROJECT" \
    "Key=Owner,Value=$OWNER"

# 4. Allow HTTP traffic

aws ec2 authorize-security-group-ingress \
    --region "$REGION" \
    --group-id "$SG_ID" \
    --protocol tcp \
    --port 80 \
    --cidr 0.0.0.0/0

# 5. Display results

echo "================================="
echo "Security Group created successfully"
echo "Region: $REGION"
echo "VPC ID: $VPC_ID"
echo "Security Group ID: $SG_ID"
echo "Security Group Name: $SG_NAME"
echo "================================="
