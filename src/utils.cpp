#include "../include/utils.hh"
#include "sqlite3.h"
#include <cstdlib>
#include <set>
#include <vector>
#include <iostream>
#include <map>
#include <unordered_map>
#include <algorithm>
#include <cassert>
#include "../include/sqlsim_utils.hh"
#include "../include/debug_helper.hh"
#include <sys/wait.h>
#include <sys/time.h>
#include <sys/prctl.h>

#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/version.hpp>
#include <boost/serialization/vector.hpp>

#include <string>
#include <vector>
#include <unordered_map>
#include <functional>
#include <thread>
#include <future>

// unsigned char __afl_area_ptr[1];
// unsigned int __afl_map_size = 1;

thread_local static std::unordered_map<std::string, std::vector<std::string> > testcase_split_result;

#if 0
std::vector<std::string>
split_testcase_dynamic_with_record(std::string const & testcase) {
  auto it = testcase_split_result.find(testcase);

  if (it != testcase_split_result.end()) {
    return it->second;
  } else {
    split_testcase_dynamic_with_timeout(testcase, testcase_split_result[testcase]);

    return testcase_split_result[testcase];
  }
}
#endif

static string vector2string(vector<string> const & vec) {
  std::stringstream ofs;

  do {
    boost::archive::text_oarchive oa(ofs);
    oa << vec;

    // make sure the oa object destruct.
  } while(0);

  return ofs.str();
}

static vector<string> string2vector(string const & str) {

  vector<string> result;

  std::stringstream ifs(str);

  do {
    boost::archive::text_iarchive ia(ifs);
    ia >> result;

    // make sure the ia object destruct.
  } while (0);

  return result;
}

#if 0
bool split_testcase_dynamic_with_timeout(std::string const &testcase,
                                         std::vector<std::string> &result)
{

  static persistence_kvtree t("/tmp/split.db");

  string const & key = testcase;
  string value;

  {

    if (t.persistence_kv_get(key, value)) {
      
      if (value == "") {
        // timeout in the past.
        return true;
      } else {
        result = string2vector(value);
        return false;
      }

    }
  }

  // no result?
  // need to calc.

  makesure_server_normal();

  auto func = [&]()
  {
    persistence_kvtree t("/tmp/split.db");

    vector<string> testcase_splited;

    SQLSIM_DEBUG_VAR("start split process.");

    testcase_splited = split_testcase_dynamic(key);

    SQLSIM_DEBUG_VAR(testcase_splited);

    value = vector2string(testcase_splited);
    t.persistence_kv_set(key, value);
  };

  bool timeout = run_function_in_fork_with_timeout(func, 1000);

  SQLSIM_DEBUG_VAR(timeout);

  t.persistence_kv_set(key, "");

  if (timeout) {
    // timeout: set value = "";

    t.persistence_kv_set(key, "");

    return true;

  } else {
    return split_testcase_dynamic_with_timeout(testcase, result);
  }
}
#endif

std::string getfilecontent(std::string const & filename) {
  std::ifstream in(filename);
  std::ostringstream sstr;
  sstr << in.rdbuf();
  return sstr.str();  
}

thread_local static vector<string> type_to_string_vec;
thread_local static unordered_map<string, type_t> string_to_type_map;

thread_local static vector<string> name_to_string_vec;
thread_local static unordered_map<string, name_t> string_to_name_map;

string all_to_upper(string stmt) {
  for (auto & c : stmt) c = toupper(c);
  return stmt;
}

string all_to_lower(string stmt) {
  for (auto & c : stmt) c = tolower(c);
  return stmt;
}


string type_to_string(const type_t &type_inst) {

  if (0 <= type_inst && type_inst < (type_t) type_to_string_vec.size()) {
    return type_to_string_vec[type_inst];
  } else {
    return "";
  }
}

type_t string_to_type(const string & type_str_orig, bool create_when_not_exist) {

  if (type_str_orig == "") return -1;

  string type_str = all_to_upper(type_str_orig);

  for (int i = 0; i < (int) type_str.size(); ++ i) {
    if ('0' <= type_str[i] && type_str[i] <= '9') {
      type_str.resize(i);
      break;
    }
  }
  
  if (!string_to_type_map.count(type_str)) {
    
    if (!create_when_not_exist) return -1;
    
    string_to_type_map[type_str] = type_to_string_vec.size();
    type_to_string_vec.push_back(type_str);
  }
  
  return string_to_type_map[type_str];
}

int get_name_token_size() {
  return name_to_string_vec.size();
}

string name_to_string(const name_t &name_inst, bool create_when_not_exist) {

  // SQLSIM_DEBUG_VAR(name_inst);
  
  if (0 <= name_inst && name_inst < (name_t) name_to_string_vec.size()) {
    return name_to_string_vec[name_inst];
  } else if(name_inst < 0) {
    return "";
  } else if (create_when_not_exist) {
    
    // todo

    thread_local static int string_suffix = 0;
    auto suffix2string = [](int suffix)->string { return "sqlsim" + to_string(string_suffix); };
    
    while (true) {

      if (string_to_name(suffix2string(string_suffix), false) == -1) {
	// unused string.
	// use it.

	string_to_name(suffix2string(string_suffix), true);

	return name_to_string(name_inst, create_when_not_exist);
	
      } else {

	++ string_suffix;
	
      }
      
    }
    
  } else {
    return "";
  }
}

