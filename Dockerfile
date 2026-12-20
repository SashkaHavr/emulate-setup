FROM ghcr.io/voidzero-dev/vite-plus:1.9.0 AS deps
WORKDIR /app

COPY . .
RUN vp pm ci

FROM oven/bun:1.5.0-alpine AS build
WORKDIR /app
COPY --from=deps /app/ .
# Embed the fonts and favicon at the resolved path used by emulate under pnpm.
RUN fonts="$(realpath node_modules/emulate/dist/fonts)" && \
    bun compile ./index.ts --outfile emulator --asset "${fonts#/app/}"

FROM alpine:3.24
RUN apk add --no-cache libstdc++
WORKDIR /app

ENV NODE_ENV=production
ENV EMULATE_HOST=0.0.0.0

COPY --from=build /app/emulator .

USER nobody
EXPOSE 80
CMD ["./emulator"]
