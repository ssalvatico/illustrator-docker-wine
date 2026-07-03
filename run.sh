#!/bin/bash

IMAGE_NAME="illustrator"
CONTAINER_NAME="illustrator_container"

# Folder this script lives in, so the Projects volume
# works no matter where the repo was cloned
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "--- Starting Illustrator ---"
xhost +local:docker

docker run -it --rm \
    -e DISPLAY=$DISPLAY \
    -e LIBGL_ALWAYS_SOFTWARE=1 \
    --ipc=host \
    --shm-size=2gb \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    --name $CONTAINER_NAME \
    -v "$SCRIPT_DIR/Projects:/home/user/Projects" \
    $IMAGE_NAME
