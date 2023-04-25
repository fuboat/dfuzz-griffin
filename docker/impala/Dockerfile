# syntax = docker/dockerfile:1.2

# This docker file is to compile impala with afl++

FROM griffin_base AS impala_src
RUN git clone --depth 1 --branch 4.2.0 https://github.com/apache/impala.git /root/impala

FROM griffin_base AS griffin_impala_base

RUN apt -y install maven
RUN apt -y install openjdk-8-jdk
RUN apt -y install openjdk-8-jre
RUN apt -y install python2
RUN apt -y install libsasl2-dev
RUN apt -y install libkrb5-dev

RUN ln -s /usr/bin/python2 /usr/bin/python 

ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64/

COPY --from=impala_src  /root/impala    /root/impala 

WORKDIR /root/impala
RUN ./buildall.sh -cmake_only -notests

FROM griffin_impala_base AS griffin_impala
