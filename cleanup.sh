#!/bin/bash

# 1. stop and remove mongodb containers
# 2. stop and remove app containers
# 3. remove volumes
# 4. remove networks

source .env.db
source .env.network
source .env.volume

if [ -n "$(docker ps -aq -f name="^${DB_CONTAINER_NAME}$")" ]; then
    echo "Removing container $DB_CONTAINER_NAME..."
    docker rm -f "$DB_CONTAINER_NAME"
else
    echo "Container $DB_CONTAINER_NAME does not exist. Skipping container removal."
fi

# Add Step 2 here for your app container before removing volumes/networks

if [ -n "$(docker volume ls -q -f name="^${VOLUME_NAME}$")" ]; then
    docker volume rm "$VOLUME_NAME"
    echo "Volume $VOLUME_NAME removed successfully."
else    
    echo "Volume $VOLUME_NAME does not exist. Skipping volume removal."
fi

if [ -n "$(docker network ls -q -f name="^${NETWORK_NAME}$")" ]; then
    docker network rm "$NETWORK_NAME"
    echo "Network $NETWORK_NAME removed successfully."
else
    echo "Network $NETWORK_NAME does not exist. Skipping network removal."
fi
