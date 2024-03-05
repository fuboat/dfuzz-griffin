#!/bin/bash

llvm-cov-12 show /root/bin_aflpp/usr/local/mysql/bin/mysqld -instr-profile=/root/0000m.profdata -format=html -o report
llvm-cov-12 report /root/bin_aflpp/usr/local/mysql/bin/mysqld -instr-profile=/root/0000m.profdata | tee /root/output
cat /root/output | sed 's/  \+/,/g' > /root/output.csv
