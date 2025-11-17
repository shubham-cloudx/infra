#!/bin/bash
# User Data script for EC2 instances
# This script installs and configures the CodeDeploy agent and basic web server

# Update the system
yum update -y

# Install Apache HTTP Server
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Install CodeDeploy agent
yum install -y ruby wget
cd /home/ec2-user
wget https://aws-codedeploy-${region}.s3.${region}.amazonaws.com/latest/install
chmod +x ./install
./install auto

# Start CodeDeploy agent
service codedeploy-agent start
chkconfig codedeploy-agent on

# Create a simple default page
cat > /var/www/html/index.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>AWS CI/CD Pipeline Demo</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            text-align: center;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 40px;
            background: rgba(255,255,255,0.1);
            border-radius: 10px;
            backdrop-filter: blur(10px);
        }
        h1 { font-size: 3em; margin-bottom: 20px; }
        p { font-size: 1.2em; margin-bottom: 15px; }
        .status {
            background: rgba(0,255,0,0.2);
            padding: 10px;
            border-radius: 5px;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 AWS CI/CD Pipeline</h1>
        <p>Congratulations! Your multi-stage CI/CD pipeline is working!</p>
        <div class="status">
            <strong>Status:</strong> Application successfully deployed via CodeDeploy
        </div>
        <p><strong>Instance:</strong> $(curl -s http://169.254.169.254/latest/meta-data/instance-id)</p>
        <p><strong>Region:</strong> ${region}</p>
        <p>This page was deployed automatically through:</p>
        <p>CodeCommit → CodeBuild → CodePipeline → CodeDeploy → EC2</p>
    </div>
</body>
</html>
EOF

# Set proper permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html