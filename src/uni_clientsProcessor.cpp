#include <iostream>
#include <iterator>
#include <boost/program_options.hpp>
#include <exception>
#include <string>

#include <arpa/inet.h>
#include <ctype.h>
#include <dlfcn.h>
#include <fcntl.h>
#include <netdb.h>
#include <netinet/in.h>
#include <stdlib.h>
#include <sys/prctl.h>
#include <sys/signal.h>
#include <sys/socket.h>
#include <sys/time.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

#include <boost/archive/text_iarchive.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/version.hpp>
#include <boost/xpressive/xpressive.hpp>
#include <boost/algorithm/string/replace.hpp>
#include <boost/format.hpp>
#include <cassert>
#include <chrono>
#include <condition_variable>
#include <future>
#include <iostream>
#include <memory>
#include <mutex>
#include <string>
#include <thread>

#include "../include/utils.hh"
#include "../include/utils_shmid.hh"
#include "../include/utils_string.hh"
#include "../include/utils_timeout.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_ini_v2.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include "../include/utils_linux.hh"
#include "../include/colorful_testcase.hh"
#include "../include/debug_helper.hh"
#include "../include/utils_coverage_of_errmsg.hh"
#include <boost/xpressive/xpressive.hpp>

#include "../include/uni_clientsProcessor.hh"

#define SQLSIM_DSN_NAME getenv("SQLSIM_DSN_NAME")
#define SQLSIM_DSN_ARGS getenv("SQLSIM_DSN_ARGS")
#define SQLSIM_POSTGRES_URI getenv("SQLSIM_POSTGRES_URI")
#define SQLSIM_DEBUG_LEVEL getenv("SQLSIM_DEBUG_LEVEL")
#define SQLSIM_CLEAN_ENV_MUTATOR getenv("SQLSIM_CLEAN_ENV_MUTATOR")
#define SQLSIM_TESTCASE_OUTPUT_PATH getenv("SQLSIM_TESTCASE_OUTPUT_PATH")
#define SQLSIM_META_FORCE_RESET getenv("SQLSIM_META_FORCE_RESET")

#define ODBC_KEY_RESET_SCRIPT(reset_level) \
    ("ResetScriptLevel" + std::to_string(reset_level))

#define ODBC_KEY_RESET_TIMEOUT(reset_level) \
    ("ResetTimeoutLevel" + std::to_string(reset_level))

struct AutodriverConfig {

    // static const char * argname_SQLSIM_DEBUG;

    AutodriverConfig() {
        namespace po = boost::program_options;
        
        po::options_description desc("Allowed options");
        desc.add_options()
        ("help",                        "Print usage.")
        ("SQLSIM_DEBUG",                "Whether to enable the debug information of SQLSIM.")
        ("SQLSIM_DEBUG_LEVEL",          "value range: 0-5. ODBC debug info level.")
        ("SQLSIM_SHMID_OUTPUT_PATH",    "Output subshmid to a certain path. default is /tmp/wait_for_shmid.")
        ("__AFL_SHM_ID",                "The shmid to use.")
        ("SQLSIM_TIMEOUT_MS",           "Timeout of each testcase.")
        ("SQLSIM_TESTCASE_OUTPUT_PATH", "Path of testcase when running. Recommand you to output testcases to the log file of DBMS.")
        ("SQLSIM_PLUGIN_LIBRARY",       "The plugin of sqlsim to use.")
        ("SQLSIM_SHMID_VALUE",          "Specify the shmid to use.")
        ("SQLSIM_METADATA_ENABLE",      "Whether to insert meta query during running stmts. It could be used to test the speed of meta queries.")
        ("SQLSIM_METADATA_PERSISTENT",  "Metadata query and persistent it.")
        ("SQLSIM_POSTGRES_URI",         "the uri to persistent pg library.")
        ("SQLSIM_CLEAN_ENV_DRIVER",     "the env variables to clean. For example, export SQLSIM_CLEAN_ENV='LD_PRELOAD LD_LIBRARY_PATH'.")
        ("SQLSIM_DISABLE_INTERNAL_SHM", "disable the internal shm?")
        ("SQLSIM_RUN_CASES_IN_DIR",     "Run testcases in directories one by one; the order is the sort of their name.")
        ("SQLSIM_AFL_LOOP_COUNT",       "The afl loop count value to use. It controls that how many test cases to run with a shellManager.")
        ("SQLSIM_AFL_META_LOOP_COUNT",  "The afl loop count value to use. It controls that how many test cases to run with a shellManager. The Meta version. It is used by the custom mutator.")
        ("SQLSIM_REMOVE_SEMANTIC_ERROR_STMT", "remove the stmts that contains semantic error when calculating metadata info?");
    }
};

