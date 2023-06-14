#include <string>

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
vector<string> split_string_by_char(std::string const& str,
                                    char delimiter = '\0');
}  // namespace SquirrelAdaptor