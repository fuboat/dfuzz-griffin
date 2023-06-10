#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

std::string writeStringToTempFile(const std::string& str);

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutate.h"
#include "../mysql/custom_mutator/mutator_utils.hh"

#include "../mysql/include/mysql_init_lib.h"
#include "../mysql/include/safe_generate_type.h"
#include "../mysql/include/global_data_lib_mysql.h"

const string INIT_LIB_CONTENT((const char *) mysql_init_lib, mysql_init_lib_len);
const string SAFE_GENERATE_CONTENT((const char *) safe_generate_type, safe_generate_type_len);
const string GLOBAL_TYPE_CONTENT((const char *) global_data_lib_mysql, global_data_lib_mysql_len);

const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
const string SAFE_GENERATE_PATH = writeStringToTempFile(SAFE_GENERATE_CONTENT);
const string GLOBAL_TYPE_PATH = writeStringToTempFile(GLOBAL_TYPE_CONTENT);
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutate.h"
#include "../postgres/custom_mutator/mutator_utils.hh"

#include "../postgres/include/pqsql_init_lib.h"
#include "../postgres/include/safe_generate_type.h"
#include "../postgres/include/global_data_lib_pqsql.h"

const string INIT_LIB_CONTENT((const char *) pqsql_init_lib, pqsql_init_lib_len);
const string SAFE_GENERATE_CONTENT((const char *) safe_generate_type, safe_generate_type_len);
const string GLOBAL_TYPE_CONTENT((const char *) global_data_lib_pqsql, global_data_lib_pqsql_len);

const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
const string SAFE_GENERATE_PATH = writeStringToTempFile(SAFE_GENERATE_CONTENT);
const string GLOBAL_TYPE_PATH = writeStringToTempFile(GLOBAL_TYPE_CONTENT);
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/custom_mutator/mutator_utils.hh"

#include "../sqlite/include/init_lib.h"
#include "../sqlite/include/pragma.h"

const string INIT_LIB_CONTENT((const char *) init_lib, init_lib_len);
const string PRAGMA_CONTENT((const char *) pragma, pragma_len);

const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
const string PRAGMA_PATH = writeStringToTempFile(PRAGMA_CONTENT);

using SqlStmt = Program;

#endif

/* Header that must be present at the beginning of every test case: */

struct MutatorPlusPlus : public Mutator {
  string cur_testcase;            // store the current testcase.

  string orig_testcase;

  // record the mutation results of the testcase 'orig_testcase'.
  vector<string> mutate_result;
  vector<string> mutate_result_split;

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

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)

    this->add_ir_to_library_no_deepcopy(ir_set.back());

#elif defined(SQUIRREL_SQLITE)

    this->add_to_library(ir_set.back());
    deep_delete(ir_set.back());

#endif
    
    return ;    
  }
};

char * g_libary_path = NULL;

vector<string> splitTestcase(const string & testcase) {
  auto stmts = splitlines(testcase);
  
  for (int i = 1; i < stmts.size(); ++ i) {
    stmts[i] = stmts[i - 1] + "\n" + stmts[i];
  }

  return stmts;
}

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)

static void do_libary_initialize(Mutator & g_mutator){
  g_mutator.init(INIT_LIB_PATH);  
  g_mutator.init_data_library(GLOBAL_TYPE_PATH);
  g_mutator.init_safe_generate_type(SAFE_GENERATE_PATH);
  
  cout << "init_lib done" << endl;
}

#elif defined(SQUIRREL_SQLITE)

static void do_libary_initialize(Mutator & g_mutator){
  g_mutator.init(INIT_LIB_PATH);
  
  cout << "init_lib done" << endl;
}

#endif 

extern "C" void *afl_custom_init(void *afl) {
  MutatorPlusPlus * mutator = new MutatorPlusPlus;

  do_libary_initialize(*mutator);

  return (void *) mutator;
}

string get_parsable_part(const string & testcase) {
  // ??? a extra situation:
  // the testcase cannot pass the parser.

  // how to handle?

  // the following is my answer.

  vector<string> stmts = splitlines(testcase);

  static const int LIMIT = 10;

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

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)    
    if (mutator->validate(ir)) {
      auto new_case = ir->to_string();
      mutator->mutate_result.push_back(new_case);
    }
#elif defined(SQUIRREL_SQLITE)
    auto new_case = mutator->validate(ir);
    if (new_case != "") {
      mutator->mutate_result.push_back(new_case);
    }
#endif

    deep_delete(ir);
  }

  mutator->mutate_result_split.clear();

  for (const auto & stmts : mutator->mutate_result) {
    auto testcase_split = splitTestcase(stmts);
    mutator->mutate_result_split.insert(mutator->mutate_result_split.end(),
					testcase_split.begin(),
					testcase_split.end());
  }

  sort(mutator->mutate_result_split.begin(),
       mutator->mutate_result_split.end(),
       [](const string & x, const string & y) {
	 return x.size() < y.size();
       });
}

extern "C" unsigned int afl_custom_fuzz_count(MutatorPlusPlus *data, const unsigned char *buf, size_t buf_size) {
  string testcase(string((char*) buf, buf_size).c_str());

  if (data->orig_testcase != testcase) {
    // has mutated.
    // use the previous result.

    data->add_testcase(testcase);
    data->orig_testcase = testcase;
    
    data->mutate_result.clear();
    data->mutate_result_split.clear();
    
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

    data->add_testcase(testcase);
    data->orig_testcase = testcase;
    
    data->mutate_result.clear();
    data->mutate_result_split.clear();
    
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

/* Gets called afterwards */
extern "C" void afl_custom_deinit(MutatorPlusPlus * data) {
  delete data;
}

std::string writeStringToTempFile(const std::string& str) {
    char filename[] = "/tmp/tempfileXXXXXX";  // Template for the temporary filename
    int fd = mkstemp(filename);  // Create the temporary file
    if (fd == -1) {
        std::cerr << "Failed to create a temporary file." << std::endl;
        exit(1);
    }

    std::ofstream file(filename);  // Open the file for writing
    if (!file.is_open()) {
        std::cerr << "Failed to open the temporary file." << std::endl;
        close(fd);
        exit(1);
    }

    file << str;  // Write the string to the file
    file.close();

    return std::string(filename);
}

string get_parsable_part(const string & testcase) {
  // ??? a extra situation:
  // the testcase cannot pass the parser.

  // how to handle?

  // the following is my answer.

  vector<string> stmts = splitlines(testcase);

  static const int LIMIT = 10;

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
    Program * program = parser(testcase_fix + "\n" + stmt);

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
