#ifndef UNI_CLIENTS_PROCESSOR_HH
#define UNI_CLIENTS_PROCESSOR_HH

#include "utils.hh"
#include "utils_timeout.hh"
#include "metadata.hh"
#include "utils_odbc.hh"
#include <string>

struct UniClientsProcessor {
    UniClientsProcessor();
    std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
               vector<Metadata> >
    run_testcase_meta(const std::string &);

    enum CaseStatus { TIMEOUT, RESET_FAILED, CLIENT_CRASH, SUCCESS };
    CaseStatus run_testcase(const std::string &);

    enum RunCaseMode {
        WithMetadata,   /* 在执行测例的同时，计算 metadata 的情况  */
        NoMetadata,     /* 不统计 Metadata 的情况，只执行测例 */
    } m_run_case_mode = WithMetadata;

private:
    void reset_to_correct_status();

    /*
        possible result:
        1. is_success = failed      (timeout)
        2. exe_result = "success"   (init success)
    */
    static std::string subprocessController_init_func();

    /* possible result:
        1. is_success = failed               (timeout)
        2. exe_result = "reset_failed"       (failed to reset database after running testcase)
        3. exe_result = text_archive<vector<string>, vector<Metadata>, vector<Metadata>, vector<Metadata>>
        4. exe_result = "timeout"            (testcase timeout due to SQLSIM_TIMEOUT_MS)
        5. exe_result = "client_crash"       (the client crashed)
     */
    static std::string subprocessController_loop_func(std::string);

    /*
        possible result:
        1. is_success = failed      (init timeout or init failed)
        2. exe_result = "success"   (init successfully)
        3. exe_result = ""          (client build successfully, but reset lv0 failed)
    */
    static std::string subsubprocessController_init_func();

    /* possible result:
        1. is_success = failed  (maybe the testcase timeout)
        2. exe_result = "reset_failed"       (failed to reset database after running testcase)
        3. exe_result = text_archive<vector<string>, vector<Metadata>, vector<Metadata>, vector<Metadata>>
     */
    static std::string subsubprocessController_loop_func(std::string);
    // The following values is for subprocess.
    // They will not be used in the main process.

    static UtilsODBC::ShellManager shell;
    static UtilsConfigMap::ConfigMap odbc_config_map;
    static int reset_level;

    static int afl_loop_count;
    static FILE * f_testcase_output;

    static MultiprocessWithTimeout *process;
    MultiprocessWithTimeout * subprocess;

    static RunCaseMode g_run_case_mode;
};

#endif