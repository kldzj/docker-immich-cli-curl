# docker-immich-cli-curl

This repository builds and publishes a Docker image for `immich-cli` that also includes `curl` and `rsync`.

The image is built on `node:24-alpine` with `@immich/cli` from npm, plus `bash`, `curl`, `rsync` and `zx`. Its entrypoint is the `immich` command.

## Usage

You can pull the image using the following command:

```
docker pull ghcr.io/kldzj/docker-immich-cli-curl:<version>
```

Replace `<version>` with either `latest` or the desired version of `immich-cli`.

## Builds

A daily workflow builds the latest `@immich/cli` from npm when there is no image for it yet. Run the workflow by hand (Actions, "Update immich-cli", "Run workflow") to build another version, such as the one matching your Immich server (`version`), or to rebuild an existing version on a newer Node.js base image (`force`).
