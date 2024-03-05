# syntax = docker/dockerfile:1.2

# The docker file is to prepare sqlancer work dir

FROM griffin_base AS sqlancer_src
RUN git clone --depth 1 --branch v2.0.0      \
    https://github.com/sqlancer/sqlancer.git                 /root/sqlancer

FROM griffin_base AS griffin_tool_sqlancer

RUN apt update
RUN apt -y install openjdk-11-jdk

COPY --from=sqlancer_src /root/sqlancer /root/sqlancer
WORKDIR /root/sqlancer
RUN mvn package -DskipTests
