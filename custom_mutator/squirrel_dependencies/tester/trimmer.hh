#ifndef TRIMMER_HH
#define TRIMMER_HH
#include "trimmer_interface.hh"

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

struct IR;
struct Mutator;

namespace SquirrelTrimmer {
struct Trimmer : TrimmerInterface {
   public:
    Trimmer(std::string const& case_to_trim, Mutator * mutator);
    ~Trimmer();

    bool is_trim_done();
    std::string get_cur_trim_case();
    void init(std::string const& case_to_trim);

    /* If the ret value of get_cur_trim_case() cannot trigger the bug, then call
     * trim_fail() to tell the trimmer. Otherwise, call trim_succeed(). */
    void trim_succeed();
    void trim_fail();

   private:

    /* (Inner function) each time the state is updated, call the function to
     * generate the trimmed test case. */
    void generate_trimmed_case();

    /* Original test cases and their IRs */
    std::string original_case;
    IR* original_ir;

    /* Store the value of get_cur_trim_case() */
    std::string trimmed_case;

   public:
    /* The state for trimming operation */
    IR* m_current_pos;
    enum { EMPTY = 0, SUBTREE = 1, REPLACE = 2, LEFT_UP = 3, RIGHT_UP = 4 } m_current_trim_opt;
    IR* m_current_replacement_old;
    IR* m_current_replacement_new; 
    /* (Not deepcopy) When current opt is REPLACE, trimmer will generate a IR with the same type and store it at m_current_replacement. */
    std::vector<IR*> m_ancestors;
    bool is_valuable_node_current();
    void work_to_next_node();
    void next_state();
    void replace_child_of_cur_pa(IR * origin, IR * target);
    IR * cur_root();
    IR * cur_pa();

   private:
    /* The mutator to provide the replace opt */
    Mutator * mutator;
    std::map<IRTYPE, IR*> min_IR;
    void prepare_the_min_size_IR_with_type();
};
}  // namespace SquirrelTrimmer

#endif