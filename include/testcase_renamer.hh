#ifndef TESTCASE_RENAMER_HH
#define TESTCASE_RENAMER_HH
#include "../include/metadata.hh"

#include <vector>
#include <string>
#include <map>
#include <set>

std::string random_token(const int len);
void stmt_renamer(Metadata const& pre, std::string const& stmt,
                  std::string& result,
                  std::map<std::string, std::string>& mapping);
void testcase_renamer(Metadata const& pre,
                      std::vector<std::string> const& testcase,
                      std::vector<std::string>& results);
void stmt_renamer(std::set<std::string> const& used_low_tokens,
                  std::string const& stmt, std::string& result,
                  std::map<std::string, std::string>& mapping);
void testcase_renamer(std::set<std::string> const& used_low_tokens,
                      std::vector<std::string> const& testcase,
                      std::vector<std::string>& results);
void testcase_renamer(std::vector<std::string> const& testcases_lowtk_uppkw,
                      std::vector<std::string>& results);
#endif