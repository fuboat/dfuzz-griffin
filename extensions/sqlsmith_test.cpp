#include "../sqlsmith_extension/griffin_interface.hh"
#include "../include/utils_odbc.hh"
#include "../include/colorful_testcase.hh"

#define LOG_FILE_SUFFIX getenv("SQLSIM_SQLSMITH_LOG_FILE_SUFFIX")

int main(int argc, char ** argv) {
    if (argc < 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name, others as the args of the DSN." << std::endl;
        std::cerr << "Environment variables:" << std::endl << "SQLSIM_SQLSMITH_LOG_FILE_SUFFIX" << std::endl;
        exit(1);
    }

    std::vector<string> dsn_argvs;
    auto dsn = string(argv[1]);

    for (int i = 2; i < argc; ++ i) {
        dsn_argvs.push_back(std::string(argv[i]));
    }

    UtilsODBC::ShellManager shell;
    UtilsODBC::init_shell_manager_with_args(dsn, shell, false, dsn_argvs);

    // step 1: init the schema of current database
    shell.reset_db();

    string testcase = "";
//         R"SQL(
// create table students (student_id INT PRIMARY KEY, student_id2 INT, student_id3 INT REFERENCES students);
// create table students3(student_id4 INT PRIMARY KEY REFERENCES students, xxxxxxxx TEXT, ttt real);
// insert into students values (1, 1, 1);
// insert into students3 values (1, 'xxxx', 1);
// )SQL";

    std::vector<string> testcase_split_result;
    split_statements_smart(testcase, testcase_split_result);

    for (const auto& stmt : testcase_split_result) {
        string errmsg;
        std::vector<string> result;
        shell.client->execute_stmt(stmt, errmsg, result);
    }

    // step 2: feed the schema info into generator

    SelectInterfaceV2::GriffinSelectStmtGenerator gen;
    Metadata cur;
    shell.client->get_metadata_status(cur, shell.metaquery);

    map<string, string> table_schema_map;

    for (const auto & row : cur.rows) {
        if (string_to_type("TABLE") == row.type) {

            auto table = name_to_string(row.name);
            auto schema = name_to_string(row.parent_name);

            gen.add_table_info(table, schema);
            table_schema_map[table] = schema;
        }
    }

    // gen.add_schema_info("main");
    // gen.add_table_info("students2", "main");
    // gen.add_col_info("student_id", "INT", "students2", "main");
    // gen.add_col_info("student_id2", "INT", "students2", "main");
    // gen.add_col_info("student_id3", "INT", "students2", "main");

    if (cur.rows.size() == 0) {
        std::cerr << "No metadata. Schema is empty. Break." << std::endl;
        exit(1);
    }

    for (const auto & row : cur.rows) {

        auto table = name_to_string(row.parent_name);
        auto column = name_to_string(row.name);
        auto type = type_to_string(row.type);

        // std::cerr << type << std::endl;

        if (table_schema_map.count(table)) {
            auto schema = table_schema_map[table];
            gen.add_col_info(column, type, table, schema);
        }
    }

    cerr << cur << std::endl;

    // step 3: correct the type system of the generator

    bool is_success;
    vector<string> stmt_for_type_check;
    is_success = gen.generate_select_v3_unfinished(stmt_for_type_check);

    assert(is_success);

    vector<bool> query_result;

    for (const auto & stmt : stmt_for_type_check) {
        string errmsg;
        vector<string> result;
        shell.exe_with_result(stmt, errmsg, result);
    
        if (errmsg.empty()) {
            // success
            std::cerr << stmt << std::endl;
            query_result.push_back(true);
        } else {
            // fail
            // std::cerr << errmsg << std::endl;
            query_result.push_back(false);
        }
    }

    gen.feedback_select_execution_result_v2_unfinished(query_result);

    // return 0;

    // step 4 (final step): generate select stmts and execute

    vector<string> select_queries;
    vector<string> table_names;

    for (const auto & p : table_schema_map) {
        table_names.push_back(p.first);
    }

    // if (argc == 3) {
    //     smith::rng.seed(atoi(argv[2]));
    // } else {
        smith::rng.seed(getpid());
    // }

    set<string> errmsg_set;

    while (true) {
        // // TODO
        // gen.generate_select_v3_unfinished(1, table_names, select_queries);

        gen.generate_select_v3_unfinished(10000, table_names, select_queries);

        // // TODO: current is for dry run.
        // std::cerr << "[TESTCASE]";
        // for (const auto & stmt : select_queries) {
        //     std::cerr << stmt << std::endl;
        // }

        // // TODO
        // break;

        int n_success = 0, n_fail = 0;
        string log_file_suffix = LOG_FILE_SUFFIX? string(LOG_FILE_SUFFIX) : ("." + dsn + ".log.sql");

        for (const auto& stmt : select_queries) {
            vector<string> result;
            vector<string> errmsgs;
            vector<string> states;
            vector<int> ierrors;

            shell.client->execute_stmt("select 1", errmsgs, states, ierrors,
                                       result, NULL, NULL);

            {
                string file_name =
                    "/dev/shm/" + std::to_string(getpid()) + log_file_suffix;
                ofstream of(file_name);
                of << stmt;
            }

            shell.client->execute_stmt(stmt, errmsgs, states, ierrors, result, NULL, NULL);

            /*
            bool already_return = false;
            for (const auto & errmsg : errmsgs) {
                int size_begfore = errmsg_set.size();
                errmsg_set.insert(errmsg);

                // if (errmsg == "[Microsoft][ODBC Driver 18 for SQL Server][SQL Server]An invalid floating point operation occurred.") {
                //     std::cerr << stmt << std::endl;
                // }

                int size_after = errmsg_set.size();

                if (size_begfore != size_after) {
                    if (!already_return) {
                        std::cerr << std::endl;
                        already_return = true;
                    }
                    std::cerr << errmsg << std::endl;
                }
            }
            */

            // shell.client->execute_stmt(stmt, errmsg, result, NULL, NULL);
            // shell.exe_with_result(stmt, errmsg, result);

            if (errmsgs.empty()) {
                cerr << ".";
                ++n_success;
            } else {
                cerr << "x";
                // // TODO
                // cerr << errmsg << std::endl;
                // for (const auto errmsg : errmsgs) {
                //     cerr << errmsg << std::endl;
                // }
                ++n_fail;
            }
        }

        cout << endl
             << "success ratio: "
             << (double)n_success / (double)(n_success + n_fail) << endl;

        // break;
    }

    return 0;
}