i=1; 
while true; do 
LLVM_PROFILE_FILE="$i".profraw timeout 600 java -jar /root/sqlancer/target/sqlancer-2.0.0.jar --num-threads 1 sqlite3; 
((++i));
done