name_t string_to_name(const string & name_str_orig, bool create_when_not_exist) {

  string name_str = all_to_lower(name_str_orig);
  
  if (name_str.empty() || name_str.find("auto") != string::npos) {
    return -1;
  } else {
    if (!string_to_name_map.count(name_str)) {

      if (!create_when_not_exist) return -1;
      
      string_to_name_map[name_str] = name_to_string_vec.size();
      name_to_string_vec.push_back(name_str);
    }

    return string_to_name_map[name_str];
  }
}

bool is_type_valid(const type_t &type_inst) { return 0 <= type_inst && type_inst < (type_t) type_to_string_vec.size(); }
bool is_name_valid(const name_t &name_inst) { return 0 <= name_inst && name_inst < (name_t) name_to_string_vec.size(); }

using DatabaseInfoNormalized =
    pair<multiset<type_t>, multiset<multiset<type_t>>>;

using DatabaseInfoPartNormalized =
    pair<multiset<type_t>, map<type_t, multiset<type_t>>>;

// static regex g_find_tokens("(\\W|^)(\\w+)(?=\\W|$)",
//                            std::regex_constants::ECMAScript |
//                                std::regex_constants::icase);

string concat_string(vector<string> & str_vec) {

  string result;

  for (const auto & str : str_vec) {
    result += str;
  }

  return result;
}

vector<string> split_string_by_w(const string & str) {

  vector<string> result;

  size_t i = 0;
  
  while (i < str.size()) {
    size_t left;

    for (left = i; i < str.size() && (isalnum(str[i]) || str[i] == '_'); ++ i) {
    }

    result.push_back(string(str.data() + left, str.data() + i));
    
    for (left = i; i < str.size() && !(isalnum(str[i]) || str[i] == '_'); ++ i) {
    }

    result.push_back(string(str.data() + left, str.data() + i));
  }

  return result;
}

string to_string(const unordered_map<name_t, name_t> & mapping) {
  string result;
  
  for (const auto & p : mapping) {
    result += "(" + name_to_string(p.first) + " -> " + name_to_string(p.second) + "),";
  }

  return result;
}

string DatabaseInfo::to_string() {

  string result;
  
  for (const auto & type_name : master_info)  {
    
    result += "(" +
      type_to_string(type_name.first) + "," +
      name_to_string(type_name.second) + ")  ";
  }
  
  for (const auto & column_info_ele : column_info) {
    
    const auto & tablename = column_info_ele.first;
    
    for (const auto & type_colname : column_info[tablename]) {
      
      result += "[" +
	name_to_string(tablename) + "," +
	type_to_string(type_colname.first) + "," +
	name_to_string(type_colname.second) + "]  ";
    }
    
  }
  
  return result;
}

DatabaseInfo operator - (const DatabaseInfo & a, const DatabaseInfo & b) {

  DatabaseInfo result = a;

  for (const auto & type_name : b.master_info) {
    result.master_info.erase(type_name);

    if (type_name.first == string_to_type("table")) {
      result.column_info.erase(type_name.second);
    }
  }

  for (const auto & tablename_set_p : b.column_info) {
    const auto & tablename = tablename_set_p.first;
    
    if (result.column_info.count(tablename) != 0) {
      for (const auto & type_colname : tablename_set_p.second) {
	result.column_info[tablename].erase(type_colname);
      }
    }
  }

  return result;
}

DatabaseInfo operator + (const DatabaseInfo & a, const DatabaseInfo & b) {

  DatabaseInfo result = a;

  for (const auto & type_name : b.master_info) {
    result.master_info.insert(type_name);
  }

  for (const auto & tablename_set_p : b.column_info) {
    const auto & tablename = tablename_set_p.first;
    
    for (const auto & type_colname : tablename_set_p.second) {
      result.column_info[tablename].insert(type_colname);
    }
  }  

  return result;
}

void get_part_normalize_meta_data(const DatabaseInfo &info,
                                  DatabaseInfoPartNormalized &result);
void get_normalize_meta_data(const DatabaseInfo &info,
                             DatabaseInfoNormalized &result);
vector<name_t> get_match_table_names(const DatabaseInfoPartNormalized &info,
                                     const multiset<type_t> &columns);

