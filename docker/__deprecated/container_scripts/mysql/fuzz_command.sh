#!/bin/bash

/root/AFLplusplus/afl-fuzz -i /root/input-set/ -o out -t 100000 -- /root/autodriver
