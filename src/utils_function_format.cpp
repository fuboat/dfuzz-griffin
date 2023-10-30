#include "../include/utils_function_format.hh"

namespace UtilsFunctionStruct {
namespace Format {

boost::format getDefaultTypeCasting(DataType const & datatype) {
    return boost::format("CAST(%1% AS " + datatype.m_data_type_name + ")");
}

}
}  // namespace UtilsFunctionStruct