bool reform_type_name_mapping(const set<type_name_p> & map_target,
			      const set<type_name_p> & map_old,
			      unordered_map<name_t, name_t> & mapping) {
  
  multimap<type_t, name_t> map_from_relations(map_target.begin(), map_target.end());

  for (const auto & type_name : map_old) {

    auto it_lb = map_from_relations.lower_bound(type_name.first);
    auto it_ub = map_from_relations.upper_bound(type_name.first);

    if (it_lb == it_ub) {
      return false;
    }
    
    // const auto & it = map_from_relations.find(type_name.first);

    // if (it == map_from_relations.end()) {
    //   return false;
    // }

    vector<type_name_p> matched_type_name_vec(it_lb, it_ub);

    int index_select = rand() % matched_type_name_vec.size();

    auto it = it_lb;

    while (index_select --) {
      ++ it;
    }
    
    mapping[type_name.second] = it->second;
    map_from_relations.erase(it);    
  }
  
  return true;
}

//                          stmt_origin
// (info_use, info_remove) -------------> (info_use, info_add)
//
// try to convert stmt to a statement which can be run after status 'info_target'
//
//              & stmt_final
// info_target --------------> ?

bool reform_sql_stmt(const DatabaseInfo & info_use,
		     const DatabaseInfo & info_target,
		     unordered_map<name_t, name_t> & reform_mapping) {

  DatabaseInfo info_use_rest = info_use;
  DatabaseInfo target_rest = info_target;
  DatabaseInfoPartNormalized info_part_normal;

  get_part_normalize_meta_data(target_rest, info_part_normal);

  for (const auto & tablename_column_set : info_use_rest.column_info) {

    multiset<type_t> column_types;

    for (const auto & type_colname : tablename_column_set.second) {
      column_types.insert(type_colname.first);
    }
    
    auto match_tablename_set = get_match_table_names(info_part_normal, column_types);

    if (match_tablename_set.empty()) {
      return false;
    }

    name_t tablename_mapping = match_tablename_set[rand() % match_tablename_set.size()];

    reform_mapping[tablename_column_set.first] = tablename_mapping;

    info_use_rest.master_info.erase(make_pair(string_to_type("table"), tablename_column_set.first));
    target_rest.master_info.erase(make_pair(string_to_type("table"), tablename_mapping));
    
    if (!reform_type_name_mapping(target_rest.column_info[tablename_mapping],
				  tablename_column_set.second,
				  reform_mapping)) {
      return false;
    }
    
    // info_part_normal.second.erase(tablename_mapping);
    // target_rest.column_info.erase(tablename_mapping);
  }

  reform_type_name_mapping(target_rest.master_info, info_use_rest.master_info, reform_mapping);
    
  return true;
}

void get_info_tokens(const DatabaseInfo & info, set<name_t> & token_set);
vector<name_t> get_new_token_names(const set<name_t> & token_used, int n = 1);

bool reform_sql_stmt(const DatabaseInfo & info_use,
		     const DatabaseInfo & info_add,
		     const DatabaseInfo & info_target,
		     unordered_map<name_t, name_t> & reform_mapping) {

  if (!reform_sql_stmt(info_use, info_target, reform_mapping)) {
    return false;
  }

  set<name_t> tokens_of_info_add, tokens_of_info_target;
  vector<name_t> new_token_names;
  
  get_info_tokens(info_add, tokens_of_info_add);
  get_info_tokens(info_target, tokens_of_info_target);
  new_token_names = get_new_token_names(tokens_of_info_target, tokens_of_info_add.size()); 

  assert(new_token_names.size() == tokens_of_info_add.size());

  int index = 0;

  for (const auto & old_tokens : tokens_of_info_add) {
    // cerr << "[[[]]]";
    const auto & target_tokens = new_token_names[index ++];
    reform_mapping[old_tokens] = target_tokens;
  }
  
  return true;
}

// static auto all_to_upper = [](string stmt) { for (auto & c : stmt) c = toupper(c); return stmt; };

void get_token_used_as_info(const DatabaseInfo &prev_info, const string &stmts,
                            DatabaseInfo &info_used);

void get_uppercase_mapping(const unordered_map<name_t, name_t> & mapping_orig,
			   unordered_map<name_t, name_t> & mapping) {

  for (const auto & mapping_p : mapping_orig) {
    mapping.insert(make_pair(mapping_p.first, mapping_p.second));
  }
}

void mapping_stmt(const string &stmts, const unordered_map<name_t, name_t> &mapping,
                  string &result);

// Make sure the mapping key is all uppercase.
void mapping_token(const name_t & token,
		   const unordered_map<name_t, name_t> & mapping_all_upper,
		   name_t & token_new) {
  
  auto it = mapping_all_upper.find(token);

  if (it == mapping_all_upper.end()) {
    // not found: do nothing
    token_new = token;
  } else {
    token_new = it->second;
  }
}

// Make sure the mapping key is all uppercase.
name_t mapping_token(const name_t & token,
		     const unordered_map<name_t, name_t> & mapping_all_upper) {
  
  auto it = mapping_all_upper.find(token);

  if (it == mapping_all_upper.end()) {
    // not found: do nothing
    return token;
  } else {
    return it->second;
  }
}

