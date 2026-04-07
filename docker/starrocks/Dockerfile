# syntax=docker/dockerfile:1.4

ARG STARROCKS_FE_IMAGE=starrocks/fe-ubuntu:2.5.21
ARG STARROCKS_BE_IMAGE=starrocks/be-ubuntu:2.5.21
ARG STARROCKS_VERSION_HOME=StarRocks-2.5.21-ubuntu-amd64

FROM griffin_base AS griffin_build_base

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
COPY ./scripts               /workspace/source/scripts

WORKDIR /workspace/source/custom_mutator/extra/jemalloc/
RUN ./autogen.sh

FROM griffin_build_base AS griffin_build_static
WORKDIR /workspace/bld_griffin
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source -DBUILD_TESTING=OFF
RUN make -j"$(nproc)"

FROM griffin_build_base AS griffin_build_dynamic
WORKDIR /workspace/bld_griffin_dynamic
RUN CC=clang-12 CXX=clang++-12 CFLAGS=-O2 CXXFLAGS=-O2 cmake ../source -DBUILD_SHARED_LIBS=ON -DBUILD_TESTING=OFF
RUN make -j"$(nproc)"

FROM ${STARROCKS_FE_IMAGE} AS starrocks_fe_official

FROM ${STARROCKS_BE_IMAGE} AS starrocks_be_official

FROM griffin_base AS griffin_starrocks

ARG STARROCKS_VERSION_HOME=StarRocks-2.5.21-ubuntu-amd64

RUN apt update && apt -y install openjdk-17-jdk-headless unixodbc logrotate tmux tini

RUN mkdir -p /workspace/starrocks
RUN mkdir -p "/workspace/starrocks/${STARROCKS_VERSION_HOME}"
COPY --from=starrocks_fe_official /opt/starrocks/fe "/workspace/starrocks/${STARROCKS_VERSION_HOME}/fe"
COPY --from=starrocks_be_official /opt/starrocks/be "/workspace/starrocks/${STARROCKS_VERSION_HOME}/be"
COPY --from=starrocks_overlay_ctx / /tmp/starrocks_overlay

RUN set -eux; \
    be_home="/workspace/starrocks/${STARROCKS_VERSION_HOME}/be"; \
    if [ -d /tmp/starrocks_overlay/be ]; then \
      cp -a /tmp/starrocks_overlay/be/. "${be_home}/"; \
    fi; \
    if [ -f /tmp/starrocks_overlay/starrocks_be ]; then \
      install -m 0755 /tmp/starrocks_overlay/starrocks_be "${be_home}/lib/starrocks_be"; \
    fi; \
    rm -rf /tmp/starrocks_overlay

COPY --from=griffin_base_ex       /workspace                  /workspace
COPY --from=griffin_build_static  /workspace/bld_griffin      /workspace/bld_griffin
COPY --from=griffin_build_dynamic /workspace/bld_griffin_dynamic /workspace/bld_griffin_dynamic

COPY ./docker/starrocks/configs   /workspace/configs
COPY ./docker/starrocks/scripts   /workspace/scripts
COPY ./docker/starrocks/seeds     /workspace/seeds
COPY ./docker/mysql/libraries /workspace/libraries

ENTRYPOINT ["/usr/bin/tini", "--"]

ENV GRIFFIN_CONTAINER=1
