MONGODB_IMAGE="mongo"
MONGODB_TAG="7.0"
source .env.db

# Root credentials
ROOT_USER="root-user"
ROOT_PASSWORD="root-password"


# Connectivity
LOCALHOST_PORT=27017
CONTAINER_PORT=27017
source .env.network

# Storage
source .env.volume
VOLUME_CONTAINER_PATH="/data/db"

source setup.sh

if [ "$(docker ps -q -f name=$DB_CONTAINER_NAME)" ]; then
    echo "Container $CONTAINER_NAME is already running. Skipping container creation."
    exit 1
else
    echo "Starting MongoDB container..."
fi

docker run --rm -d --name $DB_CONTAINER_NAME \
 -e MONGO_INITDB_ROOT_USERNAME=$ROOT_USER \
 -e MONGO_INITDB_ROOT_PASSWORD=$ROOT_PASSWORD \
 -e KEY_VALUE_DB=$KEY_VALUE_DB \
 -e KEY_VALUE_USER=$KEY_VALUE_USER \
 -e KEY_VALUE_PASSWORD=$KEY_VALUE_PASSWORD \
 -p $LOCALHOST_PORT:$CONTAINER_PORT \
 -v ./db-config/mongo-init.js:/docker-entrypoint-initdb.d/mongo.init.js:ro \
 -v $VOLUME_NAME:$VOLUME_CONTAINER_PATH \
 --network $NETWORK_NAME \
 $MONGODB_IMAGE:$MONGODB_TAG