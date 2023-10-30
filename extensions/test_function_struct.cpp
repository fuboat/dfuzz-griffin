#include "../include/utils_function_struct.hh"
#include "../include/utils_function_import.hh"
#include "../include/utils_function_sql.hh"
#include "../include/utils_function_interactive.hh"
#include "../include/utils_function_format.hh"

#include "../include/utils_function_hook/hook_mysql.hh"

#include "../include/csv.hpp"
#include "../include/utils.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_odbc_timeout.hh"
#include "../include/utils_string.hh"

#include "../include/debug_helper.hh"

#include <fstream>

void testing_cast_from_input(UtilsODBC::Client * client) {
    std::cerr << "[MODE] Testing function struct mode." << std::endl;

    while (true) {
        std::string expr, datatype;

        std::cerr << "Please input expr to cast: ";
        std::getline(std::cin, expr);

        std::cerr << "Please input data type for casting: ";
        std::getline(std::cin, datatype);

        auto stmt = UtilsFunctionStruct::SQL::generateSQLForCheckingTypeCast(expr, datatype);

        std::cerr << "[DEBUG] Stmt for checking: " << stmt->to_string() << std::endl;

        bool success = UtilsFunctionStruct::Interactive::checkTypeCast(*client, expr, datatype);

        if (success) {
            std::cerr << "[RESULT] Casting succeeds." << std::endl;
        } else {
            std::cerr << "[RESULT] Casting fails." << std::endl;
        }

        std::cerr << std::endl;
    }
}

auto csv_file = getfilecontent("/root/jingzhou_workspace/dfuzz-griffin/docs/mysql_functions.csv");
auto testcases_dir = "/root/jingzhou_workspace/dfuzz-griffin/docker/metadata_collector/input-set/official_mysql/";

std::vector<UtilsFunctionStruct::FunctionSignature> importFunctionSignatures() {
    std::vector<UtilsFunctionStruct::FunctionSignature> func_signs;
    auto function_vectors = UtilsFunctionStruct::importFunctionVectorFromCsvString(csv_file);

    for (const auto & vec : function_vectors) {
        auto func = UtilsFunctionStruct::importFunctionSignatureFromVector(vec);
        func_signs.push_back(func);
    }

    return func_signs;
}

void main_testing_embedd_stmt(UtilsODBC::Client & client);
void main_testing_casting_from_testcases(UtilsODBC::Client & client);
void main_testing_stmt_from_type_prevalues(UtilsODBC::Client & client);
void main_testing_function_hook(UtilsODBC::Client & client);
void main_testing_stmt_from_type_prevalues_hook(UtilsODBC::Client & client);
void main_testing_construct_func_table(UtilsODBC::Client & client);

std::vector<std::string> extract_literals();

using namespace UtilsFunctionStruct;

std::map<DataType, std::vector<std::shared_ptr<SelectStatement> > > get_datatype2exprs(UtilsODBC::Client & client);

int main(int argc, char ** argv) {

    // UtilsFunctionStruct::test();

    if (argc < 2) {
        std::cerr << "Please set $1 as the odbc conn str." << std::endl;
        exit(1);
    }

    using namespace UtilsFunctionStruct;

    UtilsODBC::ClientWithTimeoutAutoRebuild client([&]() -> UtilsODBC::Client* {
        auto inner_client = new UtilsODBC::OdbcClientWithTimer(argv[1]);
        return inner_client;
    });
    client.setTimeoutMs(100);

    std::string errmsg;
    std::vector<std::string> result;
    client.execute_stmt("select 1", errmsg, result);

    assert(errmsg == "");
    assert(result.size() == 1);

    std::cerr << "[DEBUG] DBMS client is ready." << std::endl;

    // mode 1:
    // testing_cast_from_input(&client);
    // mode 2:
    // main_testing_embedd_stmt(client);
    // mode 3: 
    // main_testing_casting_from_testcases(client);
    // mode 4:
    // main_testing_stmt_from_type_prevalues(client);
    // mode 5:
    // main_testing_function_hook(client);
    // mode 6:
    // main_testing_stmt_from_type_prevalues_hook(client);
    // mode 7: 枚举每个函数，并枚举参数，记录能够成功运行的参数tuple，存入到函数对应的table中
    main_testing_construct_func_table(client);

    return 0;
}