void mapping_databaseinfo(const DatabaseInfo & info,
			  const unordered_map<name_t, name_t> & mapping_orig,
			  DatabaseInfo & result) {

  unordered_map<name_t, name_t> mapping;

  get_uppercase_mapping(mapping_orig, mapping);
  result = DatabaseInfo();

  for (const auto & type_name : info.master_info) {
    result.master_info.insert(make_pair(type_name.first,
					mapping_token(type_name.second, mapping)));
  }

  for (const auto & tablename_column_set : info.column_info) {

    auto tablename_mapped = mapping_token(tablename_column_set.first, mapping);
    
    for (const auto & type_colname : tablename_column_set.second) {
      result.column_info[tablename_mapped].
	insert(make_pair(type_colname.first,
			 mapping_token(type_colname.second,
				       mapping)));
    }
  }  
}

bool reform_sql_stmt(const DatabaseInfo & info_prev,
		     const DatabaseInfo & info_next,
		     const DatabaseInfo & info_target,
		     const string & stmt_orig,
		     string & stmt_target) {

  DatabaseInfo info_used;
  DatabaseInfo info_add = info_next - info_prev;
  unordered_map<name_t, name_t> mapping;

  get_token_used_as_info(info_prev, stmt_orig, info_used);
  if (!reform_sql_stmt(info_used, info_add, info_target, mapping)) {
    return false;
  }

  mapping_stmt(stmt_orig, mapping, stmt_target);

  return true;
}

bool reform_sql_stmt(const DatabaseInfo & info_prev,
		     const DatabaseInfo & info_next,
		     const DatabaseInfo & info_target,
		     const string & stmt_orig,
		     string & stmt_target,
		     DatabaseInfo & info_target_next) {

  DatabaseInfo info_used;
  DatabaseInfo info_add = info_next - info_prev;
  DatabaseInfo info_exc = info_prev - info_next;
  DatabaseInfo info_add_mapped, info_exc_mapped;
  unordered_map<name_t, name_t> mapping;

  // cout << "\ninfo add: " << info_add.to_string();
  
  get_token_used_as_info(info_prev, stmt_orig, info_used);
  if (!reform_sql_stmt(info_used, info_add, info_target, mapping)) {
    return false;
  }

  mapping_databaseinfo(info_add, mapping, info_add_mapped);
  mapping_databaseinfo(info_exc, mapping, info_exc_mapped);  
  mapping_stmt(stmt_orig, mapping, stmt_target);

  // cout << "\ninfo add mapped: " << info_add_mapped.to_string();
  // cout << "\nmapping: " << to_string(mapping);
  // cout << "\nstmt_origin: " << stmt_orig;
  // cout << "\nstmt_target: " << stmt_target;
  
  info_target_next = info_target - info_exc_mapped + info_add_mapped;
  
  return true;
}

// void split_statements(const char * begin, const char * end, vector<string> & result, char split_char = ';') {

//   if (begin == end) {
//     // empty stmts.
    
//     return ;
//   }
  
//   for (const char * it = begin; it < end; ++ it) {
//     if (*it == split_char) {
//       result.push_back(string(begin, it + 1));
//       split_statements(it + 1, end, result, split_char);
//       return ;
//     }
//   }

//   result.push_back(string(begin, end));
// }

/*
void split_statements(const string & stmts, vector<string> & result, char split_char) {
  
  result = split_testcase_dynamic_with_record(stmts);
  
  // return split_statements(stmts.data(), stmts.data() + stmts.size(), result, split_char);
}
*/

void get_normalize_meta_data(const DatabaseInfo & info, DatabaseInfoNormalized & result) {
  
  multiset<type_t> master_info_types;
  multiset<multiset<type_t>> column_info_types;

  for (const auto & type_name : info.master_info) {
    master_info_types.insert(type_name.first);
  }

  for (const auto & tablename_set_t : info.column_info) {

    multiset<type_t> column_types;

    for (const auto & column_type : tablename_set_t.second) {
      column_types.insert(column_type.first);
    }

    if (!column_types.empty()) {
      column_info_types.insert(column_types);
    }
  }
  
  result.first = master_info_types;
  result.second = column_info_types;
}


vector<name_t> get_match_table_names(const DatabaseInfoPartNormalized & info, const multiset<type_t> & columns) {

  vector<name_t> results;
  
  for (const auto & tablename__column_set : info.second) {
    const auto & table_name = tablename__column_set.first;
    const auto & column_set = tablename__column_set.second;

    if (includes(column_set.begin(), column_set.end(), columns.begin(), columns.end())) {
      results.push_back(table_name);
    }
  }

  return results;
}

void get_part_normalize_meta_data(const DatabaseInfo & info, DatabaseInfoPartNormalized & result) {
  
  multiset<type_t> master_info_types;
  map<type_t, multiset<type_t>> column_info_types;

  for (const auto & type_name : info.master_info) {
    master_info_types.insert(type_name.first);
  }

  for (const auto & tablename_set_t : info.column_info) {

    multiset<type_t> column_types;

    for (const auto & column_type : tablename_set_t.second) {
      column_types.insert(column_type.first);
    }

    if (!column_types.empty()) {
      column_info_types[tablename_set_t.first] = column_types;
    }
  }
  
  result.first = master_info_types;
  result.second = column_info_types;
}

