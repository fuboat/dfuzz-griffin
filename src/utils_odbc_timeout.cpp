#include "../include/utils_odbc_timeout.hh"
#include "../include/debug_helper.hh"
#include "../include/utils_string.hh"

#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/version.hpp>

#define SHELL_RED "\033[1;31m"
#define SHELL_GREEN "\033[1;32m"
#define SHELL_RESET "\033[0m"

namespace UtilsODBC {

ClientWithTimeoutAutoRebuild::ClientWithTimeoutAutoRebuild(
    std::function<Client*(void)> const& create_client) {
    m_create_client = create_client;
    m_wait_time_ms = 1000;

    init_process();
}

// Define a macro for the try block
#define TRY \
    try {

// Define a macro for the catch block
#define CATCH \
    } catch (const std::exception& e) { \
        std::cerr << "Exception caught at file " << __FILE__ << ", line " << __LINE__ << ": " << e.what() << std::endl; \
        throw e; \
    }

void ClientWithTimeoutAutoRebuild::setTimeoutMs(int ms) {
    this->m_wait_time_ms = ms;
}

void ClientWithTimeoutAutoRebuild::init_process() {
    
    static Client * client;
    auto create_client = this->m_create_client;

    auto init_func = [create_client]()->std::string {
        std::cerr << "init func." << std::endl;

        client = create_client();
        return "";
    };

    auto loop_func = [](std::string in) -> std::string {
        // std::cerr << "loop func." << std::endl;

        std::stringstream str(in);
        std::stringstream outstr;

        boost::archive::text_iarchive inf(str);

        std::string function_name;
        std::string stmt;
        std::string meta_query_str;

        std::string errmsg;
        std::vector<string> errmsgs;
        std::vector<string> states;
        std::vector<int> ierrors;
        std::vector<std::string> query_result;

        bool ignore_result;

        Metadata metadata;

        TRY inf >> function_name; CATCH;

        {
            boost::archive::text_oarchive outf(outstr);

            if (function_name == "execute_stmt_1") {
                inf >> stmt >> ignore_result;
                client->execute_stmt(stmt, errmsg, query_result, NULL, NULL,
                                     ignore_result);
                outf << errmsg << query_result;
                // std::cerr << "execute_stmt_1" << std::endl;

            } else if (function_name == "execute_stmt_2") {
                inf >> stmt >> ignore_result;
                client->execute_stmt(stmt, errmsgs, states, ierrors,
                                     query_result, NULL, NULL, ignore_result);
                outf << errmsgs << states << ierrors << query_result;
                // std::cerr << "execute_stmt_2" << std::endl;

            } else if (function_name == "get_metadata_status") {
                inf >> meta_query_str;
                client->get_metadata_status(metadata, meta_query_str);
                outf << metadata;
                // std::cerr << "get_metadata_status" << std::endl;
            } else {
                // std::cerr << "No suitable function: " << function_name << "..." << std::endl;
            }
        }

        return outstr.str();
    };

    if (m_process) {
        m_process->kill();
    }
    m_process = std::make_shared<MultiprocessWithTimeout>(init_func, loop_func);
    m_process->start_init();

    std::string exe_ret;
    bool is_success;
    std::string reason;

    m_process->wait_with_timeout(m_wait_time_ms, exe_ret, is_success, reason);

    // in: function_name, argument1, argument2, ...
    // out: ret_value, ref argument1, ref argument2, ...
}

void ClientWithTimeoutAutoRebuild::execute_stmt(
    std::string const &stmt_ori, std::string &errmsg,
    std::vector<std::string> &query_result, boost::xpressive::sregex *blacklist,
    boost::xpressive::sregex *whitelist, bool ignore_result) try {

    std::string stmt = stmt_ori;
    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
        LOG_(4) << SHELL_RED "modify due to BLACK LIST: " SHELL_RESET
                << UtilsString::string_to_one_line(stmt) << endl;
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        return;
    }

    std::stringstream outstr;
    {
        boost::archive::text_oarchive outf(outstr);
        outf << std::string("execute_stmt_1") << stmt << ignore_result;
    }

    m_process->start_loop(outstr.str());

    std::string exe_ret;
    bool is_success;
    std::string reason;

    m_process->wait_with_timeout(m_wait_time_ms, exe_ret, is_success, reason);

    std::stringstream instr(exe_ret);
    boost::archive::text_iarchive inf(instr);
    
    inf >> errmsg >> query_result;
} catch(...) {
    init_process();
}

void ClientWithTimeoutAutoRebuild::execute_stmt(
    std::string const &stmt_ori, std::vector<string> &errmsgs,
    std::vector<string> &states, std::vector<int> &ierrors,
    std::vector<std::string> &query_result, boost::xpressive::sregex *blacklist,
    boost::xpressive::sregex *whitelist, bool ignore_result) try {

    std::string stmt = stmt_ori;
    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
        LOG_(4) << SHELL_RED "modify due to BLACK LIST: " SHELL_RESET
                << UtilsString::string_to_one_line(stmt) << endl;
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        return;
    }

    std::stringstream outstr;

    {
        boost::archive::text_oarchive outf(outstr);
        outf << std::string("execute_stmt_2") << stmt << ignore_result;
    }

    m_process->start_loop(outstr.str());

    std::string exe_ret;
    bool is_success;
    std::string reason;

    m_process->wait_with_timeout(m_wait_time_ms, exe_ret, is_success, reason);

    std::stringstream instr(exe_ret);
    boost::archive::text_iarchive inf(instr);
    
    inf >> errmsgs >> states >> ierrors >> query_result;
} catch(...) {
    init_process();
}

void ClientWithTimeoutAutoRebuild::get_metadata_status(
    Metadata &metadata, std::string const &meta_query_str) try {

    std::stringstream outstr;

    {
        boost::archive::text_oarchive outf(outstr);
        outf << std::string("get_metadata_status") << meta_query_str;
    }

    m_process->start_loop(outstr.str());

    std::string exe_ret;
    bool is_success;
    std::string reason;

    m_process->wait_with_timeout(m_wait_time_ms, exe_ret, is_success, reason);

    std::stringstream instr(exe_ret);
    boost::archive::text_iarchive inf(instr);
    
    inf >> metadata;
} catch(...) {
    init_process();
}

}  // namespace UtilsODBC