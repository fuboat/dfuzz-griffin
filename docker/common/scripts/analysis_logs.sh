#!/bin/bash

# grep "child" /workspace/logs/griffin.log -n | cut -f1 -d:
# filename=/workspace/logs/griffin.log

oricase=$(cat)
flag_bgn='\[GRIFFIN DEBUG\]\[TESTCASE BEGIN\]'
flag_end='\[GRIFFIN DEBUG\]\[TESTCASE END\]'

# content="GRIFFIN DEBUG"
# # content after the last $content.
# tac "$filename" | head -$(tac "$filename" | grep "$content" -n | head -1 | cut -f1 -d:) | tac
# # content before the last $content.
# cat "$filename" | head -$(cat "$filename" | grep "$content" -n | tail -1 | cut -f1 -d:)

casetr1="$(tac <<< "$oricase" | head -$(tac <<< "$oricase" | grep "$flag_bgn" --binary-files=text -n | head -1 | cut -f1 -d:) | tac)"
casetr2="$(cat <<< "$casetr1" | head -$(cat <<< "$casetr1" | grep "$flag_end" --binary-files=text -n | tail -1 | cut -f1 -d:) )"
cat <<< "$casetr2" | head -n -1 | tail -n +2
