#include <boost/algorithm/string.hpp>
#include <boost/python.hpp>

#include <algorithm>
#include <cassert>
#include <cctype>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <memory>
#include <optional>
#include <sstream>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

#include <unistd.h>

#include "select_only/select_only_convert.hh"
#include "uni_clientsProcessor.hh"
#include "utils.hh"
#include "utils_ini_v2.hh"
#include "utils_odbc.hh"
#include "utils_shmid.hh"

#define ENV_TRIM_DSN_NAME "SQLSIM_TRIM_DSN_NAME"
#define ENV_TRIM_AFL_SHM_ID "SQLSIM_TRIM_AFL_SHM_ID"
#define ENV_TRIM_AFL_SHM_SIZE "SQLSIM_TRIM_AFL_SHM_SIZE"
#define ENV_TRIM_SKIP_INIT_FILE "SQLSIM_TRIM_SKIP_INIT_FILE"
#define ENV_SINGLE_SELECT_DIALECT "SQLSIM_SINGLE_SELECT_DIALECT"
#define ENV_SQLGLOT_DIALECT "SQLSIM_SQLGLOT_DIALECT"
#define ENV_PY_SCRIPT_PATH "SQLSIM_PY_SCRIPT_PATH"
#define ENV_PY_MODULE_NAME "SQLSIM_PY_MODULE_NAME"
#define ENV_DSN_ARGS "SQLSIM_DSN_ARGS"
#define ENV_TRIM_DEBUG_LOG "SQLSIM_TRIM_DEBUG_LOG"
#define ENV_TRIM_SKIP_COVERAGE_DEBUG "SQLSIM_TRIM_SKIP_COVERAGE_DEBUG"
#define ENV_TRIM_DEBUG_SNAPSHOT_DIR "SQLSIM_TRIM_DEBUG_SNAPSHOT_DIR"

void trim_debug_log(const std::string &message) {
    const char *path = getenv(ENV_TRIM_DEBUG_LOG);
    if (path == nullptr || *path == '\0') {
        return;
    }
    std::ofstream ofs(path, std::ios::app);
    if (!ofs) {
        return;
    }
    ofs << message << std::endl;
}


namespace py = boost::python;

