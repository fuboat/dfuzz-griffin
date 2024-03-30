//
// Created by root on 3/8/24.
//

#include "utils_trim/trimmer_ensembler.hh"
#include "utils_trim/trimmer_enable_braket_check.hh"
#include "utils_trim/trimmer_python.hh"
#include "uni_clientsProcessor.hh"

#include <stdlib.h>
#include <unistd.h>
#include <sys/signal.h>
#include <sys/wait.h>
#include <cassert>
#include <fcntl.h>

#include "debug_helper.hh"

#include <boost/program_options.hpp>
#include <boost/format.hpp>

namespace po = boost::program_options;

bool target_crash(string const & input, string const & target_path) {
    
    int des_p[2], ch_in, ch_out, pid;

    if (pipe(des_p) == -1) {
        perror("pipe failed");
        exit(1);
    }

    if ((pid = fork()) == 0) {
        close(des_p[1]);

        int dev_null_fd = open("/dev/null", O_WRONLY); // open /dev/null for writing
        dup2(dev_null_fd, STDOUT_FILENO); // duplicate the file descriptor onto STDOUT_FILENO
        dup2(dev_null_fd, STDERR_FILENO);
        close(dev_null_fd);
        dup2(des_p[0], STDIN_FILENO);

        execlp(target_path.data(), target_path.data(), NULL);

        perror("execlp failed");

        exit(-1);
    } else {
        close(des_p[0]);
        write(des_p[1], input.data(), input.size());
        close(des_p[1]);

        int status;

        if (waitpid(pid, &status, WUNTRACED) >= 0) {

            if (WIFSIGNALED(status)) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }

    }

    assert(false);
}

bool do_crash_script_trim(std::string const &testcase, std::string const &script_path, std::string &trimmed_testcase,
                   std::string const &dialect = "", std::string const &py_script_path = "",
                   std::string const &py_module_name = "") {

    using namespace UtilsTrim;

    // 测试一下最开始的测例会不会崩掉数据库

    bool is_crashed = target_crash(testcase, script_path);
    if (!is_crashed) {
        return false;
    }

    // 开始修剪

    trimmed_testcase = testcase;

    TrimmerBfEnableBraketCheck tr1(testcase);
    TrimmerBraketReplace tr2("");
    TrimmerBraketReplace tr3("", true);

    std::shared_ptr<TrimmerPython> tr4_p;

    std::vector<TrimmerInterface*> trimmers = { &tr1, &tr2, &tr3 };

    if (dialect != "") {
        tr4_p = std::make_shared<TrimmerPython>(testcase, dialect, py_script_path, py_module_name);
        trimmers.push_back(tr4_p.get());
    }

    TrimmerEnsembler trimmer(testcase, trimmers);

    int steps_done = 0;
    int steps_succeed = 0;
    int last_succeed_case_size = (int) testcase.size();

    while (!trimmer.is_trim_done()) {
        ++ steps_done;

        auto cur_testcase = trimmer.get_cur_trim_case();
        is_crashed = target_crash(cur_testcase, script_path);

        if (is_crashed) {
            ++ steps_succeed;
            last_succeed_case_size = (int) cur_testcase.size();
            trimmed_testcase = cur_testcase;
            trimmer.trim_succeed();

            LOG_(2) << "\n\n[DEBUG] Trim succeeds. Current Testcase: " << trimmed_testcase << std::endl << "\n" << std::flush;
        } else {
            trimmer.trim_fail();
            LOG_(2) << "\n\n[DEBUG] Trim FAILED. tried Testcase: " << cur_testcase << std::endl << "\n" << std::flush;
        }

        LOG_(0) << "\r" <<
            boost::format(
                    " === Trimming progress: %d steps done, %d steps succeed, origin sz: %d, cur sz: %d ===") %
            steps_done % steps_succeed % testcase.size() % last_succeed_case_size << std::flush;
    }

    return true;
}


