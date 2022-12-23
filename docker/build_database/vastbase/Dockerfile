FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update
RUN apt -y install bzip2
RUN apt -y install sudo python2
RUN apt -y install libicu-dev libxslt-dev tcl perl gettext openssl libaio-dev
RUN useradd -ms /bin/bash vastbase
RUN usermod -aG 0 vastbase
RUN echo '%vastbase ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers
RUN echo "vastbase:pass" | chpasswd
RUN echo "RemoveIPC=no" >> /etc/systemd/logind.conf
RUN echo "RemoveIPC=no" >> /usr/lib/systemd/system/systemd-logind.service
RUN ln -s /usr/lib/x86_64-linux-gnu/libreadline.so.8 /usr/lib/libreadline.so.6
RUN apt -y install wget
RUN wget https://mirrors.tuna.tsinghua.edu.cn/ubuntu/pool/main/r/readline/libreadline7_7.0-3_amd64.deb -O /root/libreadline7_7.0-3_amd64.deb
RUN apt -y install libtinfo5
RUN dpkg -i /root/libreadline7_7.0-3_amd64.deb
RUN apt install -y libncurses5-dev
RUN apt install -y libncurses5
RUN apt install -y unzip
RUN apt -y install locales
RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales
USER vastbase
WORKDIR /root/
COPY download /home/vastbase/download
WORKDIR /home/vastbase/vastbase_init
RUN unzip /home/vastbase/download/vastbase_init.zip
WORKDIR /home/vastbase/download/vastbase-installer
# RUN (while true; do sleep 1; echo -e "\r\n\r\n\r\n\r\n\r\n\r\n"; done) | /root/download/vastbase-installer/vastbase_installer

