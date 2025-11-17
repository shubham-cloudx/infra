#!/bin/bash
# CodeDeploy ApplicationStart Hook
# Start the web server and any required services

echo "Starting Apache web server..."

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Wait a moment for the service to start
sleep 3

# Check if Apache is running
if systemctl is-active --quiet httpd; then
    echo "Apache started successfully"
else
    echo "Failed to start Apache"
    exit 1
fi

echo "Application started successfully"