bool do_crash_trim(std::string const &testcase, std::string const &dsn_name, std::string &trimmed_testcase,
                   std::string const &dialect = "", std::string const &py_script_path = "",
                   std::string const &py_module_name = "") {

    using namespace UtilsTrim;

    setenv("SQLSIM_DSN_NAME", dsn_name.c_str(), 1);

    UniClientsProcessor processor;
    UniClientsProcessor::CaseStatus ret;

    processor.m_run_case_mode = UniClientsProcessor::RunCaseMode::NoMetadata;

    // 测试一下最开始的测例会不会崩掉数据库
    ret = processor.run_testcase(testcase);

    if (ret == UniClientsProcessor::CaseStatus::RESET_FAILED ||
        ret == UniClientsProcessor::CaseStatus::CLIENT_CRASH) {
        LOG_(0) << "[INFO] Testcase causes the crashing or reset failure." << std::endl
                << "[INFO] Start trimming the testcase." << std::endl;
    } else {
        return false;
    }

    // 开始修剪

    trimmed_testcase = testcase;

    TrimmerBfEnableBraketCheck tr1(testcase);
    TrimmerBraketReplace tr2("");
    TrimmerBraketReplace tr3("", true);

    std::shared_ptr<TrimmerPython> tr4_p;

    std::vector<TrimmerInterface*> trimmers = { &tr1, &tr2, &tr3 };

    if (dialect != "") {
        tr4_p = std::make_shared<TrimmerPython>(testcase, dialect, py_script_path, py_module_name);
        trimmers.push_back(tr4_p.get());
    }

    TrimmerEnsembler trimmer(testcase, trimmers);

    int steps_done = 0;
    int steps_succeed = 0;
    int last_succeed_case_size = (int) testcase.size();

    while (!trimmer.is_trim_done()) {
        ++ steps_done;

        auto cur_testcase = trimmer.get_cur_trim_case();

        ret = processor.run_testcase(cur_testcase);

        auto is_crashed = ret == UniClientsProcessor::CaseStatus::RESET_FAILED ||
                          ret == UniClientsProcessor::CaseStatus::CLIENT_CRASH;

        if (is_crashed) {
            ++ steps_succeed;
            last_succeed_case_size = (int) cur_testcase.size();
            trimmed_testcase = cur_testcase;
            trimmer.trim_succeed();

            LOG_(2) << "\n\n[DEBUG] Trim succeeds. Current Testcase: " << trimmed_testcase << std::endl << "\n" << std::flush;
        } else {
            trimmer.trim_fail();
            LOG_(2) << "\n\n[DEBUG] Trim FAILED. tried Testcase: " << cur_testcase << std::endl << "\n" << std::flush;
        }

        LOG_(0) << "\r" <<
            boost::format(
                    " === Trimming progress: %d steps done, %d steps succeed, origin sz: %d, cur sz: %d ===") %
            steps_done % steps_succeed % testcase.size() % last_succeed_case_size << std::flush;
    }

    return true;
}

int main(int argc, char **argv) {

#define ARG_HELP "help"
#define ARG_INPUT "input"
#define ARG_OUTPUT "output"
#define ARG_DSN_NAME "dsn_name"
#define ARG_PY_SCRIPT_PATH "py_script_path"
#define ARG_PY_MODULE_NAME "py_module_name"
#define ARG_SQLGLOT_DIALECT "sqlglot_dialect"
#define ARG_SCRIPT_PATH "script_path"

    po::options_description desc("Allowed options");

    desc.add_options()
            (ARG_HELP, "produce help message")
            (ARG_INPUT, po::value<std::string>()->required(), "input file")
            (ARG_OUTPUT, po::value<std::string>()->required(), "output file")
            (ARG_DSN_NAME, po::value<std::string>(), "dsn name")
            (ARG_SCRIPT_PATH, po::value<std::string>(), "the script of the testing target. should enable one of dsn_name or script_path.")
            (ARG_SQLGLOT_DIALECT, po::value<std::string>(), "if set, will enable python trimmer and use the specified dialect to parse the input file")
            (ARG_PY_SCRIPT_PATH, po::value<std::string>(), "if set, will enable python trimmer and use the specified python script to parse the input file")
            (ARG_PY_MODULE_NAME, po::value<std::string>(), "if set, will enable python trimmer and use the specified python module to parse the input file");

    po::variables_map vm;
    po::store(po::parse_command_line(argc, argv, desc), vm);

    if (vm.count(ARG_HELP)) {
        std::cout << desc << std::endl;
        return 0;
    }

    if ((!vm.count(ARG_DSN_NAME) && !vm.count(ARG_SCRIPT_PATH)) || 
        (vm.count(ARG_DSN_NAME) && vm.count(ARG_SCRIPT_PATH))) {
        std::cout << desc << std::endl;
        return 0;
    }

    po::notify(vm);

    auto input = vm[ARG_INPUT].as<std::string>();
    auto output = vm[ARG_OUTPUT].as<std::string>();
    auto dsn_name = vm.count(ARG_DSN_NAME)? vm[ARG_DSN_NAME].as<std::string>() : "";
    auto script_path = vm.count(ARG_SCRIPT_PATH)? vm[ARG_SCRIPT_PATH].as<std::string>() : "";

    auto original_testcase = getfilecontent(input);
    std::string trimmed_testcase;
    std::string dialect = vm.count(ARG_SQLGLOT_DIALECT) ? vm[ARG_SQLGLOT_DIALECT].as<std::string>() : "";
    std::string py_script_path = vm.count(ARG_PY_SCRIPT_PATH) ? vm[ARG_PY_SCRIPT_PATH].as<std::string>() : "";
    std::string py_module_name = vm.count(ARG_PY_MODULE_NAME) ? vm[ARG_PY_MODULE_NAME].as<std::string>() : "";

    bool is_crash =  dsn_name != ""? 
    do_crash_trim(original_testcase, dsn_name, trimmed_testcase, dialect, py_script_path, py_module_name) : 
    do_crash_script_trim(original_testcase, script_path, trimmed_testcase, dialect, py_script_path, py_module_name);
    
    if (is_crash) {
        LOG_(0) << "[INFO] Trimming is done." << std::endl;
        std::cout << trimmed_testcase << std::flush;
        std::ofstream of(output);
        of << trimmed_testcase;
        of.close();
    }

    return 0;
}