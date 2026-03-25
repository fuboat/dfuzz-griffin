# syntax = docker/dockerfile:1.6

ARG CLICKHOUSE_VERSION=v26.2.4.23-stable
ARG AFLPP_VERSION=v4.35c
ARG LLVM_VERSION=21
ARG CMAKE_VERSION=3.31.10
ARG BUILD_JOBS=60
ARG LINK_JOBS=2
ARG ICU66_DEB_URL=https://archive.ubuntu.com/ubuntu/pool/main/i/icu/libicu66_66.1-2ubuntu2.1_amd64.deb

# Stage 1: toolchain and AFL++.
FROM griffin_base AS clickhouse_builder_base

ARG AFLPP_VERSION
ARG LLVM_VERSION
ARG CMAKE_VERSION
ARG BUILD_JOBS

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /opt/build

RUN apt update \
    && apt -y install ca-certificates curl ninja-build python3-pip ccache pkg-config gawk nasm yasm

RUN curl -fsSLO https://apt.llvm.org/llvm.sh \
    && chmod +x llvm.sh \
    && ./llvm.sh "${LLVM_VERSION}" all

RUN python3 -m pip install --no-cache-dir "cmake==${CMAKE_VERSION}"

RUN git config --global advice.detachedHead false \
    && git config --global http.version HTTP/1.1

RUN git clone --depth 1 --branch "${AFLPP_VERSION}" https://github.com/AFLplusplus/AFLplusplus.git /opt/aflpp

WORKDIR /opt/aflpp

RUN CC="clang-${LLVM_VERSION}" \
    CXX="clang++-${LLVM_VERSION}" \
    LLVM_CONFIG="llvm-config-${LLVM_VERSION}" \
    LD="ld.lld-${LLVM_VERSION}" \
    CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" \
    CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" \
    make -j"${BUILD_JOBS}"

FROM clickhouse_builder_base AS clickhouse_source

ARG CLICKHOUSE_VERSION

WORKDIR /opt

RUN git clone \
    --filter=blob:none \
    --recurse-submodules \
    --shallow-submodules \
    --depth 1 \
    --branch "${CLICKHOUSE_VERSION}" \
    https://github.com/ClickHouse/ClickHouse.git \
    /opt/clickhouse

FROM clickhouse_source AS clickhouse_original_builder

ARG LLVM_VERSION
ARG BUILD_JOBS
ARG LINK_JOBS

WORKDIR /opt/clickhouse

# Build a native reference binary with the same feature set as the AFL build.
RUN CC="clang-${LLVM_VERSION}" \
    CXX="clang++-${LLVM_VERSION}" \
    cmake -S . -B build-original -G Ninja \
      -DCMAKE_C_COMPILER="clang-${LLVM_VERSION}" \
      -DCMAKE_CXX_COMPILER="clang++-${LLVM_VERSION}" \
      -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DENABLE_TESTS=OFF \
      -DENABLE_RUST=OFF \
      -DENABLE_CLICKHOUSE_GIT_IMPORT=OFF \
      -DENABLE_CLICKHOUSE_KEEPER=OFF \
      -DENABLE_CLICKHOUSE_KEEPER_CONVERTER=OFF \
      -DENABLE_CLICKHOUSE_KEEPER_CLIENT=OFF \
      -DENABLE_XRAY=OFF \
      -DENABLE_THINLTO=OFF \
      -DCHECK_LARGE_OBJECT_SIZES=0 \
      -DPARALLEL_COMPILE_JOBS="${BUILD_JOBS}" \
      -DPARALLEL_LINK_JOBS="${LINK_JOBS}" \
      -DFAIL_ON_UNSUPPORTED_OPTIONS_COMBINATION=ON

RUN cmake --build build-original --target clickhouse --parallel "${BUILD_JOBS}"

FROM clickhouse_source AS clickhouse_afl_builder

ARG BUILD_JOBS
ARG LINK_JOBS

ENV AFL_PATH=/opt/aflpp

WORKDIR /opt/clickhouse

# Stage 2: AFL-instrumented ClickHouse.
# Keep the AFL build patch set minimal:
# 1. Rename the hard-coded dlopen/dlclose stubs so AFL's runtime keeps working.
# 2. Disable the frame-size warning that becomes noisy after instrumentation.
# 3. Keep AFL++ runtime logic unchanged so AFL_INST_RATIO still works.
RUN git restore programs/main.cpp cmake/warnings.cmake \
    && sed -i 's/dlopen/dlopen_hack/g; s/dlmopen/dlmopen_hack/g; s/dlclose/dlclose_hack/g; s/dlerror/dlerror_hack/g' programs/main.cpp \
    && sed -i 's/add_warning(frame-larger-than=65536)/# add_warning(frame-larger-than=65536)/' cmake/warnings.cmake

