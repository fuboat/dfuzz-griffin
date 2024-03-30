//
// Created by root on 3/7/24.
//

#ifndef GRIFFIN_TRIMMER_BRAKET_REPLACE_HH
#define GRIFFIN_TRIMMER_BRAKET_REPLACE_HH

#include "utils_trim/trimmer_interface.hh"

namespace UtilsTrim {
    class TrimmerBraketReplace : public TrimmerInterface {
    public:
        explicit TrimmerBraketReplace(std::string const& case_to_trim, bool replace_func_name_mode = 0);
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

        bool replace_func_name_mode {};

        virtual void next_state();

        int find_paired_left_bracket(int idx);
        int find_paired_right_bracket(int idx);
        int get_previous_unpaired_bracket(int idx);
        int get_next_unpaired_bracket(int idx);


        friend struct TrimmerEnsembler;

    };
}

#endif //GRIFFIN_TRIMMER_BRAKET_REPLACE_HH
