#ifndef UTILS_FUNCTION_IMPORT
#define UTILS_FUNCTION_IMPORT

#include "utils_function_struct.hh"
#include "csv.hpp"

#include <cassert>

namespace UtilsFunctionStruct {

std::string string2TablableString(std::string const & name);
std::string generateFunctionIdentifier(FunctionSignature const & func);

/**
 * @brief We design a vector format to represent the usage of each function.
 * 
 * @param function_description: v[0] = function_name, v[1] = return_type, v[2] = arg1_type, v[3] = arg2_type, ... 
 * @return FunctionSignature 
 */
FunctionSignature importFunctionSignatureFromVector(std::vector<std::string> const & function_description);

/**
 * @brief Import multiple vectors from csv files. Each row represent a vector for a function.
 * 
 * @param csv_string the CSV string.
 * @return std::vector<std::vector<std::string> > the vectors of functions.
 */
std::vector<std::vector<std::string> > importFunctionVectorFromCsvString(
    std::string const &csv_string);
std::string exportFunctionVectorToCsvString(
    std::vector<std::vector<std::string> > const &);
std::vector<std::string> exportFunctionSignatureToFunctionVector(FunctionSignature const &);
}  // namespace UtilsFunctionStruct

#endif