#!/bin/sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$project_dir"

if ! docker compose version >/dev/null 2>&1; then
  echo "Docker Compose is required to start the emulator and Maple." >&2
  exit 1
fi

map_service() {
  address=$(docker compose port "$1" "$2") || return 1
  portless alias "$1" "${address##*:}"
}

status=0
has_portless=false
if command -v portless >/dev/null 2>&1 && portless proxy start; then
  has_portless=true
  # Build before stopping so a failed build leaves the running emulator intact.
  docker compose build emulate &&
    docker compose stop emulate &&
    docker compose up -d --no-build emulate &&
    map_service emulate 80 || status=1
else
  echo "Portless unavailable. Skipping emulator startup and domain mapping." >&2
fi

if docker compose build --pull maple &&
   docker compose up --no-build --wait --wait-timeout 60 maple; then
  if [ "$has_portless" = true ]; then
    map_service maple 4318 || status=1
  fi
else
  echo "Maple failed to start. Check docker compose logs maple." >&2
  status=1
fi
exit "$status"
