#define TESTCASE_SIZE 4000

#include <string>
#include <vector>

void fill_testcase(std::string & testcase);
void split_string(char *str, char *delim, std::vector<std::string> &strs_out);
std::string getfilecontent(const uint8_t * filename);
void writefilecontent(const uint8_t * filename, std::string const & content);
