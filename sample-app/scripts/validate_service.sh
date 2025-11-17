#!/bin/bash
# CodeDeploy ValidateService Hook
# Validate that the application is running correctly

echo "Validating service..."

# Check if Apache is running
if ! systemctl is-active --quiet httpd; then
    echo "ERROR: Apache is not running"
    exit 1
fi

# Check if the application responds
response_code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/)
if [ "$response_code" != "200" ]; then
    echo "ERROR: Application not responding correctly (HTTP $response_code)"
    exit 1
fi

# Check if the index.html file exists
if [ ! -f /var/www/html/index.html ]; then
    echo "ERROR: index.html file not found"
    exit 1
fi

echo "Service validation successful - Application is healthy"
echo "HTTP Response: $response_code"
echo "Apache Status: $(systemctl is-active httpd)"