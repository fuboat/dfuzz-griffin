#include <dirent.h>

#include <algorithm>
#include <boost/archive/text_iarchive.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/version.hpp>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <tuple>
#include <unordered_map>
#include <vector>

#include "../include/debug_helper.hh"
#include "../include/metadata_persistent_storage_fast.hh"
#include "../include/metadata_serialization.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"
#include "../include/utils_ini_v2.hh"
#include "../include/utils_odbc.hh"
#include "../include/utils_timeout.hh"
#include "../include/utils_linux.hh"

#define SQLSIM_DSN_NAME getenv("SQLSIM_DSN_NAME")
#define SQLSIM_DSN_ARGS getenv("SQLSIM_DSN_ARGS")
#define SQLSIM_POSTGRES_URI getenv("SQLSIM_POSTGRES_URI")
#define SQLSIM_DEBUG_LEVEL getenv("SQLSIM_DEBUG_LEVEL")
#define SQLSIM_CLEAN_ENV_MUTATOR getenv("SQLSIM_CLEAN_ENV_MUTATOR")
#define SQLSIM_TESTCASE_OUTPUT_PATH getenv("SQLSIM_TESTCASE_OUTPUT_PATH")

using namespace std;

struct TestcaseMutatorDynamic {
    map<string, std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
                           vector<Metadata> > >
        testcase_to_metadatainfo;
    MetadataPersistentStorageFast store;
    FILE * log_output_path = NULL;

    TestcaseMutatorDynamic() {
        auto pg_uri = SQLSIM_POSTGRES_URI;
        if (pg_uri != NULL) {
            store.init(pg_uri);
        }
    }

    void get_testcase_pruned_and_info(
        const string &testcase, vector<string> &stmt_pruned,
        pair<vector<Metadata>, pair<vector<Metadata>, vector<Metadata> > >
            &testcase_info) {
        vector<string> stmts;
        split_statements_smart(testcase, stmts);

        auto m = store.query_testcase_info(testcase);

        if (m.flag == MetadataPersistentStorageFast::CommonResultFlag::FAILED &&
            !testcase_to_metadatainfo.count(testcase)) {
            // std::cerr << "analysis metadata" << endl;

            std::vector<string> dsn_args;
            if (SQLSIM_DSN_ARGS != NULL) {
                boost::split(dsn_args, SQLSIM_DSN_ARGS, boost::is_any_of(" "));
            }

            std::cerr << "dsn args size = " << dsn_args.size() << std::endl;

            auto ini_parser =
                UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));

            for (int i = 1; i <= (int)dsn_args.size(); ++i) {
                ini_parser.replace_substr_in_values("$" + std::to_string(i),
                                                    dsn_args[i - 1]);
            }

            assert(SQLSIM_DSN_NAME != NULL);
            auto config_map =
                ini_parser.get_sub_map_by_prefix(string(SQLSIM_DSN_NAME) + ".");

            while (true) {
                int reset_level;
                for (reset_level = 0; reset_level <= 4; ++reset_level) {
                    auto reset_try = [reset_level, &config_map]() -> string {
                        auto script_str =
                            config_map["ResetScriptLevel" +
                                       std::to_string(reset_level)];
                        std::cerr << "script_str = " << script_str << std::endl;
                        my_system(script_str.data());
                        std::cerr << "script done..." << std::endl;
                        UtilsODBC::ShellManager shell;
                        UtilsODBC::init_shell_manager(config_map, shell, false);
                        if (shell.reset_db_with_success_check()) {
                            return "success";
                        } else {
                            return "";
                        }
                    };

                    std::cerr << "resetLevel = " << reset_level << std::endl;
                    auto timeout_str = config_map["ResetTimeoutLevel" +
                                                  std::to_string(reset_level)];
                    int timeout = timeout_str == "" ? 1000 : stoi(timeout_str);
                    string result;
                    bool is_success;
                    string reason;
                    run_function_in_fork_with_timeout_v2(
                        reset_try, timeout, result, is_success, reason);

                    if (is_success && result == "success") {
                        break;
                    }
                }

                if (reset_level == 5) {
                    std::cerr << "all reset level failed... please check the "
                                 "script and its timeout..."
                              << endl;
                    continue;
                } else {
                    break;
                }
            }

            auto exe_testcase_metadata_func = [testcase,
                                               config_map, this]() -> string {
                UtilsODBC::ShellManager shell;
                UtilsODBC::init_shell_manager(config_map, shell, false);
                shell.reset_db_with_success_check();

                std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
                           vector<Metadata> >
                    metadatainfo_tuple;

                if (this->log_output_path != NULL) {
                    fprintf(this->log_output_path,
                            "\n[GRIFFIN DEBUG][META TESTCASE BEGIN]\n");
                    fwrite(testcase.data(), testcase.size(), 1,
                           this->log_output_path);
                    fprintf(this->log_output_path,
                            "\n[GRIFFIN DEBUG][META TESTCASE END]\n");
                    fflush(this->log_output_path);
                }

                shell.exe_testcase_metadata_v4(
                    testcase, std::get<0>(metadatainfo_tuple),
                    std::get<1>(metadatainfo_tuple),
                    std::get<2>(metadatainfo_tuple),
                    std::get<3>(metadatainfo_tuple));

                std::cerr
                    << get_debug_for_container(std::get<0>(metadatainfo_tuple))
                    << endl
                    << get_debug_for_container(std::get<1>(metadatainfo_tuple))
                    << endl
                    << get_debug_for_container(std::get<2>(metadatainfo_tuple))
                    << endl
                    << get_debug_for_container(std::get<3>(metadatainfo_tuple))
                    << endl;

                std::stringstream ofs;

                do {
                    boost::archive::text_oarchive oa(ofs);
                    oa << std::get<0>(metadatainfo_tuple)
                       << std::get<1>(metadatainfo_tuple)
                       << std::get<2>(metadatainfo_tuple)
                       << std::get<3>(metadatainfo_tuple);
                } while (0);

                return ofs.str();
            };