// string make_token_regex(const vector<string> & tokens) {

//   if (tokens.empty()) {
//     return "";
//   }
  
//   string regex_str = "";
  
//   for (size_t i = 0; i < tokens.size(); ++ i) {

//     regex_str += tokens[i];

//     if (i + 1 != tokens.size()) {
//       regex_str += "|";
//     }
    
//   }

//   return "(\\W|^)(" + regex_str + ")(?=\\W|$)";
// }

void mapping_stmt(const string &stmts,
                  const unordered_map<name_t, name_t> &mapping_orig,
                  string &result) {
  unordered_map<name_t, name_t> mapping;

  get_uppercase_mapping(mapping_orig, mapping);
  
  auto stmts_split = split_string_by_w(stmts);
  
  for (auto & token_str : stmts_split) {
    auto it = mapping.find(string_to_name(token_str, false));
    if (it != mapping.end()) {
      token_str = name_to_string(it->second, true);
    }
  }

  // SQLSIM_DEBUG_VAR(stmts_split);  
  
  result = concat_string(stmts_split);
}

// void mapping_stmt_regex(const string & stmts, const unordered_map<string, string> & mapping_orig, string & result) {
  
//   vector<string> tokens;
//   unordered_map<string, string> mapping;

//   get_uppercase_mapping(mapping_orig, mapping);

//   for (const auto & p : mapping) {
//     tokens.push_back(p.first);
//   }
  
//   // regex find_tokens(make_token_regex(tokens), std::regex_constants::ECMAScript | std::regex_constants::icase);

//   // cout << "\ntoken match regex: " << make_token_regex(tokens);
  
//   result = stack_overflow_22617209::regex_replace(stmts, g_find_tokens,
//                                                   [&](const smatch &m) {
// 						    // cerr << "[" << m.str()  << "]";
						    
// 						    if (m.size() == 3 && mapping.count(all_to_upper(m.str(2)))) { // match success
// 						      return m.str(1) + mapping.at(all_to_upper(m.str(2)));
// 						    } else {
// 						      return m.str();
// 						    }
// 						  });
// }

void get_info_tokens(const DatabaseInfo & info, set<name_t> & token_set) {

  vector<name_t> tokens;

  for (const auto & type_name : info.master_info) {
    tokens.push_back(type_name.second);
  }

  for (const auto & tablename_column_set : info.column_info) {
    for (const auto & type_colname : tablename_column_set.second) {
      tokens.push_back(type_colname.second);
    }
  }

  token_set.insert(tokens.begin(), tokens.end());
  
}

void get_token_used(const DatabaseInfo & prev_info, const string & stmts, set<name_t> & token_used) {

  vector<name_t> tokens;

  for (const auto & type_name : prev_info.master_info) {
    tokens.push_back(type_name.second);
  }

  for (const auto & tablename_column_set : prev_info.column_info) {
    for (const auto & type_colname : tablename_column_set.second) {
      tokens.push_back(type_colname.second);
    }
  }

  set<name_t> all_tokens(tokens.begin(), tokens.end());

  // TODO: when name_t is integer type
  
  vector<string> tokens_str_in_stmt = split_string_by_w(stmts);

  for (const auto & token_str : tokens_str_in_stmt) {

    name_t token = string_to_name(token_str, false);
    
    if (all_tokens.count(token)) {
      token_used.insert(token);
    }
  }
}

// void get_token_used_regex(const DatabaseInfo & prev_info, const string & stmts, set<name_t> & token_used) {

//   vector<name_t> tokens;

//   for (const auto & type_name : prev_info.master_info) {
//     tokens.push_back(type_name.second);
//   }

//   for (const auto & tablename_column_set : prev_info.column_info) {
//     for (const auto & type_colname : tablename_column_set.second) {
//       tokens.push_back(type_colname.second);
//     }
//   }

//   set<name_t> all_tokens(tokens.begin(), tokens.end());
  
//   // regex find_tokens(make_token_regex(tokens), std::regex_constants::ECMAScript | std::regex_constants::icase);
//   // cout << make_token_regex(tokens) << " ";

//   stack_overflow_22617209::regex_replace(stmts, g_find_tokens,
// 					 [&](const smatch & m){
// 					   if (all_tokens.count(m.str(2))) {
// 					     token_used.insert(m.str(2));
// 					   }
// 					   return m.str(2);
// 					 });
// }

vector<name_t> get_new_token_names(const set<name_t> & token_used, int n) {

  // TODO
  
  vector<name_t> result;

  int id = -1;
  for (int i = 0; i < n; ++ i) {
    for (++ id; ; ++ id) {
      while (!is_name_valid(id)) {
	name_t id_new = string_to_name("sqlsim" + to_string(id), true);
	assert(id_new == id);
      }
      
      if (token_used.count(id) == 0)  {
	result.push_back(id);
	
	break;
      }
    }
  }

  return result;
}

