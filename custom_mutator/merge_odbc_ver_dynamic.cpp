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
#include "../include/uni_clientsProcessor.hh"

#define SQLSIM_DSN_NAME getenv("SQLSIM_DSN_NAME")
#define SQLSIM_DSN_ARGS getenv("SQLSIM_DSN_ARGS")
#define SQLSIM_POSTGRES_URI getenv("SQLSIM_POSTGRES_URI")
#define SQLSIM_DEBUG_LEVEL getenv("SQLSIM_DEBUG_LEVEL")
#define SQLSIM_CLEAN_ENV_MUTATOR getenv("SQLSIM_CLEAN_ENV_MUTATOR")
#define SQLSIM_TESTCASE_OUTPUT_PATH getenv("SQLSIM_TESTCASE_OUTPUT_PATH")
#define SQLSIM_FUZZ_COUNT getenv("SQLSIM_FUZZ_COUNT")
#define SQLSIM_REMOVE_SEMANTIC_ERROR_STMT getenv("SQLSIM_REMOVE_SEMANTIC_ERROR_STMT")

int env_int_SQLSIM_FUZZ_COUNT =
    SQLSIM_FUZZ_COUNT ? atoi(SQLSIM_FUZZ_COUNT) : 1000;

using namespace std;

struct TestcaseMutatorDynamic {
    map<string, std::tuple<vector<string>, vector<Metadata>, vector<Metadata>,
                           vector<Metadata> > >
        testcase_to_metadatainfo;
    MetadataPersistentStorageFast store;
    UniClientsProcessor uni_clients_processor;

    // FILE * log_output_path = NULL;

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

            auto metadatainfo_tuple = uni_clients_processor.run_testcase_meta(testcase);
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

        LOG_(3) << testcase1 << endl
                << testcase1_pruned << endl
                << testcase1_infos << endl;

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

    // if (SQLSIM_TESTCASE_OUTPUT_PATH != NULL) {
    //     mutator->log_output_path = fopen(SQLSIM_TESTCASE_OUTPUT_PATH, "a");
    // }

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
    return env_int_SQLSIM_FUZZ_COUNT;
}

extern "C" void afl_custom_deinit(TestcaseMutatorDynamic *data) { delete data; }