std::vector<std::string> extract_literals() {

    std::vector<std::string> testsuite;
    FileUtils::get_testsuite(testcases_dir, testsuite);

    std::vector<std::string> extracted_literals;

    for (const auto& testcase : testsuite) {

        std::vector<std::string> stmts;
        split_statements_smart(testcase, stmts);

        for (const auto& stmt : stmts) {
            // std::cerr << "stmt = " << stmt << std::endl;
            auto extract_result = UtilsString::extract_string_literal(stmt);
            extracted_literals.insert(extracted_literals.end(),
                                      extract_result.begin(),
                                      extract_result.end());
        }
    }

    std::sort(extracted_literals.begin(), extracted_literals.end());
    extracted_literals.resize(
        std::unique(extracted_literals.begin(), extracted_literals.end()) -
        extracted_literals.begin());

    return extracted_literals;
}

std::vector<UtilsFunctionStruct::DataType> import_all_datatypes() {

    std::vector<UtilsFunctionStruct::DataType> datatypes;

    auto funcs = importFunctionSignatures();

    for (const auto & func : funcs) {
        for (const auto & arg : func.m_arguments) {
            datatypes.push_back(arg);
        }
    }

    std::sort(datatypes.begin(), datatypes.end());
    datatypes.resize(std::unique(datatypes.begin(), datatypes.end()) - datatypes.begin());

    return datatypes;
}

boost::format getCastingRuleFromDataType(
    UtilsFunctionStruct::DataType const& datatype) {
    
    std::set<std::string> int_datatypes = { "BIGINT", "BOOL", "INT" };

    if (datatype.m_data_type_name == "GEOMETRY") {
        return boost::format("ST_GeomFromText(%1%)");
    } else if (datatype.m_data_type_name == "POINT") {
        return boost::format("ST_PointFromText(%1%)");
    } else if (datatype.m_data_type_name == "POLYGON") {
        return boost::format("ST_PolygonFromText(%1%)");
    } else if (datatype.m_data_type_name == "LINESTRING") {
        return boost::format("ST_LineStringFromText(%1%)");
    } else if (int_datatypes.count(datatype.m_data_type_name)) {
        return boost::format("CAST(%1% AS SIGNED)");
    } else if (datatype.m_data_type_name == "TEXT") {
        return boost::format("CAST(%1% AS CHAR)");
    } else {
        return UtilsFunctionStruct::Format::getDefaultTypeCasting(datatype);
    }
}

void main_testing_casting_from_testcases(UtilsODBC::Client & client) {

    using namespace UtilsFunctionStruct;

    std::vector<std::string> extracted_literals = extract_literals();
    auto datatypes = import_all_datatypes();

    std::cerr << "[INFO] Size of extracted_literals : " << extracted_literals.size() << std::endl;
    std::cerr << "[INFO] Size of data types : " << datatypes.size() << std::endl;

    auto int_type = UtilsFunctionStruct::DataType("INT");

    std::cerr << "[DEBUG] "
              << SQL::generateCreateTableStatementFromDataType(int_type)
              << std::endl;

    std::cerr << "[DEBUG] "
              << SQL::generateRemoveTable(int_type.get_table_name())
              << std::endl;

    for (const auto & type : datatypes) {
        std::cerr << type.m_data_type_name << ", ";
    }

    std::cerr << std::endl;

    std::ofstream of("/tmp/casting_result");

    for (const auto & datatype : datatypes) {
        of << datatype.m_data_type_name << ": ";
        // std::cerr << datatype.m_data_type_name << ": ";

        int i = 0;

        std::vector<std::shared_ptr<Expr> > succ_values;

        for (const auto & literal : extracted_literals) {
            bool cast_succ = UtilsFunctionStruct::Interactive::checkTypeCast(
                client, literal,
                getCastingRuleFromDataType(datatype));

            if (cast_succ) {
                of << literal << ", ";
                // std::cerr << literal << ", ";  
                ++ i;

                auto stmt = SQL::generateSQLForCheckingTypeCast(
                    literal, getCastingRuleFromDataType(datatype));
                
                succ_values.push_back(stmt->m_expr);
            }
        }

        of << std::endl;

        std::cerr << "[DEBUG] " << i
                  << " string literals are casted to " + datatype.m_data_type_name + " data types."
                  << std::endl;

        auto drop_table_stmt = SQL::generateRemoveTable(datatype.get_table_name());
        auto create_table_stmt = SQL::generateCreateTableStatementFromDataType(datatype);
        auto insert_stmt =
            SQL::generateInsertStmt(datatype.get_table_name(), succ_values);
        auto insert_stmts = SQL::generateSplittedInsertStmts(datatype.get_table_name(), succ_values);

        std::cerr << "[DEBUG] create table stmt: "
                  << create_table_stmt << std::endl;

        std::string errmsg;
        std::vector<std::string> result;

        client.execute_stmt(drop_table_stmt, errmsg, result);
        client.execute_stmt(create_table_stmt, errmsg, result);

        int total_insert = insert_stmts.size();
        int done_insert = 0;
        int succ_insert = 0;

        for (const auto & stmt : insert_stmts) {
            client.execute_stmt(stmt, errmsg, result);

            done_insert += 1;
            succ_insert += (errmsg == "");

            std::cerr << "\r" << "Inserting: " << succ_insert << " / " << done_insert << " / " << total_insert << " (succ / done / total), " << stmt << ", error = " << errmsg;
        }

        std::cerr << std::endl;

        // client.execute_stmt(insert_stmt, errmsg, result);
        // std::cerr << std::endl;
    }
}

