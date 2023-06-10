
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
#include <assert.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#include "../include/mutator.h"
#include "mutator_utils.hh"
#include <sstream>
#include <cstring>

// #define INIT_LIB_PATH      "/root/fuzzing/fuzz_root/mysql_initlib"
// #define SAFE_GENERATE_PATH "/root/fuzzing/fuzz_root/safe_generate_type"
// #define GLOBAL_TYPE_PATH   "/root/fuzzing/fuzz_root/global_data_lib_mysql"
// #define INIT_STRING_PATH "/root/fuzzing/fuzz_root/mysql_strings"

#define INIT_LIB_PATH "/root/init_lib"

/* Header that must be present at the beginning of every test case: */

typedef unsigned int u32;

static inline u32 UR(u32 limit)
{
  return random() % limit;
}

struct MutatorPlusPlus : public Mutator {
  string cur_testcase;            // store the current testcase returned to the fuzzer.

  string orig_testcase;
  vector<string> orig_testcase_split;

  // record the mutation results of the testcase 'orig_testcase'.
  vector<string> mutate_result;
  vector<string> mutate_result_split;
  vector<string> generated_case_queue;

  vector<int> len_start;
  vector<vector<int>> final_sql_seq;
  map<int, vector<vector<int>>> stmt_tmp_seq_maps;
  map<int, vector<int>> stmt_maps;  

  int max_level = 6;
  int try_times = 3;
  int final_seq_last = 0;

