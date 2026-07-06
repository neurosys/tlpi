#!/usr/bin/env bash

container build \
    --progress plain \
    --tag tlpi-permissions \
    .


echo "To observe:"
echo -e "\tcontainer run -it --rm --name tlpi-permissions tlpi-permissions" 
echo ""
echo ""
    
