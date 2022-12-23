#ifndef SQLSIM_INTERFACE_HH
#define SQLSIM_INTERFACE_HH

#include <vector>
#include <string>

struct Metadata;
void get_db_status(void *client, Metadata *result);
std::vector<std::string>
split_testcase_dynamic(void * client, std::vector<std::string> const & whole_testcase_statements,
		       int timeout_ms = -1);

#endif