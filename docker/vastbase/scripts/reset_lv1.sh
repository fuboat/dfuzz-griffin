su - vastbase_release
export LD_LIBRARY_PATH=/dest_afl/lib
export PATH=$PATH:/dest_afl/bin
export GAUSSHOME=/dest_afl
vb_initdb -D /workspace/fuzzing/vastbase --nodename=vastbase --pwpassword=abcdABCD1234
vastbase -D /workspace/fuzzing/vastbase
