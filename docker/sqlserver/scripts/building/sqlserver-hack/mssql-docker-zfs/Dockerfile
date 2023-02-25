FROM mcr.microsoft.com/mssql/server:2019-CU15-ubuntu-20.04

USER root

RUN apt update
RUN apt install -y gcc g++
ADD nodirect_open.c /
RUN gcc -shared -fpic -o /nodirect_open.so nodirect_open.c -ldl
RUN chmod 777 /nodirect_open.so
RUN echo "/nodirect_open.so" >> /etc/ld.so.preload
ENV LD_PRELOAD=/nodirect_open.so
RUN echo 'root:root' | chpasswd
RUN apt update
RUN apt install -y sudo
RUN echo "mssql ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers
WORKDIR /opt/mssql/bin/
RUN mv sqlservr sqlservr.bin
COPY sqlservr.sh           ./sqlservr.sh
COPY afl-frida-trace.so     /
RUN chmod 777 sqlservr.sh
RUN ln -s sqlservr.sh sqlservr
# USER mssql

# docker build --build-arg http_proxy="http://172.17.0.1:20000" --build-arg https_proxy="http://172.17.0.1:20000" -t sql-server:latest ./