#!/bin/bash
set -e

APP_NAME="to-disney"

# Ensure flyctl is on PATH (installed to ~/.fly/bin by default)
export PATH="$HOME/.fly/bin:$PATH"

# Check flyctl is installed
if ! command -v fly &> /dev/null; then
    echo "flyctl not found. Install it: https://fly.io/docs/hands-on/install-flyctl/"
    exit 1
fi

# First-time setup: create the app if it doesn't exist
if ! fly apps list | grep -q "$APP_NAME"; then
    echo "Creating app '$APP_NAME'..."
    fly launch --name "$APP_NAME" --no-deploy --copy-config
fi

echo "Deploying to fly.io..."
fly deploy

echo ""
echo "Done! Visit: https://${APP_NAME}.fly.dev"