auto env_SQLSIM_TIMEOUT_MS =                getenv("SQLSIM_TIMEOUT_MS");
auto env_SQLSIM_AFL_META_LOOP_COUNT =       getenv("SQLSIM_AFL_META_LOOP_COUNT");
auto env_SQLSIM_REMOVE_SEMANTIC_ERROR_STMT = getenv("SQLSIM_REMOVE_SEMANTIC_ERROR_STMT");

#define SQLSIM_TIMEOUT_MS() \
    (env_SQLSIM_TIMEOUT_MS ? atoi(env_SQLSIM_TIMEOUT_MS) : 1000)

using namespace std;

UtilsODBC::ShellManager UniClientsProcessor::shell;
UtilsConfigMap::ConfigMap UniClientsProcessor::odbc_config_map;
int UniClientsProcessor::reset_level;

int UniClientsProcessor::afl_loop_count;
FILE *UniClientsProcessor::f_testcase_output;

MultiprocessWithTimeout *UniClientsProcessor::process;

UniClientsProcessor::UniClientsProcessor(): subprocess(NULL) {

}

std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
           vector<Metadata> >
UniClientsProcessor::run_testcase_meta(const std::string & testcase) {

    using ret_type = std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
           vector<Metadata> >;

    if (SQLSIM_META_FORCE_RESET != NULL && subprocess != NULL) {
        delete subprocess;
        subprocess = NULL;
    }

    if (subprocess == NULL) {

        auto run_case_mode = m_run_case_mode;

        subprocess = new MultiprocessWithTimeout(
            [run_case_mode]() -> std::string {
                /* 准备各种全局变量，使得他们在子进程中被正确地设置 */
                g_run_case_mode = run_case_mode;
                return subprocessController_init_func();
            },
            subprocessController_loop_func);
        subprocess->start_init();

        std::string exe_ret;
        bool success;
        std::string reason;

        subprocess->wait(exe_ret, success, reason);

        if (!success) {
            delete subprocess;
            subprocess = NULL;
            return run_testcase_meta(testcase);
        }
    }

    std::string exe_result;
    bool is_success;
    std::string reason;

    subprocess->start_loop(testcase);
    subprocess->wait(exe_result, is_success, reason);

    if (!is_success || exe_result == "timeout") {
        delete subprocess;
        subprocess = NULL;
        return ret_type();
    } else if (exe_result == "reset_failed") {
        delete subprocess;
        subprocess = NULL;
        // TODO: other choice?
        return ret_type();
    } else {
        ret_type metadatainfo_tuple;
        std::stringstream ifs(exe_result);
        try {
            boost::archive::text_iarchive ia(ifs);
            ia >> std::get<0>(metadatainfo_tuple) >>
                std::get<1>(metadatainfo_tuple) >>
                std::get<2>(metadatainfo_tuple) >>
                std::get<3>(metadatainfo_tuple);
        } catch (...) {
            metadatainfo_tuple =
                std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
                           vector<Metadata> >();
        }
        return metadatainfo_tuple;
    }
}

UniClientsProcessor::CaseStatus UniClientsProcessor::run_testcase(
    const std::string &testcase) {
    reset_to_correct_status();

    std::string exe_result;
    bool is_success;
    std::string reason;

    subprocess->start_loop(testcase);
    subprocess->wait(exe_result, is_success, reason);

    if (!is_success || exe_result == "client_crash") {
        delete subprocess;
        subprocess = NULL;
        return CLIENT_CRASH;
    } else if (exe_result == "timeout") {
        delete subprocess;
        subprocess = NULL;
        return TIMEOUT;
    } else if (exe_result == "reset_failed") {
        delete subprocess;
        subprocess = NULL;
        return RESET_FAILED;
    } else {
        return SUCCESS;
    }
}

void UniClientsProcessor::reset_to_correct_status() {
    while (subprocess == NULL) {
        auto run_case_mode = m_run_case_mode;

        subprocess = new MultiprocessWithTimeout(
                [run_case_mode]() -> std::string {
                    /* 准备各种全局变量，使得他们在子进程中被正确地设置 */
                    g_run_case_mode = run_case_mode;
                    return subprocessController_init_func();
                },
                subprocessController_loop_func);
        subprocess->start_init();

        std::string exe_ret;
        bool success;
        std::string reason;

        subprocess->wait(exe_ret, success, reason);

        if (!success) {
            delete subprocess;
            subprocess = NULL;
        }
    }
}

