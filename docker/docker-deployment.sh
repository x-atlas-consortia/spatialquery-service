#!/bin/bash

echo
echo "==================== SPATIALQUERY-SERVICE ===================="

# Set the version environment variable for the docker build
# Version number is from the VERSION file
# Also remove newlines and leading/trailing slashes if present in that VERSION file
function export_version() {
    export SPATIALQUERY_SERVICE_VERSION=$(tr -d "\n\r" < ../VERSION | xargs)
    echo "SPATIALQUERY_SERVICE_VERSION: $SPATIALQUERY_SERVICE_VERSION"
}

if [[ "$1" != "start" && "$1" != "stop" && "$1" != "down" ]]; then
    echo "Unknown command '$1', specify one of the following: start|stop|down"
else
    # Always export and show the version
    export_version

    if [ "$1" = "start" ]; then
        docker compose -f docker-compose.yml -p spatialquery-service up -d
    elif [ "$1" = "stop" ]; then
        docker compose -f docker-compose.yml -p spatialquery-service stop
    elif [ "$1" = "down" ]; then
        docker compose -f docker-compose.yml -p spatialquery-service down
    fi
fi