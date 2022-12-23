extern unsigned char *__afl_area_ptr;
extern unsigned int __afl_map_size;

unsigned char * get_afl_area_ptr() { return __afl_area_ptr; }
unsigned int get_afl_map_size() { return __afl_map_size; }
