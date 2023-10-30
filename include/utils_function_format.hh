#ifndef UTILS_FUNCTION_FORMAT_HH
#define UTILS_FUNCTION_FORMAT_HH

#include <boost/format.hpp>

#include <string>

#include "../include/utils_function_struct.hh"

namespace UtilsFunctionStruct {
namespace Format {

/**
 * @brief Get the Default Type Casting object.
 *
 * The returned formating object represents
 * how to convert a value to a target datatype
 * in sql statement.
 *
 * @param datatype The data type. Such as DataType("CHAR").
 * @return boost::format The format. Such as boost::format("CAST(%1% AS CHAR)")
 */
boost::format getDefaultTypeCasting(DataType const & datatype);

}
}  // namespace UtilsFunctionStruct

#endif