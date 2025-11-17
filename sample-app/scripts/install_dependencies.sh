#!/bin/bash
# CodeDeploy BeforeInstall Hook
# Install any dependencies needed for the application

echo "Installing dependencies..."

# Ensure Apache is installed and configured
yum install -y httpd

# Create backup of existing files (optional)
if [ -f /var/www/html/index.html ]; then
    cp /var/www/html/index.html /var/www/html/index.html.backup.$(date +%Y%m%d-%H%M%S)
fi

echo "Dependencies installed successfully"