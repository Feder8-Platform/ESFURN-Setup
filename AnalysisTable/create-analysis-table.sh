#!/usr/bin/env bash
set -e

REGISTRY=harbor.esfurn.org
REPOSITORY=distributed-analytics
IMAGE=analysis-table-generator-esfurn
VERSION=2.0.0
TAG=$VERSION

echo "Docker login @ $REGISTRY"
docker login $REGISTRY

docker pull $REGISTRY/$REPOSITORY/$IMAGE:$TAG

# The database connection details are read from the local Feder8 config server.
docker run \
--rm \
--name analysis-table-generator-esfurn \
--env THERAPEUTIC_AREA=esfurn \
--env DB_ANALYSIS_TABLE_NAME=analysis_table \
--env LOG_LEVEL=INFO \
--network feder8-net \
$REGISTRY/$REPOSITORY/$IMAGE:$TAG
