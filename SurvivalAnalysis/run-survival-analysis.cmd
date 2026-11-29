@ECHO off

SET REGISTRY=harbor.esfurn.org
SET REPOSITORY=study_55
SET IMAGE=fgfr-muc-survival-analysis
SET TAG=V2

echo "Docker login @ %REGISTRY%"
docker pull %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
echo "Run survival analysis"
docker run --rm --name fgfr-muc-survival-analysis --env THERAPEUTIC_AREA=ESFURN --env SCRIPT_UUID=d9d5b53a-f37e-414a-a0ee-c4715fe48364 -v "%CD%/results":/script/outputs --network feder8-net %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
