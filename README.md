# Emulate config

Configuration and Docker image for running [emulate](https://emulate.dev/) and [maple](https://maple.dev/docs/local-mode/) locally.

## Local setup

Run `./setup-devtools.sh` to start the Dockerized emulator and Maple and register the `emulate.localhost` and `maple.localhost` Portless routes. Each run builds with Docker’s cache and restarts the emulator. Compose replaces the container if the image or configuration changes.

- Both services require Docker Compose. The emulator also requires Portless. Docker publishes the emulator on an available loopback port.
- Without `portless`, still starts Maple but skips domain mapping.
- Maple serves its bundled UI on loopback port `4318`. Override with `MAPLE_PORT=4320 ./setup-devtools.sh`.
- View logs with `docker compose logs -f`. Stop both services with `docker compose stop`.
