#include "../../include/odbcclient_wrapper.hh"
#include "client.hh"

#include <memory>

class OdbcJdbcClient : OdbcClientWrapper {

    std::string jdbcJarPath;
    std::string handlerClassName;
    std::string jdbcClassName;
    std::string databaseUri;
    std::string username;
    std::string password;

    std::shared_ptr<cJDBC> jdbcclient_p;

public:

    void connect();
    OdbcJdbcClient(std::string const &_jdbcJarPath,
                   std::string const &_handlerClassName,
                   std::string const &_jdbcClassName,
                   std::string const &_databaseUri,
                   std::string const &_username, std::string const &_password);
    virtual void execute(std::string const &sql,
                         std::vector<std::string> &result, int &colcount,
                         std::string &errmsg,
                         bool ignore_result = false) override;
    virtual void get_metadata_status(
        Metadata &metadata, std::string const &meta_query_str) override;
    bool clearDatabase();
};

OdbcJdbcClient::OdbcJdbcClient(std::string const &_jdbcJarPath,
                               std::string const &_handlerClassName,
                               std::string const &_jdbcClassName,
                               std::string const &_databaseUri,
                               std::string const &_username,
                               std::string const &_password)
    : jdbcJarPath(_jdbcJarPath),
      jdbcClassName(_jdbcClassName),
      handlerClassName(_handlerClassName),
      databaseUri(_databaseUri),
      username(_username),
      password(_password) {
    connect();
}

void OdbcJdbcClient::connect() {
    jdbcclient_p = std::make_shared<cJDBC>(jdbcJarPath, handlerClassName, jdbcClassName,
                                           databaseUri, username, password);
}

#define SHELL_RED "\033[1;31m"
#define SHELL_GREEN "\033[1;32m"
#define SHELL_RESET "\033[0m"

void OdbcJdbcClient::execute(std::string const &sql,
                             std::vector<std::string> &result, int &colcount,
                             std::string &errmsg, bool ignore_result) {
    
    auto result_set = jdbcclient_p->execute(sql);

    result = std::move(result_set.result);
    colcount = result_set.colCount;
    errmsg = result_set.errmsg;

    if (LOG_(4)) {
        if (!result.empty() && colcount > 0) {
            LOG_(4) << SHELL_GREEN "[QUERY RESULT]" SHELL_RESET << endl;
            for (int i = 0; i + colcount <= (int)result.size(); i += colcount) {
                LOG_(4) << "(";
                for (int j = i; j < i + colcount; ++j) {
                    LOG_(4)
                        << result[j] << (j + 1 < i + colcount ? "," : ")\n");
                }
            }
        }
    }
}

void OdbcJdbcClient::get_metadata_status(Metadata &metadata,
                                         std::string const &meta_query_str) {

    /* Use the default way to get metadata first */
    OdbcClientWrapper::get_metadata_status(metadata, meta_query_str);

    /* Use JDBC way */
    auto metadata_tuples = jdbcclient_p->getMetadataTuples();

    if (metadata_tuples.errmsg == "" && metadata_tuples.colCount == 3) {
        const auto &string_vec = metadata_tuples.result;

        for (int i = 0; i + 3 <= (int)string_vec.size(); i += 3) {
            metadata.addMetadataRow(string_to_name(string_vec[i + 2]),
                                    string_to_type(string_vec[i + 1]),
                                    string_to_name(string_vec[i]));
        }

        LOG_(6) << metadata.to_string() << std::endl;
    } else {
        LOG_(4) << SHELL_RED "[JDBC Error]" SHELL_RESET << " "
                << metadata_tuples.errmsg << std::endl;
    }
}

bool OdbcJdbcClient::clearDatabase() {
    return jdbcclient_p->clearDatabase();
}

extern "C" BOOL reset_dbms(UtilsODBC::ShellManager * shell) {

    static bool already_init = false;
    static OdbcJdbcClient * odbcJdbcClient_ptr;

    if (!already_init) {
        auto jdbcJarPath = shell->init_config.config_map["jdbcJarPath"];
        auto handlerClassName = shell->init_config.config_map["handlerClassName"];
        auto jdbcClassName = shell->init_config.config_map["jdbcClassName"];
        auto databaseUri = shell->init_config.config_map["databaseUri"];
        auto username = shell->init_config.config_map["username"];
        auto password = shell->init_config.config_map["password"];

        odbcJdbcClient_ptr =
            new OdbcJdbcClient(jdbcJarPath, handlerClassName, jdbcClassName,
                               databaseUri, username, password);
        auto odbcjdbcclient = std::shared_ptr<UtilsODBC::OdbcClient>(
            (UtilsODBC::OdbcClient *)odbcJdbcClient_ptr);
        shell->client = odbcjdbcclient;

        // shell->reset_plugin_DSO.reset_dbms = NULL;

        already_init = 1;

        LOG_(1) << "JDBC connection is built." << std::endl;

        // return shell->reset_db_with_success_check();
    }

    return odbcJdbcClient_ptr->clearDatabase();

}
