FROM ghcr.io/voidzero-dev/vite-plus:1.9.0 AS build
WORKDIR /app

COPY . .
RUN vp pm ci
RUN vpr build

FROM node:26.14.0-slim
WORKDIR /app

ENV NODE_ENV=production 
ENV EMULATE_HOST=0.0.0.0 

COPY --from=build /app/dist/ .

USER node
EXPOSE 80
CMD [ "node", "index.mjs" ]
