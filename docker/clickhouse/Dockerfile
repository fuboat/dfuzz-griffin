FROM griffin_base AS griffin_clickhouse 

COPY binaries   /workspace/binaries

RUN /workspace/binaries/clickhouse_aflpp        install
RUN /workspace/binaries/clickhouse_original     install --prefix=/usr/local/workspace/binaries/clickhouse

ENV BUILD_PORT_NUMBER=10000 BUILD_PREFIX_PATH=/usr/local/workspace/binaries/clickhouse/
RUN sed "s/8123/$BUILD_PORT_NUMBER/"                                                        -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml
RUN sed "s|<level>trace</level>|<level>none</level>|"                                       -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml
RUN sed "s|<!-- <listen_host>0.0.0.0</listen_host> -->|<listen_host>0.0.0.0</listen_host>|" -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml

ENV BUILD_PORT_NUMBER=8123 BUILD_PREFIX_PATH=/
RUN sed "s/8123/$BUILD_PORT_NUMBER/"                                                        -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml
RUN sed "s|<level>trace</level>|<level>none</level>|"                                       -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml
RUN sed "s|<!-- <listen_host>0.0.0.0</listen_host> -->|<listen_host>0.0.0.0</listen_host>|" -i $BUILD_PREFIX_PATH/etc/clickhouse-server/config.xml

RUN ln -s /usr/bin/clickhouse /usr/local/bin/clickhouse-server
RUN usermod -a -G root clickhouse

RUN chmod 777 /root/

RUN apt update
RUN apt -y install cpulimit
RUN apt -y install expect

COPY scripts        /workspace/scripts
COPY configs        /workspace/configs
COPY seeds          /workspace/seeds
COPY libraries      /workspace/libraries

RUN apt update
RUN apt -y install libyaml-cpp-dev

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1
