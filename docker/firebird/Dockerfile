# syntax = docker/dockerfile:1.2

# This docker file is to compile firebird with afl++

FROM griffin_base AS firebird_src
RUN git clone --depth 1 --branch v5.0.0-Beta1 \
    https://github.com/FirebirdSQL/firebird.git     /root/firebird

FROM griffin_base AS griffin_firebird_base

COPY --from=firebird_src /root/firebird /root/firebird

RUN apt install -y libtommath-dev
RUN apt install -y libtomcrypt-dev
RUN apt install -y unzip

WORKDIR /root/firebird/
RUN sed -i 's/operator new(size_t s)$/operator new(size_t s) __attribute__((weak))/' src/common/classes/alloc.cpp
RUN sed -i 's/operator new\[\](size_t s)$/operator new\[\](size_t s) __attribute__((weak))/' src/common/classes/alloc.cpp
RUN sed -i 's/delete(void* mem) noexcept$/delete(void* mem) noexcept __attribute__((weak))/' src/common/classes/alloc.cpp
RUN sed -i 's/delete\[\](void* mem) noexcept$/delete\[\](void* mem) noexcept __attribute__((weak))/' src/common/classes/alloc.cpp

FROM griffin_firebird_base AS griffin_firebird_original
RUN cp -r /root/firebird /root/firebird_original
WORKDIR /root/firebird_original 
RUN CC=clang-12 CXX=clang++-12 ./autogen.sh
RUN make -j10

FROM griffin_firebird_base AS griffin_firebird_aflpp
RUN cp -r /root/firebird /root/firebird_aflpp 
WORKDIR /root/firebird_aflpp
RUN echo -e '__sanitizer_cov_trace_pc_guard_init\n__afl_area_ptr' >> builds/posix/empty.vers
RUN CC=/root/AFLplusplus/afl-clang-fast CXX=/root/AFLplusplus/afl-clang-fast++ ./autogen.sh
RUN ASAN_OPTIONS="detect_leaks=0" make -j10 || test -e ./gen/Release/firebird/bin/isql
WORKDIR /root/firebird_aflpp/gen/Release/firebird/lib
WORKDIR ln -f libfbclient.so libgds.so

FROM griffin_firebird_base AS griffin_firebird
COPY --from=griffin_firebird_original /root/firebird_original /root/firebird_original
COPY --from=griffin_firebird_aflpp    /root/firebird_aflpp    /root/firebird_aflpp

WORKDIR /root/firebird_original 
RUN make install -j10 

COPY libraries      /workspace/libraries
COPY configs        /workspace/configs

COPY --from=griffin_base_ex     /workspace      /workspace

# RUN /workspace/bld_griffin/aflpp_dependencies/AFLplusplus-LEGO/bin/afl-clang-fast++ \
# -o ./autodriver_odbc_v5_aflpp \
# /workspace/bld_griffin/autodriver_odbc_v5_aflpp.o \
# /workspace/bld_griffin/libafl_map.a \
# /workspace/bld_griffin/libsqlsim.a \
# -lpthread -ldl -lboost_serialization -lboost_regex -lboost_program_options -lpq -lssl -lcrypto \
# -L/workspace/libraries/ -lOdbcFb

ENV GRIFFIN_CONTAINER=1

#https://jaist.dl.sourceforge.net/project/statifier/statifier/1.7.4/statifier-1.7.4.tar.gz