#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutator.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"
#include "../postgres/parser/bison_parser.h"
#include "../postgres/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/parser/bison_parser.h"
#include "../sqlite/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#include <cassert>

// #include "../custom_mutator/lego.hh"
#include "../adaptor/adaptor.hh"
#include "debug_helper.hh"
#include "dmp_diff.hpp"
#include "utils.hh"
#include "utils_string.hh"

extern const char *stmtStr;

#include <algorithm>
#include <vector>

using Point = std::pair<int, int>;

std::string escape_string(const std::string &s) {
    std::string res;
    for (char c : s) {
        switch (c) {
            case '\\':
                res.append("\\\\");
                break;
            case '\n':
                res.append("\\n");
                break;
            case '\r':
                res.append("\\r");
                break;
            case '\t':
                res.append("\\t");
                break;
            case '\"':
                res.append("\\\"");
                break;
            default:
                res.push_back(c);
                break;
        }
    }
    return res;
}

namespace SquirrelAdaptor {
    std::vector<std::string> lex_string(std::string const &content);
};

int main() {
    auto content = getfilecontent("/tmp/zzz");
    SquirrelAdaptor::lex_string(content);

    return 0;
}