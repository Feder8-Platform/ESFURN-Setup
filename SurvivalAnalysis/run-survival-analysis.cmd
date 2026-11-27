@ECHO off

SET REGISTRY=harbor.esfurn.org
SET REPOSITORY=study_55
SET IMAGE=fgfr-muc-survival-analysis
SET TAG=V2

echo "Docker login @ %REGISTRY%"
docker pull %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
echo "Run survival analysis"
docker run --rm --name fgfr-muc-survival-analysis --env THERAPEUTIC_AREA=ESFURN --env SCRIPT_UUID=d55588b4-d9b9-4c8f-a116-a2f0794d5984 -v "%CD%/results":/script/outputs --network feder8-net %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
