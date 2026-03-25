# syntax = docker/dockerfile:1.2

# This docker file is to compile postgres with afl++

FROM griffin_base AS postgres_src
RUN git clone --depth 1 --branch REL_16_2    \
    https://github.com/postgres/postgres.git                 /root/postgres

FROM griffin_base AS griffin_postgres_base

COPY --from=postgres_src /root/postgres /root/postgres

RUN apt update
RUN apt -y install locales
RUN apt -y install libz-dev
RUN apt -y install bison
RUN apt -y install flex
RUN apt -y install tmux gdb fish emacs
RUN apt -y install psmisc
RUN apt -y install libmysqlclient-dev
RUN apt -y install libpq-dev
RUN apt -y install sudo

WORKDIR /root/postgres

RUN sed "s/! nm -A -u \$< 2>\/dev\/null | grep -v __cxa_atexit | grep exit//g" -i /root/postgres/src/interfaces/libpq/Makefile
RUN sed "s/nm -A -u \$< 2>\/dev\/null | grep -v __cxa_atexit | grep exit/(( 0 != 0 ))/g" -i /root/postgres/src/interfaces/libpq/Makefile

WORKDIR /root/bld_original
RUN CC=clang-12 \
    CXX=clang++-12 \
    /root/postgres/configure --without-readline --without-icu
RUN make -j20
RUN make install DESTDIR=/root/bin_original -j20
RUN make install -j20

COPY configs/function_src_list.txt /function_src_list.txt
ENV AFL_LLVM_ALLOWLIST=/function_src_list.txt

FROM griffin_postgres_base AS griffin_postgres_original_asan
WORKDIR /root/bld_original_asan
RUN CC=clang-12 CXX=clang++-12 \
                         CFLAGS="-fsanitize=address" \
                         CXXFLAGS="-fsanitize=address" \
                         LDFLAGS="-fsanitize=address" \
                         /root/postgres/configure --without-readline --without-icu
RUN ASAN_OPTIONS=detect_leaks=0 make -j20
RUN make install DESTDIR=/root/bin_original_asan -j20

FROM griffin_postgres_base AS griffin_postgres_aflpp_asan
WORKDIR /root/bld_aflpp_asan
RUN AFL_USE_ASAN=1 \
    CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    /root/postgres/configure --without-readline --without-icu
RUN AFL_USE_ASAN=1 ASAN_OPTIONS=detect_leaks=0 make -j20
RUN AFL_USE_ASAN=1 make install DESTDIR=/root/bin_aflpp_asan -j20

FROM griffin_postgres_base AS griffin_postgres_aflppgcc_asan
WORKDIR /root/bld_aflppgcc_asan
RUN AFL_USE_ASAN=1 \
    CC=/root/AFLplusplus/afl-gcc-fast \
    CXX=/root/AFLplusplus/afl-g++-fast \
    /root/postgres/configure --without-readline --without-icu
RUN AFL_USE_ASAN=1 ASAN_OPTIONS=detect_leaks=0 make -j20
RUN AFL_USE_ASAN=1 make install DESTDIR=/root/bin_aflppgcc_asan -j20

FROM griffin_postgres_base AS griffin_postgres

COPY --from=griffin_postgres_original_asan /root/bin_original_asan /root/bin_original_asan
COPY --from=griffin_postgres_aflpp_asan    /root/bin_aflpp_asan    /root/bin_aflpp_asan_full
COPY --from=griffin_postgres_aflppgcc_asan /root/bin_aflppgcc_asan /root/bin_aflppgcc_asan
RUN cp /root/bin_original_asan                                /root/bin_aflpp_asan -r
RUN cp /root/bin_aflpp_asan_full/usr/local/pgsql/bin/postgres /root/bin_aflpp_asan/usr/local/pgsql/bin/postgres
RUN ln -s /usr/local/pgsql/lib/libpq.so /usr/local/lib/libpq.so

RUN id -u postgres >/dev/null 2>&1 || useradd postgres

RUN mkdir /home/postgres
RUN chown postgres /home/postgres

RUN mkdir /usr/local/pgsql/data
RUN chown postgres /usr/local/pgsql/data

RUN chmod 777 /root
RUN chmod a+x /tmp
RUN mkdir /root/out
RUN chmod 777 /root/out

RUN locale-gen en_US.UTF-8
RUN dpkg-reconfigure locales
RUN usermod -g root postgres

COPY binaries       /workspace/binaries
COPY libraries      /workspace/libraries
COPY scripts        /workspace/scripts
COPY configs        /workspace/configs
# ADD  seeds/seed_REL_15_1.tar.gz /workspace/seeds

COPY --from=griffin_base_ex     /workspace      /workspace

RUN chown -R postgres /workspace/

ENV GRIFFIN_CONTAINER=1
