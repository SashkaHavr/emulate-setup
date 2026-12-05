#!/bin/sh
set -eu

project_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$project_dir"

has_maple=true
has_portless=true
has_vpr=true
if ! command -v maple >/dev/null 2>&1; then
  echo "Maple is not installed or not on PATH. Skipping Maple startup and domain mapping." >&2
  has_maple=false
fi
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
  if ! portless proxy start; then
    echo "Portless proxy failed to start. Skipping emulator startup and Maple domain mapping." >&2
    has_portless=false
  fi
fi

if [ "$has_portless" = true ] && [ "$has_vpr" = true ]; then
  if mkdir -p logs && : > logs/emulate.log; then
    nohup portless emulate --port-var EMULATE_PORT vpr start \
      > logs/emulate.log 2>&1 < /dev/null &
    echo "Launching emulator in the background (PID $!). Logs: $project_dir/logs/emulate.log"
  else
    echo "Could not prepare emulator logs. Skipping emulator startup." >&2
  fi
fi

maple_port=${MAPLE_PORT:-4318}
maple_started=false
if [ "$has_maple" = true ]; then
  if maple start --reset --background --offline --host 127.0.0.1 --port "$maple_port"; then
    maple_started=true
  else
    echo "Maple failed to start. Skipping Maple domain mapping." >&2
  fi
fi

if [ "$has_portless" = true ] && [ "$maple_started" = true ]; then
  if ! portless alias maple "$maple_port"; then
    echo "Maple domain mapping failed. Skipping." >&2
  fi
fi