namespace {

const int kCoverageRepeatTime = 2;
const int kConnectivityRetryCount = 10;
const useconds_t kConnectivityRetrySleepUs = 100000;

enum class ProjectionCaseStatus {
    Success,
    SqlError,
    ResetFailed,
    ClientCrash,
};

enum class CoverageTrimStatus {
    Applied,
    SkippedByDebug,
    SkippedNoRunner,
    SkippedNoNewBits,
};

struct ProjectionExecutionResult {
    ProjectionCaseStatus status = ProjectionCaseStatus::Success;
    std::string errmsg;
};

struct SanitizedProjection {
    std::string raw_testcase;
    std::vector<std::string> raw_statements;
    std::vector<std::string> projected_cases;
    std::string projected_blob;
};

struct TrimResult {
    std::string original_testcase;
    std::string sanitized_testcase;
    std::string trimmed_testcase;
    size_t full_projected_case_count = 0;
    size_t sanitized_projected_case_count = 0;
    size_t trimmed_projected_case_count = 0;
    CoverageTrimStatus coverage_trim_status = CoverageTrimStatus::Applied;
};

struct CoverageTrimResult {
    SanitizedProjection projection;
    CoverageTrimStatus status = CoverageTrimStatus::Applied;
};

const char *require_env(const char *name) {
    const char *value = getenv(name);
    if (value == nullptr) {
        fprintf(stderr, "Missing required environment variable: %s\n", name);
        abort();
    }
    return value;
}

std::vector<std::string> split_env_args() {
    std::vector<std::string> args;
    const char *raw = getenv(ENV_DSN_ARGS);
    if (raw == nullptr || *raw == '\0') {
        return args;
    }
    boost::split(args, raw, boost::is_any_of(" "), boost::token_compress_on);
    args.erase(std::remove_if(args.begin(), args.end(),
                              [](const std::string &item) { return item.empty(); }),
               args.end());
    return args;
}

UtilsConfigMap::ConfigMap load_dsn_config(const std::string &dsn_name) {
    auto ini_parser = UtilsIni_v2::IniParser(getfilecontent(ODBC_INI_PATH));
    auto dsn_args = split_env_args();

    for (int i = 1; i <= static_cast<int>(dsn_args.size()); ++i) {
        ini_parser.replace_substr_in_values("$" + std::to_string(i), dsn_args[i - 1]);
    }

    return ini_parser.get_sub_map_by_prefix(dsn_name + ".");
}

void trim_trailing_whitespace(std::string &sql) {
    while (!sql.empty() && isspace(static_cast<unsigned char>(sql.back()))) {
        sql.pop_back();
    }
}

std::string join_statements(const std::vector<std::string> &statements) {
    std::string joined;
    for (const auto &stmt : statements) {
        joined += stmt;
    }
    return joined;
}

std::vector<std::string> split_raw_statements(const std::string &testcase) {
    std::vector<std::string> stmts;
    split_statements_smart(testcase, stmts);
    return stmts;
}

std::string normalize_input_for_converter(const std::string &raw) {
    std::string normalized = raw;
    std::replace(normalized.begin(), normalized.end(), '\0', '\n');
    return normalized;
}

std::string serialize_cases_for_afl(const std::vector<std::string> &cases) {
    std::string serialized;

    auto append_case = [&serialized](std::string piece) {
        trim_trailing_whitespace(piece);
        if (piece.empty()) {
            return;
        }
        if (piece.back() != ';') {
            piece.push_back(';');
        }
        serialized += piece;
        serialized.push_back('\0');
        serialized.push_back('\n');
    };

    for (const auto &sql_case : cases) {
        append_case(sql_case);
    }

    if (serialized.empty()) {
        append_case("SELECT 1");
    }

    return serialized;
}

std::string make_snapshot_key(const std::string &filename) {
    std::string base = std::filesystem::path(filename).filename().string();
    if (base.empty()) {
        base = "queue_entry";
    }
    return base + "." + std::to_string(std::hash<std::string>{}(filename));
}

std::string coverage_trim_status_to_string(CoverageTrimStatus status) {
    switch (status) {
        case CoverageTrimStatus::Applied:
            return "applied";
        case CoverageTrimStatus::SkippedByDebug:
            return "skipped_by_debug";
        case CoverageTrimStatus::SkippedNoRunner:
            return "skipped_no_runner";
        case CoverageTrimStatus::SkippedNoNewBits:
            return "skipped_no_new_bits";
    }
    return "unknown";
}

void write_snapshot_file(const std::filesystem::path &path, const std::string &content) {
    std::ofstream ofs(path, std::ios::binary);
    ofs.write(content.data(), static_cast<std::streamsize>(content.size()));
}

void persist_trim_snapshot(const std::string &filename_new_queue,
                           const char *filename_orig_queue,
                           bool is_init_file,
                           const TrimResult &trim_result,
                           bool wrote_zero_byte_sentinel) {
    const char *dir = getenv(ENV_TRIM_DEBUG_SNAPSHOT_DIR);
    if (dir == nullptr || *dir == '\0') {
        return;
    }

    try {
        std::filesystem::path snapshot_dir(dir);
        std::filesystem::create_directories(snapshot_dir);
        std::string key = make_snapshot_key(filename_new_queue);

        write_snapshot_file(snapshot_dir / (key + ".before.sql"), trim_result.original_testcase);
        write_snapshot_file(snapshot_dir / (key + ".sanitized.sql"), trim_result.sanitized_testcase);
        write_snapshot_file(snapshot_dir / (key + ".after.sql"), trim_result.trimmed_testcase);

        std::ofstream meta(snapshot_dir / (key + ".meta"));
        meta << "filename_new_queue=" << filename_new_queue << "\n";
        meta << "filename_orig_queue="
             << (filename_orig_queue == nullptr ? "" : filename_orig_queue) << "\n";
        meta << "is_init_file=" << (is_init_file ? 1 : 0) << "\n";
        meta << "before_size=" << trim_result.original_testcase.size() << "\n";
        meta << "sanitized_size=" << trim_result.sanitized_testcase.size() << "\n";
        meta << "after_size=" << trim_result.trimmed_testcase.size() << "\n";
        meta << "full_projected_case_count=" << trim_result.full_projected_case_count << "\n";
        meta << "sanitized_projected_case_count=" << trim_result.sanitized_projected_case_count << "\n";
        meta << "trimmed_projected_case_count=" << trim_result.trimmed_projected_case_count << "\n";
        meta << "coverage_trim_status="
             << coverage_trim_status_to_string(trim_result.coverage_trim_status) << "\n";
        meta << "wrote_zero_byte_sentinel=" << (wrote_zero_byte_sentinel ? 1 : 0) << "\n";

        trim_debug_log("snapshot.saved key=" + key +
                       " before_size=" + std::to_string(trim_result.original_testcase.size()) +
                       " sanitized_size=" + std::to_string(trim_result.sanitized_testcase.size()) +
                       " after_size=" + std::to_string(trim_result.trimmed_testcase.size()) +
                       " sentinel=" + std::to_string(wrote_zero_byte_sentinel ? 1 : 0));
    } catch (const std::exception &e) {
        fprintf(stderr,
                "[single_select_projection_trimmer] failed to write trim snapshot for %s: %s\n",
                filename_new_queue.c_str(),
                e.what());
    } catch (...) {
        fprintf(stderr,
                "[single_select_projection_trimmer] failed to write trim snapshot for %s: unknown exception\n",
                filename_new_queue.c_str());
    }
}

class PythonProjectedCaseCanonicalizer {
public:
    PythonProjectedCaseCanonicalizer(std::string dialect_name,
                                     std::string path_to_py_dir,
                                     std::string module_name)
        : m_dialect_name(std::move(dialect_name)) {
        Py_Initialize();

        try {
            auto sys = py::import("sys");
            py::list sys_path = py::extract<py::list>(sys.attr("path"));
            sys_path.append(path_to_py_dir);

            auto module = py::import(module_name.c_str());
            m_canonicalize_cases_func = module.attr("canonicalize_cases");
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            m_is_in_error_state = true;
        }
    }

