FROM ghcr.io/voidzero-dev/vite-plus:1.8.0 AS build
WORKDIR /app

COPY . .
RUN vp pm ci
RUN vpr build

FROM node:26.14.0-slim
WORKDIR /app

ENV NODE_ENV=production

COPY --from=build /app/dist/ .

USER node
EXPOSE 3000
CMD [ "node", "index.mjs" ]
