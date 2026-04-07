#!/bin/bash

# This helper used to kill processes by matching the current script name in the
# full command line. When reset scripts are launched via `bash -c ...`, that
# pattern also matches wrapper shells and timeout helpers, which can kill the
# reset pipeline itself. We already serialize Dameng reset flows with `flock`
# and explicitly kill stale DBMS processes in each reset script, so this helper
# should be a no-op.

if [[ "${BASH_SOURCE[0]}" != "$0" ]]; then
    return 0
fi

exit 0
