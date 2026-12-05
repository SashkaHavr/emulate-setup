#!/bin/sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$project_dir"

if ! command -v maple >/dev/null 2>&1; then
  echo "Maple is not installed or not on PATH. Stopping." >&2
  exit 1
fi

has_portless=true
has_vpr=true
if ! command -v portless >/dev/null 2>&1; then
  echo "Portless is not installed. Skipping emulator startup and Maple domain mapping."
  has_portless=false
fi
if ! command -v vpr >/dev/null 2>&1; then
  echo "vpr is not installed. Skipping emulator startup."
  has_vpr=false
fi

# Start the proxy interactively before launching background processes so any
# first-run certificate or sudo prompts remain visible.
if [ "$has_portless" = true ]; then
  portless proxy start
fi

if [ "$has_portless" = true ] && [ "$has_vpr" = true ]; then
  mkdir -p logs
  nohup portless emulate --port-var EMULATE_PORT vpr start \
    > logs/emulate.log 2>&1 < /dev/null &
  echo "Launching emulator in the background (PID $!). Logs: $project_dir/logs/emulate.log"
fi

maple_port=${MAPLE_PORT:-4318}
maple start --reset --background --offline --host 127.0.0.1 --port "$maple_port"

if [ "$has_portless" = true ]; then
  portless alias maple "$maple_port"
fi
