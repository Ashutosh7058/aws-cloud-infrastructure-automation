#!/bin/bash

dnf update -y
dnf install httpd -y

systemctl enable --now httpd

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Cloud Infrastructure Automation</title>
</head>
<body>
    <h1>Cloud Infrastructure Automation</h1>
    <p>Automated using Terraform, Bash scripting and AWS EC2.</p>
    <p>Server: Amazon Linux 2023</p>
</body>
</html>
EOF

echo "Web server setup completed successfully!"