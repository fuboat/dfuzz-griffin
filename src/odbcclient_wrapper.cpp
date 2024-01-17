#include "../include/odbcclient_wrapper.hh"
#include "../include/utils_string.hh"

#define SHELL_RED "\033[1;31m"
#define SHELL_GREEN "\033[1;32m"
#define SHELL_RESET "\033[0m"

OdbcClientWrapper::OdbcClientWrapper() {
}

void OdbcClientWrapper::execute_stmt(std::string const &stmt_orig,
                                     std::string &errmsg,
                                     std::vector<std::string> &query_result,
                                     boost::xpressive::sregex *blacklist,
                                     boost::xpressive::sregex *whitelist,
                                     bool ignore_result) {

    std::string stmt = stmt_orig;

    errmsg.clear();
    query_result.clear();

    if (blacklist != NULL && boost::xpressive::regex_search(stmt, *blacklist)) {
        // ignore stmt matching blacklist.
        stmt = boost::xpressive::regex_replace(stmt, *blacklist, " ");
        LOG_(4) << SHELL_RED "modify due to BLACK LIST: " SHELL_RESET
                << UtilsString::string_to_one_line(stmt) << endl;
    }

    if (whitelist != NULL &&
        !boost::xpressive::regex_search(stmt, *whitelist)) {
        // ignore stmt not matching whitelist.
        LOG_(4) << SHELL_RED "ignored due to WHITE LIST." SHELL_RESET << endl;
        return;
    }

    int colcount = 0;
    execute(stmt, query_result, colcount, errmsg, ignore_result);
}

void OdbcClientWrapper::execute_stmt(std::string const &stmt,
                                     std::vector<string> &errmsgs,
                                     std::vector<string> &states,
                                     std::vector<int> &ierrors,
                                     std::vector<std::string> &query_result,
                                     boost::xpressive::sregex *blacklist,
                                     boost::xpressive::sregex *whitelist,
                                     bool ignore_result) {
    
    std::string errmsg;

    execute_stmt(stmt, errmsg, query_result, blacklist, whitelist, ignore_result);

    if (errmsg != "") {
        errmsgs.push_back(std::move(errmsg));
        states.push_back("error");
        ierrors.push_back(1);
    }
}

void OdbcClientWrapper::get_metadata_status(
    Metadata &metadata, std::string const &meta_query_str) {
    
    vector<string> string_vec;
    std::string errmsg;

    int colcount = 0;
    this->execute(meta_query_str, string_vec, colcount, errmsg);

    LOG_(6) << "[OdbcClientWrapper] string_vec: " << string_vec << std::endl;

    if (colcount != 3) {
        LOG_(4) << "MetaQuery failed." << std::endl;
        return;
    }

    metadata.clear();

    for (int i = 0; i + 3 <= (int)string_vec.size(); i += 3) {
        metadata.addMetadataRow(string_to_name(string_vec[i + 2]),
                                string_to_type(string_vec[i + 1]),
                                string_to_name(string_vec[i]));
    }

    LOG_(6) << "[OdbcClientWrapper] metadata: " << metadata.to_string() << std::endl;
}

OdbcClientWrapper::~OdbcClientWrapper() { (void)0; }