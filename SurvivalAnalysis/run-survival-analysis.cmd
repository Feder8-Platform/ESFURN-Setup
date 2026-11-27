@ECHO off

SET REGISTRY=harbor.esfurn.org
SET REPOSITORY=study_55
SET IMAGE=fgfr-muc-survival-analysis
SET TAG=V2

echo "Docker login @ %REGISTRY%"
docker pull %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
echo "Run survival analysis"
docker run --rm --name fgfr-muc-survival-analysis --env THERAPEUTIC_AREA=ESFURN --env SCRIPT_UUID=d30a16c1-9830-4bd2-b998-11f467ddf4af -v "%CD%/results":/script/outputs --network feder8-net %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
