//
// Created by root on 3/8/24.
//

#ifndef GRIFFIN_TRIMMER_PYTHON_HH
#define GRIFFIN_TRIMMER_PYTHON_HH

#include <string>
#include <boost/python.hpp>

#include "utils_trim/trimmer_interface.hh"

namespace UtilsTrim {
    struct TrimmerPython : public TrimmerInterface {
    public:
        bool is_trim_done() override;
        std::string get_cur_trim_case() override;
        void init(std::string const& case_to_trim) override;

        /* If the ret value of get_cur_trim_case() cannot trigger the bug, then call
         * trim_fail() to tell the trimmer. Otherwise, call trim_succeed(). */
        void trim_succeed() override;
        void trim_fail() override;

        TrimmerPython(const std::string &case_to_trim, const std::string &dialect_name,
                      const std::string &path_to_py_dir, const std::string &module_name);

        boost::python::object py_init_func, py_get_cur_trim_case_func, py_is_trim_done_func,
                py_trim_succeed_func, py_trim_fail_func;

        std::string m_dialect_name;
        bool is_in_error_state = false;
        std::string last_succ_trimmed_testcase;
    };
}

#endif //GRIFFIN_TRIMMER_PYTHON_HH
