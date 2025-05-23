# syntax = docker/dockerfile:1.2

# This docker file is to compile oceanbase with afl++

FROM griffin_base AS oceanbase_src
RUN git clone --depth 1 --branch v4.3.5_CE \
    https://github.com/oceanbase/oceanbase.git /root/oceanbase

FROM griffin_base AS griffin_oceanbase
COPY --from=oceanbase_src /root/oceanbase /root/oceanbase

RUN apt update
RUN apt install rpm2cpio -y
RUN apt install cpio -y
RUN apt install mysql-client -y
RUN apt -y install net-tools
RUN apt -y install libtool-bin autoconf automake
RUN apt install -y iputils-ping
RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales

RUN ln -s /usr/lib/x86_64-linux-gnu/libtinfo.so /usr/lib/x86_64-linux-gnu/libtinfo.so.5

WORKDIR /root/oceanbase

RUN ./build.sh --init --make

COPY --from=griffin_base_ex     /workspace      /workspace

# COPY libraries      /workspace/libraries
# COPY configs        /workspace/configs
# COPY scripts        /workspace/scripts

ENV GRIFFIN_CONTAINER=1


# cwd=/tmp/obtest/observer1/
# /tmp/obtest/observer1/bin/observer -r 127.0.0.1:10001:10000 -p 10000 -P 10001 -z zone1 -n single-2 -c 1742994486 -d /tmp/obtest/observer1/store -i lo -o __min_full_resource_pool_memory=1073741824,datafile_size=2G,datafile_next=2G,datafile_maxsize=8G,log_disk_size=15G,memory_limit=6G,system_memory=1G,cpu_count=8,cache_wash_threshold=1G,workers_per_cpu_quota=10,schema_history_expire_time=1d,net_thread_count=4,syslog_io_bandwidth_limit=10G