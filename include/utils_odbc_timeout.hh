#include "utils_odbc.hh"
#include "utils_timeout.hh"

#include <functional>

namespace UtilsODBC {

struct ClientWithTimeoutAutoRebuild : Client {

    std::function<Client*(void)> m_create_client;
    std::shared_ptr<MultiprocessWithTimeout> m_process;

    int m_wait_time_ms;

    ClientWithTimeoutAutoRebuild(std::function<Client*(void)> const & create_client);

    void init_process();
    void setTimeoutMs(int ms);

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