            string exe_result;
            bool success;
            string err_reason;

            run_function_in_fork_with_timeout_v2(exe_testcase_metadata_func,
                                                 3000, exe_result, success,
                                                 err_reason);

            std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
                       vector<Metadata> >
                metadatainfo_tuple;
            // auto & metadatainfo_tuple = testcase_to_metadatainfo[testcase];

            if (success) {
                std::stringstream ifs(exe_result);
                try {
                    boost::archive::text_iarchive ia(ifs);
                    ia >> std::get<0>(metadatainfo_tuple) >>
                        std::get<1>(metadatainfo_tuple) >>
                        std::get<2>(metadatainfo_tuple) >>
                        std::get<3>(metadatainfo_tuple);
                } catch (...) {
                    metadatainfo_tuple =
                        std::tuple<vector<string>, vector<Metadata>,
                                   vector<Metadata>, vector<Metadata> >();
                }
            }

            auto insert_ret =
                store.insert_testcase_info(testcase, metadatainfo_tuple);

            if (insert_ret.flag ==
                MetadataPersistentStorageFast::CommonResultFlag::FAILED) {
                // persistent failed.
                // store in memory.
                testcase_to_metadatainfo[testcase].swap(metadatainfo_tuple);
            }
        }

        const auto &query_ret = store.query_testcase_info(testcase);

        if (query_ret.flag ==
            MetadataPersistentStorageFast::CommonResultFlag::SUCCESS) {
            std::tie(stmt_pruned, testcase_info.first,
                     testcase_info.second.first, testcase_info.second.second) =
                query_ret.metadatainfo;
        } else {
            assert(testcase_to_metadatainfo.count(testcase));
            std::tie(stmt_pruned, testcase_info.first,
                     testcase_info.second.first, testcase_info.second.second) =
                testcase_to_metadatainfo[testcase];
        }
    }

    void mutate_testcase(const string &testcase1, const string &testcase2,
                         vector<string> &stmt_merged) {
        // std::cerr << "mutate_testcase" << std::endl;

        vector<string> testcase1_pruned, testcase2_pruned;
        pair<vector<Metadata>, pair<vector<Metadata>, vector<Metadata> > >
            testcase1_infos, testcase2_infos;

        get_testcase_pruned_and_info(testcase1, testcase1_pruned,
                                     testcase1_infos);
        get_testcase_pruned_and_info(testcase2, testcase2_pruned,
                                     testcase2_infos);

        // std::cerr << testcase1 << endl << testcase1_pruned << endl <<
        // testcase1_infos << endl;

        ::mutate_testcase_static_v4(
            testcase1_pruned, testcase2_pruned, testcase1_infos.first,
            testcase2_infos.first, testcase1_infos.second.first,
            testcase2_infos.second.first, testcase1_infos.second.second,
            testcase2_infos.second.second, stmt_merged);
    }

    string cur_testcase;
};

extern "C" void *afl_custom_init(void *afl) {
    if (SQLSIM_DSN_NAME == NULL) {
        cerr << "Please set SQLSIM_DSN_NAME." << endl;
        exit(1);
    }

    if (SQLSIM_DEBUG_LEVEL != NULL) {
        assert(SQLSIM_DEBUG_LEVEL != NULL);
        set_debug_verbose_level(atoi(SQLSIM_DEBUG_LEVEL));
    }

    TestcaseMutatorDynamic *mutator = new TestcaseMutatorDynamic;

    if (SQLSIM_TESTCASE_OUTPUT_PATH != NULL) {
        mutator->log_output_path = fopen(SQLSIM_TESTCASE_OUTPUT_PATH, "a");
    }

    return (void *)mutator;
}

void check_clean_env() {
    static bool already_check_clean_env = false;

    if (!already_check_clean_env) {
        already_check_clean_env = true;

        if (SQLSIM_CLEAN_ENV_MUTATOR != NULL) {
            UtilsLinux::clean_envs(SQLSIM_CLEAN_ENV_MUTATOR);
        }
    }
}

extern "C" size_t afl_custom_fuzz(TestcaseMutatorDynamic *data, uint8_t *buf,
                                  size_t buf_size, uint8_t **out_buf,
                                  uint8_t *add_buf,
                                  size_t add_buf_size,  // add_buf can be NULL
                                  size_t max_size) {

    check_clean_env();

    string testcase1((char *)buf, buf_size);
    string testcase2;

    if (add_buf == NULL) {
        testcase2 = testcase1;
    } else {
        testcase2 = string((char *)add_buf, add_buf_size);
    }

    //   testcase1 = remove_char_all(testcase1, '\0');
    //   testcase2 = remove_char_all(testcase2, '\0');

    vector<string> stmt_merged;

    data->mutate_testcase(testcase1, testcase2, stmt_merged);

    // data->mutate_testcase_static(testcase1, testcase2, stmt_merged);

    data->cur_testcase = "";

    for (const auto &stmt : stmt_merged) {
        data->cur_testcase += stmt;
        data->cur_testcase.push_back('\0');
    }

    *out_buf = (uint8_t *)data->cur_testcase.data();

    return data->cur_testcase.size();
}

extern "C" unsigned int afl_custom_fuzz_count(TestcaseMutatorDynamic *data,
                                              const unsigned char *buf,
                                              size_t buf_size) {
    // TODO:
    // how many?
    return 1000;
}

extern "C" void afl_custom_deinit(TestcaseMutatorDynamic *data) { delete data; }
