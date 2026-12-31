#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

# Here you can place any logic that you want to execute on `entrypoint`.

echo "Service is up: $*"

# Executing passed command (do not touch):
exec "$@"
