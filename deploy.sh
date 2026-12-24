#!/usr/bin/env bash

set -Eeuo pipefail

PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DOCUMENT_ROOT="/var/www/cloud-deployment-demo/public"
VHOST_NAME="cloud-deployment-demo.local"

echo "Starting deployment validation..."

# 1. Check required deployment files
for file in index.html style.css; do
    if [[ ! -f "$PROJECT_DIR/$file" ]]; then
        echo "ERROR: Required file missing: $file"
        exit 1
    fi
done

# 2. Check required system commands
for command in sudo apache2ctl systemctl curl; do
    if ! command -v "$command" >/dev/null 2>&1; then
        echo "ERROR: Required command not found: $command"
        exit 1
    fi
done

# 3. Validate Apache configuration
echo "Checking Apache configuration..."
sudo apache2ctl configtest

# 4. Check Apache service
echo "Checking Apache service..."
if ! sudo systemctl is-active --quiet apache2; then
    echo "ERROR: Apache is not running."
    exit 1
fi

# 5. Deploy website files
echo "Deploying website to ${DOCUMENT_ROOT}..."

sudo install -d -m 0755 "$DOCUMENT_ROOT"

sudo install -m 0644 \
    "$PROJECT_DIR/index.html" \
    "$PROJECT_DIR/style.css" \
    "$DOCUMENT_ROOT/"

# 6. Reload Apache
echo "Reloading Apache..."
sudo systemctl reload apache2

# 7. Verify deployed files
for file in index.html style.css; do
    if [[ ! -f "$DOCUMENT_ROOT/$file" ]]; then
        echo "ERROR: Deployment verification failed: $file"
        exit 1
    fi
done

# 8. Verify HTTP response
echo "Testing website HTTP response..."

if ! curl --fail --silent --show-error \
    -H "Host: ${VHOST_NAME}" \
    http://localhost/ >/dev/null; then
    echo "ERROR: Website HTTP validation failed."
    exit 1
fi

echo "SUCCESS: Deployment and validation completed."
