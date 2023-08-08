# syntax = docker/dockerfile:1.2

# please run ./docker/common/build_base_image.sh at first.

FROM griffin_base AS griffin_build

RUN apt update
RUN apt -y install libyaml-cpp-dev

RUN cp /usr/include/postgresql/* /usr/include/ -r

COPY ./aflpp_dependencies    /workspace/source/aflpp_dependencies
COPY ./autodriver_odbc       /workspace/source/autodriver_odbc
COPY ./custom_mutator        /workspace/source/custom_mutator
COPY ./include               /workspace/source/include
COPY ./src                   /workspace/source/src
COPY ./extensions            /workspace/source/extensions
COPY ./CMakeLists.txt        /workspace/source/CMakeLists.txt

WORKDIR /workspace/bld_griffin
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source
# RUN CFLAGS="-O0 -g" CXXFLAGS="-O0 -g" cmake ../source
RUN make -j10

WORKDIR /workspace/bld_griffin_dynamic
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source -DBUILD_SHARED_LIBS=ON
RUN make -j10
