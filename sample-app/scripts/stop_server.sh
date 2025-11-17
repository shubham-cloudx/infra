#!/bin/bash
# CodeDeploy ApplicationStop Hook
# Stop the web server gracefully

echo "Stopping Apache web server..."

# Stop Apache gracefully
if systemctl is-active --quiet httpd; then
    systemctl stop httpd
    echo "Apache stopped successfully"
else
    echo "Apache was not running"
fi

echo "Application stopped successfully"