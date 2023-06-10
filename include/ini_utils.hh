#ifndef INI_UTILS_HH
#define INI_UTILS_HH

#include <string>
#include <map>

#define ODBC_INI_PATH (getenv("ODBCINI") ? getenv("ODBCINI") : "/root/.odbc.ini")

extern const char * g_odbc_ini_path;

struct IniParser {
    IniParser(std::string const & ini_content);
    bool get(std::string const & key, std::string & value) const;
    void set(std::string const & key, std::string const & value);
    std::map<std::string, std::string> const & get_map() const;
    std::map<std::string, std::string> const get_sub_map_by_prefix(std::string const & pre) const;

private:
    std::map<std::string, std::string> kv_map;
};

#endif
