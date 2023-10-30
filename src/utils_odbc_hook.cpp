#include "../include/utils_odbc.hh"
#include "../include/utils_odbc_hook.hh"

namespace UtilsODBC {

ClientHookFunction::ClientHookFunction(Client* client,
                                       map_t const& funcName2hookFuncName)
    : m_client(client), m_mapping(funcName2hookFuncName) {
}

void ClientHookFunction::execute_stmt(std::string const &stmt,
                                      std::string &errmsg,
                                      std::vector<std::string> &query_result,
                                      boost::xpressive::sregex *blacklist,
                                      boost::xpressive::sregex *whitelist,
                                      bool ignore_result) {
    return m_client->execute_stmt(m_mapping.mapping_stmt(stmt), errmsg,
                                  query_result, blacklist, whitelist,
                                  ignore_result);
}

void ClientHookFunction::execute_stmt(std::string const &stmt,
                              std::vector<string> &errmsgs,
                              std::vector<string> &states,
                              std::vector<int> &ierrors,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false) {
    return m_client->execute_stmt(m_mapping.mapping_stmt(stmt), errmsgs, states,
                                  ierrors, query_result, blacklist, whitelist,
                                  ignore_result);
}

} // namespace UtilsODBC