RUN CC=/opt/aflpp/afl-clang-fast \
    CXX=/opt/aflpp/afl-clang-fast++ \
    cmake -S . -B build-afl -G Ninja \
      -DCMAKE_C_COMPILER=/opt/aflpp/afl-clang-fast \
      -DCMAKE_CXX_COMPILER=/opt/aflpp/afl-clang-fast++ \
      -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DENABLE_TESTS=OFF \
      -DENABLE_RUST=OFF \
      -DENABLE_CLICKHOUSE_GIT_IMPORT=OFF \
      -DENABLE_CLICKHOUSE_KEEPER=OFF \
      -DENABLE_CLICKHOUSE_KEEPER_CONVERTER=OFF \
      -DENABLE_CLICKHOUSE_KEEPER_CLIENT=OFF \
      -DENABLE_XRAY=OFF \
      -DENABLE_THINLTO=OFF \
      -DCHECK_LARGE_OBJECT_SIZES=0 \
      -DPARALLEL_COMPILE_JOBS="${BUILD_JOBS}" \
      -DPARALLEL_LINK_JOBS="${LINK_JOBS}" \
      -DFAIL_ON_UNSUPPORTED_OPTIONS_COMBINATION=ON

RUN AFL_PATH=/opt/aflpp cmake --build build-afl --target clickhouse --parallel "${BUILD_JOBS}"

FROM griffin_base AS griffin_clickhouse

ARG ICU66_DEB_URL

ENV AFL_INST_RATIO=10

COPY --from=clickhouse_afl_builder       /opt/clickhouse/build-afl/programs/clickhouse        /workspace/binaries/clickhouse_aflpp
COPY --from=clickhouse_original_builder  /opt/clickhouse/build-original/programs/clickhouse   /workspace/binaries/clickhouse_original

# Install both ClickHouse trees:
# - /usr/bin/clickhouse* is the AFL-instrumented runtime.
# - /usr/local/workspace/binaries/clickhouse is the original side copy.
RUN /workspace/binaries/clickhouse_aflpp install --noninteractive
RUN /workspace/binaries/clickhouse_original install --noninteractive --prefix=/usr/local/workspace/binaries/clickhouse

RUN sed "s/8123/10000/"                                                        -i /usr/local/workspace/binaries/clickhouse/etc/clickhouse-server/config.xml
RUN sed "s|<level>trace</level>|<level>none</level>|"                          -i /usr/local/workspace/binaries/clickhouse/etc/clickhouse-server/config.xml
RUN sed "s|<!-- <listen_host>0.0.0.0</listen_host> -->|<listen_host>0.0.0.0</listen_host>|" -i /usr/local/workspace/binaries/clickhouse/etc/clickhouse-server/config.xml

RUN sed "s|<level>trace</level>|<level>none</level>|"                          -i /etc/clickhouse-server/config.xml
RUN sed "s|<!-- <listen_host>0.0.0.0</listen_host> -->|<listen_host>0.0.0.0</listen_host>|" -i /etc/clickhouse-server/config.xml

RUN ln -sf /usr/bin/clickhouse /usr/local/bin/clickhouse-server
RUN usermod -a -G root clickhouse
RUN chmod 777 /root/

# /workspace/libraries/libclickhouseodbc.so links against ICU 66, which is no
# longer present in current base images. Install that exact runtime explicitly
# so the prebuilt ODBC layer keeps loading inside the final container.
RUN apt update \
    && apt -y install ca-certificates curl cpulimit expect libyaml-cpp-dev \
    && curl -fsSL "${ICU66_DEB_URL}" -o /tmp/libicu66.deb \
    && dpkg -i /tmp/libicu66.deb \
    && rm -f /tmp/libicu66.deb \
    && rm -rf /var/lib/apt/lists/*

COPY --from=griffin_base_ex /workspace /workspace
COPY scripts        /workspace/scripts
COPY configs        /workspace/configs
COPY seeds          /workspace/seeds
COPY libraries      /workspace/libraries    

ENV GRIFFIN_CONTAINER=1
