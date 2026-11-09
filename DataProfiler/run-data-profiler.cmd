@ECHO off

SET REGISTRY=harbor.esfurn.org
SET REPOSITORY=distributed-analytics
SET IMAGE=data-profiler
SET VERSION=1.4.0
SET TAG=%VERSION%
SET RESULTS_FOLDER_HOST=%CD%\data_profiler_results

echo "Docker login @ %REGISTRY%"
docker login %REGISTRY% || exit /b 1

docker pull %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG% || exit /b 1

IF NOT EXIST "%RESULTS_FOLDER_HOST%" MKDIR "%RESULTS_FOLDER_HOST%"

docker run --rm --name data-profiler --cap-drop=ALL --security-opt=no-new-privileges --read-only --tmpfs /tmp -v shared:/var/lib/shared:ro -v "%RESULTS_FOLDER_HOST%":/script/data_profiler_results --env THERAPEUTIC_AREA=esfurn --env INDICATION=uc --env LOG_LEVEL=INFO --env SCRIPT_UUID=660d2280-3217-4bb3-8aab-c26da116e499 --network feder8-net %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