  string instantiate(vector<int> sql_type_seq)
  {
    for (int i = 0; i < try_times; ++ i) {
      string one_sql = "";
      for (int j = 0; j < (int) sql_type_seq.size(); ++j)
	{
	  // auto tmp_ir = this->get_ir_from_library((IRTYPE)(sql_type_seq[j]));
	  // string cur_sql = tmp_ir->to_string();
	  // one_sql += cur_sql + ";\n";
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")	  
	  one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(sql_type_seq[j])])+";\n";
	}
      // validate
      if (validate_sql(one_sql))
	{
	  return one_sql;	  
	}
    }

    return "";
  }
  
  void add_testcase(const string & contents) {
    auto program = parser(contents);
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
    
    this->add_to_library(ir_set.back());

    deep_delete(ir_set.back());
    
    return ;    
  }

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
	    string tmp_res = this->validate(ir_validata);
	    if (tmp_res == "") {
	      if (ir_validata != NULL)
		deep_delete(ir_validata);		
	      return false;
	    } else {
	      one_sql = tmp_res;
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
  
  string seq_mutate_replace(vector<string> split_str, int to_replace)
  {
    vector<string> tmp_str;
    int stat_cnt = split_str.size();

    string one_sql = "";
    for (int j = 0; j < stat_cnt; ++j)
      {
	if (j == to_replace)
	  {
	    int ir_type = UR(kUnknown);
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")	    
	    one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(ir_type)])+";\n";	    	    
	  }
	else
	  {
	    string cur_sql = split_str[j];
	    one_sql += cur_sql + ";\n";
	  }
      }

    if (!validate_sql(one_sql))
      {
	one_sql.clear();
      }

    return one_sql;
  }

  string seq_mutate_insert(vector<string> split_str, int to_insert)
  {
    vector<string> tmp_str;
    int stat_cnt = split_str.size();

    string one_sql = "";
    for (int j = 0; j < stat_cnt; ++j)
      {
	if (j == to_insert)
	  {
	    int ir_type = UR(kUnknown);	    
	    // auto tmp_ir = this->get_ir_from_library((IRTYPE)(ir_type));
	    string cur_sql = split_str[j] + ";\n";
	    one_sql += cur_sql + ";\n";
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")
	    one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(ir_type)])+";\n";	    
	  }
	else
	  {
	    string cur_sql = split_str[j];
	    one_sql += cur_sql + ";\n";
	  }
      }

    if (!validate_sql(one_sql))
      {
	one_sql.clear();
      }

    return one_sql;
  }

  string seq_mutate_delete(vector<string> split_str, int to_delete)
  {
    vector<string> tmp_str;
    int stat_cnt = split_str.size();
    
    string one_sql = "";
    for (int j = 0; j < stat_cnt; ++j)
      {
	if (j == to_delete)
	  {
	    continue;
	  }
	string cur_sql = split_str[j];
	one_sql += cur_sql + ";\n";
      }

    if (!validate_sql(one_sql))
      {
	one_sql.clear();
      }

    return one_sql;
  }

  void list_seq_path_record(int level, int nodetype, vector<int> &seq)
  {
    vector<int> tmp;
    tmp = stmt_maps[nodetype];

    if (level >= max_level ||
	tmp.size() < 1)
      {
	return;
      }

    for (int i = 0; i < (int) tmp.size(); ++i)
      {
	seq.push_back(tmp[i]);
	list_seq_path_record(level + 1, tmp[i], seq);

	vector<int> save_seq = seq;

	int index = final_sql_seq.size();
	final_sql_seq.push_back(save_seq);
	// KStmtType -> the index in buffer_sql_seq[len]
	// static map<int, vector<vector<int>>> stmt_tmp_seq_maps;
	
	if (stmt_tmp_seq_maps.count(tmp[i]) == 0)
	  {
	    vector<vector<int>> tmp_stat;
	    stmt_tmp_seq_maps[tmp[i]] = tmp_stat;
	    for (int l = 0; l < max_level; l++)
	      {
		vector<int> tmp_level;
		stmt_tmp_seq_maps[tmp[i]].push_back(tmp_level);
	      }
	  }
	if (level + 1 < max_level)
	  {
	    stmt_tmp_seq_maps[tmp[i]][level + 1].push_back(index);
	  }
	seq.pop_back();
      }
  }
  
  void add_new_relation(int current_node_type, int next_node_type)
  {
    if (stmt_tmp_seq_maps.count(current_node_type) == 0)
      {
	return;
      }
    for (int level = 1; level < max_level; level++)
      {
	vector<int> prefix_seq_index_list = stmt_tmp_seq_maps[current_node_type][level];
	for (auto t : prefix_seq_index_list)
	  {
	    vector<int> prefix_seq = final_sql_seq[t];
	    prefix_seq.push_back(next_node_type);
	    
	    vector<int> save_seq = prefix_seq;
	    final_sql_seq.push_back(save_seq);
	    list_seq_path_record(level + 1, next_node_type, prefix_seq);
	  }
      }
  }
  
  
  void grammar_trim_progressive(char *use_mem)
  {
    vector<string> split_str;
    vector<string> trim_str;
    split_string(use_mem, (char*) ";", split_str);

    u32 last_type = 0;
    for (string s : split_str)
      {
	s = s + ";";
	vector<IR *> ir_set;
	vector<IR *>::iterator it;
	vector<IR *> res;
	
	int count = 0, count_col = 0, count_val = 0, count_exp = 0;
	
	auto program = parser(s.c_str());
	
	if (program == NULL)
	  {
	    continue;
	  }
	
	try
	  {
	    program->translate(ir_set);
	  }
	catch (...)
	  {
	    // cout << "error.." << endl;
	    program->deep_delete();
	    continue;
	  }
	
	program->deep_delete();
	
	IR *root = ir_set[ir_set.size() - 1];
	this->add_to_library(root);
	// deep_delete(root);
	
	
	u32 next_type = -1;
	for (it = ir_set.end() - 1; it != ir_set.begin(); it--)
	  {
	    if (*(it - 1) != NULL)
	      next_type = (*(it - 1))->type_;
	    else
	      next_type = -1;

	    static std::vector<int> accept_types = { kCmdPragma, kCmdReindex, kCmdAnalyze, kCmdAttach, kCmdRelease, kRollbackStatement, kVacuumStatement, kBeginStatement, kCommitStatement, kPrepareStatement, kShowStatement, kSelectStatement, kImportStatement, kCreateStatement, kInsertStatement, kDeleteStatement, kUpdateStatement, kDropStatement, kExecuteStatement, kAlterStatement };
	    
	    if (std::count(accept_types.begin(), accept_types.end(), next_type) &&
		(*(it - 1) != NULL))
	      {
		if (last_type != 0)
		  {
		    
		    if (stmt_maps.count(last_type) == 0 &&
			next_type != last_type &&
			next_type != -1)
		      {
			
			vector<int> edge;
			edge.push_back(next_type);
			stmt_maps[last_type] = edge;
			// generate new sql sequences with newly learned relations
			add_new_relation(last_type, next_type);
		      }
		    else if (next_type != -1 && next_type != last_type &&
			     !std::count(stmt_maps[last_type].begin(),
					 stmt_maps[last_type].end(),
					 next_type))
		      { // exclude a->a

			stmt_maps[last_type].push_back(next_type);
			// generate new sql sequences with newly learned relations
			add_new_relation(last_type, next_type);
		      }
		  }
		last_type = (*(it - 1))->type_;
		break;
	      }
	  }
	// g_mutator.trim_dup_struct(ir_set, trim_str);
	deep_delete(ir_set[ir_set.size() - 1]);
	ir_set.clear();
      }
  }  

  void seq_generate_init() {
    vector<int> start_point = {kCreateStatement};
    for (int i = 0; i < (int) start_point.size(); i++)
      {
	vector<int> tmp;
	int start = start_point[i];
	tmp.push_back(start);
	final_sql_seq.push_back(tmp);

	vector<vector<int>> tmp_stat;
	stmt_tmp_seq_maps[start] = tmp_stat;
	for (int l = 0; l < max_level; l++)
	  {
	    vector<int> tmp_level;
	    stmt_tmp_seq_maps[start].push_back(tmp_level);
	  }
	// The depth is 1
	stmt_tmp_seq_maps[start][1].push_back(i);
      }
  }

  void generate_from_final_seq()
  {
    // int orig_hit_cnt, new_hit_cnt;

    static const int LIMIT = 100;
    int i;
    
    for (i = final_seq_last; i < (int) final_sql_seq.size() && i < final_seq_last + LIMIT; ++i)
      {
	// TODO: keep it? remove it?
	for (int j = 0; j < try_times; ++ j) {
	  vector<int> tmp_seq = final_sql_seq[i];

	  if ((int) tmp_seq.size() != max_level)
	    {
	      continue;
	    }

	  string sql_generated = instantiate(tmp_seq);
	  if (sql_generated.empty())
	    {
	      continue;
	    }
	  int siz = sql_generated.size();
	  if (siz == 0)
	    {
	      continue;
	    }

	  this->generated_case_queue.push_back(sql_generated);

	  // const char * green = "\033[0;32m";
	  // const char * reset = "\033[0m";

	  // fprintf(stderr, "%sgenerate from final seq\ngenerate from final seq\ngenerate from final seq\nindex = %d, total = %d%s", green, final_seq_last, (int) final_sql_seq.size(), reset);
	  // fprintf(stderr, "\n%s\n\n", sql_generated.c_str());
	}
      }
    
    final_seq_last = i;
  }
  

  
  // void seq_generate()
  // {
  //   vector<int> start_point = {kCreatestmt};
  //   vector<int> tmp;
  //   len_start.push_back(0); // 0 is not meaningful.
  //   len_start.push_back(0);
  //   final_sql_seq.push_back(start_point);

  //   for (int len = 2; len <= max_level; len++) {
  //     int next_len_start = 0;
  //     if (len > len_start.size()) {
  // 	assert(false);
  // 	// PFATAL("%s is bigger than len_cnt.size() at less 2", len, len_start.size());
  //     }
  //     if (len == len_start.size()) {
  // 	next_len_start = final_sql_seq.size();
  //     }
  //     else if (len < len_start.size()) {
  // 	next_len_start = len_start[len];
  //     }
	
  //     for (int t = len_start[len - 1]; t < next_len_start; t++) {
  // 	for (int p = 0; p <= kUnknown; p++) {
  // 	  vector<int> tmp_seq = final_sql_seq[t];
  // 	  tmp_seq.push_back(p);
  // 	  for (int j = 0; j < try_times; j++) {
  // 	    string sql_generated = instantiate(tmp_seq);
  // 	    if (sql_generated.empty()) {
  // 	      continue;
  // 	    }
	      
  // 	    this->generated_case_queue.push_back(sql_generated);
  // 	  }
  // 	}
  //     }
      
  //     int total_seq_cnt = final_sql_seq.size();
  //     len_start.push_back(total_seq_cnt - len_start[len - 1] - 1);
  //   }
  // }

  MutatorPlusPlus();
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
  
  // g_mutator.init_data_library(GLOBAL_TYPE_PATH);
  // g_mutator.init_safe_generate_type(SAFE_GENERATE_PATH);
  
  cout << "init_lib done" << endl;
}

