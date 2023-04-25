#include "../../include/utils_odbc.hh"

#include <boost/algorithm/string.hpp>
#include <fstream>

#define METAQUERY_TEMPLATE_FLAG "METAQUERY_TEMPLATE"
#define CURRENT_DATABASE_FLAG "CURRENT_DATABASE"
#define DB_COUNT_LIMIT 200

string current_dbname;

extern "C" void get_metadata(UtilsODBC::ShellManager * shell, Metadata & cur) {

    string metaquerytemplate = shell->init_config.config_map[METAQUERY_TEMPLATE_FLAG];

    if (metaquerytemplate.empty() ||
        metaquerytemplate.find(CURRENT_DATABASE_FLAG) == string::npos) {
        std::cerr
            << "Please set " METAQUERY_TEMPLATE_FLAG " in your odbc config as the "
               "metaquery template str. We will replace the "
               "'" CURRENT_DATABASE_FLAG
               "' "
               "token to the  current database name for querying metadata."
            << std::endl;
        exit(1);
    }

    if (current_dbname == "") {
        std::cerr << "Database is never reseted. Current database is unknown." << std::endl;
        exit(1);
    }

    string metaquery = boost::replace_all_copy(
        metaquerytemplate, CURRENT_DATABASE_FLAG, current_dbname);

    shell->client->get_metadata_status(cur, metaquery);
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {

    string errmsg;
    vector<string> result;

    string pathtodbid = shell->init_config.config_map["DBIDFILE"];
    string dbnameprefix = shell->init_config.config_map["DBNAMEPRE"];

    if (pathtodbid.empty() || dbnameprefix.empty()) {
        std::cerr << "Please set DBIDFILE in your odbc config. It is to represent the last used database id." << std::endl;
        std::cerr << "Please set DBNAMEPRE in your odbc config. It is to represent the database name prefix." << std::endl;
        exit(1);
    }

    if (shell->client.get() == NULL) {
        std::cerr << "Do not support reset when create." << std::endl;
    }

    if (shell->client.get() != NULL) {
        shell->client->execute_stmt("commit", errmsg, result);
    }

    ifstream inf(pathtodbid);
    int dbid;
    if (!(inf >> dbid)) {
        dbid = 0;
    }
    inf.close();

    // use 10000 as a reset cycle.
    ++ dbid;
    if (!(0 <= dbid && dbid <= DB_COUNT_LIMIT)) {
        dbid = 0;
    }

    ofstream outf(pathtodbid);
    if (!(outf << dbid)) {
        std::cerr << "Failed to write dbid to path specified by DBIDFILE." << std::endl;
        exit(1);
    }
    outf.flush();
    outf.close();

    current_dbname = dbnameprefix + std::to_string(dbid);

    shell->client->execute_stmt("use " + current_dbname, errmsg, result);
    shell->client->execute_stmt("create table resetdbmscheck (y int)", errmsg, result);

    if (errmsg == "") {
        return true;
    } else {
        return false;
    }
}