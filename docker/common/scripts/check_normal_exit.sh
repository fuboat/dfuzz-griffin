#!/bin/bash

"$@"

exit_status=$?

if [ $exit_status -ge 128 ]; then
  signal_number=$((exit_status - 128))
  echo "The process was terminated by signal number: $signal_number" || true

  if [[ 
    $signal_number == 7 || 
    $signal_number == 4 || 
    $signal_number == 11 || 
    $signal_number == 6 || 
    $signal_number == 8 ]]
  then
    exit 1
  else
    exit 0
  fi

else
  echo "The process was not terminated by a signal." || true
  exit 0
fi
