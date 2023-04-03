#ifndef SQLSIM_UTILS_HH
#define SQLSIM_UTILS_HH
#include <vector>
#include <string>
#include <fstream>
#include <sstream>
#include <functional>
#include <unordered_map>

std::vector<std::string>
split_testcase_dynamic_with_record(std::string const &testcase);
bool split_testcase_dynamic_with_timeout(std::string const &testcase,
                                         std::vector<std::string> &result);

std::string getfilecontent(std::string const &filename);

bool run_function_with_timeout(const std::function<void(void)> &func, int ms);
bool run_function_in_fork_with_timeout(const std::function<void(void)> &func, int ms);
bool run_function_in_thread_with_timeout(std::function<void(void)> const & func, int ms);

std::string all_to_upper(std::string stmt);

std::string all_to_lower(std::string stmt);

void split_statements_simple(const std::string &stmts,
                             std::vector<std::string> &result,
                             char split_char = ';');

void split_statements_simple(const char *begin, const char *end,
                             std::vector<std::string> &result,
                             char split_char = ';');

void split_statements_simple(const std::string &stmts,
                             std::vector<std::string> &result,
                             std::string const &split_word);

void split_statements_smart(std::string const &stmts,
                            std::vector<std::string> &result,
                            int max_semicolon_count = 10);

void split_statements_smart_v0(std::string const &stmts,
                               std::vector<std::string> &result,
                               int max_semicolon_count = 10);

std::string remove_char_all(const std::string & stmts, char char_to_remove = '\0');
int count_sub_str(const std::string & S, const std::string & T);

std::vector<std::string> split_string_by_w(const std::string & str);
std::string concat_string(std::vector<std::string> & str_vec);

void mapping_stmt(const std::string &stmts,
                  const std::unordered_map<int, int> &mapping_orig,
                  std::string &result);

void my_system(const char * command);

#endif