    std::optional<std::string> canonicalize_cases(const std::vector<std::string> &cases) {
        if (m_is_in_error_state) {
            return std::nullopt;
        }

        try {
            py::list case_list;
            for (const auto &sql_case : cases) {
                case_list.append(sql_case);
            }
            auto result = m_canonicalize_cases_func(case_list, m_dialect_name);
            return py::extract<std::string>(result);
        } catch (boost::python::error_already_set) {
            PyErr_Print();
            m_is_in_error_state = true;
            return std::nullopt;
        }
    }

private:
    std::string m_dialect_name;
    bool m_is_in_error_state = false;
    py::object m_canonicalize_cases_func;
};

class ProjectedCaseSqlExecutor {
public:
    explicit ProjectedCaseSqlExecutor(std::string dsn_name)
        : m_config_map(load_dsn_config(dsn_name)) {}

    ProjectionExecutionResult execute_case(const std::string &projected_case) {
        if (!ensure_connection()) {
            return {ProjectionCaseStatus::ResetFailed, "failed to initialize SQL executor"};
        }

        try {
            if (auto errmsg = reset_with_reconnect("before executing projected case"); errmsg) {
                return {ProjectionCaseStatus::ResetFailed, *errmsg};
            }

            std::vector<std::string> stmts;
            split_statements_smart(projected_case, stmts);

            for (const auto &stmt : stmts) {
                std::string errmsg;
                std::vector<std::string> result;
                m_shell.exe_with_result(stmt, errmsg, result, true);
                if (!errmsg.empty()) {
                    return {ProjectionCaseStatus::SqlError, errmsg};
                }
            }

            if (auto errmsg = reset_with_reconnect("after executing projected case"); errmsg) {
                return {ProjectionCaseStatus::ResetFailed, *errmsg};
            }
        } catch (const std::exception &e) {
            m_connected = false;
            return {ProjectionCaseStatus::ClientCrash, e.what()};
        } catch (...) {
            m_connected = false;
            return {ProjectionCaseStatus::ClientCrash, "unknown exception while executing projected case"};
        }

        return {ProjectionCaseStatus::Success, ""};
    }

private:
    std::optional<std::string> reset_with_reconnect(const char *phase) {
        if (m_shell.reset_db_with_success_check()) {
            return std::nullopt;
        }

        auto first_error = diagnose_select_1_failure();
        trim_debug_log(std::string("projected_sql_executor.reset_failed phase=") +
                       phase + " first_error=" + first_error +
                       " -> reconnect_once");

        // The fuzzer-side driver may recreate the DBMS instance underneath us.
        // Drop the stale ODBC client and build a fresh one before giving up.
        m_connected = false;
        m_shell = UtilsODBC::ShellManager();
        if (!ensure_connection()) {
            return std::string("failed to reset database ") + phase +
                   "; first_error=" + first_error +
                   "; reconnect_failed=failed to initialize SQL executor";
        }

        if (m_shell.reset_db_with_success_check()) {
            return std::nullopt;
        }

        auto second_error = diagnose_select_1_failure();
        return std::string("failed to reset database ") + phase +
               "; first_error=" + first_error +
               "; second_error=" + second_error;
    }

