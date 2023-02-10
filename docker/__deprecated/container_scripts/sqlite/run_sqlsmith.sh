export LD_LIBRARY_PATH=/root/bin_coverage/usr/local/lib/
i=1; 
while true; do 
LLVM_PROFILE_FILE="$i".profraw timeout 600 /root/sqlsmith/sqlsmith --sqlite=":memory:" --max-queries=100000; 
((++i));
done
