#!/bin/bash

set -Eeuo pipefail

# 1. Ghi nhat ky trien khai
exec > >(tee -a /var/log/acw-bootstrap.log) 2>&1

trap 'echo "[ERROR] Dong $LINENO: Khoi tao that bai"' ERR

echo "[INFO] Bat dau khoi tao Web Server"
date -u

# 2. Lay metadata bang IMDSv2
TOKEN=$(curl -fsS --retry 5 --connect-timeout 5 \
    -X PUT \
    "http://169.254.169.254/latest/api/token" \
    -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -fsS \
    -H "X-aws-ec2-metadata-token: $TOKEN" \
    http://169.254.169.254/latest/meta-data/instance-id)

AZ=$(curl -fsS \
    -H "X-aws-ec2-metadata-token: $TOKEN" \
    http://169.254.169.254/latest/meta-data/placement/availability-zone)

echo "[INFO] Instance ID: $INSTANCE_ID"
echo "[INFO] Availability Zone: $AZ"

# 3. Cai dat Apache va CloudWatch Agent
dnf install -y httpd amazon-cloudwatch-agent

# 4. Tao trang web
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Advanced CloudWatch Monitoring</title>
</head>
<body>
    <h1>Advanced CloudWatch Monitoring</h1>
    <p>Instance ID: $INSTANCE_ID</p>
    <p>Availability Zone: $AZ</p>
    <p>Status: Running</p>
</body>
</html>
EOF

# 5. Tao endpoint mo phong loi HTTP 500
# Chi cho phep truy cap tu localhost
cat > /etc/httpd/conf.d/acw-test.conf <<'EOF'
<LocationMatch "^/test-500$">
    Require local
    RewriteEngine On
    RewriteRule ^ - [R=500,L]
</LocationMatch>
EOF

# 6. Kiem tra cau hinh Apache
httpd -t

# 7. Khoi dong Web Server
systemctl enable httpd
systemctl restart httpd

# 8. Kiem tra va khoi dong SSM Agent
systemctl enable --now amazon-ssm-agent

# 9. Kiem tra Web Server
systemctl is-active httpd

curl -fsS --retry 5 http://127.0.0.1/

echo "[SUCCESS] Khoi tao Web Server thanh cong"
date -u