    std::string diagnose_select_1_failure() {
        try {
            std::string errmsg;
            std::vector<std::string> result;
            m_shell.exe_with_result("SELECT 1", errmsg, result, true);
            if (!errmsg.empty()) {
                return "SELECT 1 errmsg=" + errmsg;
            }
            return "SELECT 1 unexpectedly succeeded during diagnosis";
        } catch (const std::exception &e) {
            return std::string("diagnostic SELECT 1 exception=") + e.what();
        } catch (...) {
            return "diagnostic SELECT 1 exception=unknown";
        }
    }

    bool ensure_connection() {
        if (m_connected) {
            return true;
        }

        try {
            UtilsODBC::init_shell_manager(m_config_map, m_shell, false);
            m_connected = true;
            return true;
        } catch (const std::exception &e) {
            fprintf(stderr, "[single_select_projection_trimmer] failed to initialize shell manager: %s\n",
                    e.what());
            m_connected = false;
            return false;
        } catch (...) {
            fprintf(stderr, "[single_select_projection_trimmer] failed to initialize shell manager: unknown exception\n");
            m_connected = false;
            return false;
        }
    }

    UtilsConfigMap::ConfigMap m_config_map;
    UtilsODBC::ShellManager m_shell;
    bool m_connected = false;
};

class CoverageRunner {
public:
    CoverageRunner(std::string dsn_name, int shmid, int map_size)
        : m_dsn_name(std::move(dsn_name)),
          m_afl_shmid(shmid),
          m_afl_map_size(map_size),
          m_afl_ptr(static_cast<uint8_t *>(UtilsShmid::get_ptr_by_shmid(m_afl_shmid))),
          m_coverage_history(m_afl_map_size, 0) {
        setenv("SQLSIM_DSN_NAME", m_dsn_name.c_str(), 1);
        setenv("__AFL_SHM_ID", std::to_string(m_afl_shmid).c_str(), 1);
        m_processor.m_run_case_mode = UniClientsProcessor::RunCaseMode::NoMetadata;
    }

