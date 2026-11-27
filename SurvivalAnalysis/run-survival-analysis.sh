#!/usr/bin/env bash
set -eux

REGISTRY=harbor.esfurn.org
REPOSITORY=study_55
IMAGE=fgfr-muc-survival-analysis
TAG=V2

docker pull $REGISTRY/$REPOSITORY/$IMAGE:$TAG

docker run --rm --name fgfr-muc-survival-analysis \
--env THERAPEUTIC_AREA=ESFURN \
--env SCRIPT_UUID=d30a16c1-9830-4bd2-b998-11f467ddf4af \
-v "$PWD/results":/script/outputs \
--network feder8-net \
$REGISTRY/$REPOSITORY/$IMAGE:$TAG
