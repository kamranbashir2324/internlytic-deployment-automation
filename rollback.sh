
#!/bin/bash

set -e

cd /home/ubuntu/internlytic-deployment

STATE_DIR="deployment-state"

if [ ! -s "$STATE_DIR/previous_image_tag" ]; then
    echo "ERROR: No previous deployment available."
    exit 1
fi

CURRENT_TAG=$(grep '^IMAGE_TAG=' .env | tail -n1 | cut -d= -f2-)
PREVIOUS_TAG=$(cat "$STATE_DIR/previous_image_tag")

echo "Current version: $CURRENT_TAG"
echo "Rolling back to: $PREVIOUS_TAG"

sed -i '/^IMAGE_TAG=/d' .env
echo "IMAGE_TAG=$PREVIOUS_TAG" >> .env

sudo docker compose pull
sudo docker compose up -d --no-build

sleep 10

curl -fsS http://127.0.0.1:5000/health

echo "$CURRENT_TAG" > "$STATE_DIR/previous_image_tag"
echo "$PREVIOUS_TAG" > "$STATE_DIR/current_image_tag"

echo
echo "Rollback completed successfully."
sudo docker compose ps

