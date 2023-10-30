#ifndef TRIMMER_INTERFACE_HH
#define TRIMMER_INTERFACE_HH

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