void get_token_used_as_info(const DatabaseInfo & prev_info, const string & stmts, DatabaseInfo & info_used) {
  
  set<name_t> tokens;
  
  get_token_used(prev_info, stmts, tokens);

  /*
      cout << "\n";

      cout << "token used: ";

      for (const auto & token : tokens) {
        cout << "[" << token << "], ";
      }

      cout << "\n";
  */

  for (const auto & type_name : prev_info.master_info) {    
    if (tokens.count(type_name.second)) {
      // cerr << "[" << type_name.second << "]\n";      
      info_used.master_info.insert(type_name);
    }
  }

  for (const auto & tablename_column_set : prev_info.column_info) {
    for (const auto & type_colname : tablename_column_set.second) {
      if (tokens.count(type_colname.second)) {
	info_used.column_info[tablename_column_set.first].insert(type_colname);
      }
    }
  }
}

void mutate_testcase_static(const vector<string> & testcase1_pruned,
			    const vector<string> & testcase2_pruned,
			    const vector<DatabaseInfo> & testcase1_infos,
			    const vector<DatabaseInfo> & testcase2_infos,			    
			    vector<string> & result) {

  DatabaseInfo info_target;
  
  int i1 = 0, i2 = 0;
  
  while (true) {
    
    // choose info_prev, stmt, info_next from testcase1 or testcase2.
    
    if (i1 >= testcase1_pruned.size() && i2 >= testcase2_pruned.size()) {
      break;
    }

    DatabaseInfo info_prev, info_next;
    string stmt_orig;
    
    if (i1 < testcase1_pruned.size() && (i2 >= testcase2_pruned.size() || rand() % 2 == 0)) {
      // choose i1: i1 is not empty and i2 is already empty or rand() % 2 == 0.
      info_prev = testcase1_infos[i1];
      stmt_orig = testcase1_pruned[i1];
      info_next = testcase1_infos[i1 + 1];
      ++ i1;
    } else {
      info_prev = testcase2_infos[i2];
      stmt_orig = testcase2_pruned[i2];
      info_next = testcase2_infos[i2 + 1];
      ++ i2;
    }

    DatabaseInfo info_target_next;
    string stmt_target;
    
    reform_sql_stmt(info_prev, info_next, info_target, stmt_orig, stmt_target, info_target_next);
    
    result.push_back(stmt_target);
    
    info_target = info_target_next;

    // cout << "\nstatement:" << stmt_target;

    // cout << "\ncurrent info:" << info_target.to_string();    
  }

  // cout << "END:\n" << info_target.to_string();
}

// deprecated

/*
void mutate_testcase_static(const vector<string> & testcase1_pruned,
			    const vector<string> & testcase2_pruned,
			    const vector<DatabaseInfo> & testcase1_infos,
			    const vector<DatabaseInfo> & testcase2_infos,			    
			    vector<string> & result);

void prune_testcase(const vector<string> & testcase_orig,
		    vector<string> & testcase_pruned,
		    vector<DatabaseInfo> & testcase_info) {

  testcase_pruned.clear();
  testcase_info.clear();

  // void * db = create_client();
  void * db;
  create_client_new(db);
  
  for (const auto & stmt : testcase_orig) {

    DatabaseInfo info_prev;

    get_db_status(db, &info_prev);
    run_one_statement(db, stmt);

    testcase_info.push_back(info_prev);      
    testcase_pruned.push_back(stmt);
  }

  DatabaseInfo info_final;

  get_db_status(db, &info_final);
  testcase_info.push_back(info_final);

  delete_client_new(db);

  assert(testcase_pruned.size() + 1 == testcase_info.size());
}

void prune_testcase_delta(const vector<string> & testcase_orig,
			  vector<string> & testcase_pruned,
			  vector<DatabaseInfo> & infos_use,
			  vector<DatabaseInfo> & infos_add,
			  vector<DatabaseInfo> & infos_del) {

  vector<DatabaseInfo> testcase_info;

  prune_testcase(testcase_orig, testcase_pruned, testcase_info);

  for (int i = 0; i < (int) testcase_pruned.size(); ++ i) {

    DatabaseInfo info_use;
    DatabaseInfo info_add;
    DatabaseInfo info_del;
    const DatabaseInfo & info_prev = testcase_info[i];
    const DatabaseInfo & info_next = testcase_info[i + 1];
    const string & stmt_orig = testcase_pruned[i];

    get_token_used_as_info(info_prev, stmt_orig, info_use);
    info_add = info_next - info_prev;
    info_del = info_prev - info_next;

    infos_use.push_back(info_use);
    infos_add.push_back(info_add);
    infos_del.push_back(info_del);
  }
  
}


void mutate_testcase_dynamic(const vector<string> & testcase1_pruned,
			     const vector<string> & testcase2_pruned,
			     const vector<DatabaseInfo> & testcase1_infos,
			     const vector<DatabaseInfo> & testcase2_infos,			    
			     vector<string> & result) {

  void * db;

  create_client_new_force(db);
  // void * db = create_client();
    
  int i1 = 0, i2 = 0;
  
  while (true) {
    
    // choose info_prev, stmt, info_next from testcase1 or testcase2.
    
    if (i1 >= testcase1_pruned.size() && i2 >= testcase2_pruned.size()) {
      break;
    }

    DatabaseInfo info_prev, info_next;
    string stmt_orig;
    
    if (i1 < testcase1_pruned.size() &&
	(i2 >= testcase2_pruned.size() || rand() % 2 == 0)) {
      // choose i1:
      // i1 is not empty and i2 is already empty or rand() % 2 == 0.
      info_prev = testcase1_infos[i1];
      stmt_orig = testcase1_pruned[i1];
      info_next = testcase1_infos[i1 + 1];
      ++ i1;
    } else {
      info_prev = testcase2_infos[i2];
      stmt_orig = testcase2_pruned[i2];
      info_next = testcase2_infos[i2 + 1];
      ++ i2;
    }

    DatabaseInfo info_target;
    string stmt_target;

    get_db_status(db, &info_target);
    
    reform_sql_stmt(info_prev, info_next, info_target, stmt_orig, stmt_target);

    run_one_statement(db, stmt_target.data());    
    result.push_back(stmt_target);
    
    // cout << "\nstatement:" << stmt_target;

    // cout << "\ncurrent info:" << info_target.to_string();    
  }

  // cout << "END:\n" << info_target.to_string();

  // delete_client(db);
  delete_client_new(db);
}
*/

