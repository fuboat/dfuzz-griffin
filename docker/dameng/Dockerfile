# please run ./docker/common/build_base_image.sh at first.

FROM griffin_base AS griffin_dameng

COPY binaries/dm8_20251203_x86_Ubuntu22_64/DMInstall.bin /root/DMInstall.bin
COPY scripts/install_dm.expect                           /root/install_dm.expect

RUN apt update
RUN apt -y install expect
RUN apt -y install libyaml-cpp-dev

WORKDIR /root/
RUN chmod u+x ./DMInstall.bin ./install_dm.expect
RUN useradd dmdba
RUN ./install_dm.expect

COPY --from=griffin_base_ex     /workspace      /workspace

COPY configs                    /workspace/configs
COPY libraries                  /workspace/libraries
COPY scripts                    /workspace/scripts
COPY seeds                      /workspace/seeds

RUN clang-12 -shared -fPIC \
    /workspace/libraries/local_to_utf16_shim.S \
    -L/opt/dmdbms/bin -ldmdpi \
    -Wl,-rpath,/opt/dmdbms/bin \
    -o /workspace/libraries/libdm_localtoutf16_shim.so

ENV GRIFFIN_CONTAINER=1
ENV LD_LIBRARY_PATH=/opt/dmdbms/bin/
ENV SQLSIM_AFLPP_NEW_COV_SEED_ONLY_FAKE=1
ENV AFL_CUSTOM_MUTATOR_LIBRARY=/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so
ENV SQLSIM_AFLPP_DISABLE_DRY_RUN=1
ENV SQLSIM_AFLPP_DISABLE_SYNC_BITMAP=1
ENV SQLSIM_FUZZ_DSN_TARGET=dsnForFuzzerSelectOnly
