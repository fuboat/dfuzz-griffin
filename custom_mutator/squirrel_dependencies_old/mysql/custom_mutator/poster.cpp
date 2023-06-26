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

// what is poster?
// it will provide database name and the use statement randomly to make the testcase runable.
struct SqlPoster {
  string testcase;
};

extern "C" void * afl_custom_init(void * afl, unsigned int seed) {
  SqlPoster * data = new SqlPoster();

  return (void *) data;
}

extern "C" size_t afl_custom_post_process(SqlPoster *data, unsigned char *buf,
					  size_t buf_size, unsigned char **out_buf) {
  // Add the ddl and dml here.

  string dbname = "aflpp";
  
  data->testcase =
    "DROP DATABASE IF EXISTS " + dbname + ";\n" +
    "CREATE DATABASE " + dbname + ";\n" +
    "USE " + dbname + ";\n" + 
    string((char*) buf, buf_size);
  
  *out_buf = (unsigned char *) data->testcase.data();

  return data->testcase.size();
}

extern "C" void afl_custom_deinit(SqlPoster *data) {
  delete data;
}
