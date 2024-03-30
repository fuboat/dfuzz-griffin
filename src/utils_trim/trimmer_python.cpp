//
// Created by root on 3/8/24.
//

#include <boost/python.hpp>

#include <iostream>

#include "utils_trim/trimmer_python.hh"

namespace UtilsTrim {

    namespace py = boost::python;

    bool UtilsTrim::TrimmerPython::is_trim_done() {
        if (is_in_error_state) {
            return true;
        }

        try {
            return py::extract<bool>(py_is_trim_done_func());
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            is_in_error_state = true;
            return true;
        }
    }

    std::string TrimmerPython::get_cur_trim_case() {
        if (is_in_error_state) {
            return last_succ_trimmed_testcase;
        }

        try {
        auto result = py_get_cur_trim_case_func();
        return py::extract<std::string>(result);
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            is_in_error_state = true;
            return last_succ_trimmed_testcase;
        }
    }

    void TrimmerPython::init(const std::string &case_to_trim) {

        is_in_error_state = false;
        last_succ_trimmed_testcase = case_to_trim;

        try {
            py_init_func(case_to_trim, m_dialect_name);
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            is_in_error_state = true;
        }
    }

    void TrimmerPython::trim_succeed() {
        if (is_in_error_state) {
            return ;
        }

        try {
            auto testcase = get_cur_trim_case();
            if (is_in_error_state) {
                return ;
            }
            last_succ_trimmed_testcase.swap(testcase);
            py_trim_succeed_func();
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            is_in_error_state = true;
        }
    }

    void TrimmerPython::trim_fail() {
        if (is_in_error_state) {
            return ;
        }

        try {
            py_trim_fail_func();
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            is_in_error_state = true;
        }
    }

    TrimmerPython::TrimmerPython(const std::string &case_to_trim, const std::string &dialect_name,
                                 const std::string &path_to_py_dir, const std::string & module_name):
                                 m_dialect_name(dialect_name) {

        Py_Initialize();

        try {
            auto sys = py::import("sys");
            py::list sys_path = py::extract<py::list>(sys.attr("path"));
            sys_path.append(path_to_py_dir);

            auto module = py::import(module_name.data());

            py_init_func = module.attr("init");
            py_is_trim_done_func = module.attr("is_trim_done");
            py_get_cur_trim_case_func = module.attr("get_cur_trim_case");
            py_trim_succeed_func = module.attr("trim_succeed");
            py_trim_fail_func = module.attr("trim_fail");
        } catch (boost::python::error_already_set) {
            PyErr_Print(); // 打印Python错误信息
            is_in_error_state = true;
        }

        init(case_to_trim);
    }
}