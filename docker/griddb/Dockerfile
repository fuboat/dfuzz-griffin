# syntax = docker/dockerfile:1.2

# This docker file is to compile griddb with afl++

FROM griffin_base AS griddb_src
RUN git clone --depth 1 --branch v5.1.0 \
https://github.com/griddb/griddb.git /root/griddb

FROM griffin_base AS griddb_master_src 
RUN git clone --depth 1 \
https://github.com/griddb/griddb.git /root/griddb_master

### It seems that griddb can only be compiled by AFL. I have tried AFL++, but failed.
FROM griffin_base AS afl_src 
RUN git clone --depth 1 --branch v2.57b \
https://github.com/google/AFL.git    /root/AFL

### sqlline is a shell tool to use jdbc to connect database.
FROM griffin_base AS sqlline_src
RUN git clone https://github.com/julianhyde/sqlline.git /root/sqlline

FROM centos:7.9.2009 AS griddb_base

RUN yum install gcc gcc-c++ autoconf automake git make zlib-devel sqlite-devel tcl.x86_64 -y
RUN yum install python3 ant -y

### Note: high version gcc cannot compile griddb.
# RUN yum install epel-release -y
# RUN yum install centos-release-scl -y
# RUN yum install devtoolset-9 -y

COPY --from=afl_src     /root/AFL       /root/AFL
WORKDIR /root/AFL 
RUN sed -i "s|// #define COVERAGE_ONLY|#define COVERAGE_ONLY|"                  /root/AFL/config.h
RUN sed -i "s/#define MAP_SIZE_POW2       16/#define MAP_SIZE_POW2       18/"   /root/AFL/config.h
RUN make

COPY --from=griddb_src  /root/griddb    /root/griddb
WORKDIR /root/griddb
RUN ./bootstrap.sh

FROM griddb_base AS griddb_build

RUN CC=/root/AFL/afl-gcc CXX=/root/AFL/afl-g++ ./configure
RUN make -j20 || true
RUN make install

ENV GS_HOME=/root/griddb
ENV GS_LOG=$GS_HOME/log
ENV PATH=$PATH:$GS_HOME/bin 

RUN sed 's/"clusterName":""/"clusterName":"test"/' -i conf/gs_cluster.json
RUN bin/gs_passwd admin -p admin
RUN { bin/gs_startnode; sleep 10; http_proxy="" https_proxy="" bin/gs_joincluster -c test -u admin/admin; }

FROM griddb_base AS griddb_master_build

COPY --from=griddb_master_src /root/griddb_master /root/griddb_master
WORKDIR /root/griddb_master
RUN ./bootstrap.sh
RUN ./configure --enable-debug
RUN make -j20 || true
RUN make install
ENV GS_HOME=/root/griddb_master
ENV GS_LOG=$GS_HOME/log
ENV PATH=$PATH:$GS_HOME/bin 

RUN sed 's/"clusterName":""/"clusterName":"test"/' -i conf/gs_cluster.json
RUN bin/gs_passwd admin -p admin
RUN { bin/gs_startnode; sleep 10; http_proxy="" https_proxy="" bin/gs_joincluster -c test -u admin/admin; }

FROM griffin_base AS griffin_griddb

ENV GS_HOME=/root/griddb_build/root/griddb
ENV GS_LOG=$GS_HOME/log

RUN apt install -y openjdk-8-jdk
RUN apt install -y maven

COPY --from=sqlline_src /root/sqlline /root/sqlline

WORKDIR /root/sqlline
RUN mvn install 

### Download GridDB JDBC
RUN wget https://repo1.maven.org/maven2/com/github/griddb/gridstore-jdbc/5.1.0/gridstore-jdbc-5.1.0.jar \
    -O /root/sqlline/target/gridstore-jdbc-5.1.0.jar

COPY --from=griddb_build / /root/griddb_build/
COPY configs        /workspace/configs
COPY scripts        /workspace/scripts
COPY --from=griffin_base_ex     /workspace      /workspace
COPY --from=griddb_master_build /root/griddb_master /root/griddb_build/root/griddb_master

ENV GRIFFIN_CONTAINER=1
