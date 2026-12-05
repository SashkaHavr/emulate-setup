# Emulate config

Configuration and Docker image for running [emulate](https://emulate.dev/) as a Google OAuth emulator.

## Local setup

Run `./setup-devtools.sh` to launch the emulator with `vpr start` in the background, start Maple, and register the `emulate.localhost` and `maple.localhost` Portless routes. The script works from any directory and includes `~/.local/bin` on `PATH`.

- Requires `maple`; stops if it is missing.
- Without `vpr` or `portless`, skips the emulator and explains why.
- Without `portless`, still starts Maple but skips domain mapping.
- Maple serves its bundled UI on loopback port `4318`. Override with `MAPLE_PORT=4320 ./setup-devtools.sh`.
- Emulator logs are in `logs/emulate.log`. Maple runs detached; stop it with `maple stop`.

## Docker Container ENV

- `EMULATE_SECRET`: OAuth client secret exposed by the emulator. Defaults
  to `GOCSPX-secret`. The client ID is
  `my-client-id.apps.googleusercontent.com`. Use
  `GOCSPX-${{ secret(10) }}` to generate a compatible secret.
- `EMULATE_URIS`: Additional OAuth redirect URIs. Defaults to `[]`. The value
  must be a JSON-encoded array of strings. `localhost` and `127.0.0.1` are
  always included.
