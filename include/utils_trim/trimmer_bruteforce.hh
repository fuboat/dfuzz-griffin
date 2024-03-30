#ifndef TRIMMER_BRUTEFORCE_HH
#define TRIMMER_BRUTEFORCE_HH
#include "trimmer_interface.hh"

namespace UtilsTrim {
struct TrimmerBurteForce : TrimmerInterface {
   public:
    TrimmerBurteForce(std::string const& case_to_trim);
    virtual bool is_trim_done() override;
    virtual std::string get_cur_trim_case() override;
    virtual void init(std::string const& case_to_trim) override;

    /* If the ret value of get_cur_trim_case() cannot trigger the bug, then call
     * trim_fail() to tell the trimmer. Otherwise, call trim_succeed(). */
    virtual void trim_succeed() override;
    virtual void trim_fail() override;

   protected:
    std::string original_case;
    std::vector<std::string> token_splitted;
    int cur_pos {};
    int cur_length {};

    virtual void next_state();
    bool is_in_delete_area(int idx);
};
}  // namespace SquirrelTrimmer

#endif