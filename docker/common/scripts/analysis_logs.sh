grep "child" /workspace/logs/griffin.log -n | cut -f1 -d:
filename=/workspace/logs/griffin.log
content="exited normal"

# content after the last $content.
tac "$filename" | head -$(tac "$filename" | grep "$content" -n | head -1 | cut -f1 -d:) | tac
# content before the last $content.
cat "$filename" | head -$(cat "$filename" | grep "$content" -n | tail -1 | cut -f1 -d:)