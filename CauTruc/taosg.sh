
#!/bin/bash
set -Eeuo pipefail

trap 'echo "ERROR: Script failed at line $LINENO" >&2' ERR

export AWS_PAGER=""

# AI-assisted and reviewed version
# Project: Advanced CloudWatch Monitoring
# Purpose: Create Security Group for EC2 web servers

# 1. Configuration

REGION="${1:-us-east-1}"

if [[ "$REGION" != "us-east-1" && "$REGION" != "us-west-2" ]]; then
    echo "Error: Region is not permitted."
    exit 1
fi

PROJECT="Advanced-CloudWatch-Monitoring"
OWNER="NguyenDuyKhang"

VPC_NAME="acw-vpc"
SG_NAME="acw-web-sg"

ACCOUNT_ID=$(aws sts get-caller-identity \
    --region "$REGION" \
    --query Account \
    --output text)

# 2. Find and validate VPC

echo "Finding VPC..."

VPC_COUNT=$(aws ec2 describe-vpcs \
    --region "$REGION" \
    --filters \
    "Name=tag:Name,Values=$VPC_NAME" \
    "Name=state,Values=available" \
    --query "length(Vpcs)" \
    --output text)

if [[ "$VPC_COUNT" != "1" ]]; then
    echo "Error: Expected exactly one available VPC."
    echo "Found: $VPC_COUNT"
    exit 1
fi

VPC_ID=$(aws ec2 describe-vpcs \
    --region "$REGION" \
    --filters \
    "Name=tag:Name,Values=$VPC_NAME" \
    "Name=state,Values=available" \
    --query "Vpcs[0].VpcId" \
    --output text)

echo "VPC ID: $VPC_ID"

# 3. Check existing Security Group

echo "Checking existing Security Group..."

SG_COUNT=$(aws ec2 describe-security-groups \
    --region "$REGION" \
    --filters \
    "Name=vpc-id,Values=$VPC_ID" \
    "Name=group-name,Values=$SG_NAME" \
    --query "length(SecurityGroups)" \
    --output text)

if [[ "$SG_COUNT" != "0" ]]; then
    echo "WARNING: Security Group already exists."
    echo "Deployment stopped to avoid duplicate resources."
    exit 1
fi

# 4. Create Security Group with resource tags

echo "Creating Security Group..."

SG_ID=$(aws ec2 create-security-group \
    --region "$REGION" \
    --group-name "$SG_NAME" \
    --description "Security Group for CloudWatch web servers" \
    --vpc-id "$VPC_ID" \
    --tag-specifications \
    "ResourceType=security-group,Tags=[{Key=Name,Value=$SG_NAME},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "GroupId" \
    --output text)

echo "Security Group ID: $SG_ID"

# 5. Configure inbound HTTP rule

echo "Allowing HTTP traffic on port 80..."

aws ec2 authorize-security-group-ingress \
    --region "$REGION" \
    --group-id "$SG_ID" \
    --protocol tcp \
    --port 80 \
    --cidr 0.0.0.0/0

# SSH port 22 is intentionally not opened.
# Default outbound rules are retained.

# 6. Verify inbound rules

echo "===== INBOUND RULES ====="

aws ec2 describe-security-groups \
    --region "$REGION" \
    --group-ids "$SG_ID" \
    --query "SecurityGroups[0].IpPermissions" \
    --output json

# 7. Verify outbound rules

echo "===== OUTBOUND RULES ====="

aws ec2 describe-security-groups \
    --region "$REGION" \
    --group-ids "$SG_ID" \
    --query "SecurityGroups[0].IpPermissionsEgress" \
    --output json

# 8. Verify resource tags

echo "===== RESOURCE TAGS ====="

aws ec2 describe-security-groups \
    --region "$REGION" \
    --group-ids "$SG_ID" \
    --query "SecurityGroups[0].Tags" \
    --output table

# 9. Display deployment results

echo "================================="
echo "Security Group created successfully"
echo "Region: $REGION"
echo "Account ID: $ACCOUNT_ID"
echo "VPC ID: $VPC_ID"
echo "Security Group ID: $SG_ID"
echo "Security Group Name: $SG_NAME"
echo "Deployment time: $(date -u)"
echo "================================="
