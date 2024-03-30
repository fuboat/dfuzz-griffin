#!/bin/bash

if [[ -z "$1" ]]; then
  echo "Usage: $0 <path_to_logSaved_dir1> <path_to_logSaved_dir2> ..."
  exit 1
fi

grep "#0 .*(.*0x" "$@" -r --binary-files=text > /tmp/grep_result
cat /tmp/grep_result | sed "s/^.*force_exit_all\] #0 0x[0-9a-z]* (//" | sed 's/+.*$//' | sort | uniq > /tmp/uniq_crash_top_bt
while IFS= read -r bt
do
    grep -m 1 "$bt" /tmp/grep_result --binary-files=text | sed 's/:.*$//'
done < /tmp/uniq_crash_top_bt > /tmp/files_to_reproduce_crashes

cat /tmp/files_to_reproduce_crashes
