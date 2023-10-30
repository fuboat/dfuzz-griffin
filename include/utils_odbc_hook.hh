#include "utils_odbc.hh"
#include "utils_timeout.hh"
#include "mapping_utils.hh"

#include <functional>

namespace UtilsODBC {

struct ClientHookFunction : Client {

    using map_t = std::unordered_map<std::string, std::string>;

    Client * m_client;
    MappingUtil m_mapping;

    ClientHookFunction(Client * client, map_t const& funcName2hookFuncName);

    virtual void execute_stmt(std::string const &stmt, std::string &errmsg,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false) override;

    virtual void execute_stmt(std::string const &stmt,
                              std::vector<string> &errmsgs,
                              std::vector<string> &states,
                              std::vector<int> &ierrors,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false) override;

    virtual void get_metadata_status(Metadata &metadata,
                             std::string const &meta_query_str) override;
};

}  // namespace UtilsODBC