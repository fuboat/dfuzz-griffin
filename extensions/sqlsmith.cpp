#include "../sqlsmith_extension/griffin_interface.hh"
#include "../include/utils_odbc.hh"

int main(int argc, char ** argv) {
    if (argc != 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name" << std::endl;
        exit(1);
    }

    auto dsn = string(argv[1]);
    UtilsODBC::ShellManager shell;
    UtilsODBC::init_shell_manager(dsn, shell, false);

    // step 1: init the schema of current database
    shell.reset_db();

    string testcase =
        R"SQL(
SET GLOBAL MAX_EXECUTION_TIME=2000;
create table students (student_id INT, student_id2 INT, student_id3 INT);
create table students2(student_id INT, student_id2 INT, student_id3 INT);
)SQL";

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

    // step 3: correct the type system of the generator

    bool is_success;
    vector<string> stmt_for_type_check;
    is_success = gen.generate_select_v2_unfinished(stmt_for_type_check);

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

    // step 4 (final step): generate select stmts and execute

    vector<string> select_queries;
    vector<string> table_names = {name_to_string(string_to_name("students")),
                                  name_to_string(string_to_name("students2"))};
 
    while (true) {
        srand(time(0));
        smith::rng.seed(rand());

        // TODO
        gen.generate_select_v2_unfinished(10000, table_names, select_queries);

        // TODO: current is for dry run.
        // for (const auto & stmt : select_queries) {
        //     std::cerr << stmt << std::endl;
        // }

        int n_success = 0, n_fail = 0;
        for (const auto& stmt : select_queries) {
            string errmsg;
            vector<string> result;
            shell.exe_with_result(stmt, errmsg, result);

            if (errmsg.empty()) {
                cerr << ".";
                ++n_success;
            } else {
                cerr << "x";
                // cerr << errmsg << std::endl;
                ++n_fail;
            }
        }

        // TODO
        // break;

        cout << endl
             << "success ratio: "
             << (double)n_success / (double)(n_success + n_fail) << endl;
    }

    return 0;
}