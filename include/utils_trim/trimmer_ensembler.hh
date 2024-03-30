//
// Created by root on 3/7/24.
//

#ifndef GRIFFIN_TRIMMER_ENSEMBLER_HH
#define GRIFFIN_TRIMMER_ENSEMBLER_HH

#include "utils_trim/trimmer_interface.hh"
#include "utils_trim/trimmer_braket_replace.hh"
#include <iostream>

namespace UtilsTrim {
    struct TrimmerEnsembler : public TrimmerInterface {

        std::vector<TrimmerInterface *> m_trimmers;
        std::string m_original_testcase;
        std::string m_current_testcase;

        int m_current_trimmer_index{};

        TrimmerEnsembler(std::string const &testcase, std::vector<TrimmerInterface *> const &trimmers)
                : m_original_testcase(testcase), m_trimmers(trimmers) {
            init(testcase);
        }

        void init(std::string const & testcase) override {
            m_original_testcase = testcase;
            m_current_testcase = testcase;
            m_current_trimmer_index = 0;
            if (!m_trimmers.empty()) {
                m_trimmers[m_current_trimmer_index]->init(m_current_testcase);
            }
        }

        bool is_trim_done() override {
            return !is_trimmer_index_valid() || get_cur_trimmer()->is_trim_done();
        }

        std::string get_cur_trim_case() override {
            if (!is_trimmer_index_valid()) {
                return m_trimmers.back()->get_cur_trim_case();
            }

            return get_cur_trimmer()->get_cur_trim_case();
        }

        void trim_succeed() override {
            get_cur_trimmer()->trim_succeed();
            fix_trimmer_index();
        }

        void trim_fail() override {
            auto trimmer = get_cur_trimmer();
            trimmer->trim_fail();
            fix_trimmer_index();
        }

    private:
        bool is_trimmer_index_valid() const {
            return 0 <= m_current_trimmer_index && m_current_trimmer_index < (int) m_trimmers.size();
        }

        TrimmerInterface *get_cur_trimmer() {
            if (!is_trimmer_index_valid()) {
                return nullptr;
            }
            return m_trimmers[m_current_trimmer_index];
        }

        void fix_trimmer_index() {
            while (is_trimmer_index_valid() && get_cur_trimmer()->is_trim_done()) {
                m_current_testcase = get_cur_trimmer()->get_cur_trim_case();
                m_current_trimmer_index++;
                if (is_trimmer_index_valid()) {
//                    std::cerr << "i = " << ((TrimmerBraketReplace*) m_trimmers[m_current_trimmer_index - 1])->token_splitted.size() << std::endl;
//                    std::cerr << "Testcase When Switch: " << m_current_testcase << std::endl;
                    m_trimmers[m_current_trimmer_index]->init(m_current_testcase);
                }
            }
        }
    };
}

#endif //GRIFFIN_TRIMMER_ENSEMBLER_HH
