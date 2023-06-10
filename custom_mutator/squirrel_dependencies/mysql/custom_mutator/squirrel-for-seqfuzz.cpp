
/*
   american fuzzy lop++ - postprocessor library example
   --------------------------------------------------
   Originally written by Michal Zalewski
   Edited by Dominik Maier, 2020
   Copyright 2015 Google Inc. All rights reserved.
   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at:
     http://www.apache.org/licenses/LICENSE-2.0
   Postprocessor libraries can be passed to afl-fuzz to perform final cleanup
   of any mutated test cases - for example, to fix up checksums in PNG files.
   Please heed the following warnings:
   1) In almost all cases, it is more productive to comment out checksum logic
      in the targeted binary (as shown in ../libpng_no_checksum/). One possible
      exception is the process of fuzzing binary-only software in QEMU mode.
   2) The use of postprocessors for anything other than checksums is
   questionable and may cause more harm than good. AFL is normally pretty good
   about dealing with length fields, magic values, etc.
   3) Postprocessors that do anything non-trivial must be extremely robust to
      gracefully handle malformed data and other error conditions - otherwise,
      they will crash and take afl-fuzz down with them. Be wary of reading past
      *len and of integer overflows when calculating file offsets.
   In other words, THIS IS PROBABLY NOT WHAT YOU WANT - unless you really,
   honestly know what you're doing =)
   With that out of the way: the postprocessor library is passed to afl-fuzz
   via AFL_POST_LIBRARY. The library must be compiled with:
     gcc -shared -Wall -O3 post_library.so.c -o post_library.so
   AFL will call the afl_custom_post_process() function for every mutated output
   buffer. From there, you have three choices:
   1) If you don't want to modify the test case, simply set `*out_buf = in_buf`
      and return the original `len`.
   NOTE: the following is currently NOT true, we abort in this case!
   2) If you want to skip this test case altogether and have AFL generate a
      new one, return 0 or set `*out_buf = NULL`.
      Use this sparingly - it's faster than running the target program
      with patently useless inputs, but still wastes CPU time.
   3) If you want to modify the test case, allocate an appropriately-sized
      buffer, move the data into that buffer, make the necessary changes, and
      then return the new pointer as out_buf. Return an appropriate len
      afterwards.
      Note that the buffer will *not* be freed for you. To avoid memory leaks,
      you need to free it or reuse it on subsequent calls (as shown below).
      *** Feel free to reuse the original 'in_buf' BUFFER and return it. ***
    Alright. The example below shows a simple postprocessor that tries to make
    sure that all input files start with "GIF89a".
    PS. If you don't like C, you can try out the unix-based wrapper from
    Ben Nagy instead: https://github.com/bnagy/aflfix
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#include "../include/mutate.h"
#include "mutator_utils.hh"

#define INIT_LIB_PATH      "/root/fuzzing/fuzz_root/mysql_initlib"
#define SAFE_GENERATE_PATH "/root/fuzzing/fuzz_root/safe_generate_type"
#define GLOBAL_TYPE_PATH   "/root/fuzzing/fuzz_root/global_data_lib_mysql"
#define INIT_STRING_PATH "/root/fuzzing/fuzz_root/mysql_strings"

/* Header that must be present at the beginning of every test case: */

struct MutatorPlusPlus : public Mutator {
  string cur_testcase;            // store the current testcase.

  string orig_testcase;

  // record the mutation results of the testcase 'orig_testcase'.
  vector<string> mutate_result;
  vector<string> mutate_result_split;

  MutatorPlusPlus();
  
  void add_testcase(const string & contents) {
    SqlStmt* program = parser(contents);
    vector<IR*> ir_set;
        
    if (program == NULL) {
      return ;
    }
    
    try{
      program->translate(ir_set);
    }catch(...){
      for(auto ir: ir_set){ //add
	delete ir;          //
      }                     // 
      program->deep_delete();
      return ;
    }
    
    program->deep_delete();
    
    this->add_ir_to_library_no_deepcopy(ir_set.back());
    
    return ;    
  }
};

char * g_libary_path = NULL;

vector<string> splitTestcase(const string & testcase) {
  return vector<string>({testcase});
}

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
  static MutatorPlusPlus mutator;
  // MutatorPlusPlus * mutator = new MutatorPlusPlus;

  // do_libary_initialize(*mutator);

  return (void *) &mutator;
}

MutatorPlusPlus::MutatorPlusPlus() {
  do_libary_initialize(*this);
}

