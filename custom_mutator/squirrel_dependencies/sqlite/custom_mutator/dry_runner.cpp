#include <unistd.h>
#include <string>
#include <vector>
#include "mutator_utils.hh"
#include "../include/mutator.h"

using namespace std;

struct DryRunner {
  string post_testcase;
};

extern "C" void *afl_custom_init(void *afl) {
  
  return (void*) new DryRunner;
}


extern "C" size_t afl_custom_post_process(DryRunner *data, unsigned char *buf,
					  size_t buf_size, unsigned char **out_buf) {

  vector<string> stmts;

  data->post_testcase = string(string((char *) buf, buf_size).c_str()) + "\n";
  
  *out_buf = (unsigned char *) data->post_testcase.data();
  
  return data->post_testcase.size();
}

extern "C" void afl_custom_deinit(DryRunner * data) {
  delete data;
}
