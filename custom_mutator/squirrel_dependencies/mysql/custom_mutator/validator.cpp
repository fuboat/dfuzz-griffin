#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#include "../include/mutate.h"
#include "mutator_utils.hh"
#include <sstream>
#include <cstring>

#define INIT_LIB_PATH      "/root/fuzzing/fuzz_root/mysql_initlib"
#define SAFE_GENERATE_PATH "/root/fuzzing/fuzz_root/safe_generate_type"
#define GLOBAL_TYPE_PATH   "/root/fuzzing/fuzz_root/global_data_lib_mysql"
#define INIT_STRING_PATH "/root/fuzzing/fuzz_root/mysql_strings"

struct MutatorPlusPlus : Mutator {
    bool validate_sql(string & one_sql)
  {
    vector<IR *> tmp_irs;
    if (one_sql.length() > 0)
      {
	auto ast = parser(one_sql);
	if (ast == NULL)
	  {
	    one_sql.clear();
	    return false;
	  }

	try
	  {
	    auto ir_validata = ast->translate(tmp_irs);
	    ast->deep_delete();
	    bool tmp_res = this->validate(ir_validata);
	    if (tmp_res == false) {
	      if (ir_validata != NULL)
		deep_delete(ir_validata);		
	      return false;
	    } else {
	      one_sql = ir_validata->to_string();	      
	      if (ir_validata != NULL)
		deep_delete(ir_validata);
	      return true;	      
	    }
	  }
	catch (...)
	  {
	    // if (!tmp_irs.empty() && tmp_irs.back() != NULL)
	    //   deep_delete(tmp_irs.back());
	    // ast->deep_delete();
	    // one_sql.clear();
	    // return false;
	    ast->deep_delete();
	    return false;
	  }
      } else {
      return false;
    }

    assert (false);
  }
};


char * g_libary_path = NULL;

static void do_libary_initialize(Mutator & g_mutator){
  if(g_libary_path == NULL) g_libary_path = INIT_LIB_PATH ;
  
  vector<IR*> ir_set;
  vector<string> file_list = get_all_files_in_dir(g_libary_path);
  
  for(auto &f : file_list){
    cerr << "init filename: " << string(g_libary_path) + "/" +f << endl;
    g_mutator.init(string(g_libary_path) + "/" +f);
  }
  
  // g_mutator.init_common_string(INIT_STRING_PATH);
  
  g_mutator.init_data_library(GLOBAL_TYPE_PATH);
  g_mutator.init_safe_generate_type(SAFE_GENERATE_PATH);
  
  cout << "init_lib done" << endl;
}

extern "C" void *afl_custom_init(void *afl) {
  
  MutatorPlusPlus * mutator = new MutatorPlusPlus;

  do_libary_initialize(*mutator);
  // mutator->seq_generate_init();

  return mutator;
}

extern "C" size_t afl_custom_post_process(MutatorPlusPlus *data, unsigned char *buf,
					  size_t buf_size, unsigned char **out_buf) {
  // Add the ddl and dml here.

  static string post_testcase;
  
  post_testcase = string(string((char *) buf, buf_size).c_str());

  data->validate_sql(post_testcase);
  
  *out_buf = (unsigned char *) post_testcase.data();

  return post_testcase.size();
}

extern "C" void afl_custom_deinit(MutatorPlusPlus * data) {
  delete data;
}
