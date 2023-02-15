#!/bin/bash

aflpp_src="$1"
aflpp_lego_dir="$2"
default_map_size="$3"

if [ -z "${aflpp_src}" ] || [ -z "${aflpp_lego_dir}" ]
then
    echo "usage: build_helper.sh /path/to/aflpp_src /path/to/output"
    exit 1
fi

set -x
set -e
mkdir -p "$aflpp_lego_dir"
cp -r "$aflpp_src"/* "$aflpp_lego_dir"
cd "$aflpp_lego_dir"/instrumentation
{ echo "#include <stdint.h>"; 
echo "#include <stdio.h>";
echo "#include <stdlib.h>"
echo '#define LEGO_MAP_SIZE_DEFAULT_VALUE getenv("LEGO_MAP_SIZE_DEFAULT_VALUE")';
echo "uint32_t get_LEGO_custom_map_size() {
    
    static int map_size_value_init = 0;
    static int map_size_value;

    if (map_size_value_init == 0) {
        if (LEGO_MAP_SIZE_DEFAULT_VALUE == NULL) {
            fprintf(stderr, \"Env LEGO_MAP_SIZE_DEFAULT_VALUE not set. Use ${default_map_size} as map size by default.\");
            fputc(10, stderr);
            map_size_value = ${default_map_size};           
        } else {
            map_size_value = atoi(LEGO_MAP_SIZE_DEFAULT_VALUE);
        }
        map_size_value_init = 1;
    }
    
    return map_size_value;
}" ;
echo "static uint32_t __afl_final_loc_fake;" ;
cat afl-compiler-rt.o.c; } > afl-compiler-rt.LEGO.o.c
cp afl-compiler-rt.LEGO.o.c afl-compiler-rt.o.c
sed -i "s/++__afl_final_loc/((__afl_final_loc=get_LEGO_custom_map_size()),++__afl_final_loc_fake)/g" afl-compiler-rt.o.c
cd ..
set +e
export AFL_MAP_SIZE=${default_map_size}
make "${@:4}" install -j10