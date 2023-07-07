#include <string>

namespace SquirrelAdaptor {
using namespace std;

std::string getSquirrelParsable(std::string const& originalTestcase);
std::string diff3Merge(std::string const& originCase,
                       std::string const& parsableCase,
                       std::string const& mutatedCase);
std::string diff3Merge(std::string const& originCase,
                       std::string const& mutatedCase);
std::string diff3MergeWithZeroReturn(std::string const &originCase,
                                     std::string const &parsableCase,
                                     std::string const &mutatedCase);
vector<string> split_string_by_char(std::string const& str,
                                    char delimiter = '\0');
string concat_string(vector<string> const & strs, string const & join_str);
string IR2stringWithZero(IR * ir);
void newline2zero(std::string & str);
}  // namespace SquirrelAdaptor