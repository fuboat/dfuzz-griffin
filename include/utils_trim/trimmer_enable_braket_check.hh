#include "utils_trim/trimmer_bruteforce.hh"

#include <iostream>

namespace UtilsTrim {
class TrimmerBfEnableBraketCheck : public TrimmerBurteForce {
public:
    TrimmerBfEnableBraketCheck(std::string const& case_to_trim) : TrimmerBurteForce(case_to_trim) {}

    void check_braket() {
        while (true) {
            if (is_trim_done()) {
                return;
            }

            int left_braket = 0;

            for (int i = 0; i < (int) token_splitted.size(); ++i) {
                if (!(is_in_delete_area(i))) {
                    if (token_splitted[i] == "(") {
                        ++left_braket;
                    } else if (token_splitted[i] == ")") {
                        --left_braket;
                    }
                }

                if (left_braket < 0) {
                    break;
                }
            }

            if (left_braket != 0) {
                TrimmerBurteForce::trim_fail();
            } else {
                break;
            }
        }
    }

    void init(std::string const & case_to_trim) override {
        TrimmerBurteForce::init(case_to_trim);
        check_braket();
    }

    void trim_succeed() override {
        TrimmerBurteForce::trim_succeed();
        check_braket();
    }

    void trim_fail() override {
        TrimmerBurteForce::trim_fail();
        check_braket();
    }
};
}