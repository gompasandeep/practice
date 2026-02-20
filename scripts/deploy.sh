#!/bin/bash

IMAGE_NAME=sandeepgompa01/bayer-app:1.0.0
CONTAINER_NAME=app

echo "Pulling latest image..."
docker pull $IMAGE_NAME

echo "Stopping existing container..."
docker stop $CONTAINER_NAME || true
docker rm $CONTAINER_NAME || true

echo "Starting new container..."
docker run -d -p 80:5000 --name $CONTAINER_NAME $IMAGE_NAME

echo "Deployment completed"
