FROM griffin_base AS griffin_base_ex

COPY binaries       /workspace/binaries
WORKDIR /workspace/binaries/AFLplusplus_modified
RUN CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make
WORKDIR /root/

COPY libraries              /workspace/libraries
COPY scripts                /workspace/scripts
COPY configs                /workspace/configs
COPY bld_griffin            /workspace/bld_griffin
COPY bld_griffin_dynamic    /workspace/bld_griffin_dynamic

RUN chmod -R 777 /workspace/

ENV GRIFFIN_CONTAINER=1
