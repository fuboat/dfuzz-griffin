#include "../../include/odbcclient_wrapper.hh"
#include "../../include/utils_string.hh"
#include "sqlite3.h"

struct SQLiteClient : OdbcClientWrapper {

    sqlite3 * db;
    std::vector<std::string> resultset;
    int n_col;

    SQLiteClient();

    virtual void execute(std::string const &sql,
                         std::vector<std::string> &result, int &colcount,
                         std::string &errmsg,
                         bool ignore_result = false) override;

    ~SQLiteClient();
};

SQLiteClient::SQLiteClient() {

    int rc;

    rc = sqlite3_open(":memory:", &db);

    if (rc != SQLITE_OK) {
        sqlite3_close(db);
        db = NULL;
    }
}

SQLiteClient::~SQLiteClient() {
    sqlite3_close(this->db);
}

int SQLiteCallback(void *data, int argc, char **argv, char **azColName) {
    auto client = (SQLiteClient*) data;

    if (argc > 0) {
        client->n_col = argc;
    }

    for (int i = 0; i < argc; ++i) {
        if (argv[i] != NULL)
            client->resultset.push_back(argv[i]);
        else
            client->resultset.push_back("");
    }

    return 0;
}

void SQLiteClient::execute(std::string const &sql,
                      std::vector<std::string> &result, int &colcount,
                      std::string &errmsg,
                      bool ignore_result) {

    int rc;
    char * errmsg_c;

    LOG_(5) << "[SQLite client]: " << UtilsString::string_to_one_line(sql) << std::endl;

    this->n_col = 0;
    this->resultset.clear();

    sqlite3_exec(this->db, sql.data(), SQLiteCallback, this, &errmsg_c);
    if (errmsg_c != NULL) {
        errmsg = errmsg_c;
    } else {
        errmsg = "";
    }
    sqlite3_free(errmsg_c);

    colcount = this->n_col;
    result.swap(this->resultset);

    LOG_(5) << "[SQLite client][Query Result] " << colcount << " " << result << std::endl;
}

extern "C" void get_metadata(UtilsODBC::ShellManager * shell, Metadata & cur) {
    string metaquery = shell->init_config.config_map["MetaQuery"];

    if (metaquery.empty()) {
        std::cerr << "Please set MetaQuery in your odbc config." << std::endl;
        exit(1);
    }

    shell->client->get_metadata_status(cur, metaquery);
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {

    shell->client = std::make_shared<SQLiteClient>();

    return true;
}

struct initalizer {
    initalizer() {
        if (getenv("SQLSIM_DEBUG_LEVEL") != NULL)
            set_debug_verbose_level(atoi(getenv("SQLSIM_DEBUG_LEVEL")));
    }
};

initalizer initalizer_;