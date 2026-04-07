# This docker file is to compile virtuso with afl++

FROM griffin_base AS virtuoso_src
ENV http_proxy= \
    https_proxy= \
    HTTP_PROXY= \
    HTTPS_PROXY= \
    ALL_PROXY= \
    all_proxy= \
    no_proxy= \
    NO_PROXY=
RUN printf 'Acquire::http::Proxy "false";\nAcquire::https::Proxy "false";\n' > /etc/apt/apt.conf.d/99no-proxy
RUN /bin/bash -lc 'unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY ALL_PROXY all_proxy no_proxy NO_PROXY; git clone https://github.com/openlink/virtuoso-opensource.git /root/virtuoso --depth 1'
# WORKDIR /root/virtuoso
# RUN git checkout 2bbd7e0
# WORKDIR /root/

FROM griffin_base AS griffin_virtuoso_base
ENV http_proxy= \
    https_proxy= \
    HTTP_PROXY= \
    HTTPS_PROXY= \
    ALL_PROXY= \
    all_proxy= \
    no_proxy= \
    NO_PROXY=
RUN printf 'Acquire::http::Proxy "false";\nAcquire::https::Proxy "false";\n' > /etc/apt/apt.conf.d/99no-proxy
COPY --from=virtuoso_src    /root/virtuoso  /root/virtuoso

RUN apt -y install libssl-dev
RUN apt -y install gawk gperf
RUN apt -y install net-tools

WORKDIR /root/virtuoso
RUN ./autogen.sh

FROM griffin_virtuoso_base AS griffin_virtuoso_original
WORKDIR /root/virtuoso
RUN CC=clang-12 CXX=clang++-12 CFLAGS="-O2 -m64 -g" /root/virtuoso/configure --with-debug
RUN make -j20

FROM griffin_virtuoso_base AS griffin_virtuoso_aflpp
WORKDIR /root/virtuoso
RUN CFLAGS="-O2 -m64 -g" \
CC=/root/AFLplusplus/afl-clang-fast \
CXX=/root/AFLplusplus/afl-clang-fast++ \
/root/virtuoso/configure --with-debug
RUN make -j10

FROM griffin_virtuoso_base AS griffin_virtuoso
ENV http_proxy= \
    https_proxy= \
    HTTP_PROXY= \
    HTTPS_PROXY= \
    ALL_PROXY= \
    all_proxy= \
    no_proxy= \
    NO_PROXY=
RUN printf 'Acquire::http::Proxy "false";\nAcquire::https::Proxy "false";\n' > /etc/apt/apt.conf.d/99no-proxy

# COPY --from=griffin_virtuoso_original /root/bld_original /root/bld_original
# COPY --from=griffin_virtuoso_aflpp    /root/bld_aflpp    /root/bld_aflpp
COPY --from=griffin_virtuoso_aflpp    /root/virtuoso/    /root/virtuoso/
COPY --from=griffin_virtuoso_original /root/virtuoso/    /root/virtuoso-original/

WORKDIR /root/virtuoso
RUN make install

WORKDIR /root/

COPY .                          /workspace/

RUN apt update
RUN apt -y install libyaml-cpp-dev

COPY --from=griffin_base_ex     /workspace      /workspace
ENV GRIFFIN_CONTAINER=1
ENV SQLSIM_SINGLE_SELECT_BACKEND=virtuoso
