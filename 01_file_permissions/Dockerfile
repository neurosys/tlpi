FROM ubuntu:26.04

RUN apt update 

WORKDIR /opt 

COPY create_users_and_groups.sh .

RUN ./create_users_and_groups.sh
