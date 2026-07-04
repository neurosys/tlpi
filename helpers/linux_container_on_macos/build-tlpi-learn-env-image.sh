#!/usr/bin/env bash

# This is for building a Docker-like container on macos using `container`
# This is going to create a linux-arm64 container

# container system start / stop to 
#container system property set build.rosetta false
#or
#softwareupdate --install-rosetta --agree-to-license

container build \
    --label tlpi-linux \
    --tag tlpi-img \
    --progress plain \
    --file ./Dockerfile

# container run -it --rm --name tlpi tlpi-learn-env -



