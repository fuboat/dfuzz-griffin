//
// Created by root on 3/4/24.
//

#include <string>
#include <utility>
#include "utils_trim/trim_via_afl_coverage.hh"
#include "utils_trim/trimmer_bruteforce.hh"
#include "uni_clientsProcessor.hh"
#include "utils_shmid.hh"

namespace UtilsTrim {

    AFLppTrimmerWithCoverage::AFLppTrimmerWithCoverage(std::vector<t_name_testcase_p> test_cases, std::string dsn_name,
                                                       int afl_shmid, int afl_map_size) :
            m_test_cases(std::move(test_cases)), m_dsn_name(std::move(dsn_name)), m_afl_shmid(afl_shmid),
            m_afl_map_size(afl_map_size) {
    }

    std::vector<t_name_testcase_p> AFLppTrimmerWithCoverage::trim() {

        auto *afl_ptr = (uint8_t *) UtilsShmid::get_ptr_by_shmid(m_afl_shmid);
        auto afl_map_size = m_afl_map_size;

        std::vector<t_name_testcase_p> trimmed_testcases;

        m_coverage_history = std::vector<u_int8_t>(afl_map_size, 0);

        setenv("SQLSIM_DSN_NAME", m_dsn_name.c_str(), 1);
        setenv("__AFL_SHM_ID", std::to_string(m_afl_shmid).c_str(), 1);

        UniClientsProcessor processor;
        UniClientsProcessor::CaseStatus ret;

        do
            ret = processor.run_testcase("SELECT 1");
        while (ret != UniClientsProcessor::CaseStatus::SUCCESS);

        for (auto const &[name, testcase]: m_test_cases) {
            memset(afl_ptr, 0, afl_map_size);
            processor.run_testcase(testcase);

            std::vector<int> newly_covered_indexes;

            for (int i = 0; i < afl_map_size; i++) {
                if (afl_ptr[i] && !m_coverage_history[i]) {
                    newly_covered_indexes.push_back(i);
                    m_coverage_history[i] = 1;
                }
            }

            if (!newly_covered_indexes.empty()) {
                // 如果确实新覆盖了一些代码块，那么就保留这个测试用例，并且对其进行Trim操作
                auto trimmed_testcase = this->trim_one(testcase, newly_covered_indexes, processor);
                trimmed_testcases.emplace_back(name, std::move(trimmed_testcase));
            }
        }

        // 返回修剪后的测试用例
        return trimmed_testcases;
    }

    std::string AFLppTrimmerWithCoverage::trim_one(const string &testcase, const vector<int> &newly_covered_indexes,
                                                   UniClientsProcessor &processor) {
        TrimmerBurteForce trimmer(testcase);

        while (!trimmer.is_trim_done()) {
            auto cur_testcase = trimmer.get_cur_trim_case();
            auto afl_ptr = (uint8_t *) UtilsShmid::get_ptr_by_shmid(m_afl_shmid);

            memset(afl_ptr, 0, m_afl_map_size);
            processor.run_testcase(cur_testcase);

            bool is_trim_success = true;

            for (auto index : newly_covered_indexes) {
                if (!afl_ptr[index]) {
                    // 如果新覆盖的代码块没有被激活，那么说明这次的trim操作无效。
                    is_trim_success = false;
                    break;
                }
            }

            is_trim_success? trimmer.trim_succeed() : trimmer.trim_fail();
        }

        return trimmer.get_cur_trim_case();
    }

}