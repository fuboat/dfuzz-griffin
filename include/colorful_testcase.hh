#include <string>
#include <vector>
#include <unordered_map>

#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"

void mapping_stmt(const std::string& stmts,
                  const std::unordered_map<name_t, std::string>& mapping,
                  std::string& result);

std::string color_statement(std::string const& stmt_orig, Metadata const& add,
                            Metadata const& use, Metadata const& del,
                            std::string const& start_str);

std::string color_testcase(std::vector<std::string> const& testcase,
                           std::vector<Metadata> const& metadata_add,
                           std::vector<Metadata> const& metadata_del,
                           std::vector<Metadata> const& metadata_use,
                           std::vector<string> const& start_strs);