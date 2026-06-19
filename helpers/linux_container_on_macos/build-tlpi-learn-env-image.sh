#!/usr/bin/env bash

# This is for building a Docker-like container on macos using `container`
# This is going to create a linux-arm64 container

# container system start / stop to 

container build \
    --label tlpi-linux \
    --tag tlpi-learn-env \
    --progress plain \
    --file ./Dockerfile

# container run -it --rm --name tlpi tlpi-learn-env -



