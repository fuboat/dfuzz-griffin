LDFLAGS ?= 
CXXFLAGS ?=
CXX := clang++-12

CXXFLAGS += -O3 -Wall -g -Werror=return-type
LDFLAGS += -lodbc -lodbcinst -pthread -ldl -lboost_serialization -lboost_regex -lboost_program_options -lodbc -lodbcinst

BUILD_DIR := ./build/
SRC_DIRS := ./src/ ./sqlsmith_extension/
DOCKER_DIR := $(BUILD_DIR)/docker
DOCKERFILE_DIR := ./docker/
AUTODIVER_DIR := ./autodriver/
AUTODRIVER_DEPS := ./include/client_new.hh

CUSTOM_MUTATOR_SRC_DIR := ./custom_mutator
CUSTOM_MUTATOR_SRCS := $(shell find $(CUSTOM_MUTATOR_SRC_DIR) -name '*.cpp' -or -name '*.cc' -or -name '*.c' -or -name '*.s')
CUSTOM_MUTATOR_SOS := $(CUSTOM_MUTATOR_SRCS:%=$(BUILD_DIR)/%.so)
CUSTOM_MUTATOR_OBJS := $(CUSTOM_MUTATOR_SRCS:%=$(BUILD_DIR)/%.o)

EXTENSION_SRC_DIR := ./extensions
EXTENSION_SRCS := $(shell find $(EXTENSION_SRC_DIR) -name '*.cpp' -or -name '*.cc' -or -name '*.c' -or -name '*.s')
EXTENSION_OBJS := $(EXTENSION_SRCS:%=$(BUILD_DIR)/%.o)
EXTENSION_EXEC := $(EXTENSION_SRCS:%=$(BUILD_DIR)/%.extension)
AUTODRIVER_ODBC := $(BUILD_DIR)/autodriver_odbc/autodriver_odbc_v2.cpp.extension.odbc
AUTODRIVER_ODBC_AFLPP := $(BUILD_DIR)/afl/autodriver_odbc_v5_aflpp

SRCS := $(shell find $(SRC_DIRS) -name '*.cpp' -or -name '*.cc' -or -name '*.c' -or -name '*.s')
OBJS := $(SRCS:%=$(BUILD_DIR)/%.o)
OBJS_DSO := $(BUILD_DIR)/libsqlsim.a

all: $(CUSTOM_MUTATOR_SOS) $(EXTENSION_EXEC) $(AUTODRIVER_ODBC) $(AUTODRIVER_ODBC_AFLPP)

$(BUILD_DIR)/libsqlsim.a: $(OBJS)
	mkdir -p $(dir $@)
	ar rcs -o $@ $^

.SECONDARY: $(OBJS) $(CUSTOM_MUTATOR_OBJS) $(EXTENSION_OBJS) $(OBJS_DSO)

$(BUILD_DIR)/%.cpp.extension.odbc: %.cpp $(OBJS_DSO) # $(OBJS)
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -o $@ $< -fPIC $(LDFLAGS) -lodbc -L$(BUILD_DIR) -lsqlsim

$(BUILD_DIR)/%.cpp.extension: $(BUILD_DIR)/%.cpp.o $(OBJS_DSO) # $(OBJS)
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -o $@ $< -fPIC $(LDFLAGS) -L$(BUILD_DIR) -lsqlsim

$(BUILD_DIR)/%.cpp.so: $(BUILD_DIR)/%.cpp.o $(OBJS_DSO) # $(OBJS)
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -shared -o $@ $< -fPIC $(LDFLAGS) -L$(BUILD_DIR) -lsqlsim

$(BUILD_DIR)/%.cpp.o: %.cpp
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@ -fPIC

$(BUILD_DIR)/%.cc.o: %.cc
	mkdir -p $(dir $@)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@ -fPIC

aflpp: $(BUILD_DIR)/afl/aflpp $(BUILD_DIR)/afl/autodriver_odbc_v5_aflpp

$(BUILD_DIR)/afl/aflpp: ./aflpp_dependencies/AFLplusplus
	mkdir -p build/afl/
	cp -r ./aflpp_dependencies/AFLplusplus build/afl/
	cd build/afl/AFLplusplus && \
	CXXFLAGS="" LDFLAGS="" CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 CFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" CXXFLAGS="-DINTROSPECTION -DAFL_PERSISTENT_RECORD" make
	rm -rf ./build/afl/AFLplusplus-LEGO/
	cp -r ./build/afl/AFLplusplus/ ./build/afl/AFLplusplus-LEGO/
	cd ./build/afl/AFLplusplus-LEGO/instrumentation && \
	(echo "#include <stdint.h>"; \
    echo "extern uint32_t LEGO_custom_map_size;"; \
    echo "static uint32_t __afl_final_loc_fake;"; \
    cat afl-compiler-rt.o.c) \
    > afl-compiler-rt.LEGO.o.c && \
	cp afl-compiler-rt.LEGO.o.c afl-compiler-rt.o.c && \
	sed -i "s/++__afl_final_loc/((__afl_final_loc=LEGO_custom_map_size),++__afl_final_loc_fake)/g" afl-compiler-rt.o.c
	cd ./build/afl/AFLplusplus-LEGO && \
	CXXFLAGS="" LDFLAGS="" CC=clang-12 CXX=clang++-12 LLVM_CONFIG=llvm-config-12 LD=lld-12 make -f GNUmakefile.llvm afl-compiler-rt.o
	touch build/afl/aflpp

$(BUILD_DIR)/afl/autodriver_odbc_v5_aflpp: $(BUILD_DIR)/afl/aflpp $(OBJS) ./autodriver_odbc/autodriver_odbc_v5_aflpp.cpp ./docker/container_scripts/make_driver_help_object.sh
	cc -c ./autodriver_odbc/afl_map.cpp -o ./build/afl/afl_map.cpp.o
	LEGO_MAP_SIZE_DEFAULT_VALUE=263000 \
    ./build/afl/AFLplusplus-LEGO/afl-clang-fast++ \
    $(shell LEGO_MAP_SIZE_DEFAULT_VALUE=263000 ./docker/container_scripts/make_driver_help_object.sh) -g \
    ./build/afl/afl_map.cpp.o ./autodriver_odbc/autodriver_odbc_v5_aflpp.cpp -lpthread \
	-o ./build/afl/autodriver_odbc_v5_aflpp \
	$(LDFLAGS) $(OBJS) -fPIC $(CPPFLAGS) $(CXXFLAGS) -lodbc

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
