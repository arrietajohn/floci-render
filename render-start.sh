#!/bin/sh
set -e

export QUARKUS_HTTP_PORT="${PORT:-10000}"

if [ -n "${RENDER_EXTERNAL_HOSTNAME:-}" ]; then
  export FLOCI_BASE_URL="https://${RENDER_EXTERNAL_HOSTNAME}"
fi

exec /usr/local/bin/docker-entrypoint.sh
