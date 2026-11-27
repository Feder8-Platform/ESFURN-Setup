@ECHO off

SET REGISTRY=harbor.esfurn.org
SET REPOSITORY=distributed-analytics
SET IMAGE=analysis-table-generator-esfurn
SET VERSION=2.0.0
SET TAG=%VERSION%

echo "Docker login @ %REGISTRY%"
docker login %REGISTRY% || exit /b 1

docker pull %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG% || exit /b 1

docker run --rm --name analysis-table-generator-esfurn --env THERAPEUTIC_AREA=esfurn --env DB_ANALYSIS_TABLE_NAME=analysis_table --env LOG_LEVEL=INFO --network feder8-net %REGISTRY%/%REPOSITORY%/%IMAGE%:%TAG%