    std::vector<uint8_t> run_projected_bitmap(const std::string &projected_blob) {
        if (!ensure_ready()) {
            return std::vector<uint8_t>(m_afl_map_size, 0);
        }

        std::vector<uint8_t> result_bitmap(m_afl_map_size, 1);

        for (int i = 0; i < kCoverageRepeatTime; ++i) {
            reset_afl_bitmap();
            auto status = m_processor.run_testcase(projected_blob);
            if (status != UniClientsProcessor::CaseStatus::SUCCESS) {
                return std::vector<uint8_t>(m_afl_map_size, 0);
            }
            for (int j = 0; j < m_afl_map_size; ++j) {
                result_bitmap[j] &= !!m_afl_ptr[j];
            }
        }

        return result_bitmap;
    }

    std::vector<int> newly_covered_indexes(const std::vector<uint8_t> &bitmap) const {
        std::vector<int> indexes;
        for (int i = 0; i < m_afl_map_size; ++i) {
            if (bitmap[i] && !m_coverage_history[i]) {
                indexes.push_back(i);
            }
        }
        return indexes;
    }

    void mark_newly_covered(const std::vector<int> &indexes) {
        for (int index : indexes) {
            m_coverage_history[index] = 1;
        }
    }

private:
    bool ensure_ready() {
        for (int i = 0; i < kConnectivityRetryCount; ++i) {
            auto ret = m_processor.run_testcase("SELECT 1");
            if (ret == UniClientsProcessor::CaseStatus::SUCCESS) {
                return true;
            }
            usleep(kConnectivityRetrySleepUs);
        }
        return false;
    }

    void reset_afl_bitmap() { memset(m_afl_ptr, 0, m_afl_map_size); }

    std::string m_dsn_name;
    int m_afl_shmid;
    int m_afl_map_size;
    uint8_t *m_afl_ptr;
    std::vector<uint8_t> m_coverage_history;
    UniClientsProcessor m_processor;
};

class SingleSelectProjectionTrimmer {
public:
    SingleSelectProjectionTrimmer()
        : m_dsn_name(require_env(ENV_TRIM_DSN_NAME)),
          m_map_size(atoi(require_env(ENV_TRIM_AFL_SHM_SIZE))),
          m_converter(getenv(ENV_SINGLE_SELECT_DIALECT) ? getenv(ENV_SINGLE_SELECT_DIALECT) : "standard"),
          m_canonicalizer(require_env(ENV_SQLGLOT_DIALECT),
                          require_env(ENV_PY_SCRIPT_PATH),
                          require_env(ENV_PY_MODULE_NAME)),
          m_executor(m_dsn_name) {}

    TrimResult trim(const std::string &testcase, const std::string &filename) {
        clear_caches();
        TrimResult result;
        result.original_testcase = testcase;

        auto full_cases = project_raw_cases(testcase);
        result.full_projected_case_count = full_cases.size();
        trim_debug_log("trim.begin file=" + filename +
                       " full_raw_size=" + std::to_string(testcase.size()) +
                       " full_projected_case_count=" + std::to_string(full_cases.size()));

        auto sanitized = sanitize_raw_testcase(testcase);
        result.sanitized_testcase = sanitized.raw_testcase;
        result.sanitized_projected_case_count = sanitized.projected_cases.size();
        if (!full_cases.empty() && sanitized.projected_cases.empty()) {
            trim_debug_log("trim.warning sanitize_emptied_nonempty_projection full_projected_case_count=" +
                           std::to_string(full_cases.size()));
        }
        if (getenv(ENV_TRIM_SKIP_COVERAGE_DEBUG)) {
            trim_debug_log("trim.skip_coverage_debug enabled");
            result.coverage_trim_status = CoverageTrimStatus::SkippedByDebug;
            result.trimmed_testcase = sanitized.raw_testcase;
            result.trimmed_projected_case_count = sanitized.projected_cases.size();
            return result;
        }
        auto trimmed = trim_coverage_preserving(sanitized, filename);
        result.coverage_trim_status = trimmed.status;
        result.trimmed_testcase = trimmed.projection.raw_testcase;
        result.trimmed_projected_case_count = trimmed.projection.projected_cases.size();
        return result;
    }

