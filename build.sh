#!/bin/bash

IMAGE_NAME="illustrator"
CONTAINER_NAME="illustrator_container"

xhost +local:docker > /dev/null

# -f points to the Dockerfile inside the src folder
docker build --no-cache -t $IMAGE_NAME -f src/Dockerfile .
