FROM mcr.microsoft.com/mssql/server:2019-CU15-ubuntu-20.04

USER root

RUN apt update
RUN apt install -y gcc
ADD nodirect_open.c /
RUN gcc -shared -fpic -o /nodirect_open.so nodirect_open.c -ldl
RUN chmod 777 /nodirect_open.so
RUN echo "/nodirect_open.so" >> /etc/ld.so.preload
ENV LD_PRELOAD=/nodirect_open.so
RUN echo 'root:root' | chpasswd
USER mssql

# docker build --build-arg http_proxy="http://172.17.0.1:20000" --build-arg https_proxy="http://172.17.0.1:20000" -t sql-server:latest ./