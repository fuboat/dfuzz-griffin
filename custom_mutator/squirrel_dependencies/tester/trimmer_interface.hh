#ifndef TRIMMER_INTERFACE_HH
#define TRIMMER_INTERFACE_HH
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

#include <string>
#include <vector>

struct IR;
struct Mutator;

namespace SquirrelTrimmer {
struct TrimmerInterface {
   public:
    virtual ~TrimmerInterface() {};

    virtual bool is_trim_done() = 0;
    virtual std::string get_cur_trim_case() = 0;
    virtual void init(std::string const& case_to_trim) = 0;

    /* If the ret value of get_cur_trim_case() cannot trigger the bug, then call
     * trim_fail() to tell the trimmer. Otherwise, call trim_succeed(). */
    virtual void trim_succeed() = 0;
    virtual void trim_fail() = 0;
};
}  // namespace SquirrelTrimmer

#endif