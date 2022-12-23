#ifndef UTILS_STRING_HH
#define UTILS_STRING_HH

#include <string>

namespace UtilsString {

bool contain_lower_alpha(std::string const& token);
bool contain_upper_alpha(std::string const& token);
bool contain_alpha(std::string const& token);
bool is_low_token(std::string const & token);
std::string replace_char(std::string const& target_string,
                         std::string const& chars_to_replace, char c);
std::string string_to_one_line(std::string const & orig);
long long hash_str(std::string const & str);
}  // namespace UtilsString

#endif