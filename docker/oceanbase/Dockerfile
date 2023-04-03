# syntax = docker/dockerfile:1.2

# This docker file is to compile oceanbase with afl++

FROM griffin_base AS oceanbase_src
RUN git clone --depth 1 --branch v4.1.0_CE_BETA \
    https://github.com/oceanbase/oceanbase.git /root/oceanbase

FROM griffin_base AS griffin_oceanbase
COPY --from=oceanbase_src /root/oceanbase /root/oceanbase

RUN apt install rpm2cpio -y
RUN apt install cpio -y

RUN ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so /usr/lib/x86_64-linux-gnu/libtinfo.so.5

WORKDIR /root/oceanbase

RUN ./build.sh --init
