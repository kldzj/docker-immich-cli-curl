# Built on node:24-alpine rather than on Immich's own CLI image: that image
# is Debian-based since Immich 3.x and ships whatever Node it was built with
# (3.4.3: Node 24.22.1), so security releases of Node never reached this one.
FROM node:24-alpine

ARG IMMICH_CLI_VERSION=latest

RUN apk upgrade --no-cache \
    && apk add --no-cache bash curl rsync \
    && npm install -g "@immich/cli@${IMMICH_CLI_VERSION}" zx@8 \
    && npm cache clean --force \
    # Former paths of the CLI entry point, so scripts that call
    # "node /usr/src/app/cli/dist" or "node /usr/src/app/dist" keep working.
    # New scripts should call "immich".
    && mkdir -p /usr/src/app/cli \
    && ln -s /usr/local/lib/node_modules/@immich/cli/dist /usr/src/app/cli/dist \
    && ln -s /usr/local/lib/node_modules/@immich/cli/dist /usr/src/app/dist

USER node
WORKDIR /import

ENTRYPOINT ["immich"]
