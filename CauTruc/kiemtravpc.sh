#!/bin/bash
set -euo pipefail

export AWS_PAGER=""

REGION="${1:-us-east-1}"
VPC_NAME="acw-vpc"
PROJECT="Advanced-CloudWatch-Monitoring"

echo "================================="
echo "VPC INFRASTRUCTURE VERIFICATION"
echo "Region: $REGION"
date
echo "================================="

# 1. Find VPC ID

VPC_ID=$(aws ec2 describe-vpcs \
    --region "$REGION" \
    --filters \
    "Name=tag:Name,Values=$VPC_NAME" \
    "Name=tag:Project,Values=$PROJECT" \
    --query 'Vpcs[0].VpcId' \
    --output text)

if [ "$VPC_ID" = "None" ] || [ -z "$VPC_ID" ]; then
    echo "ERROR: VPC not found."
    exit 1
fi

# 2. Check VPC

echo ""
echo "===== VPC ====="

aws ec2 describe-vpcs \
    --region "$REGION" \
    --vpc-ids "$VPC_ID" \
    --query 'Vpcs[].[VpcId,CidrBlock,State]' \
    --output table

# 3. Check subnets

echo ""
echo "===== SUBNETS ====="

aws ec2 describe-subnets \
    --region "$REGION" \
    --filters "Name=vpc-id,Values=$VPC_ID" \
    --query 'Subnets[].[Tags[?Key==`Name`].Value|[0],CidrBlock,AvailabilityZone,State,MapPublicIpOnLaunch]' \
    --output table

# 4. Check Internet Gateway

echo ""
echo "===== INTERNET GATEWAY ====="

aws ec2 describe-internet-gateways \
    --region "$REGION" \
    --filters "Name=attachment.vpc-id,Values=$VPC_ID" \
    --query 'InternetGateways[].[InternetGatewayId,Attachments[0].VpcId,Attachments[0].State]' \
    --output table

# 5. Find public route table

RT_ID=$(aws ec2 describe-route-tables \
    --region "$REGION" \
    --filters \
    "Name=vpc-id,Values=$VPC_ID" \
    "Name=tag:Name,Values=acw-public-rt" \
    --query 'RouteTables[0].RouteTableId' \
    --output text)

if [ "$RT_ID" = "None" ] || [ -z "$RT_ID" ]; then
    echo "ERROR: Public route table not found."
    exit 1
fi

# 6. Check routes

echo ""
echo "===== ROUTE TABLE ====="

aws ec2 describe-route-tables \
    --region "$REGION" \
    --route-table-ids "$RT_ID" \
    --query 'RouteTables[0].Routes' \
    --output table

# 7. Check subnet associations

echo ""
echo "===== SUBNET ASSOCIATIONS ====="

aws ec2 describe-route-tables \
    --region "$REGION" \
    --route-table-ids "$RT_ID" \
    --query 'RouteTables[0].Associations[].[SubnetId,AssociationState.State]' \
    --output table

echo ""
echo "================================="
echo "Infrastructure inspection completed"
echo "================================="