#!/usr/bin/env bash
set -eux

REGISTRY=harbor.esfurn.org
REPOSITORY=study_55
IMAGE=fgfr-muc-survival-analysis
TAG=V2

docker pull $REGISTRY/$REPOSITORY/$IMAGE:$TAG

docker run --rm --name fgfr-muc-survival-analysis \
--env THERAPEUTIC_AREA=ESFURN \
--env SCRIPT_UUID=d55588b4-d9b9-4c8f-a116-a2f0794d5984 \
-v "$PWD/results":/script/outputs \
--network feder8-net \
$REGISTRY/$REPOSITORY/$IMAGE:$TAG
