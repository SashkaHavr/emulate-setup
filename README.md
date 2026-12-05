# Emulate config

Configuration and Docker image for running [emulate](https://emulate.dev/) as a Google OAuth emulator.

## Local setup

## Docker Container ENV

- `EMULATE_SECRET`: OAuth client secret exposed by the emulator. Defaults
  to `GOCSPX-secret`. The client ID is
  `my-client-id.apps.googleusercontent.com`. Use
  `GOCSPX-${{ secret(10) }}` to generate a compatible secret.
- `EMULATE_URIS`: Additional OAuth redirect URIs. Defaults to `[]`. The value
  must be a JSON-encoded array of strings. `localhost` and `127.0.0.1` are
  always included.
