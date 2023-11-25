# FROM centos:7 AS dm_build

# COPY binaries/dm8_20230418_x86_rh6_64.zip /root/

# WORKDIR /root/
# RUN yum -y install unzip
# RUN yum -y install epel-release
# RUN yum -y install p7zip p7zip-plugins
# RUN unzip dm8_20230418_x86_rh6_64.zip
# RUN 7z x ./dm8_20230418_x86_rh6_64.iso -o./dm

# WORKDIR /root/dm 
# RUN chmod u+x ./DMInstall.bin
# RUN useradd dmdba

# RUN yum -y install expect
# RUN yum -y install openssl-devel
# COPY scripts/install_dm.expect /root/dm/install_dm.expect
# RUN chmod u+x ./install_dm.expect

# RUN ./install_dm.expect
# RUN yum -y install sudo

FROM griffin_base AS griffin_dameng
# COPY --from=dm_build / /dm_root

COPY binaries/DMInstall.bin     /root/

RUN apt -y install expect

COPY scripts/install_dm.expect  /root/install_dm.expect

WORKDIR /root/
RUN chmod u+x ./install_dm.expect
RUN useradd dmdba
RUN ./install_dm.expect

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts

COPY --from=griffin_base_ex     /workspace          /workspace
COPY --from=griffin_build       /workspace/source   /workspace/source

ENV GRIFFIN_CONTAINER=1

# 为了便于打包，默认设置如下的参数：

ENV SQLSIM_AFLPP_NEW_COV_SEED_ONLY_FAKE=1
ENV AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so
ENV SQLSIM_AFLPP_DISABLE_DRY_RUN=1
ENV SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1
ENV SQLSIM_FUZZ_DSN_TARGET=dsnForFuzzerSelectOnly

COPY seeds      /workspace/seeds
