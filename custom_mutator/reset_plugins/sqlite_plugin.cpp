#include "../../include/odbcclient_wrapper.hh"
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

    client->n_col = argc;

    for (int i = 0; i < argc; ++ i) {
        client->resultset.push_back(argv[i]);
    }

    return 0;
}

void SQLiteClient::execute(std::string const &sql,
                      std::vector<std::string> &result, int &colcount,
                      std::string &errmsg,
                      bool ignore_result) {
    
    int rc;
    char * errmsg_c;

    this->n_col = 0;
    this->resultset.clear();

    sqlite3_exec(this->db, sql.data(), SQLiteCallback, this, &errmsg_c);
    sqlite3_free(errmsg_c);
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {

    shell->client = std::make_shared<SQLiteClient>();

    return true;
}