    static std::optional<int> detect_shmid() {
        if (const char *env_shmid = getenv(ENV_TRIM_AFL_SHM_ID)) {
            return atoi(env_shmid);
        }

        auto wait_for_shmid = getfilecontent("/tmp/wait_for_shmid");
        if (!wait_for_shmid.empty()) {
            return std::stoi(wait_for_shmid);
        }

        const char *afl_shmid = getenv("__AFL_SHM_ID");
        if (afl_shmid == nullptr || *afl_shmid == '\0') {
            return std::nullopt;
        }
        return atoi(afl_shmid);
    }

private:
    void clear_caches() {
        m_sanitize_cache.clear();
        m_bitmap_cache.clear();
    }

    std::vector<std::string> project_raw_cases(const std::string &raw_testcase) {
        try {
            return m_converter.processSQLSequenceToCases(normalize_input_for_converter(raw_testcase));
        } catch (const std::exception &e) {
            fprintf(stderr, "[single_select_projection_trimmer] projection failed: %s\n", e.what());
            return {};
        } catch (...) {
            fprintf(stderr, "[single_select_projection_trimmer] projection failed: unknown exception\n");
            return {};
        }
    }

    SanitizedProjection build_sanitized_projection(const std::vector<std::string> &raw_statements,
                                                   std::vector<std::string> projected_cases) {
        SanitizedProjection result;
        result.raw_statements = raw_statements;
        result.raw_testcase = join_statements(raw_statements);
        result.projected_cases = std::move(projected_cases);
        result.projected_blob = serialize_cases_for_afl(result.projected_cases);

        return result;
    }

    bool projected_prefix_matches(const std::vector<std::string> &old_cases,
                                  const std::vector<std::string> &new_cases) {
        if (new_cases.size() < old_cases.size()) {
            return false;
        }

        if (std::equal(old_cases.begin(), old_cases.end(), new_cases.begin())) {
            return true;
        }

        std::vector<std::string> new_prefix(new_cases.begin(), new_cases.begin() + old_cases.size());
        auto old_signature = m_canonicalizer.canonicalize_cases(old_cases);
        auto new_signature = m_canonicalizer.canonicalize_cases(new_prefix);

        if (!old_signature.has_value() || !new_signature.has_value()) {
            return false;
        }

        return *old_signature == *new_signature;
    }

