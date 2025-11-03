#!/bin/sh

docker compose down && docker rmi -f $(docker images -aq) && docker volume prune -f
rm db/structure.sql