extern "C" void *afl_custom_init(void *afl) {
  static MutatorPlusPlus mutator;
  
  // MutatorPlusPlus * mutator = new MutatorPlusPlus;

  // do_libary_initialize(*mutator);
  // mutator->seq_generate_init();

  return &mutator;
}

MutatorPlusPlus::MutatorPlusPlus() {
  do_libary_initialize(*this);
  this->seq_generate_init();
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
    auto program = parser(testcase_fix + "\n" + stmt);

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
  
  auto program = parser(get_parsable_part(testcase));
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
    auto new_case = mutator->validate(ir);
    if (new_case != "") {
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

  /**** SEQ FUZZ BEGIN ****/

  // vector<string> split_str;
  // string one_sql;

  // split_string((char*) testcase.data(), (char*) ";", split_str);

  // int i;
  // int stage_max = split_str.size();

  // for (i = 0; i < stage_max; i++)
  // {
  //   mutator->mutate_result_split.push_back(mutator->seq_mutate_replace(split_str, i));
  //   mutator->mutate_result_split.push_back(mutator->seq_mutate_delete(split_str, i));
  //   mutator->mutate_result_split.push_back(mutator->seq_mutate_insert(split_str, i));
  // }
  
  /**** SEQ FUZZ END   ****/  

  // sort(mutator->mutate_result_split.begin(),
  //      mutator->mutate_result_split.end(),
  //      [](const string & x, const string & y) {
  // 	 return x.size() < y.size();
  //      });
}

extern "C" unsigned int afl_custom_fuzz_count(MutatorPlusPlus *data, const unsigned char *buf, size_t buf_size) {
  string testcase(string((char*) buf, buf_size).c_str());
  vector<string> split_str;
  
  if (data->orig_testcase != testcase) {
    // has mutated.
    // use the previous result.

    data->add_testcase(get_parsable_part(testcase, 100000));
    data->orig_testcase = testcase;
    
    data->mutate_result.clear();
    // data->mutate_result_split.clear();
    
    mutate_testcase(data, testcase, 0);
    data->generate_from_final_seq();    
  }

  return data->mutate_result_split.size() + data->generated_case_queue.size();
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
    data->generate_from_final_seq();    
  }

  while (!data->mutate_result_split.empty() && data->mutate_result_split.back().empty()) {
    data->mutate_result_split.pop_back();
  }
  
  if (data->mutate_result_split.empty() && data->generated_case_queue.empty()) {
    new_testcase = "";
  } else if (data->mutate_result_split.empty()) {
    new_testcase = data->generated_case_queue.back();
    data->generated_case_queue.pop_back();
  } else {
    new_testcase = data->mutate_result_split.back();
    data->mutate_result_split.pop_back();
  }
  
  data->cur_testcase = std::move(new_testcase);
  fill_testcase(data->cur_testcase);
  * out_buf = (uint8_t *) data->cur_testcase.data();
    
  return data->cur_testcase.size();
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
  post_testcase = get_parsable_part(testcase, 100000);
  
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

extern "C" uint8_t afl_custom_queue_new_entry(MutatorPlusPlus * data,
                              const uint8_t *filename_new_queue,
                              const uint8_t *filename_orig_queue)  {
  string testcase(getfilecontent(filename_new_queue).c_str());
  
  // data->add_testcase(get_parsable_part(testcase));
  data->grammar_trim_progressive((char*) testcase.c_str());
  // fprintf(stderr, "final sql seq size = %u\n", (int) data->final_sql_seq.size());

  // if (string((const char *) filename_new_queue).find("orig") != string::npos) {
  //   // If is original seed: do not run it.
  //   // to do that: replace the testcase to a simple testcase.

  //   mutate_testcase(data, testcase, 0);
  //   writefilecontent(filename_new_queue, "select 1;");

  //   return 1;
  // } else {
  //   return 0;
  // }

  return 0;
}

int main() {
  
  string example_case = get_parsable_part(string(testcase_sample));

  MutatorPlusPlus * it = (MutatorPlusPlus *) afl_custom_init(NULL);

  for (int i = 0;  i < 1000000; ++ i) {
    printf("%d\n", i);
    it->grammar_trim_progressive((char *) example_case.c_str());
    it->generate_from_final_seq();
  }

  return 0;
}