string get_parsable_part(const string & testcase, int LIMIT = 10) {
  // ??? a extra situation:
  // the testcase cannot pass the parser.

  // how to handle?

  // the following is my answer.

  vector<string> stmts = splitlines(testcase);

  // static const int LIMIT = 10;

  // If the testcase is too long
  // squirrel cannot mutate it.
  // what to do?

  if (stmts.size() > LIMIT) {
    // Here, we ignore SET, SELECT statement.

    vector<string> stmts_trim;
    
    for (const auto &stmt : stmts) {
      if (stmt.find("SET") != string::npos ||
	  stmt.find("set") != string::npos ||
	  stmt.find("SELECT") != string::npos ||
	  stmt.find("select") != string::npos ||
	  stmts_trim.size() > LIMIT) {
	// stmt too long, or keyword exists:
	// just skip it.
	continue;
      } else {
	stmts_trim.push_back(stmt);
      }
    }

    stmts_trim.push_back(stmts.back());

    stmts = stmts_trim;
  }

  string testcase_fix;
  
  for (const auto & stmt : stmts) {
      if (stmt.size() > 100) {
          continue;
      }

    SqlStmt * program = parser(testcase_fix + "\n" + stmt);

    if (program != NULL) {
      // syntax correct: keep 'stmt'.

      if (!testcase_fix.empty())
	testcase_fix += "\n";
      
      testcase_fix += stmt;
      program->deep_delete();
    }
  }

  return testcase_fix;
}

void mutate_testcase(MutatorPlusPlus * mutator,
		     const string & testcase,
		     size_t max_size) {
  SqlStmt* program = parser(get_parsable_part(testcase));
  vector<IR*> ir_set;
  vector<IR*> mutated_tree;
  
  if(program == NULL) {
    return ;
  }
  
  try{
    program->translate(ir_set);
  }catch(...){
    for(auto ir: ir_set){ //add
      delete ir;          //
    }                     // 
    program->deep_delete();
    return ;
  }

  program->deep_delete();

  auto ir = ir_set.back();

  mutated_tree = mutator->mutate_all(ir_set);

  deep_delete(ir);

  mutator->mutate_result.clear();
  
  for (auto & ir : mutated_tree) {
    if (mutator->validate(ir)) {
      auto new_case = ir->to_string();
      mutator->mutate_result.push_back(new_case);
    }
    deep_delete(ir);
  }

  // mutator->mutate_result_split.clear();

  for (const auto & stmts : mutator->mutate_result) {
    auto testcase_split = splitTestcase(stmts);
    mutator->mutate_result_split.insert(mutator->mutate_result_split.end(),
					testcase_split.begin(),
					testcase_split.end());
  }

  // sort(mutator->mutate_result_split.begin(),
  //      mutator->mutate_result_split.end(),
  //      [](const string & x, const string & y) {
  // 	 return x.size() < y.size();
  //      });
}

extern "C" unsigned int afl_custom_fuzz_count(MutatorPlusPlus *data, const unsigned char *buf, size_t buf_size) {
  string testcase(string((char*) buf, buf_size).c_str());

  if (data->orig_testcase != testcase) {
    // has mutated.
    // use the previous result.

    data->add_testcase(get_parsable_part(testcase, 100000));
    data->orig_testcase = testcase;
    
    data->mutate_result.clear();
    // data->mutate_result_split.clear();
    
    mutate_testcase(data, testcase, 0);
  }

  return data->mutate_result_split.size();
}

extern "C" size_t afl_custom_fuzz(MutatorPlusPlus *data, uint8_t *buf, size_t buf_size,
				  uint8_t **out_buf, uint8_t *add_buf,
				  size_t add_buf_size,  // add_buf can be NULL
				  size_t max_size) {

  string testcase(string((char*) buf, buf_size).c_str());
  string new_testcase;
  
  if (data->orig_testcase != testcase) {
    // has mutated.
    // use the previous result.

    data->add_testcase(get_parsable_part(testcase, 100000));
    data->orig_testcase = testcase;
    
    data->mutate_result.clear();
    // data->mutate_result_split.clear();
    
    mutate_testcase(data, testcase, max_size);
  }

  if (data->mutate_result_split.empty()) {
    new_testcase = "";
  } else {
    new_testcase = data->mutate_result_split.back();
    data->mutate_result_split.pop_back();
  }
  
  data->cur_testcase = std::move(new_testcase);
  fill_testcase(data->cur_testcase);
  * out_buf = (uint8_t *) data->cur_testcase.data();
    
  return data->cur_testcase.size();
}