    SanitizedProjection sanitize_raw_testcase(const std::string &raw_testcase) {
        auto cache_it = m_sanitize_cache.find(raw_testcase);
        if (cache_it != m_sanitize_cache.end()) {
            return cache_it->second;
        }

        std::vector<std::string> raw_statements = split_raw_statements(raw_testcase);
        std::vector<std::string> kept_statements;
        std::vector<std::string> kept_cases;
        trim_debug_log("sanitize.begin raw_stmt_count=" + std::to_string(raw_statements.size()) +
                       " raw_size=" + std::to_string(raw_testcase.size()));

        for (const auto &stmt : raw_statements) {
            auto candidate_statements = kept_statements;
            candidate_statements.push_back(stmt);
            std::string candidate_raw = join_statements(candidate_statements);
            auto candidate_cases = project_raw_cases(candidate_raw);

            if (candidate_cases.size() <= kept_cases.size()) {
                trim_debug_log("sanitize.drop reason=no_new_projected_cases stmt=" + stmt);
                // This raw statement either cannot be projected at all or only
                // feeds unsupported/ignored SQL into the converter. In both
                // cases it is noise for single-select mode and must be dropped
                // before any coverage-based reasoning happens.
                continue;
            }

            if (!projected_prefix_matches(kept_cases, candidate_cases)) {
                trim_debug_log("sanitize.drop reason=projected_prefix_drift stmt=" + stmt);
                // The trimmer assumes that appending raw statements only grows
                // the projected testcase by appending new roots. If a raw
                // statement rewrites earlier projected roots, we conservatively
                // drop it instead of trying to attribute the drift.
                continue;
            }

            bool keep_statement = true;
            for (size_t i = kept_cases.size(); i < candidate_cases.size(); ++i) {
                auto exec_result = m_executor.execute_case(candidate_cases[i]);
                if (exec_result.status != ProjectionCaseStatus::Success) {
                    trim_debug_log("sanitize.drop reason=projected_case_failed status=" + std::to_string(static_cast<int>(exec_result.status)) + " errmsg=" + exec_result.errmsg + " stmt=" + stmt);
                    keep_statement = false;
                    fprintf(stderr,
                            "[single_select_projection_trimmer] drop raw statement because projected case failed: %s\n",
                            exec_result.errmsg.c_str());
                    break;
                }
            }

            if (keep_statement) {
                trim_debug_log("sanitize.keep projected_tail_count=" + std::to_string(candidate_cases.size() - kept_cases.size()) + " stmt=" + stmt);
                kept_statements.swap(candidate_statements);
                kept_cases.swap(candidate_cases);
            }
        }

        auto sanitized = build_sanitized_projection(kept_statements, std::move(kept_cases));
        trim_debug_log("sanitize.end kept_stmt_count=" + std::to_string(sanitized.raw_statements.size()) +
                       " kept_case_count=" + std::to_string(sanitized.projected_cases.size()) +
                       " kept_raw_size=" + std::to_string(sanitized.raw_testcase.size()));
        m_sanitize_cache.emplace(raw_testcase, sanitized);
        return sanitized;
    }

    SanitizedProjection sanitize_raw_statements(const std::vector<std::string> &raw_statements) {
        return sanitize_raw_testcase(join_statements(raw_statements));
    }

    CoverageRunner *ensure_coverage_runner() {
        if (m_coverage_runner) {
            return m_coverage_runner.get();
        }

        auto shmid = detect_shmid();
        if (!shmid.has_value()) {
            return nullptr;
        }

        m_coverage_runner = std::make_unique<CoverageRunner>(m_dsn_name, *shmid, m_map_size);
        return m_coverage_runner.get();
    }

    template <typename AcceptFn>
    SanitizedProjection trim_by_chunk_deletion(const SanitizedProjection &baseline,
                                               AcceptFn accept_candidate) {
        SanitizedProjection current = baseline;
        if (current.raw_statements.empty()) {
            return current;
        }

        size_t granularity = 2;
        while (!current.raw_statements.empty()) {
            size_t chunk_size = (current.raw_statements.size() + granularity - 1) / granularity;
            bool reduced = false;

            for (size_t start = 0; start < current.raw_statements.size(); start += chunk_size) {
                size_t end = std::min(current.raw_statements.size(), start + chunk_size);
                std::vector<std::string> candidate_statements;
                candidate_statements.reserve(current.raw_statements.size() - (end - start));

                for (size_t i = 0; i < current.raw_statements.size(); ++i) {
                    if (i < start || i >= end) {
                        candidate_statements.push_back(current.raw_statements[i]);
                    }
                }

                auto candidate = sanitize_raw_statements(candidate_statements);
                if (accept_candidate(candidate)) {
                    current = std::move(candidate);
                    granularity = std::max<size_t>(2, granularity - 1);
                    reduced = true;
                    break;
                }
            }

            if (!reduced) {
                if (granularity >= current.raw_statements.size()) {
                    break;
                }
                granularity = std::min(current.raw_statements.size(), granularity * 2);
            }
        }

        return current;
    }