void main_testing_stmt_from_type_prevalues(UtilsODBC::Client & client) {
    auto funcs = importFunctionSignatures();

    // for (const auto & func : funcs) {
    //     auto stmt = UtilsFunctionStruct::SQL::
    //         generateBaseSelectFromFuncFromTypePreValues(func)->to_string();
    //     std::cerr << stmt << std::endl;

    //     std::string errmsg;
    //     std::vector<std::string> result;

    //     client.execute_stmt(stmt, errmsg, result);

    //     std::cerr << "Stmt = " << stmt << std::endl;
    //     std::cerr << "Error = " << errmsg << std::endl;
    // }

    std::string errmsg;
    std::vector<std::string> result;
    client.execute_stmt("SET max_execution_time = 1000", errmsg, result);

    for (auto & func1 : funcs) {
        for (auto & func2 : funcs) {
            for (int i = 0; i < (int) func1.m_arguments.size(); ++ i) {
                auto base_select_func1 = UtilsFunctionStruct::SQL::generateBaseSelectFromFuncFromTypePreValues(func1);
                auto base_select_func2 = UtilsFunctionStruct::SQL::generateBaseSelectFromFuncFromTypePreValues(func2);

                if (func2.m_ret == func1.m_arguments[i]) {
                    auto result_select = std::dynamic_pointer_cast<UtilsFunctionStruct::SelectStatement>(base_select_func1->clone());
                    assert(result_select != NULL);
                    substitutionColumnsToSelectExpr(result_select, func1.m_arguments[i].get_full_column_name(), base_select_func2);

                    std::cerr << "func1: " << base_select_func1->to_string() << std::endl;
                    std::cerr << "func2: " << base_select_func2->to_string() << std::endl;
                    std::cerr << "subst: " << result_select->to_string() << std::endl;

                    std::string errmsg;
                    std::vector<std::string> result;
                    client.execute_stmt(result_select->to_string(), errmsg,
                                        result);

                    bool is_succ = (errmsg == "");
                    
                    if (!is_succ) {
                        std::cerr << "[ERROR] " << errmsg << std::endl;
                    }

                    // Check whether the status of DBMS is ok.
                    client.execute_stmt("SELECT 1", errmsg, result);

                    if (errmsg != "") {
                        throw std::runtime_error("DBMS drop down.");
                    }
                }
            }
        }
    }

}

