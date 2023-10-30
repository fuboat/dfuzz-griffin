#include "../include/utils_function_interactive.hh"
#include "../include/utils_function_sql.hh"

namespace UtilsFunctionStruct {
namespace Interactive {

bool checkStmtSuccessAndResultNotNull(UtilsODBC::Client & client, std::string const & stmt) {
    std::string errmsg;
    std::vector<std::string> result;
    client.execute_stmt(stmt, errmsg, result);

    if (errmsg != "") {
        return false;
    }

    for (const auto & item : result) {
        if (item != "") {
            // An element is converted successfully.
            return true;
        }
    }

    return false;
}

bool checkTypeCast(UtilsODBC::Client& client, std::string const& from_expr,
                   std::string const& to_type,
                   boost::format const& cast_syntax_format) {
    auto stmt = SQL::generateSQLForCheckingTypeCast(from_expr, to_type, cast_syntax_format);

    return checkStmtSuccessAndResultNotNull(client, stmt->to_string());
}

bool checkTypeCast(UtilsODBC::Client& client, std::string const& from_expr,
                   boost::format const& cast_syntax_format) {
    auto stmt = SQL::generateSQLForCheckingTypeCast(from_expr, cast_syntax_format);

    return checkStmtSuccessAndResultNotNull(client, stmt->to_string());
}

}  // namespace Interactive
}  // namespace UtilsFunctionStruct