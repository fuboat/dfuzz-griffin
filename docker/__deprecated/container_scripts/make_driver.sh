#!/bin/bash

server_path=$1

if [ -z "$server_path" ]
then
    AFL_USE_ASAN=1 /root/AFLplusplus/afl-clang-lto++ $CPPFLAGS $CXXFLAGS /root/autodriver.cpp -o autodriver $LDFLAGS
else
    /root/AFLplusplus-LEGO/afl-clang-fast++ $CPPFLAGS $CXXFLAGS /root/autodriver.cpp $(/root/make_driver_help_object.sh $server_path) -o autodriver $LDFLAGS
fi