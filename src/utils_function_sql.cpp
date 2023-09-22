#include "../include/utils_function_struct.hh"
#include <boost/algorithm/string/join.hpp>

namespace UtilsFunctionStruct {
namespace SQL {

std::string generateCreateTableStatementForMagicValue(
    FunctionSignature const& func) {
    
    std::string create_table_stmt = "CREATE TABLE " + func.get_table_name() + " ( ";

    create_table_stmt += func.get_part_column_name_for_ret() + " " + func.m_ret.m_data_type_name;

    int i = 0;
    for (const auto & type : func.m_arguments) {
        create_table_stmt += ", " + func.get_part_column_name_for_nth_arg(i) + " " + type.m_data_type_name;
        ++ i;
    }

    create_table_stmt += " );";

    return create_table_stmt;
}

std::string generateBaseSelectFromFunc(FunctionSignature const& func) {
    return generateBaseSelect(func)->to_string();
}

std::string generateInsertAllNullValue(FunctionSignature const & func) {

    std::vector<std::string> all_null_values(func.m_arguments.size() + 1, "NULL");
    std::string result = "INSERT INTO " + func.get_table_name() + " VALUES (" + boost::algorithm::join(all_null_values, ",") + ")";

    return result;
}

}  // namespace SQL
}  // namespace UtilsFunctionStruct