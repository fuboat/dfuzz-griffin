# syntax = docker/dockerfile:1.2

# This docker file is to compile baikaldb with afl++

FROM griffin_base AS baikaldb_src
RUN git clone --depth 1 --branch v2.1.1 https://github.com/baidu/BaikalDB.git /root/baikaldb

FROM griffin_base AS griffin_baikaldb_base
COPY --from=baikaldb_src    /root/baikaldb /root/baikaldb

WORKDIR /root/build_aflpp
RUN echo -e '#!/bin/bash\ngcc "$@"' > /MY_CC.sh
RUN echo -e '#!/bin/bash\ng++ "$@"' > /MY_CXX.sh
RUN chmod u+x /MY_CXX.sh /MY_CC.sh
RUN cmake /root/baikaldb -DWITH_BAIKAL_CLIENT=OFF -DWITH_SYSTEM_LIBS=OFF -DCMAKE_C_COMPILER=/MY_CC.sh -DCMAKE_CXX_COMPILER=/MY_CXX.sh
RUN make -j20 extern_arrow extern_arrow/fast extern_boost extern_boost/fast extern_braft   extern_braft/fast extern_brpc extern_brpc/fast extern_croaring extern_croaring/fast extern_gflags extern_gflags/fast extern_glog extern_gperf extern_gperf/fast extern_leveldb extern_leveldb/fast extern_protobuf extern_protobuf/fast extern_rapidjson extern_rapidjson/fast extern_re2 extern_re2/fast extern_rocksdb extern_rocksdb/fast extern_snappy extern_snappy/fast extern_zlib extern_zlib/fast 
WORKDIR /root/AFLplusplus
RUN make gcc_plugin
WORKDIR /root/build_aflpp
RUN { echo '#!/bin/bash'; echo '/root/AFLplusplus/afl-gcc-fast   -w            "$@"'; } > /MY_CC.sh
RUN { echo '#!/bin/bash'; echo '/root/AFLplusplus/afl-g++-fast   -w -std=c++11 "$@"'; } > /MY_CXX.sh
RUN make -j20

FROM griffin_baikaldb_base AS griffin_baikaldb