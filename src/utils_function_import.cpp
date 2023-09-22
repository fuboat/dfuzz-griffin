#include "../include/utils_function_import.hh"
#include <boost/algorithm/string/replace.hpp>

namespace UtilsFunctionStruct {

std::string string2TablableString(std::string const & name) {
    std::string result = "t_";

    for (char c : name) {
        if (isalnum(c) || c == '_') {
            result.push_back(c);
        } else {
            result.push_back('x');
            result += std::to_string((int) c);
        }
    }

    return result;
}

std::string generateFunctionIdentifier(FunctionSignature const & func) {

    std::string init_identifier;

    init_identifier = func.m_function_name;
    init_identifier += "_" + func.m_ret.m_data_type_name;

    for (const auto & data_type : func.m_arguments) {
        init_identifier += "_" + data_type.m_data_type_name;
    }

    std::string final_identifier = string2TablableString(init_identifier);

    return final_identifier;
}

/**
 * @brief 
 * 
 * @param function_description: v[0] = function_name, v[1] = return_type, v[2] = arg1_type, v[3] = arg2_type, ... 
 * @return FunctionSignature 
 */
FunctionSignature importFunctionSignatureFromVector(std::vector<std::string> const & function_description) {
    assert(function_description.size() >= 3);

    FunctionSignature func;
    func.m_function_name = function_description[0];
    func.m_ret = DataType(function_description[2]);

    for (int i = 3; i < (int) function_description.size(); ++ i) {
        if (!function_description[i].empty()) {
            func.m_arguments.emplace_back(function_description[i]);
        }
    }

    func.m_function_identifier = generateFunctionIdentifier(func);

    if (function_description[1] == "") {
        func.m_format = getDefaultFunctionFormat(func.m_function_name);
    } else {
        func.m_format = UtilsFunctionStruct::getFunctionFormatFromBoostFormat(
            boost::format(function_description[1]));
    }

    return func;
}

std::vector<std::vector<std::string> > importFunctionVectorFromCsvString(std::string const & csv_string) {
    
    csv::CSVFormat format;
    format.variable_columns(true);
    format.variable_columns(csv::VariableColumnPolicy::KEEP);

    // Read rows from csv file. Note that the read will ignore the header.
    auto rows = csv::parse(csv_string, format);

    std::vector<std::vector<std::string> > function_vectors;

    for (auto & r : rows) {
        std::vector<std::string> function_vector;
        for (auto & c : r) {
            function_vector.push_back(c.get<>());
        }

        function_vectors.push_back(std::move(function_vector));
    }

    return function_vectors;
}

std::string exportFunctionVectorToCsvString(
    std::vector<std::vector<std::string> > const& function_vectors) {
    std::stringstream ss;

    auto writer = csv::make_csv_writer(ss);

    writer << std::make_tuple("Function Name", "Format", "Return Data Type",
                              "Argument 1 Data Type");

    for (const auto& function_vector : function_vectors) {
        writer << function_vector;
    }

    return ss.str();
}

std::string exportFunctionFormatString(FunctionSignature const & func) {

    std::stringstream ss;
    ExprVec exprs;

    std::string magic_str = "^&*#$@**";

    for (int i = 1; i <= (int) func.m_arguments.size(); ++ i) {
        auto expr = std::make_shared<LiteralExpr>();
        expr->m_literal_str = magic_str + std::to_string(i) + magic_str;
        exprs.push_back(expr);
    }

    func.m_format(ss, exprs);

    auto pre_result = ss.str();

    boost::replace_all(pre_result, "%", "%%");
    boost::replace_all(pre_result, magic_str, "%");

    return pre_result;
}

std::vector<std::string> exportFunctionSignatureToFunctionVector(
    FunctionSignature const& func) {

    std::string function_name = func.m_function_name;
    std::string function_format = exportFunctionFormatString(func);
    std::string ret_type = func.m_ret.m_data_type_name;

    std::vector<std::string> function_vectors = { function_name, function_format, ret_type };
    
    for (const auto & data_type : func.m_arguments) {
        function_vectors.push_back(data_type.m_data_type_name);
    }

    return function_vectors;
}
}  // namespace UtilsFunctionStruct
