FROM griffin_base AS griffin_clickhouse 

COPY binaries   /workspace/binaries

RUN /workspace/binaries/clickhouse_aflpp        install
RUN /workspace/binaries/clickhouse_original     install --prefix=/usr/local/workspace/binaries/clickhouse

RUN ln -s /usr/bin/clickhouse /usr/local/bin/clickhouse-server
RUN usermod -a -G root clickhouse

RUN chmod 777 /root/

RUN apt -y install cpulimit
RUN apt -y install expect

COPY scripts        /workspace/scripts
COPY configs        /workspace/configs
COPY seeds          /workspace/seeds
COPY libraries      /workspace/libraries
COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1
