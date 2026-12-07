#!/bin/bash
set -Eeuo pipefail

trap 'echo "ERROR: Script failed at line $LINENO" >&2' ERR

export AWS_PAGER=""

# AI-assisted initial version
# Project: Advanced CloudWatch Monitoring
# Purpose: Create Multi-AZ VPC infrastructure

REGION="${1:-us-east-1}"

if [[ "$REGION" != "us-east-1" && "$REGION" != "us-west-2" ]]; then
    echo "Error: Region is not permitted."
    exit 1
fi
PROJECT="Advanced-CloudWatch-Monitoring"
OWNER="NguyenDuyKhang"

VPC_NAME="acw-vpc"
VPC_CIDR="10.0.0.0/16"

AZ_A="${REGION}a"
AZ_B="${REGION}b"

echo "Checking Availability Zones..."

for AZ in "$AZ_A" "$AZ_B"; do
    STATE=$(aws ec2 describe-availability-zones \
        --region "$REGION" \
        --zone-names "$AZ" \
        --query "AvailabilityZones[0].State" \
        --output text)

    if [ "$STATE" != "available" ]; then
        echo "Error: Availability Zone $AZ is unavailable."
        exit 1
    fi

    echo "$AZ: available"
done

# 0. Check existing VPC

EXISTING_VPC=$(aws ec2 describe-vpcs \
    --region "$REGION" \
    --filters "Name=tag:Name,Values=$VPC_NAME" \
    --query "Vpcs[0].VpcId" \
    --output text)

if [ "$EXISTING_VPC" != "None" ]; then
    echo "WARNING: VPC already exists."
    echo "VPC ID: $EXISTING_VPC"
    echo "Region: $REGION"
    echo "Deployment stopped to avoid duplicate resources."
    echo "Please verify existing infrastructure."
    exit 1
fi

# 1. Create VPC

echo "Creating VPC..."

VPC_ID=$(aws ec2 create-vpc \
    --region "$REGION" \
    --cidr-block "$VPC_CIDR" \
    --tag-specifications \
    "ResourceType=vpc,Tags=[{Key=Name,Value=$VPC_NAME},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "Vpc.VpcId" \
    --output text)

aws ec2 wait vpc-available \
    --region "$REGION" \
    --vpc-ids "$VPC_ID"

echo "VPC ID: $VPC_ID"

# 2. Enable DNS

aws ec2 modify-vpc-attribute \
    --region "$REGION" \
    --vpc-id "$VPC_ID" \
    --enable-dns-support

aws ec2 modify-vpc-attribute \
    --region "$REGION" \
    --vpc-id "$VPC_ID" \
    --enable-dns-hostnames

# 3. Create public subnet A

echo "Creating subnet A..."

SUBNET_A=$(aws ec2 create-subnet \
    --region "$REGION" \
    --vpc-id "$VPC_ID" \
    --cidr-block "10.0.1.0/24" \
    --availability-zone "$AZ_A" \
    --tag-specifications \
    "ResourceType=subnet,Tags=[{Key=Name,Value=acw-public-a},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "Subnet.SubnetId" \
    --output text)

# 4. Create public subnet B

echo "Creating subnet B..."

SUBNET_B=$(aws ec2 create-subnet \
    --region "$REGION" \
    --vpc-id "$VPC_ID" \
    --cidr-block "10.0.2.0/24" \
    --availability-zone "$AZ_B" \
    --tag-specifications \
    "ResourceType=subnet,Tags=[{Key=Name,Value=acw-public-b},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "Subnet.SubnetId" \
    --output text)

aws ec2 wait subnet-available \
    --region "$REGION" \
    --subnet-ids "$SUBNET_A" "$SUBNET_B"

# 5. Enable automatic public IP assignment

aws ec2 modify-subnet-attribute \
    --region "$REGION" \
    --subnet-id "$SUBNET_A" \
    --map-public-ip-on-launch

aws ec2 modify-subnet-attribute \
    --region "$REGION" \
    --subnet-id "$SUBNET_B" \
    --map-public-ip-on-launch

# 6. Create Internet Gateway

echo "Creating Internet Gateway..."

IGW_ID=$(aws ec2 create-internet-gateway \
    --region "$REGION" \
    --tag-specifications \
    "ResourceType=internet-gateway,Tags=[{Key=Name,Value=acw-igw},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "InternetGateway.InternetGatewayId" \
    --output text)

aws ec2 attach-internet-gateway \
    --region "$REGION" \
    --internet-gateway-id "$IGW_ID" \
    --vpc-id "$VPC_ID"

# 7. Create public route table

echo "Creating Route Table..."

RT_ID=$(aws ec2 create-route-table \
    --region "$REGION" \
    --vpc-id "$VPC_ID" \
    --tag-specifications \
    "ResourceType=route-table,Tags=[{Key=Name,Value=acw-public-rt},{Key=Project,Value=$PROJECT},{Key=Owner,Value=$OWNER}]" \
    --query "RouteTable.RouteTableId" \
    --output text)

# 8. Create Internet route

aws ec2 create-route \
    --region "$REGION" \
    --route-table-id "$RT_ID" \
    --destination-cidr-block "0.0.0.0/0" \
    --gateway-id "$IGW_ID"

# 9. Associate both subnets

aws ec2 associate-route-table \
    --region "$REGION" \
    --route-table-id "$RT_ID" \
    --subnet-id "$SUBNET_A"

aws ec2 associate-route-table \
    --region "$REGION" \
    --route-table-id "$RT_ID" \
    --subnet-id "$SUBNET_B"

# 10. Display results

echo "================================="
echo "Infrastructure created successfully"
echo "Region: $REGION"
echo "VPC: $VPC_ID"
echo "Subnet A: $SUBNET_A"
echo "Subnet B: $SUBNET_B"
echo "Internet Gateway: $IGW_ID"
echo "Route Table: $RT_ID"
echo "================================="
