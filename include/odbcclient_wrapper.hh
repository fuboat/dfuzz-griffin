#ifndef ODBCCLIENT_WRAPPER_HH
#define ODBCCLIENT_WRAPPER_HH

#include "../include/utils_odbc.hh"

struct OdbcClientWrapper : UtilsODBC::Client {

    OdbcClientWrapper();

    virtual void execute(std::string const &sql,
                         std::vector<std::string> &result, int &colcount,
                         std::string &errmsg, bool ignore_result = false) = 0;

    virtual void execute_stmt(std::string const &stmt, std::string &errmsg,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false);
    virtual void execute_stmt(std::string const &stmt,
                              std::vector<string> & errmsgs,
                              std::vector<string> & states,
                              std::vector<int> & ierrors,
                              std::vector<std::string> &query_result,
                              boost::xpressive::sregex *blacklist = NULL,
                              boost::xpressive::sregex *whitelist = NULL,
                              bool ignore_result = false);

    virtual void get_metadata_status(Metadata &metadata,
                             std::string const &meta_query_str);

    virtual ~OdbcClientWrapper();
};

#endif
