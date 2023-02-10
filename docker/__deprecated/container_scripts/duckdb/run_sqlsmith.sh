i=1; 
while true; do 
LLVM_PROFILE_FILE="$i".profraw timeout 600 /root/bld_coverage/third_party/sqlsmith/sqlsmith --duckdb=":memory:" --max-queries=1000; 
((++i));
done
