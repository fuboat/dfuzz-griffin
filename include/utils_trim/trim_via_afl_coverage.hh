//
// Created by root on 3/4/24.
//

#ifndef GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH
#define GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH

#include <vector>
#include <functional>

#include "uni_clientsProcessor.hh"

namespace UtilsTrim {

    using t_name_testcase_p = std::pair<std::string, std::string>;

    struct AFLppTrimmerWithCoverage {

        AFLppTrimmerWithCoverage(std::vector<t_name_testcase_p> test_case, std::string dsn_name, int afl_shmid,
                                 int afl_map_size);

        std::vector<t_name_testcase_p>
        trim(std::function<void(t_name_testcase_p const &)> callback = [](t_name_testcase_p const &) {});

        std::string trim_one(std::string const &testcase, std::vector<int> const &newly_covered_indexes,
                             UniClientsProcessor &processor);

    private:

        int m_afl_shmid;
        int m_afl_map_size;
        uint8_t * m_afl_ptr;
        std::string m_dsn_name;
        std::vector<t_name_testcase_p> m_test_cases;
        std::vector<uint8_t> m_coverage_history;

        vector<u_int8_t> run_testcase_bitmap(const string &testcase, UniClientsProcessor &processor, int repeat_time);

        void reset_afl_bitmap();
    };
}

#endif //GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH
