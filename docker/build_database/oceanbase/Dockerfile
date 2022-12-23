FROM oceanbase/oceanbase-ce:4.0.0.0

USER root

RUN yum -y install gcc
ADD nodirect_open.c /
RUN gcc -shared -fpic -o /nodirect_open.so /nodirect_open.c -ldl
RUN chmod 777 /nodirect_open.so
RUN echo "/nodirect_open.so" >> /etc/ld.so.preload
ENV LD_PRELOAD=/nodirect_open.so
RUN echo 'root:root' | chpasswd