    const std::vector<uint8_t> &bitmap_for(const SanitizedProjection &projection) {
        auto cache_it = m_bitmap_cache.find(projection.raw_testcase);
        if (cache_it != m_bitmap_cache.end()) {
            return cache_it->second;
        }

        auto *coverage_runner = ensure_coverage_runner();
        std::vector<uint8_t> bitmap;
        if (coverage_runner == nullptr) {
            bitmap.assign(m_map_size, 0);
        } else {
            bitmap = coverage_runner->run_projected_bitmap(projection.projected_blob);
        }
        auto inserted = m_bitmap_cache.emplace(projection.raw_testcase, std::move(bitmap));
        return inserted.first->second;
    }

    CoverageTrimResult trim_coverage_preserving(const SanitizedProjection &baseline,
                                                const std::string &filename) {
        auto *coverage_runner = ensure_coverage_runner();
        if (coverage_runner == nullptr) {
            fprintf(stderr,
                    "[single_select_projection_trimmer] skip coverage trim for %s because AFL shared memory is not ready yet\n",
                    filename.c_str());
            return {baseline, CoverageTrimStatus::SkippedNoRunner};
        }

        const auto &baseline_bitmap = bitmap_for(baseline);
        auto newly_covered_indexes = coverage_runner->newly_covered_indexes(baseline_bitmap);

        if (newly_covered_indexes.empty()) {
            fprintf(stderr,
                    "[single_select_projection_trimmer] skip coverage trim for %s because newly covered bits could not be replayed\n",
                    filename.c_str());
            return {baseline, CoverageTrimStatus::SkippedNoNewBits};
        }

        auto trimmed = trim_by_chunk_deletion(
            baseline,
            [&](const SanitizedProjection &candidate) {
                const auto &candidate_bitmap = bitmap_for(candidate);
                for (int index : newly_covered_indexes) {
                    if (!candidate_bitmap[index]) {
                        return false;
                    }
                }
                return true;
            });

        coverage_runner->mark_newly_covered(newly_covered_indexes);
        return {trimmed, CoverageTrimStatus::Applied};
    }

    std::string m_dsn_name;
    int m_map_size;
    SQLConverter m_converter;
    PythonProjectedCaseCanonicalizer m_canonicalizer;
    ProjectedCaseSqlExecutor m_executor;
    std::unique_ptr<CoverageRunner> m_coverage_runner;
    std::unordered_map<std::string, SanitizedProjection> m_sanitize_cache;
    std::unordered_map<std::string, std::vector<uint8_t>> m_bitmap_cache;
};

}  // namespace

extern "C" void *afl_custom_init(void *afl) {
    return new SingleSelectProjectionTrimmer();
}

extern "C" uint8_t afl_custom_queue_new_entry(SingleSelectProjectionTrimmer *data,
                                               const uint8_t *filename_new_queue,
                                               const uint8_t *filename_orig_queue) {
    bool is_init_file = filename_orig_queue == nullptr || strlen(reinterpret_cast<const char *>(filename_orig_queue)) == 0;
    if (getenv(ENV_TRIM_SKIP_INIT_FILE) && is_init_file) {
        return 1;
    }

    std::string filename = reinterpret_cast<const char *>(filename_new_queue);
    std::string testcase = getfilecontent(filename);
    auto trim_result = data->trim(testcase, filename);
    std::string content_to_write = trim_result.trimmed_testcase;
    bool wrote_zero_byte_sentinel = false;

    if (content_to_write.empty()) {
        content_to_write = std::string(1, 0);
        wrote_zero_byte_sentinel = true;
        trim_debug_log("queue_new_entry.empty_trimmed_testcase -> write_zero_byte_sentinel file=" + filename);
    }

    bool changed = content_to_write != testcase;
    if (changed) {
        persist_trim_snapshot(filename,
                              reinterpret_cast<const char *>(filename_orig_queue),
                              is_init_file,
                              trim_result,
                              wrote_zero_byte_sentinel);
        unlink(filename.c_str());
        std::ofstream(filename, std::ios::binary) << content_to_write;
    }
    return changed ? 1 : 0;
}

extern "C" void afl_custom_deinit(SingleSelectProjectionTrimmer *data) {
    delete data;
}
