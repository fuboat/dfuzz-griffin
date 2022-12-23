#ifndef LOW_UP_MARK_HH
#define LOW_UP_MARK_HH

#include <set>
#include <vector>

#include "../include/metadata.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"

void low_up_mark_testcase(std::vector<std::string> const &testcase_orig,
                          std::vector<Metadata> const &metadata_add,
                          std::vector<Metadata> const &metadata_del,
                          std::vector<Metadata> const &metadata_use,
                          std::vector<std::string> &result);

#endif
