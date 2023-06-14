#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#include <sstream>
#include <cstring>

// #if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || defined(SQUIRREL_POSTGRES))
// #define SQUIRREL_SQLITE
// #endif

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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
	  auto tmp_ir = this->get_ir_from_library((IRTYPE)(sql_type_seq[j]));
	  string cur_sql = tmp_ir->to_string();
	  one_sql += cur_sql + ";\n";
#elif defined(SQUIRREL_SQLITE)
	  // auto tmp_ir = this->get_ir_from_library((IRTYPE)(sql_type_seq[j]));
	  // string cur_sql = tmp_ir->to_string();
	  // one_sql += cur_sql + ";\n";
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")	  
	  one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(sql_type_seq[j])])+";\n";
#endif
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

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    this->add_ir_to_library_no_deepcopy(ir_set.back());
#elif defined(SQUIRREL_SQLITE)
    this->add_to_library(ir_set.back());

    deep_delete(ir_set.back());
    
#endif    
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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
	    bool tmp_res = this->validate(ir_validata);
	    if (tmp_res == false) {
#elif defined(SQUIRREL_SQLITE)
	    string tmp_res = this->validate(ir_validata);
	    if (tmp_res == "") {
#endif
	      if (ir_validata != NULL)
		deep_delete(ir_validata);		
	      return false;
	    } else {
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
	      one_sql = ir_validata->to_string();	      
#elif defined(SQUIRREL_SQLITE)
          one_sql = tmp_res;
#endif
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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
	    auto tmp_ir = this->get_ir_from_library((IRTYPE)(ir_type));
	    string cur_sql = tmp_ir->to_string();
	    one_sql += cur_sql + ";\n";
#elif defined(SQUIRREL_SQLITE)
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")	    
	    one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(ir_type)])+";\n";	    	    
#endif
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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)

	    auto tmp_ir = this->get_ir_from_library((IRTYPE)(ir_type));
	    string cur_sql = split_str[j] + ";\n" + tmp_ir->to_string();
	    one_sql += cur_sql + ";\n";
#elif defined(SQUIRREL_SQLITE)
	    // auto tmp_ir = this->get_ir_from_library((IRTYPE)(ir_type));
	    string cur_sql = split_str[j] + ";\n";
	    one_sql += cur_sql + ";\n";
#define RAND__(a) (a.size()? a[get_rand_int(a.size())]->to_string() : "")
	    one_sql+=RAND__(this->ir_libary_2D_[(IRTYPE)(ir_type)])+";\n";	    
#endif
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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
	this->add_ir_to_library(root);
#elif defined(SQUIRREL_SQLITE)
	this->add_to_library(root);
	// deep_delete(root);

#endif
	
	u32 next_type = -1;
	for (it = ir_set.end() - 1; it != ir_set.begin(); it--)
	  {
	    if (*(it - 1) != NULL)
	      next_type = (*(it - 1))->type_;
	    else
	      next_type = -1;
#if defined(SQUIRREL_MYSQL)	    
	    if ((*it)->type_ == kSimpleStatement &&
#elif defined(SQUIRREL_POSTGRES)
      if ((*it)->type_ == kStmt && next_type != kStmtmulti &&
#elif defined(SQUIRREL_SQLITE)

	    static std::vector<int> accept_types = { kCmdPragma, kCmdReindex, kCmdAnalyze, kCmdAttach, kCmdRelease, kRollbackStatement, kVacuumStatement, kBeginStatement, kCommitStatement, kPrepareStatement, kShowStatement, kSelectStatement, kImportStatement, kCreateStatement, kInsertStatement, kDeleteStatement, kUpdateStatement, kDropStatement, kExecuteStatement, kAlterStatement };
	    
	    if (std::count(accept_types.begin(), accept_types.end(), next_type) &&
#endif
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
#if defined(SQUIRREL_MYSQL)
    vector<int> start_point = {kCreateTableStmt};
#elif defined(SQUIRREL_POSTGRES)
    vector<int> start_point = {kCreatestmt};
#elif defined(SQUIRREL_SQLITE)
    vector<int> start_point = {kCreateStatement};
#endif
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

void do_libary_initialize(Mutator & mutator){

  static bool mutator_initialized = false;
  static Mutator g_mutator;

  if (!mutator_initialized) {

    mutator_initialized = true;

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    g_mutator.init(INIT_LIB_PATH);  
    g_mutator.init_data_library(GLOBAL_TYPE_PATH);
    g_mutator.init_safe_generate_type(SAFE_GENERATE_PATH);

    unlink(INIT_LIB_PATH.data());
    unlink(GLOBAL_TYPE_PATH.data());
    unlink(SAFE_GENERATE_PATH.data());
#elif defined(SQUIRREL_SQLITE)
    g_mutator.init(INIT_LIB_PATH);  

    unlink(INIT_LIB_PATH.data());
    unlink(PRAGMA_PATH.data());
#endif
  }

  mutator = g_mutator;
  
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
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    if (mutator->validate(ir)) {
      auto new_case = ir->to_string();
#elif defined(SQUIRREL_SQLITE)
    auto new_case = mutator->validate(ir);
    if (new_case != "") {
#endif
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

  vector<string> split_str;
  string one_sql;

  split_string((char*) testcase.data(), (char*) ";", split_str);

  int i;
  int stage_max = split_str.size();

  for (i = 0; i < stage_max; i++)
  {
    mutator->mutate_result_split.push_back(mutator->seq_mutate_replace(split_str, i));
    mutator->mutate_result_split.push_back(mutator->seq_mutate_delete(split_str, i));
    mutator->mutate_result_split.push_back(mutator->seq_mutate_insert(split_str, i));
  }
  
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
