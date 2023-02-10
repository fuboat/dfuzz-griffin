set(AFLPP_CFLAGS "-DINTROSPECTION -DAFL_PERSISTENT_RECORD")

# original afl++ may be unused, so commented

# ExternalProject_Add(
#     dep_aflpp
#     PREFIX AFLplusplus
#     SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/AFLplusplus
#     CONFIGURE_COMMAND bash -c "cp -r ${CMAKE_CURRENT_SOURCE_DIR}/AFLplusplus/* ${CMAKE_CURRENT_BINARY_DIR}/AFLplusplus/src/dep_aflpp-build/"
#     BUILD_COMMAND make
#                   CC=${GRIFFIN_C_COMPILER}
#                   CXX=${GRIFFIN_CXX_COMPILER}
#                   LD=${GRIFFIN_LD}
#                   LLVM_CONFIG=${GRIFFIN_LLVM_CONFIG}
#                   CFLAGS=${AFLPP_CFLAGS}
#                   CXXFLAGS=${AFLPP_CFLAGS}
#                   PREFIX=${CMAKE_CURRENT_BINARY_DIR}/AFLplusplus
#                   install -j20
#     INSTALL_COMMAND true
# )

ExternalProject_Add(
    dep_aflpp_lego
    PREFIX AFLplusplus-LEGO
    SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/AFLplusplus
    CONFIGURE_COMMAND bash -c "cp -r ${CMAKE_CURRENT_SOURCE_DIR}/AFLplusplus/* ${CMAKE_CURRENT_BINARY_DIR}/AFLplusplus-LEGO/src/dep_aflpp_lego-build/; \
    cd ${CMAKE_CURRENT_BINARY_DIR}/AFLplusplus-LEGO/src/dep_aflpp_lego-build/instrumentation ; \
	(echo '#include <stdint.h>'; \
    echo 'extern uint32_t LEGO_custom_map_size;'; \
    echo 'static uint32_t __afl_final_loc_fake;'; \
    cat afl-compiler-rt.o.c) > afl-compiler-rt.LEGO.o.c && \
	cp afl-compiler-rt.LEGO.o.c afl-compiler-rt.o.c && \
	sed -i 's/++__afl_final_loc/((__afl_final_loc=LEGO_custom_map_size),++__afl_final_loc_fake)/g' afl-compiler-rt.o.c"
    BUILD_COMMAND make
                  CC=${GRIFFIN_C_COMPILER}
                  CXX=${GRIFFIN_CXX_COMPILER}
                  LD=${GRIFFIN_LD}
                  LLVM_CONFIG=${GRIFFIN_LLVM_CONFIG}
                  CFLAGS=${AFLPP_CFLAGS}
                  CXXFLAGS=${AFLPP_CFLAGS}
                  PREFIX=${CMAKE_CURRENT_BINARY_DIR}/AFLplusplus-LEGO
                  install -j20
    INSTALL_COMMAND true
)
