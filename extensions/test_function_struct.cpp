#include "../include/utils_function_struct.hh"
#include "../include/utils_function_import.hh"
#include "../include/utils_function_sql.hh"
#include "../include/csv.hpp"
#include "utils.hh"

#include "../include/utils_odbc.hh"

int main(int argc, char ** argv) {

    // UtilsFunctionStruct::test();

    if (argc < 2) {
        std::cerr << "Please set $1 as the odbc conn str." << std::endl;
        exit(1);
    }

    using namespace UtilsFunctionStruct;

    UtilsODBC::OdbcClientWithTimer client(argv[1]);

    std::string errmsg;
    std::vector<std::string> result;
    client.execute_stmt("select 1", errmsg, result);

    assert(errmsg == "");
    assert(result.size() == 1);

    auto csv_file = getfilecontent("/root/jingzhou_workspace/dfuzz-griffin/docs/mysql_functions.csv");
    auto function_vectors = UtilsFunctionStruct::importFunctionVectorFromCsvString(csv_file);

    int total_stmt = 0;
    int succ_stmt = 0;

    std::vector<FunctionSignature> func_signs;

    for (const auto & vec : function_vectors) {
        auto func = UtilsFunctionStruct::importFunctionSignatureFromVector(vec);
        // std::cerr << func << std::endl;
        func_signs.push_back(func);

        // auto create_table_stmt = SQL::generateCreateTableStatementForMagicValue(func);
        // auto test_table_exist_stmt = "SELECT * FROM " + func.get_table_name();
        // auto test_func_call_stmt = SQL::generateBaseSelectFromFunc(func);
        // auto insert_null_values_stmt = SQL::generateInsertAllNullValue(func);
        
        // std::cerr << SQL::generateCreateTableStatementForMagicValue(func) << std::endl;
        // std::cerr << SQL::generateBaseSelectFromFunc(func) << std::endl;
        // std::cerr << insert_null_values_stmt << std::endl;
        // std::cerr << exportFunctionVectorToCsvString(std::vector<std::vector<std::string> >{ exportFunctionSignatureToFunctionVector(func) }) << std::endl;

        // client.execute_stmt(create_table_stmt, errmsg, result);
        // client.execute_stmt(test_table_exist_stmt, errmsg, result);

        // assert(errmsg == "");
        // if (result.size() == 0) {
        //     // No element in table?
        //     // Insert NULL!
        //     client.execute_stmt(insert_null_values_stmt, errmsg, result);
        //     assert(errmsg == "");
        //     client.execute_stmt(test_table_exist_stmt, errmsg, result);
        //     assert(result.size() > 0);
        // }

        // client.execute_stmt(test_func_call_stmt, errmsg, result);

        // bool is_succ = (errmsg == "");

        // ++ total_stmt;
        // if (is_succ) {
        //     ++ succ_stmt;
        // }
    }

    printf("succ / total = %d / %d\n", succ_stmt, total_stmt);

    for (auto & func1 : func_signs) {
        for (auto & func2 : func_signs) {
            for (int i = 0; i < (int) func1.m_arguments.size(); ++ i) {
                auto base_select_func1 = generateBaseSelect(func1);
                auto base_select_func2 = generateBaseSelect(func2);

                if (func2.m_ret == func1.m_arguments[i]) {
                    auto result_select = std::dynamic_pointer_cast<UtilsFunctionStruct::SelectStatement>(base_select_func1->clone());
                    assert(result_select != NULL);
                    substitutionColumnsToSelectExpr(result_select, func1.get_full_column_name_for_nth_arg(0), base_select_func2);

                    client.execute_stmt(result_select->to_string(), errmsg, result);

                    bool is_succ = (errmsg == "");

                    ++ total_stmt;
                    if (is_succ) {
                        ++ succ_stmt;
                    }

                    if (total_stmt % 100 == 0) {
                        printf("succ / total = %d / %d\n", succ_stmt, total_stmt);
                    }
                }
            }
        }
    }

    if (total_stmt % 100 == 0) {
        printf("succ / total = %d / %d\n", succ_stmt, total_stmt);
    }

    return 0;
}