void main_testing_stmt_from_type_prevalues_hook(UtilsODBC::Client & client) {
    auto funcs = importFunctionSignatures();

    std::map<UtilsFunctionStruct::FunctionSignature*,
             UtilsFunctionStruct::FunctionSignature>
        func2hookfunc;

    std::string errmsg;
    std::vector<std::string> result;
    
    for (auto & func : funcs) {
        UtilsFunctionStruct::Hook::HookMysql hookMysqlOb;
        std::vector<std::string> stmts;

        hookMysqlOb.hook_function_sqls(func, func2hookfunc[&func], stmts);

        std::cerr << "hooking function " + func.m_function_name + "..." << std::endl;
        
        for (const auto & stmt : stmts) {
            client.execute_stmt(stmt, errmsg, result);
            if (errmsg != "") {
                std::cerr << "\r" << errmsg;
            }
        }

        std::cerr << "\r                                                                                           ";
        std::cerr << "\r";
    }

    for (auto & ori_func1 : funcs) {
        for (auto & ori_func2 : funcs) {

            auto & func1 = func2hookfunc[&ori_func1];
            auto & func2 = func2hookfunc[&ori_func2];

            for (int i = 0; i < (int) func1.m_arguments.size(); ++ i) {

                auto base_select_func1 = UtilsFunctionStruct::SQL::generateBaseSelectFromFuncFromTypePreValues(func1);
                auto base_select_func2 = UtilsFunctionStruct::SQL::generateBaseSelectFromFuncFromTypePreValues(func2);

                if (func2.m_ret == func1.m_arguments[i]) {
                    auto result_select = std::dynamic_pointer_cast<UtilsFunctionStruct::SelectStatement>(base_select_func1->clone());
                    assert(result_select != NULL);
                    substitutionColumnsToSelectExpr(result_select, func1.m_arguments[i].get_full_column_name(), base_select_func2);

                    std::cerr << "func1: " << base_select_func1->to_string() << std::endl;
                    std::cerr << "func2: " << base_select_func2->to_string() << std::endl;
                    std::cerr << "subst: " << result_select->to_string() << std::endl;

                    std::string errmsg;
                    std::vector<std::string> result;
                    client.execute_stmt("SET max_execution_time = 1000", errmsg, result);
                    client.execute_stmt(result_select->to_string(), errmsg,
                                        result);

                    bool is_succ = (errmsg == "");
                    
                    if (!is_succ) {
                        std::cerr << "[ERROR] " << errmsg << std::endl;
                    }

                    // Check whether the status of DBMS is ok.
                    client.execute_stmt("SELECT 1", errmsg, result);

                    if (errmsg != "") {
                        throw std::runtime_error("DBMS drop down.");
                    }
                }
            }
        }
    }

}

void main_testing_embedd_stmt(UtilsODBC::Client & client) {

    using namespace UtilsFunctionStruct;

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

                    std::string errmsg;
                    std::vector<std::string> result;
                    client.execute_stmt(result_select->to_string(), errmsg,
                                        result);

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
}

void main_testing_function_hook(UtilsODBC::Client & client) {

    auto func_signs = importFunctionSignatures();
    auto HookMysqlObject = UtilsFunctionStruct::Hook::HookMysql();

    for (const auto & func_sign : func_signs) {
        if (func_sign.m_function_name == "~") {

            UtilsFunctionStruct::FunctionSignature hookfunc;
            std::vector<std::string> stmts;

            HookMysqlObject.hook_function_sqls(func_sign, hookfunc, stmts);

            for (const auto & stmt : stmts) {
                std::cerr << stmt << std::endl;

                std::string errmsg;
                std::vector<std::string> result;
                client.execute_stmt(stmt, errmsg, result);

                if (errmsg != "") {
                    std::cerr << errmsg << std::endl;
                }
                
                std::cerr << "-------------------" << std::endl;
            }
        }
    }
}

struct EnumTuples {
    std::vector<int> m_sizeOfEachType;
    bool m_is_valid;

    EnumTuples(std::vector<int> const& sizeOfEachType, int limit = 100000)
        : m_sizeOfEachType(sizeOfEachType) {
        m_is_valid = true;
        long long rough_size = 1;

        for (int i = 0; i < (int)m_sizeOfEachType.size(); ++i) {
            auto cur_size = m_sizeOfEachType[i];

            if (cur_size <= 0) {
                m_is_valid = false;
                break;
            }

            if (rough_size > (long long) limit / cur_size) {
                m_is_valid = false;
                break;
            }

            rough_size *= cur_size;
        }

        if (m_sizeOfEachType.size() == 0) {
            m_is_valid = false;
        }
    }

    bool next_indexes(std::vector<int> & indexes) {

        if (!m_is_valid) {
            return false;
        }

        assert(m_sizeOfEachType.size() == indexes.size());

        int n = (int) indexes.size();

        ++ indexes[0];

        for (int i = 0; i < n - 1; ++ i) {
            if (indexes[i] == m_sizeOfEachType[i]) {
                indexes[i] = 0;
                ++ indexes[i + 1];
            }
        }

        if (indexes[n - 1] == m_sizeOfEachType[n - 1]) {
            return false;
        } else {
            return true;
        }
    }
};

