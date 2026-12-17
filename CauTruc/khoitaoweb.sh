#!/bin/bash

set -Eeuo pipefail

# Cai dat Apache Web Server
dnf install -y httpd

# Khoi dong Web Server
systemctl enable --now httpd

# Tao trang web kiem thu
cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Advanced CloudWatch Monitoring</title>
</head>
<body>
    <h1>Advanced CloudWatch Monitoring</h1>
    <h2>Web Server AZ1</h2>
    <p>Availability Zone: us-east-1a</p>
    <p>Status: Running</p>
</body>
</html>
EOF

# Kiem tra trang thai Web Server
systemctl is-active httpd