#!/usr/bin/env bash
set -e

VERSION=1.4.0
TAG=$VERSION

REGISTRY=harbor.esfurn.org
REPOSITORY=distributed-analytics

echo "Docker login @ $REGISTRY"
docker login $REGISTRY

docker pull $REGISTRY/$REPOSITORY/data-profiler:$TAG

# Pre-create so Docker doesn't create it root-owned on Linux hosts.
mkdir -p data_profiler_results

# The bind-mounted results dir belongs to the host user, which the image's
# default feder8 user (uid 54321) can't write to on Linux. Run the container
# as the invoking user instead. Under sudo, use the user who called sudo so
# the results stay theirs; when run as root directly, keep the container
# non-root and hand the directory to uid 54321.
if [ "$(id -u)" -eq 0 ] && [ -n "$SUDO_UID" ] && [ "$SUDO_UID" -ne 0 ]; then
  chown "$SUDO_UID:$SUDO_GID" data_profiler_results
  CONTAINER_USER="$SUDO_UID:$SUDO_GID"
elif [ "$(id -u)" -eq 0 ]; then
  chown 54321:54321 data_profiler_results
  CONTAINER_USER=54321:54321
else
  if [ ! -w data_profiler_results ]; then
    echo "ERROR: '${PWD}/data_profiler_results' is not writable by the current user ($(id -un))." >&2
    echo "It was probably created by an earlier run as root. Fix it with:" >&2
    echo "  sudo chown -R $(id -u):$(id -g) '${PWD}/data_profiler_results'" >&2
    exit 1
  fi
  CONTAINER_USER="$(id -u):$(id -g)"
fi

docker run \
--rm \
--user "$CONTAINER_USER" \
--name data-profiler \
--cap-drop=ALL \
--security-opt=no-new-privileges \
--read-only \
--tmpfs /tmp \
-v shared:/var/lib/shared:ro \
-v "${PWD}/data_profiler_results":/script/data_profiler_results \
--env THERAPEUTIC_AREA=esfurn \
--env INDICATION=uc \
--env LOG_LEVEL=INFO \
--env SCRIPT_UUID=660d2280-3217-4bb3-8aab-c26da116e499 \
--network feder8-net \
$REGISTRY/$REPOSITORY/data-profiler:$TAG