void main_testing_construct_func_table(UtilsODBC::Client & client) {

    auto E = [](std::string const & str_literal){
        auto p = std::make_shared<LiteralExpr>();
        p->m_literal_str = str_literal;
        return p;
    };

    auto stmt = SQL::generateInsertStmtTuples("t", {"c1", "c2", "c3"},
                                              {{E("1"), E("2"), E("3")},
                                               {E("1"), E("2"), E("3")},
                                               {E("1"), E("2"), E("3")}});

    std::cerr << stmt << std::endl;

    return ;

    auto datatype2exprs = get_datatype2exprs(client);
    auto func_signs = importFunctionSignatures();

    for (const auto & func_sign : func_signs) {
        
        auto base_select = UtilsFunctionStruct::generateBaseSelect(func_sign);

        std::vector<int> sizeInfo;

        for (int i = 0; i < (int) func_sign.m_arguments.size(); ++ i) {
            sizeInfo.push_back(datatype2exprs[func_sign.m_arguments[i]].size());
        }

        EnumTuples enumTuples(sizeInfo);

        std::vector<int> indexOfArguments(func_sign.m_arguments.size());

        if (indexOfArguments.size() > 0) {
            indexOfArguments[0] = -1;
        }

        while (enumTuples.next_indexes(indexOfArguments)) {
            auto select = std::dynamic_pointer_cast<SelectStatement>(
                base_select->clone());

            std::vector<std::shared_ptr<Expr> > arguments;

            for (int i = 0; i < (int)func_sign.m_arguments.size(); ++i) {
                auto argi = datatype2exprs[func_sign.m_arguments[i]]
                                         [indexOfArguments[i]];
                substitutionColumnsToSelectExpr(
                    select, func_sign.get_full_column_name_for_nth_arg(i), argi);
                arguments.push_back(argi);
            }

            arguments.insert(arguments.begin(), select);

            // TODO: testing whether the stmt is successful.

            std::string errmsg;
            std::vector<std::string> query_result;

            client.execute_stmt(select->to_string(), errmsg, query_result);

            if (errmsg == "") {

                std::vector<std::string> column_names;

                column_names.push_back(func_sign.get_part_column_name_for_ret());

                for (int i = 0; i < (int) func_sign.m_arguments.size(); ++ i) {
                    column_names.push_back(func_sign.get_part_column_name_for_nth_arg(i));
                }

                auto insert_stmt = SQL::generateInsertStmtTuples(
                    func_sign.get_table_name(), column_names, {arguments});

                client.execute_stmt(insert_stmt, errmsg, query_result);
            }
        }
    }
}

std::map<DataType, std::vector<std::shared_ptr<SelectStatement> > > get_datatype2exprs(UtilsODBC::Client & client) {
    std::vector<std::string> extracted_literals = extract_literals();
    auto datatypes = import_all_datatypes();

    std::cerr << "[INFO] Size of extracted_literals : " << extracted_literals.size() << std::endl;
    std::cerr << "[INFO] Size of data types : " << datatypes.size() << std::endl;

    auto int_type = UtilsFunctionStruct::DataType("INT");

    std::cerr << "[DEBUG] "
              << SQL::generateCreateTableStatementFromDataType(int_type)
              << std::endl;

    std::cerr << "[DEBUG] "
              << SQL::generateRemoveTable(int_type.get_table_name())
              << std::endl;

    for (const auto & type : datatypes) {
        std::cerr << type.m_data_type_name << ", ";
    }

    std::cerr << std::endl;

    std::map<DataType, std::vector<std::shared_ptr<SelectStatement> > > result_to_return;

    for (const auto & datatype : datatypes) {
        std::vector<std::shared_ptr<SelectStatement> > succ_values;

        for (const auto & literal : extracted_literals) {
            bool cast_succ = UtilsFunctionStruct::Interactive::checkTypeCast(
                client, literal,
                getCastingRuleFromDataType(datatype));

            if (cast_succ) {
                auto stmt = SQL::generateSQLForCheckingTypeCast(
                    literal, getCastingRuleFromDataType(datatype));
                
                succ_values.push_back(stmt);
            }
        }

        result_to_return[datatype].swap(succ_values);
    }

    return result_to_return;
}