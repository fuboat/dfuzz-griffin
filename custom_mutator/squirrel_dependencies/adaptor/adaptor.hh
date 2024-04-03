#include <string>

struct Mutator;
void lexyacc_delete();

namespace SquirrelAdaptor {
std::string getSquirrelParsable(std::string const& originalTestcase);
std::string diff3Merge(std::string const& originCase,
                       std::string const& parsableCase,
                       std::string const& mutatedCase);
std::string diff3Merge(std::string const& originCase,
                       std::string const& mutatedCase);
std::string diff3MergeWithZeroReturn(std::string const &originCase,
                                     std::string const &parsableCase,
                                     std::string const &mutatedCase);
std::vector<std::string> split_string_by_char(std::string const& str,
                                    char delimiter = '\0');
std::string concat_string(std::vector<std::string> const & strs, std::string const & join_str);
std::string IR2stringWithZero(IR * ir);
void newline2zero(std::string & str);
bool compareStringTokens(std::string const & a, std::string const & b);

/*
    straightly use the parser() function and translate() function 
    of squirrel to get the IR
*/
IR* sql2IR(std::string const & testcase);
std::string sql2IR2sql(std::string const & testcase);
void split_statements_smart(std::string const& stmts,
                            std::vector<std::string>& result,
                            int max_semicolon_count = 10);
void split_statements_simple(const string& stmts, vector<string>& result,
                             char split_char = ';');
void destroy_mutator(Mutator * mutator);

/*
 * typename <-> typeid for squirrel types.  
*/
int getTypeIdByName(std::string const & name);
int getDataTypeIdByName(std::string const & name);
std::string getTypeNameById(int id);
std::string getDataTypeNameById(int id);

/* String operation. */
std::string replaceAllSubstrings(std::string str, const std::string& from, const std::string& to);
}  // namespace SquirrelAdaptor