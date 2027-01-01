# AlphaBounce

See [CHANGELOG.md](CHANGELOG.md) for everything that changed in this version of the game.

## Requirements

- Haxe 4.3.7
- Node 24
- Yarn
- Redis

A `compose.yaml` file is provided if you prefer to use Docker or Podman to
manage your environment.

## Getting started

```shell
# Install Haxe dependencies
haxelib install haxelib.json --always
# Install Node dependencies
yarn install --immutable
# Build everything and run the server
yarn run start
```

Using the `compose.yaml` file:

```
# Using Podman
podman compose --file ./compose.yaml up --build
# Using Docker
docker compose --file ./compose.yaml up --build
```

## Overview

The repo is organized around 3 main directories:
- `common/` contains code shared by the backend (Node server) and frontend (webpages, game)
- `backend/` contains the code used for server-side HTML rendering and the REST API
- `frontend` contains the static files and game code: everything used by the browser

The haxe build commands are configured with the `build.hxml` files in their
respective directories. The backend is built to `build/main.js` and the
frontend (game code and static files) to `public/`. Overall build
orchestration is handled using Node scripts. You can execute scripts with `yarn run <scriptName>` in the same
directory as the corresponding `package.json`.

The following scripts are defined:
- `build`: Perform a full build
- `run`: Execute the latest build
- `start`: Build then execute, as a single script

AlphaBounce uses Redis as its main database, see the Configuration section
for details.

## Deployment

AlphaBounce is built as an [Open Container Initiative (OCI)](https://www.opencontainers.org/) container image
published to [the Container registry attached to its GitLab repo](https://gitlab.com/eternaltwin/alphabounce/alphabounce/container_registry).

Images are built in CI on every push, however they are not all published to the
registry. Images are published to the registry when you push a Git tag. The OCI
is tagged with the same value as the Git tag, and the tag `latest`.

You may execute the image with a command such as the following:

```
# Using podman
podman run -p 8001:8001 registry.gitlab.com/eternaltwin/alphabounce/alphabounce:latest
# Using docker
docker run -p 8001:8001 registry.gitlab.com/eternaltwin/alphabounce/alphabounce:latest
```

## Configuration

The Alphabouncee configuration is managed by the `Config` class in the `backend/`
package. Currently, most of its config is defined statically in this file and
not yet exposed.

Alphabounce may be configured using the following environment variables:
- `NODE_ENV`: if set to `production`, use more caching and enable optimizations
  in dependencies. Default: unset.
- `PORT`: TCP port of the HTTP server. Default: `8001`.
- `ALPHABOUNCE_REDIS_HOST` (or `REDIS_HOST`): hostname of the Redis database. Default: `redis`.
- `REDIS_PORT`: port of the Redis database. Default: `6379`.
- `REDIS_USERNAME` / `REDIS_PASSWORD`: Redis ACL credentials. Default: unset.
- `ALPHABOUNCE_REDIS_NAMESPACE`: prefix of every Redis key (`<namespace>:...`).
  Default: `alphabounce`.
- `SELF_URL`: public URL of the server, used for the OAuth callback.
  Default: `https://ab.blue112.eu`.
- `ETERNALTWIN_URL`: Eternaltwin server used for authentication. Default: `https://eternaltwin.org`.
- `ETERNALTWIN_CLIENT_ID`: OAuth client id. Default: `alphabounce_beta@clients`.
- `ETERNALTWIN_CLIENT_SECRET` (or `client_secret`): OAuth client secret.
- `JWT_KEY`: key signing session tokens. Default: random on each boot.

### Katal

On Eternaltwin servers, AlphaBounce is deployed by [Katal](https://gitlab.com/eternaltwin/katal),
which writes the variables above to `.env` at the repository root. Katal builds
with the `katal:build` script of `package.json` and runs `build/main.js`.

On startup, the backend loads the `.env` file at the repository root, if any
(variables already set in the environment take priority). This requires
Node.js 20.12 or later.

## License

[AGPL 3.0 or later](./LICENSE.md)
