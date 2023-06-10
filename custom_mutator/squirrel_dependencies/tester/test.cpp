#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
#include "../mysql/include/mutate.h"
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutate.h"
#include "../postgres/parser/flex_lexer.h"
#include "../postgres/parser/bison_parser.h"
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/parser/flex_lexer.h"
#include "../sqlite/parser/bison_parser.h"
using SqlStmt = Program;
#endif

#include <cassert>
#include "utils.hh"
#include "utils_string.hh"

extern const char * stmtStr;


std::string escape_string(const std::string &s) {
    std::string res;
    for (char c : s) {
        switch (c) {
            case '\\': res.append("\\\\"); break;
            case '\n': res.append("\\n"); break;
            case '\r': res.append("\\r"); break;
            case '\t': res.append("\\t"); break;
            case '\"': res.append("\\\""); break;
            default: res.push_back(c); break;
        }
    }
    return res;
}

int main(int argc, char ** argv) {

    assert(UtilsString::replace_char(std::string("\0\0", 2), std::string("\0", 1), '\n') == "\n\n");

    if (argc != 2) {
        std::cout << "Usage: <input_file>" << std::endl;
        exit(1);
    }

    std::string content_orig = getfilecontent(argv[1]);
    std::string content = UtilsString::replace_char(content_orig, std::string("\0", 1), '\n');

    yyscan_t scanner;
    YY_BUFFER_STATE buffer;
    YYSTYPE yylval;
    YYLTYPE yylloc;
    ff_lex_init(&scanner);
    buffer = ff__scan_string(content.c_str(), scanner);
    while(ff_lex(&yylval, &yylloc, scanner) != 0);
    ff__delete_buffer(buffer, scanner);
    ff_lex_destroy(scanner);

#ifdef SQUIRREL_SQLITE
    assert(tokenname_content_list_inner.empty());

    int len_total = 0;
    for (const auto & t : tokenname_content_list) {
        std::cout << t.first << ": \"" << escape_string(t.second) << "\"" << std::endl;
        len_total += t.second.length();
    }
    assert(len_total == content.length());
    
#endif
    SqlStmt * sql = parser(content);

    assert(sql != NULL);

    return 0;
}

const char * stmtStr = R"SQL(SELECT /**/ 1)SQL";