bool run_function_with_timeout(const std::function<void(void)> & func, int ms) {

  thread it(func);

  auto future = std::async(std::launch::async, &std::thread::join, &it);

  if (future.wait_for(std::chrono::milliseconds(ms)) == std::future_status::timeout) {
    cerr << "timeout...";
    return false;
  } else {
    return true;
  }

}

thread_local static pid_t child_pid;
thread_local static int child_timeout;

static void alarm_handler(int) {

  if (child_pid > 0) {
    child_timeout = 1;
    kill(child_pid, SIGKILL);
  }
  
}

static void foo (int bar)
{
}

// If timeout, return true.
// otherwise, return false.
bool run_function_in_fork_with_timeout(const std::function<void(void)> & func, int ms) {

  SQLSIM_DEBUG_VAR("START FORK");

  pid_t pid = fork();

  if (pid == -1) {
    return true;
  }

  if (pid == 0) {

    if (getenv("SQLSIM_DEBUG") != NULL) {
      fprintf(stderr, "... setsid() ...\n");
    }
    setsid();

    int i;
    // for (i = 0; i < 10; ++ i)
    //   close(i);

    for(int i = 1; i <=31 ; i++)
    {
      // TODO
      // if (getenv("SQLSIM_DEBUG") != NULL) {
      //   fprintf(stderr, "signal(%d)\n", i);
      // }
      signal(i,foo);
    }

    // TODO

    func();
    fprintf(stderr, "function finished.\n");
    for (i = 0; i < 10; ++ i)
      close(i);
    kill(getpid(), SIGKILL);
    assert(false);
  } else {

    thread_local static struct itimerval it;

    it.it_value.tv_sec = ms / 1000;
    it.it_value.tv_usec = ms % 1000 * 1000;

    child_pid = pid;
    child_timeout = 0;
    auto old = signal(SIGALRM, alarm_handler);

    // start clock
    setitimer(ITIMER_REAL, &it, NULL);

    int state;

    SQLSIM_DEBUG_VAR("I'm waiting");

    // wait child process end or timeout
    waitpid(pid, &state, 0);

    it.it_value.tv_sec = 0;
    it.it_value.tv_usec = 0;

    // reset clock
    setitimer(ITIMER_REAL, &it, NULL);

    bool is_timeout = child_timeout;

    child_pid = 0;
    child_timeout = 0;
    signal(SIGALRM, old);

    return is_timeout;
  }
}

bool run_function_in_thread_with_timeout(std::function<void(void)> const & func, int ms) {

    if (getenv("SQLSIM_DEBUG") != NULL) {
        std::cerr << "task start (time limit: " << ms << "ms)." << std::endl;
    }

    thread_local static std::vector<std::thread> threads;
    thread_local static std::vector<std::future<void> > futures;

    threads.push_back(std::thread(func));
    futures.push_back(std::async(std::launch::async, &std::thread::join, &threads.back()));

    if (getenv("SQLSIM_DEBUG") != NULL) {
        std::cerr << "future object struct." << std::endl;
    }

    if (futures.back().wait_for(std::chrono::milliseconds(ms)) == std::future_status::timeout) {
        // timeout.
        // client status / server status broken.
        // end this process.

        if (getenv("SQLSIM_DEBUG") != NULL) {
            std::cerr << "task timeout ("<< ms << "ms)." << std::endl;
        }

        // threads.back().detach();

        if (getenv("SQLSIM_DEBUG") != NULL) {
            std::cerr << "thread detach finished."<< std::endl;
        }
        
        return true;
    }
    else {
        // do nothing.

        if (getenv("SQLSIM_DEBUG") != NULL) {
            std::cerr << "task not timeout." << std::endl;
        }

        return false;
    }
}

