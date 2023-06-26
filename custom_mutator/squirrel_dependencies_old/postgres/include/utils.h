#ifndef __UTILS_H__
#define __UTILS_H__

#include <string>
#include <vector>
#include "../parser/bison_parser.h"
#include "../parser/flex_lexer.h"
using std::vector;
using std::string;

#define get_rand_int(range) rand()%(range)
#define vector_rand_ele_safe(a) (a.size()!=0?a[get_rand_int(a.size())]:gen_id_name())
#define vector_rand_ele(a) (a[get_rand_int(a.size())])

void trim_string(string &);

string gen_string();

double gen_float();

long gen_long();

int gen_int();

void strip(std::string &str);

uint64_t fucking_hash ( const void * key, int len );

vector<string> get_all_files_in_dir(const char * dir_name);

vector<string> splitlines(const string & str);

string unionlines(const vector<string> & stmts);

SqlStmt * parser(string sql);

#endif


