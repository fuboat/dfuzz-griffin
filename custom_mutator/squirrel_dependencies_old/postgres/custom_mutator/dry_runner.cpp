#include <unistd.h>
#include <string>
#include <vector>
#include "mutator_utils.hh"
#include "../include/mutate.h"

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

  data->post_testcase = "";
  split_string((char*) string((char *) buf, buf_size).c_str(), (char*) ";", stmts);

  static vector<string> skip_keywords({ "KILL", "SYS", "memtable_stat", "password", "PASSWORD" });
  
  for (const auto & stmt : stmts) {

    bool should_skip = 0;
    
    for (const auto & key : skip_keywords) {
      if (stmt.find(key) != string::npos) {
	should_skip = 1;
      }
    }

    if (should_skip) { continue; }
    
    auto program = parser(stmt + ";");

    if (program != NULL) {
      program->deep_delete();
      data->post_testcase += stmt + ";\n";
    }
  }
  
  *out_buf = (unsigned char *) data->post_testcase.data();
  
  return data->post_testcase.size();
}

extern "C" void afl_custom_deinit(DryRunner * data) {
  delete data;
}
