//
// Created by root on 3/9/24.
//

#include "utils_trim/trim_via_afl_coverage_one_by_one.hh"

#include "utils_trim/trimmer_enable_braket_check.hh"
#include "utils_trim/trimmer_braket_replace.hh"
#include "utils_trim/trimmer_ensembler.hh"
#include "utils_trim/trimmer_python.hh"

#include <cassert>

#define SQLSIM_TRIM_DSN_NAME getenv("SQLSIM_TRIM_DSN_NAME")
#define SQLSIM_TRIM_AFL_SHM_ID getenv("SQLSIM_TRIM_AFL_SHM_ID")
#define SQLSIM_TRIM_AFL_SHM_SIZE getenv("SQLSIM_TRIM_AFL_SHM_SIZE")

#define SQLSIM_TRIM_SKIP_INIT_FILE getenv("SQLSIM_TRIM_SKIP_INIT_FILE")

#define SQLSIM_SQLGLOT_DIALECT getenv("SQLSIM_SQLGLOT_DIALECT")
#define SQLSIM_PY_SCRIPT_PATH getenv("SQLSIM_PY_SCRIPT_PATH")
#define SQLSIM_PY_MODULE_NAME getenv("SQLSIM_PY_MODULE_NAME")

auto env_SQLSIM_TRIM_DSN_NAME = SQLSIM_TRIM_DSN_NAME;
auto env_SQLSIM_TRIM_AFL_SHM_ID = SQLSIM_TRIM_AFL_SHM_ID;
auto env_SQLSIM_TRIM_AFL_SHM_SIZE = SQLSIM_TRIM_AFL_SHM_SIZE;

auto env_SQLSIM_TRIM_SKIP_INIT_FILE = SQLSIM_TRIM_SKIP_INIT_FILE;

auto env_SQLSIM_SQLGLOT_DIALECT = SQLSIM_SQLGLOT_DIALECT;
auto env_SQLSIM_PY_SCRIPT_PATH = SQLSIM_PY_SCRIPT_PATH;
auto env_SQLSIM_PY_MODULE_NAME = SQLSIM_PY_MODULE_NAME;

using AFLppTrimmerOneOne = UtilsTrim::AFLppTrimmerWithCoverageOneByOne;

struct SqlsimTrimmer {

    std::shared_ptr<AFLppTrimmerOneOne> afl_trimmer;

    std::shared_ptr<UtilsTrim::TrimmerBfEnableBraketCheck> tr1;
    std::shared_ptr<UtilsTrim::TrimmerBraketReplace> tr2, tr3;
    std::shared_ptr<UtilsTrim::TrimmerPython> tr4;

    std::shared_ptr<UtilsTrim::TrimmerEnsembler> tr_ensemble;

    int map_size;
    std::string dsn_name;

    SqlsimTrimmer() {
        assert(env_SQLSIM_TRIM_AFL_SHM_SIZE != nullptr);
        assert(env_SQLSIM_TRIM_DSN_NAME != nullptr);

        assert(env_SQLSIM_SQLGLOT_DIALECT != nullptr);
        assert(env_SQLSIM_PY_SCRIPT_PATH != nullptr);
        assert(env_SQLSIM_PY_MODULE_NAME != nullptr);

        map_size = atoi(env_SQLSIM_TRIM_AFL_SHM_SIZE);
        dsn_name = env_SQLSIM_TRIM_DSN_NAME;

        auto dialect = env_SQLSIM_SQLGLOT_DIALECT;
        auto py_script_path = env_SQLSIM_PY_SCRIPT_PATH;
        auto py_module_name = env_SQLSIM_PY_MODULE_NAME;

        tr1 = std::make_shared<UtilsTrim::TrimmerBfEnableBraketCheck>("");
        tr2 = std::make_shared<UtilsTrim::TrimmerBraketReplace>("");
        tr3 = std::make_shared<UtilsTrim::TrimmerBraketReplace>("", true);
        tr4 = std::make_shared<UtilsTrim::TrimmerPython>("", dialect, py_script_path, py_module_name);

        std::vector<UtilsTrim::TrimmerInterface*> trimmers = {
                tr1.get(),
                tr2.get(),
                tr3.get(),
                tr4.get()
        };

        tr_ensemble = std::make_shared<UtilsTrim::TrimmerEnsembler>("", trimmers);

    }

    std::string trim(std::string const &testcase, std::string const &filename) {
        int shmid = detect_shmid();

        if (!afl_trimmer) {
            afl_trimmer = std::make_shared<AFLppTrimmerOneOne>(tr_ensemble.get(), dsn_name, shmid, map_size);
        }
        return afl_trimmer->trim_next_one(testcase, filename);
    }

    static int detect_shmid() {
        int shmid;

        if (env_SQLSIM_TRIM_AFL_SHM_ID) {
            shmid = atoi(env_SQLSIM_TRIM_AFL_SHM_ID);
        } else {
            auto wait_for_shmid = getfilecontent("/tmp/wait_for_shmid");
            if (!wait_for_shmid.empty()) {
                shmid = std::stoi(wait_for_shmid);
            } else {
                assert(getenv("__AFL_SHM_ID"));
                shmid = atoi(getenv("__AFL_SHM_ID"));
            }
        }

        return shmid;
    }
};

extern "C" void *afl_custom_init(void *afl) {
    auto data = new SqlsimTrimmer();
    return data;
}

extern "C" uint8_t afl_custom_queue_new_entry(SqlsimTrimmer * data,
                                              const uint8_t *filename_new_queue,
                                              const uint8_t *filename_orig_queue) {

    bool is_init_file = filename_orig_queue == nullptr || strlen((char*) filename_orig_queue) == 0;

    if (env_SQLSIM_TRIM_SKIP_INIT_FILE && is_init_file) {
        return 1;
    }

    std::string testcase = getfilecontent((char*) filename_new_queue);
    auto trimmed_testcase = data->trim(testcase, (char*) filename_new_queue);

    if (trimmed_testcase.empty()) {
        trimmed_testcase = std::string(1, 0);
    }

    unlink((char *) filename_new_queue);
    std::ofstream((char*) filename_new_queue) << trimmed_testcase;

    return 1;
}

extern "C" void afl_custom_deinit(SqlsimTrimmer *data) { delete data; }

int main_test() {
    return 0;
}