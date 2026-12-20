#!/bin/bash
source .env.db

# Key-Value Credentials (move these into .env.db to avoid duplicating them)
KEY_VALUE_DB="key-value-db"
KEY_VALUE_USER="key-value-user"
KEY_VALUE_PASSWORD="key-value-password"

# Connectivity
source .env.network
LOCALHOST_PORT=3000
CONTAINER_PORT=3000

BACKEND_IMAGE_NAME="key-value-backend"
BACKEND_CONTAINER_NAME="backend"
MONGODB_HOST="mongodb"

if [ "$(docker ps -q -f name="^/${BACKEND_CONTAINER_NAME}$")" ]; then
    echo "Container $BACKEND_CONTAINER_NAME is already running. Skipping container creation."
    exit 1
else
    echo "Building and starting backend container..."
fi

docker build -t $BACKEND_IMAGE_NAME \
  -f backend/Dockerfile.dev \
  backend

docker run --rm -d --name $BACKEND_CONTAINER_NAME \
  -e KEY_VALUE_DB=$KEY_VALUE_DB \
  -e KEY_VALUE_USER=$KEY_VALUE_USER \
  -e KEY_VALUE_PASSWORD=$KEY_VALUE_PASSWORD \
  -e PORT=$CONTAINER_PORT \
  -e MONGODB_HOST=$MONGODB_HOST \
  -p $LOCALHOST_PORT:$CONTAINER_PORT \
  --network $NETWORK_NAME \
  -v ./backend/src:/app/src \
  $BACKEND_IMAGE_NAME
