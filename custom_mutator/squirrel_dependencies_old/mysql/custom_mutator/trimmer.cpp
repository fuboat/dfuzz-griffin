#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sched.h>
#include <unistd.h>
#include <fcntl.h>

#include <fstream>
#include <iostream>
#include <thread>
#include <algorithm>
#include <vector>
#include <deque>

#include "../include/utils.h"
#include "mutator_utils.hh"

struct SqlTrimmer {
  vector<string> stmts_to_trim;
  string stmts_trimmed;

  int total_step;

  string testcase_trimming;
};

extern "C" void * afl_custom_init(void * afl, unsigned int seed) {
  SqlTrimmer * data = new SqlTrimmer();

  return (void *) data;
}

extern "C" int afl_custom_init_trim(SqlTrimmer *data, unsigned char *buf, size_t buf_size) {
  // init the trim stmts.

  string input((char*) buf, buf_size);
  
  data->stmts_to_trim = splitlines(string(input.c_str()));
  data->stmts_trimmed.clear();
  data->total_step = data->stmts_to_trim.size();

  return data->total_step;
}

extern "C" size_t afl_custom_trim(SqlTrimmer *data, unsigned char **out_buf) {
  if (data->stmts_to_trim.size() > 1) {
    data->testcase_trimming = unionlines(vector<string>(data->stmts_to_trim.begin(),
							data->stmts_to_trim.end() - 1));
  } else {
    data->testcase_trimming = "";
  }
  
  data->testcase_trimming += data->stmts_trimmed;
  fill_testcase(data->testcase_trimming);
  
  *out_buf = (unsigned char *) data->testcase_trimming.data();
  
  return data->testcase_trimming.size();
}

extern "C" int afl_custom_post_trim(SqlTrimmer *data, unsigned char success) {
  if (!success && data->stmts_to_trim.size() > 0)
    data->stmts_trimmed = data->stmts_to_trim.back() + "\n" + data->stmts_trimmed;

  if (data->stmts_to_trim.size() > 0)
    data->stmts_to_trim.pop_back();

  return data->total_step - data->stmts_to_trim.size();
}

extern "C" void afl_custom_deinit(SqlTrimmer *data) {
  delete data;
}
