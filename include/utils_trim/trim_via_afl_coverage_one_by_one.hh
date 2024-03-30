//
// Created by root on 3/9/24.
//

#ifndef GRIFFIN_TRIM_VIA_AFL_COVERAGE_ONE_BY_ONE_HH
#define GRIFFIN_TRIM_VIA_AFL_COVERAGE_ONE_BY_ONE_HH

#include <vector>

#include "uni_clientsProcessor.hh"

#include "utils_trim/trimmer_interface.hh"

namespace UtilsTrim {

    using t_name_testcase_p = std::pair<std::string, std::string>;

    struct AFLppTrimmerWithCoverageOneByOne {

        AFLppTrimmerWithCoverageOneByOne(UtilsTrim::TrimmerInterface *trimmer, std::string dsn_name, int afl_shmid,
                                         int afl_map_size, int repeat_time = 2,
                                         bool mode_return_empty_when_no_newcov = true);

        std::string
        trim_next_one(std::string const &testcase, std::string const &name = "Unamed", bool run_but_not_trim = false);

        // when the test case does not cover new code, this function determines what should be returned
        std::string return_no_newcov_testcase(std::string const & testcase);
    private:

        int m_repeat_time;

        int m_afl_shmid;
        int m_afl_map_size;
        uint8_t * m_afl_ptr;

        std::string m_dsn_name;

        std::vector<uint8_t> m_coverage_history;

        UtilsTrim::TrimmerInterface * m_trimmer;

        UniClientsProcessor m_processor;

        bool m_mode_return_empty_when_no_newcov;

        vector<u_int8_t> run_testcase_bitmap(const string &testcase, int repeat_time);

        void reset_afl_bitmap();
        std::string trim_one(std::string const &testcase, std::vector<int> const &newly_covered_indexes);
    };
}


#endif //GRIFFIN_TRIM_VIA_AFL_COVERAGE_ONE_BY_ONE_HH
