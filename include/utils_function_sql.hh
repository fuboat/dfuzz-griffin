#include "../include/utils_function_struct.hh"

namespace UtilsFunctionStruct {
namespace SQL {

std::string generateCreateTableStatementForMagicValue(
    FunctionSignature const& func);

std::string generateBaseSelectFromFunc(FunctionSignature const& func);

std::string generateInsertAllNullValue(FunctionSignature const & func);
}  // namespace SQL
}  // namespace UtilsFunctionStruct