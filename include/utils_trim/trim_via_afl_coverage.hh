//
// Created by root on 3/4/24.
//

#ifndef GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH
#define GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH

#include <vector>

#include "uni_clientsProcessor.hh"

namespace UtilsTrim {

    using t_name_testcase_p = std::pair<std::string, std::string>;

    struct AFLppTrimmerWithCoverage {

        AFLppTrimmerWithCoverage(std::vector<t_name_testcase_p> test_case, std::string dsn_name, int afl_shmid,
                                 int afl_map_size);

        std::vector<t_name_testcase_p> trim();

        std::string trim_one(std::string const &testcase, std::vector<int> const &newly_covered_indexes,
                             UniClientsProcessor &processor);

    private:

        int m_afl_shmid;
        int m_afl_map_size;
        std::string m_dsn_name;
        std::vector<t_name_testcase_p> m_test_cases;
        std::vector<uint8_t> m_coverage_history;
    };
}

#endif //GRIFFIN_TRIM_VIA_AFL_COVERAGE_HH
