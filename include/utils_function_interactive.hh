#ifndef UTILS_FUNCTION_INTERACTIVE_HH
#define UTILS_FUNCTION_INTERACTIVE_HH

#include <string>
#include <boost/format.hpp>

#include "../include/utils_odbc.hh"

namespace UtilsFunctionStruct {
namespace Interactive {
/**
 * @brief Check whether the type casting succeeds.
 * 
 * @param client The client object to connect to DBMS. 
 * @param from_expr The original expr to cast.
 * @param to_type The target type of the casting.
 * @param cast_syntax_format The format of the cast grammar.
 * @return true type casting succeeds.
 * @return false type casting fails.
 */
bool checkTypeCast(UtilsODBC::Client& client, std::string const& from_expr,
                   std::string const& to_type,
                   boost::format const& cast_syntax_format = boost::format("CAST(%1% AS %2%)"));

/**
 * @brief Check whether the type casting succeeds.
 * 
 * @param client The client object to connect to DBMS. 
 * @param from_expr The original expr to cast.
 * @param cast_syntax_format The format of the cast grammar to some type, such
 * as "ST_PointFromText(%1%)".
 * @return true type casting succeeds.
 * @return false type casting fails.
 */
bool checkTypeCast(UtilsODBC::Client& client, std::string const& from_expr,
                   boost::format const& cast_syntax_format);
}
}

#endif