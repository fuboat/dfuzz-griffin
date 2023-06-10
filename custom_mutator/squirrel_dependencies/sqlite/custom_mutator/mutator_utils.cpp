#include "mutator_utils.hh"
#include <sstream>
#include <cstring>
#include <fstream>
#include "../include/utils.h"

using namespace std;

void fill_testcase(std::string & testcase) {
  // while (testcase.size() < TESTCASE_SIZE) {
  //   testcase.push_back('\0');
  // }
}

// string ltrim(const string &str)
// {
//     int pos = str.find_first_not_of(" \n\r\t");
//     if (pos > 0)
//         return str.substr(pos);
//     else
//         return str;
// }

// string rtrim(const string &str)
// {
//     return str.substr(0, str.find_last_not_of(" \n\r\t") + 1);
// }

// string trim(const string &str)
// {
//     return ltrim(rtrim(str));
// }

// bool startWith(const string &str, const string &head)
// {
//     return str.compare(0, head.size(), head) == 0;
// }

// void split_string(char *str, char *delim, vector<string> &strs_out)
// {

//     string sstr, sdelim(delim), tmp;
//     stringstream sstream(str);

//     if ("" == string(str))
//         return;

//     while (getline(sstream, tmp))
//     {
//         // tmp = ltrim(tmp);
//         if (!startWith(tmp, "#") && !startWith(tmp, "--"))
//         {
//             sstr.append(tmp);
//         }
//     }

//     char *tmp_str = new char[sstr.length() + 1];
//     memset(tmp_str, 0, sstr.length() + 1);
//     strcpy(tmp_str, sstr.c_str());

//     char *p = strtok(tmp_str, delim);
//     while (p)
//     {
//         string s = p;

//         if (s.length() > 3)
//         {
//             // cout<<"==>"<<s<<","<<s.length()<<endl;
//             s = ltrim(s);

//             if (startWith(s, "#") || startWith(s, "--"))
//             {
//                 int pos = s.find('\n');
//                 if (pos == -1)
//                 {
//                     pos = s.find('\0');
//                 }
//                 if (pos == -1)
//                 {
//                     pos = s.length() - 1;
//                 }
//                 // cout<<"-->"<<s<<","<<pos<<endl;
//                 s.erase(0, pos + 1);
//             }
//             if (trim(s).length() > 2)
//             {
//                 strs_out.push_back(trim(s));
//             }
//         }

//         p = strtok(NULL, delim);
//     }

//     return;
// }

std::string getfilecontent(const uint8_t * filename) {
  std::ifstream in((const char *) filename);
  std::ostringstream sstr;
  sstr << in.rdbuf();
  return sstr.str();  
}

void writefilecontent(const uint8_t * filename, std::string const & content) {
  std::ofstream out((const char *) filename);
  out << content;
  out.close();
}
