#ifndef UTILS_COVERAGE_OF_ERRMSG_HH
#define UTILS_COVERAGE_OF_ERRMSG_HH

#include <string>
#include <vector>

struct DBMSMsgInst
{

    DBMSMsgInst(std::string const &testcase_content, int map_size);

    std::vector<std::string> msg_to_inst_names(std::string const &msg);
    std::vector<int> msg_to_inst_ids(std::string const &msg);

    std::string m_testcase_content;
    std::string m_testcase_content_low;
    int m_map_size;
};

#endif