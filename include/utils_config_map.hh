#ifndef UTILS_CONFIG_MAP
#define UTILS_CONFIG_MAP

#include <map>
#include <string>

#include "../include/utils.hh"

namespace UtilsConfigMap {

extern const char * SQLSIM_INI_CLIENT_ID_TOKEN;
extern const char * SQLSIM_RESET_BASH_SCRIPT_TOKEN;

struct ci_char_traits : public std::char_traits<char> {
    static bool eq(char c1, char c2) { return toupper(c1) == toupper(c2); }
    static bool ne(char c1, char c2) { return toupper(c1) != toupper(c2); }
    static bool lt(char c1, char c2) { return toupper(c1) <  toupper(c2); }
    static int compare(const char* s1, const char* s2, size_t n) {
        while( n-- != 0 ) {
            if( toupper(*s1) < toupper(*s2) ) return -1;
            if( toupper(*s1) > toupper(*s2) ) return 1;
            ++s1; ++s2;
        }
        return 0;
    }
    static const char* find(const char* s, int n, char a) {
        while( n-- > 0 && toupper(*s) != toupper(a) ) {
            ++s;
        }
        return s;
    }
};

struct CaseInsensitiveString: public std::basic_string<char, ci_char_traits> {
    using std::basic_string<char, ci_char_traits>::basic_string;

    CaseInsensitiveString(std::string const & str):
        std::basic_string<char, ci_char_traits>(str.data(), str.size()) {}
    
    CaseInsensitiveString(const std::basic_string<char, ci_char_traits> & it):
        std::basic_string<char, ci_char_traits>(it) {}

    operator std::string () const { return std::string(this->data(), this->size()); }
};

typedef std::map<CaseInsensitiveString, std::string> ConfigMap;

ConfigMap convert_config_map_with_id(ConfigMap const & config_map, std::string const & id_token, int id);
ConfigMap convert_config_map_with_id(ConfigMap const & config_map, int id);

}

#endif