std::string UniClientsProcessor::subprocessController_init_func() {

    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));

    std::vector<std::string> dsn_args;
    if (SQLSIM_DSN_ARGS != NULL) {
        boost::split(dsn_args, SQLSIM_DSN_ARGS, boost::is_any_of(" "));
    }

    std::cerr << "dsn args size = " << dsn_args.size() << std::endl;

    auto extra_arg_count = (int) dsn_args.size();

    for (int i = 1; i <= extra_arg_count; ++ i) {
        string replace_source = "$" + std::to_string(i);
        string replace_target = string(dsn_args[i - 1]);

        ini_parser.replace_substr_in_values(replace_source, replace_target);
        // LOG_(1) << replace_source << "=" << replace_target << ",";
    }

    assert(SQLSIM_DSN_NAME != NULL);

    odbc_config_map = ini_parser.get_sub_map_by_prefix(string(SQLSIM_DSN_NAME) + ".");

    while (true) {
        for (reset_level = 0; reset_level <= 4; ++reset_level) {
            if (reset_level == 0 ||
                (reset_level > 0 &&
                 odbc_config_map.count(ODBC_KEY_RESET_SCRIPT(reset_level)))) {
                if (odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)] ==
                    "") {
                    odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)] =
                        "1000";
                    LOG_(1)
                        << "[WARN] The timeout of reset level " << reset_level
                        << " is undefined. set 1000ms as default." << std::endl;
                }
            } else {
                continue;
            }

            LOG_(1) << "[INFO] Reset level = " << reset_level << std::endl;
            if (reset_level > 0) {
                LOG_(1) << "[INFO] Reset script = "
                        << odbc_config_map[ODBC_KEY_RESET_SCRIPT(reset_level)]
                        << std::endl;
            }

            process =
                new MultiprocessWithTimeout(subsubprocessController_init_func,
                                            subsubprocessController_loop_func);

            std::string exe_result;
            bool is_success;
            std::string reason;
            int reset_timeout = std::stoi(odbc_config_map[ODBC_KEY_RESET_TIMEOUT(reset_level)]);

            process->start_init();
            process->wait_with_timeout(
                reset_timeout, exe_result,
                is_success, reason);

            if (is_success && exe_result == "success") {
                break;
            } else {
                process->kill();
                process = NULL;
            }
        }

        if (process == NULL) {
            std::cerr << "warning: every reset level failed! Try reset the "
                         "next cycle."
                      << std::endl;
            continue;
        } else {
            break;
        }
    }

    if (SQLSIM_TESTCASE_OUTPUT_PATH != NULL) {
        f_testcase_output = fopen(SQLSIM_TESTCASE_OUTPUT_PATH, "a");
    }

    if (env_SQLSIM_AFL_META_LOOP_COUNT) {
        afl_loop_count = atoi(env_SQLSIM_AFL_META_LOOP_COUNT);
    } else {
        afl_loop_count = 10000;
    }

    return "success";
}

std::string UniClientsProcessor::subprocessController_loop_func(std::string testcase) {

    const char *buf = (const char *) testcase.data();

    //// TODO: use AFL count limit?
    // if (afl_loop_count -- <= 0) {
    //     kill(getpid(), SIGKILL);
    //     for (;;);
    // }

    int len = (int) testcase.size();

    auto testcase_content = string(buf, len);
    
    if (f_testcase_output != NULL) {
        std::string log_str = testcase_content;
        fprintf(f_testcase_output, "\n[GRIFFIN DEBUG][META BEGIN]\n%s\n[GRIFFIN DEBUG][META END]\n", log_str.c_str());
        fflush(f_testcase_output);
    }

    std::string exe_result;
    bool is_success;
    std::string reason;

    process->start_loop(testcase);
    process->wait_with_timeout(SQLSIM_TIMEOUT_MS() * 5, exe_result, is_success,
                               reason);

    if (is_success && exe_result == "reset_failed") {
        process->kill();
        return "reset_failed";
    } else if (!is_success) {
        process->kill();
        if (reason == "timeout") {
            return "timeout";
        } else {
            return "client_crash";
        }
    }

    if (is_success) {
        return exe_result;
    } else {
        return "client_crash";
    }
}

