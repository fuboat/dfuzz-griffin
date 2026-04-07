# please run ./docker/common/build_base_image.sh at first.

FROM griffin_base AS griffin_build_base

RUN apt update 
RUN apt -y install libyaml-cpp-dev
RUN apt -y install libre2-dev

RUN cp /usr/include/postgresql/* /usr/include/ -r

COPY ./aflpp_dependencies    /workspace/source/aflpp_dependencies
COPY ./autodriver_odbc       /workspace/source/autodriver_odbc
COPY ./custom_mutator        /workspace/source/custom_mutator
COPY ./include               /workspace/source/include
COPY ./src                   /workspace/source/src
COPY ./extensions            /workspace/source/extensions
COPY ./CMakeLists.txt        /workspace/source/CMakeLists.txt
COPY ./scripts               /workspace/source/scripts

WORKDIR /workspace/source/custom_mutator/extra/jemalloc/
RUN ./autogen.sh

# find /usr/include/boost/ -type f -name alt_sstream_impl.hpp -exec sed -i 's/newptr = alloc_.allocate(new_size, is_allocated_? oldptr : 0);/newptr = alloc_.allocate(new_size);/' {} +

FROM griffin_build_base AS griffin_build_static
WORKDIR /workspace/bld_griffin
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source -DBUILD_TESTING=OFF
# RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 LDFLAGS="-ljemalloc" cmake ../source -DGRIFFIN_LDFLAGS="-ljemalloc"
# RUN CFLAGS="-O0 -g" CXXFLAGS="-O0 -g" cmake ../source
RUN make -j30

FROM griffin_build_base AS griffin_build_dynamic
WORKDIR /workspace/bld_griffin_dynamic
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source -DBUILD_SHARED_LIBS=ON -DBUILD_TESTING=OFF
# RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 LDFLAGS="-ljemalloc" cmake ../source -DGRIFFIN_LDFLAGS="-ljemalloc" -DBUILD_SHARED_LIBS=ON
RUN make -j30

FROM griffin_build_base AS griffin_build
COPY --from=griffin_build_static  /workspace/bld_griffin/           /workspace/bld_griffin/
COPY --from=griffin_build_dynamic /workspace/bld_griffin_dynamic/   /workspace/bld_griffin_dynamic/
COPY --from=griffin_build_base    /workspace/source/scripts/        /workspace/source/scripts/
