#include "../include/utils_function_struct.hh"

namespace UtilsFunctionStruct {
namespace SQL {

std::string generateCreateTableStatementForMagicValue(
    FunctionSignature const& func);
std::string generateCreateTableStatementFromDataType(DataType const & datatype);

std::string generateRemoveTable(std::string const & table_name);

std::string generateBaseSelectFromFunc(FunctionSignature const& func);

std::string generateInsertAllNullValue(FunctionSignature const & func);

std::string generateInsertStmt(std::string const& table_name,
                               std::vector<std::shared_ptr<Expr>> const& exprs);

std::string generateInsertStmtTuples(std::string const & table_name,
std::vector<std::string> const & part_column_names,
std::vector<std::vector<std::shared_ptr<Expr> > > const & tuple_exprs);

std::vector<std::string> generateSplittedInsertStmts(
    std::string const& table_name,
    std::vector<std::shared_ptr<Expr>> const& exprs);

/**
 * @brief Generate statement for checking whether the type casting is valid.
 * 
 * @param from_expr The original expr to cast.
 * @param to_type The target type of the casting.
 * @param cast_syntax_format The format of the cast grammar.
 * @return The generated SelectStatement.
 */
std::shared_ptr<SelectStatement> generateSQLForCheckingTypeCast(
    std::string const& from_expr, std::string const& to_type,
    boost::format const& cast_syntax_format = boost::format("CAST(%1% AS %2%)"));

/**
 * @brief Generate statement for checking whether a given type casting is valid.
 *
 * @param from_expr The original expr to cast.
 * @param cast_syntax_format The format of the cast grammar to some type, such
 * as "ST_PointFromText(%1%)".
 * @return The generated SelectStatement.
 */
std::shared_ptr<SelectStatement> generateSQLForCheckingTypeCast(
    std::string const& from_expr, boost::format const& cast_syntax_format);

/**
 * @brief Generate a select statement for the target function.
 * 
 * Unlike generateBaseSelect using the tuples from the table for function,
 * This one uses the tuples from the table for data types.
 * 
 * @param func_sign The target function. 
 * @return std::shared_ptr<SelectStatement> The generated statement. 
 */
std::shared_ptr<SelectStatement> generateBaseSelectFromFuncFromTypePreValues(
    FunctionSignature const& func_sign);
}  // namespace SQL
}  // namespace UtilsFunctionStruct