extern "C" uint8_t afl_custom_queue_new_entry(MutatorPlusPlus * data,
                              const uint8_t *filename_new_queue,
                              const uint8_t *filename_orig_queue)  {

  // string testcase(getfilecontent(filename_new_queue).c_str());
  
  // if (string((const char *) filename_new_queue).find("orig") != string::npos) {
  //   // If is original seed: do not run it.
  //   // to do that: replace the testcase to a simple testcase.

  //   mutate_testcase(data, testcase, 0);
  //   writefilecontent(filename_new_queue, "select 1;");

  //   return 1;
  // } else {
  //   return 0;
  // }
  
  // string testcase(getfilecontent(filename_new_queue).c_str());

  // data->add_testcase(get_parsable_part(testcase, 100000));
  
  return 0;
}

/* Gets called afterwards */
extern "C" void afl_custom_deinit(MutatorPlusPlus * data) {
  // delete data;
}

extern "C" size_t afl_custom_post_process(void *data, unsigned char *buf,
					  size_t buf_size, unsigned char **out_buf) {
  // only pass parsable testcase.

  static string post_testcase;

  string testcase = string(string((char *) buf, buf_size).c_str());
  SqlStmt * program = parser(testcase);

  if (program != NULL) {
    post_testcase = testcase;
    program->deep_delete();
  } else {
    post_testcase = "select 1;";
  }
  
  *out_buf = (unsigned char *) post_testcase.data();
  
  return post_testcase.size();
}


char testcase_sample[] = R"KKK(select TABLE_NAME, ENGINE from information_schema.TABLES where table_schema = 'database0';
CREATE TABLE IF NOT EXISTS t0(c0 REAL  NOT NULL, c1 CHAR(100)  UNIQUE NOT NULL);
select TABLE_NAME, ENGINE from information_schema.TABLES where table_schema = 'database0';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t0';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t0';
CREATE OR REPLACE TABLE t1 LIKE t0;
select TABLE_NAME, ENGINE from information_schema.TABLES where table_schema = 'database0';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t1';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t1';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t0';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t0';
CREATE OR REPLACE TABLE t2 LIKE t1;
select TABLE_NAME, ENGINE from information_schema.TABLES where table_schema = 'database0';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t2';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t2';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t1';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t1';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t0';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t0';
INSERT INTO t2 VALUES (1182593226, '');
SET GLOBAL big_tables = OFF;
INSERT INTO t2 VALUES (1182593226, '5');
INSERT INTO t1 VALUES (1182593226, '558');
SET GLOBAL big_tables = ON;
SET GLOBAL max_sort_length = 290989;
CREATE INDEX ic5 USING BTREE ON t0(c1 ASC, c0);
select TABLE_NAME, ENGINE from information_schema.TABLES where table_schema = 'database0';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t0';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t0';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t2';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t2';
select * from information_schema.columns where table_schema = 'database0' AND TABLE_NAME='t1';
SELECT INDEX_NAME FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA = 'database0' AND TABLE_NAME='t1';
SET SESSION sql_buffer_result = OFF;
SET SESSION max_sort_length = 7149452;
INSERT INTO t2 VALUES (-1925934296, '8');
SET GLOBAL flush = OFF;
SET SESSION max_sort_length = 5423905;
INSERT INTO t1 VALUES (993979917, '');
SET GLOBAL host_cache_size = 23499;
SET GLOBAL delay_key_write = ALL;
INSERT INTO t2 VALUES (-1925934296, '');
SET GLOBAL join_buffer_size = 9190223734281694019;
SET SESSION sql_auto_is_null = OFF;
SET GLOBAL completion_type = 'CHAIN';
SET GLOBAL myisam_max_sort_file_size = 8279677103815782936;
INSERT INTO t1 VALUES (1406833350, '07');
SET GLOBAL autocommit = 1;
INSERT INTO t0 VALUES (774276924, '1');
INSERT INTO t2 VALUES (1182593226, '515');
CHECKSUM TABLE t0, t1, t2 QUICK;
INSERT INTO t0 VALUES (-1409512776, '');
SET GLOBAL delay_key_write = OFF;
SET GLOBAL myisam_repair_threads = 2681967585650718416;
SET SESSION autocommit = 1;
INSERT INTO t1 VALUES (1182593226, '90');
REPAIR TABLE t1, t0, t2 QUICK EXTENDED;
INSERT INTO t0 VALUES (450013802, '51');
INSERT INTO t1 VALUES (1045412797, '4');
SET GLOBAL completion_type = 'CHAIN';
SET GLOBAL unique_checks = OFF;
SET GLOBAL optimizer_prune_level = 1;
INSERT INTO t0 VALUES (1045412797, '783524271');
SELECT COUNT(*) FROM t0 WHERE ((c1 >> (- c1)) NOT IN ((+ c1), (c0 >= -1022188308)));)KKK";

int main() {
  cout << get_parsable_part(string(testcase_sample)) << std::endl;

  return 0;
}
