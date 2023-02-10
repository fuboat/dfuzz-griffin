fish: 
for x in /root/common/duckdb-04-03/merge1/official_input_merge/crashes/*; 
SQLSIM_TIMEOUT_MS=1000 SQLSIM_DISABLE_TIMEOUT=1 /root/autodriver < "$x" 2> ./(basename "$x"); 
end

grep "duckdb::IOException\|vector.cpp:995:20\|bitwise.cpp:148:38\|types.cpp:1388:6\|propagate_and_compress.cpp:79:37\|nextval.cpp:54:35\|radix.cpp:162:2\|pipeline.cpp:87:23\|nextval.cpp:57:35" -L ./ -r