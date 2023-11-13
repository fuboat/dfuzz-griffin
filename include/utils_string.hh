#ifndef UTILS_STRING_HH
#define UTILS_STRING_HH

#include <string>
#include <vector>
#include <boost/xpressive/xpressive.hpp>

namespace UtilsString {

bool contain_lower_alpha(std::string const& token);
bool contain_upper_alpha(std::string const& token);
bool contain_alpha(std::string const& token);
bool is_low_token(std::string const & token);
std::string replace_char(std::string const& target_string,
                         std::string const& chars_to_replace, char c);
std::string string_to_one_line(std::string const & orig);
long long hash_str(std::string const & str);
std::vector<std::string> split_string(const std::string& input,
                                      const std::string& delimiter);

/**
 * @brief Extract the string literal from expr string.
 * 
 * For example, if str is " SELECT '1' || '1' ", the function will return { '1', '1' }.
 * 
 * @param str The full expr string.
 * @return std::vector<std::string> The string literals.
 */
std::vector<std::string> extract_string_literal(const std::string & str);
bool passBlackListAndWhiteList(std::string& stmt,
                               boost::xpressive::sregex* blacklist,
                               boost::xpressive::sregex* whitelist);
}  // namespace UtilsString

#endif