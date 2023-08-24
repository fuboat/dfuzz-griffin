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

COPY --from=griffin_base_ex     /workspace      /workspace

ENV GRIFFIN_CONTAINER=1