std::string remove_char_all(const std::string & stmts, char char_to_remove) {

  string result;

  for (char c : stmts) {
    if (c != char_to_remove) {
      result.push_back(c);
    }
  }

  return result;

}

int count_sub_str(const std::string & S, const std::string & T) {

  size_t p = 0;
  int ret = 0;

  while (true)
  {
    p = S.find(T, p);

    if (p != string::npos) {
      ++ ret;
      p += T.size();
    } else {
      break;
    }
  }
  
  return ret;
}

void split_statements_smart_v0(string const & stmts, vector<string> & result, int max_semicolon_count) {

  // first step: split by ';'

  vector<string> stmt_by_semi;

  split_statements_simple(stmts, stmt_by_semi);

  // second step: pair END; for each BEGIN (no semicolon).

  for (int i = 0; i < (int) stmt_by_semi.size(); ++ i) {

    string stmt_to_insert;

    int c_begin = 0, c_end = 0, j, pair_success = 0;
    for (j = i; j < (int) stmt_by_semi.size() && j < i + max_semicolon_count; ++ j) {
      c_begin += count_sub_str(all_to_upper(stmt_by_semi[j]), "BEGIN");
      c_end += count_sub_str(all_to_upper(stmt_by_semi[j]), "END;");
      stmt_to_insert.append(stmt_by_semi[j]);

      if (c_begin <= c_end) {
        i = j;
        pair_success = 1;
        break;
      }
    }

    if (!pair_success) {
      stmt_to_insert = stmt_by_semi[i];
    }

    result.push_back(stmt_to_insert);
  }

}


void split_statements_smart(string const & stmts, vector<string> & result, int max_semicolon_count) {

  // zero step: split by '\0'?

  vector<std::string> stmts_by_zero;

  split_statements_simple(stmts, stmts_by_zero, '\0');

  if (stmts_by_zero.size() > 1) {
    result.clear();

    for (auto & stmt : stmts_by_zero) {

      if (stmt.size() == 0) continue;
      if (stmt.size() == 1 && stmt.back() == '\0') continue;

      result.push_back(std::move(stmt));
      result.back().pop_back();
    }
  } else {
    // otherwise: split by ';'.

    split_statements_smart_v0(stmts, result, max_semicolon_count);
  }
}

void split_statements_simple(const char * begin, const char * end, vector<string> & result, char split_char) {

  if (begin == end) {
    // empty stmts.
    
    return ;
  }
  
  const char * last_p = begin;

  for (const char * it = begin; it < end; ++ it) {
    if (*it == split_char) {
      result.push_back(string(last_p, it + 1));
      last_p = it + 1;
    }
  }

  result.push_back(string(last_p, end));
}

void split_statements_simple(const string & stmts, vector<string> & result, char split_char) {
  return split_statements_simple(stmts.data(), stmts.data() + stmts.size(), result, split_char);
}

void split_statements_simple(const string & stmts, vector<string> & result, string const & split_word) {

  size_t p = 0;

  result.clear();

  while (true) {
    auto next_p = stmts.find(split_word, p);

    if (next_p == string::npos) {
      result.push_back(std::string(stmts.begin() + p, stmts.end()));
      break;
    }

    next_p += split_word.size();
    result.push_back(std::string(stmts.begin() + p, stmts.begin() + next_p));
    p = next_p;
  }

}

// void my_system(const char * command) {

//   int pid = fork();

//   if (pid == -1) {
//     exit(1);
//   }

//   if (pid == 0) {
    
//     for (int i = 0; i < 4096; ++ i)
//       close(i);

//     for(int i = 1; i <=31 ; i++)
//     {
//       signal(i,foo);
//     }

//     setsid();
    
//     execlp("bash", "bash", "-c", command, NULL);
    
//   } else {

//     int state;

//     waitpid(pid, &state, 0);
    
//   }
// }

int my_fork() {
  int ppid = getpid();
  int pid = fork();

  if (pid == -1) {
    exit(1);
  }

  if (pid == 0) {

    int r = prctl(PR_SET_PDEATHSIG, SIGKILL);

    if (r == -1 || getppid() != ppid) { kill(getpid(), SIGKILL); }

    return 0;
  } else {
    return pid;
  }
}

void my_system(const char * command) {

  int pid = my_fork();

  if (pid == -1) {

    exit(1);
  }

  if (pid == 0) {

    // Intentionally close inherited file descriptors aggressively before
    // exec'ing the shell. This isolates reset/helper subprocesses from the
    // parent's runtime state; do not relax this to preserve flock or other
    // inherited FDs.
    bool is_debug = !!getenv("SQLSIM_DEBUG");
    for (int i = 0; i < 4096; ++ i)
      if ((i == STDOUT_FILENO || i == STDERR_FILENO) && is_debug) {
        //
      } else {
        close(i);
      }

    for(int i = 1; i <=31 ; i++) {
      signal(i,foo);
    }

    execlp("bash", "bash", "-c", command, NULL);
    
  } else {

    int state;

    waitpid(pid, &state, 0);
    
  }
}