std::string UniClientsProcessor::subsubprocessController_init_func() {
    LOG_(1) << "[INFO] Subprocess init. " << endl;

    if (const char *odbcini = getenv("ODBCINI")) {
        LOG_(1) << "[INFO] ODBCINI=" << odbcini << endl;
    } else {
        LOG_(1) << "[INFO] ODBCINI=(null)" << endl;
    }

    if (const char *ld_library_path = getenv("LD_LIBRARY_PATH")) {
        LOG_(1) << "[INFO] LD_LIBRARY_PATH=" << ld_library_path << endl;
    } else {
        LOG_(1) << "[INFO] LD_LIBRARY_PATH=(null)" << endl;
    }

    auto driver_path_it = odbc_config_map.find("Driver");
    if (driver_path_it != odbc_config_map.end()) {
        const auto &driver_path = driver_path_it->second;
        LOG_(1) << "[INFO] DriverPath=" << driver_path
                << " access(R_OK)=" << (access(driver_path.c_str(), R_OK) == 0) << endl;
        void *driver_probe = dlopen(driver_path.c_str(), RTLD_NOW);
        if (driver_probe != nullptr) {
            LOG_(1) << "[INFO] DriverProbe=dlopen_ok" << endl;
            dlclose(driver_probe);
        } else {
            LOG_(1) << "[INFO] DriverProbe=dlopen_fail err=" << dlerror() << endl;
        }
    }

    if (reset_level > 0) {
        auto reset_script = odbc_config_map[ODBC_KEY_RESET_SCRIPT(reset_level)];
        my_system(reset_script.c_str());
    }

    LOG_(1) << "[INFO] Prepare to create client. " << endl;

    UtilsODBC::init_shell_manager(odbc_config_map, shell, false);

    LOG_(1) << "[INFO] Client create success. " << endl;

    bool is_success = shell.reset_db_with_success_check();

    LOG_(1) << "[INFO] Client reset success? " << is_success << endl;

    if (is_success) {
        return "success";
    } else {
        return "";
    }
};

std::string UniClientsProcessor::subsubprocessController_loop_func(std::string testcase) {
    std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
               vector<Metadata> >
        metadatainfo_tuple;

    if (g_run_case_mode == WithMetadata) {
        if (env_SQLSIM_REMOVE_SEMANTIC_ERROR_STMT != NULL) {
            shell.exe_testcase_metadata_v4_1(testcase, std::get<0>(metadatainfo_tuple),
                                             std::get<1>(metadatainfo_tuple),
                                             std::get<2>(metadatainfo_tuple),
                                             std::get<3>(metadatainfo_tuple));
        } else {
            shell.exe_testcase_metadata_v4(testcase, std::get<0>(metadatainfo_tuple),
                                           std::get<1>(metadatainfo_tuple),
                                           std::get<2>(metadatainfo_tuple),
                                           std::get<3>(metadatainfo_tuple));
        }
    } else if (g_run_case_mode == NoMetadata) {
        std::vector<std::string> stmts;
        std::vector<std::string> result;
        std::string errmsg;

        split_statements_smart(testcase, stmts);
        for (const auto & stmt : stmts) {
            shell.exe_with_result(stmt, errmsg, result, true);
        }
    }

    if (!shell.reset_db_with_success_check()) {
        // reset failed.
        // kill self to tell the parent the abnormal thing.
        return "reset_failed";
    }

    if (g_run_case_mode == WithMetadata) {
        std::cerr << get_debug_for_container(std::get<0>(metadatainfo_tuple))
                  << endl
                  << get_debug_for_container(std::get<1>(metadatainfo_tuple))
                  << endl
                  << get_debug_for_container(std::get<2>(metadatainfo_tuple))
                  << endl
                  << get_debug_for_container(std::get<3>(metadatainfo_tuple))
                  << endl;
    }

    std::stringstream ofs;

    do {
        boost::archive::text_oarchive oa(ofs);
        oa << std::get<0>(metadatainfo_tuple) << std::get<1>(metadatainfo_tuple)
           << std::get<2>(metadatainfo_tuple)
           << std::get<3>(metadatainfo_tuple);
    } while (0);

    return ofs.str();
};

UniClientsProcessor::RunCaseMode UniClientsProcessor::g_run_case_mode = UniClientsProcessor::RunCaseMode::WithMetadata;
