#!/bin/bash

set -euo pipefail

export GRIFFIN_CONTAINER="${GRIFFIN_CONTAINER:-1}"
exec bash /workspace/scripts/start_all_common.sh "$@"
