#ifndef TRIMMER_BRUTEFORCE_HH
#define TRIMMER_BRUTEFORCE_HH
#include "trimmer_interface.hh"

namespace SquirrelTrimmer {
struct TrimmerBurteForce : TrimmerInterface {
   public:
    TrimmerBurteForce(std::string const& case_to_trim);
    bool is_trim_done() override;
    std::string get_cur_trim_case() override;
    void init(std::string const& case_to_trim) override;

    /* If the ret value of get_cur_trim_case() cannot trigger the bug, then call
     * trim_fail() to tell the trimmer. Otherwise, call trim_succeed(). */
    void trim_succeed() override;
    void trim_fail() override;

   private:
    std::string original_case;
    std::vector<std::string> token_splitted;
    int cur_pos;
    int cur_length;

    void next_state();
};
}  // namespace SquirrelTrimmer

#endif