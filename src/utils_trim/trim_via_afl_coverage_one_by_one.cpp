//
// Created by root on 3/9/24.
//

#include <boost/format.hpp>
#include <string>
#include <utility>
#include "utils_trim/trim_via_afl_coverage_one_by_one.hh"
#include "utils_trim/trimmer_bruteforce.hh"
#include "utils_trim/trimmer_enable_braket_check.hh"
#include "uni_clientsProcessor.hh"
#include "utils_shmid.hh"
#include "utils_trim/trimmer_braket_replace.hh"
#include "utils_trim/trimmer_ensembler.hh"

#include <algorithm>

namespace UtilsTrim {

    const int TESTCASE_SIZE_LIMIT = 3000;

    AFLppTrimmerWithCoverageOneByOne::AFLppTrimmerWithCoverageOneByOne(UtilsTrim::TrimmerInterface *trimmer,
                                                                       std::string dsn_name,
                                                                       int afl_shmid, int afl_map_size, int repeat_time,
                                                                       bool mode_return_empty_when_no_newcov)
            :
            m_trimmer(trimmer), m_dsn_name(std::move(dsn_name)),
            m_afl_shmid(afl_shmid),
            m_afl_map_size(afl_map_size),
            m_repeat_time(repeat_time),
            m_mode_return_empty_when_no_newcov(mode_return_empty_when_no_newcov) {

        m_afl_ptr = (uint8_t *) UtilsShmid::get_ptr_by_shmid(m_afl_shmid);
        m_coverage_history = std::vector<u_int8_t>(afl_map_size, 0);

        // 准备环境变量，以便于UniClientsProcessor能够正常工作，同时保证reset脚本能够正常绑定到AFL的共享内存上
        setenv("SQLSIM_DSN_NAME", m_dsn_name.c_str(), 1);
        setenv("__AFL_SHM_ID", std::to_string(m_afl_shmid).c_str(), 1);

        m_processor.m_run_case_mode = UniClientsProcessor::RunCaseMode::NoMetadata;
    }

    void AFLppTrimmerWithCoverageOneByOne::reset_afl_bitmap() {
        memset(m_afl_ptr, 0, m_afl_map_size);
    }

    std::vector<u_int8_t>
    AFLppTrimmerWithCoverageOneByOne::run_testcase_bitmap(std::string const &testcase, int repeat_time = 3) {
        std::vector<u_int8_t> result_bitmap(m_afl_map_size, 1);

        for (int i = 0; i < repeat_time; i++) {
            reset_afl_bitmap();
            m_processor.run_testcase(testcase);
            for (int j = 0; j < m_afl_map_size; j++) {
                result_bitmap[j] &= !!m_afl_ptr[j];
            }
        }

        return result_bitmap;
    }

    std::string
    AFLppTrimmerWithCoverageOneByOne::trim_next_one(std::string const &testcase, std::string const &name,
                                                    bool run_but_not_trim) {
        UniClientsProcessor::CaseStatus ret;

        do {
            LOG_(2) << "[DEBUG][AFL Trimmer One by One] Trying to connect to database..." << std::endl;
            ret = m_processor.run_testcase("SELECT 1");
        } while (ret != UniClientsProcessor::CaseStatus::SUCCESS);

        LOG_(2) << "[DEBUG][AFL Trimmer One by One] Connection is built." << std::endl;

        // 忽略过大的测试用例
        if (testcase.size() > TESTCASE_SIZE_LIMIT) {
            return return_no_newcov_testcase(testcase);
        }

        // 记录每个测例新覆盖到的代码块
        auto bitmap = run_testcase_bitmap(testcase, m_repeat_time);

        std::vector<int> newly_covered_indexes;

        for (int i = 0; i < m_afl_map_size; i++) {
            if (bitmap[i] && !m_coverage_history[i]) {
                newly_covered_indexes.push_back(i);
                m_coverage_history[i] = 1;
            }
        }

        if (!newly_covered_indexes.empty()) {
            // 如果确实新覆盖了一些代码块，那么就保留这个测试用例，并且对其进行Trim操作
            LOG_(0) << "[INFO] One interesting test case found. " << " Newly covered indexes: "
                    << newly_covered_indexes.size() << ", Total covered currently: "
                    << UtilsShmid::calc_covered_bytes(m_coverage_history.data(), m_afl_map_size)
                    << ", Test case name: " << name
                    << std::endl;
        }

        if (run_but_not_trim) {
            LOG_(0) << "[INFO]" << " Run but not trim mode. Skip this test case." << std::endl;
            return return_no_newcov_testcase(testcase);
        } else if (!newly_covered_indexes.empty()) {
            auto trimmed_testcase = this->trim_one(testcase, newly_covered_indexes);
            return trimmed_testcase;
        } else {
            LOG_(0) << "[DEBUG] boring test case: " << name << std::endl;
            return return_no_newcov_testcase(testcase);
        }
    }

    std::string
    AFLppTrimmerWithCoverageOneByOne::trim_one(const string &testcase, const vector<int> &newly_covered_indexes) {

        if (testcase.empty()) {
            return testcase;
        }

        int steps_done = 0;
        int steps_succeed = 0;
        int last_succeed_case_size = (int) testcase.size();

        TrimmerInterface & trimmer = *m_trimmer;

        trimmer.init(testcase);

        while (!trimmer.is_trim_done()) {
            ++steps_done;

            auto cur_testcase = trimmer.get_cur_trim_case();
            auto bitmap = run_testcase_bitmap(cur_testcase, m_repeat_time);

            bool is_trim_success = true;

            for (auto index: newly_covered_indexes) {
                if (!bitmap[index]) {
                    // 如果新覆盖的代码块没有被激活，那么说明这次的trim操作无效。
                    is_trim_success = false;
                    break;
                }
            }

            is_trim_success ? ++steps_succeed, (last_succeed_case_size = cur_testcase.size()), trimmer.trim_succeed()
                            : trimmer.trim_fail();

            LOG_(0) << "\r" <<
                    boost::format(
                            " === Trimming progress: %d steps done, %d steps succeed, origin sz: %d, cur sz: %d ===") %
                    steps_done % steps_succeed % testcase.size() % last_succeed_case_size << std::flush;
        }

        auto trimmed_testcase = trimmer.get_cur_trim_case();
        auto trim_ratio = 1 - (double) trimmed_testcase.size() / testcase.size();

        LOG_(0) << std::endl;
        LOG_(0) << boost::format(" === Trimming done. Final Size = %d, Trim ratio = %.2f ===") % trimmed_testcase.size() %
                   trim_ratio << std::endl;

        return trimmed_testcase;
    }

    std::string AFLppTrimmerWithCoverageOneByOne::return_no_newcov_testcase(const string &testcase) {
        if (m_mode_return_empty_when_no_newcov) {
            return std::string(1, 0);
        } else {
            return testcase;
        }
    }

}