# Responsible for creating volumes and networks
source .env.network
source .env.volume

if [ "$(docker volume ls -q -f name="^${VOLUME_NAME}$")" ]; then
    echo "Volume $VOLUME_NAME already exists. Skipping volume creation."
else
    docker volume create "$VOLUME_NAME"
    echo "Volume $VOLUME_NAME created successfully."
fi

if [ "$(docker network ls -q -f name="^${NETWORK_NAME}$")" ]; then
    echo "Network $NETWORK_NAME already exists. Skipping network creation."
else
    docker network create "$NETWORK_NAME"
    echo "Network $NETWORK_NAME created successfully."
fi