#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#define SQUIRREL_DISABLE_INIT_LIB       getenv("SQUIRREL_DISABLE_INIT_LIB")
#define SQUIRREL_DISABLE_MERGE          getenv("SQUIRREL_DISABLE_MERGE")
#define SQUIRREL_MUTATE_CORE_MAX_LIMIT  1000
#define SQUIRREL_MUTATE_CORE_LIMIT      500
#define SQUIRREL_BOTH_MERGE_AND_UNMERGE getenv("SQUIRREL_BOTH_MERGE_AND_UNMERGE")
#define SQUIRREL_ENTRIE_PARSE_LIMIT     getenv("SQUIRREL_ENTRIE_PARSE_LIMIT")
#define SQUIRREL_DISABLE_VALIDATE       getenv("SQUIRREL_DISABLE_VALIDATE")
#define SQUIRREL_DISABLE_EXTRACT_STRUCT getenv("SQUIRREL_DISABLE_EXTRACT_STRUCT")

#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

std::string writeStringToTempFile(const std::string &str);

#ifdef SQUIRREL_MYSQL

#include "../mysql/include/mutator.h"
// #include "../mysql/custom_mutator/mutator_utils.hh"

#include "../mysql/include/mysql_init_lib.h"
// #include "../mysql/include/safe_generate_type.h"
#include "../mysql/include/global_data_lib_mysql.h"

const string INIT_LIB_CONTENT((const char *) mysql_init_lib, mysql_init_lib_len);
// const string SAFE_GENERATE_CONTENT((const char *) safe_generate_type, safe_generate_type_len);
const string GLOBAL_TYPE_CONTENT((const char *) global_data_lib_mysql, global_data_lib_mysql_len);

using SqlStmt = Program;

#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"

#include "../postgres/include/pqsql_init_lib.h"
#include "../postgres/include/global_data_lib_pqsql.h"

const string INIT_LIB_CONTENT((const char *) pqsql_init_lib, pqsql_init_lib_len);
// const string SAFE_GENERATE_CONTENT((const char *) safe_generate_type, safe_generate_type_len);
const string GLOBAL_TYPE_CONTENT((const char *) global_data_lib_pqsql, global_data_lib_pqsql_len);

const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
// const string SAFE_GENERATE_PATH = writeStringToTempFile(SAFE_GENERATE_CONTENT);
const string GLOBAL_TYPE_PATH = writeStringToTempFile(GLOBAL_TYPE_CONTENT);

using SqlStmt = Program;

#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/custom_mutator/mutator_utils.hh"

#include "../sqlite/include/init_lib.h"
#include "../sqlite/include/pragma.h"

const string INIT_LIB_CONTENT((const char *) init_lib, init_lib_len);
const string PRAGMA_CONTENT((const char *) pragma, pragma_len);

using SqlStmt = Program;

#endif

#include "../adaptor/adaptor.hh"

/* Header that must be present at the beginning of every test case: */

struct MutatorPlusPlus : public Mutator {
    string cur_testcase;            // store the current testcase.

    string orig_testcase;

    // record the mutation results of the testcase 'orig_testcase'.
    vector<string> mutate_result;
    vector<string> mutate_result_split;
};

char *g_libary_path = NULL;

void do_libary_initialize(Mutator &g_mutator) {

    // static bool mutator_initialized = false;
    // static Mutator g_mutator;

    // if (!mutator_initialized) {

    //   mutator_initialized = true;

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)

    const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
    // const string SAFE_GENERATE_PATH = writeStringToTempFile(SAFE_GENERATE_CONTENT);
    const string GLOBAL_TYPE_PATH = writeStringToTempFile(GLOBAL_TYPE_CONTENT);

    if (!SQUIRREL_DISABLE_INIT_LIB) {
        g_mutator.init(INIT_LIB_PATH);
    } else {
        g_mutator.init("/dev/null");
    }
    g_mutator.init_data_library(GLOBAL_TYPE_PATH);
    // g_mutator.init_safe_generate_type(SAFE_GENERATE_PATH);

    unlink(INIT_LIB_PATH.data());
    unlink(GLOBAL_TYPE_PATH.data());
    // unlink(SAFE_GENERATE_PATH.data());
#elif defined(SQUIRREL_SQLITE)
    const string INIT_LIB_PATH = writeStringToTempFile(INIT_LIB_CONTENT);
    const string PRAGMA_PATH = writeStringToTempFile(PRAGMA_CONTENT);

    if (!SQUIRREL_DISABLE_INIT_LIB) {
        g_mutator.init(INIT_LIB_PATH, "", PRAGMA_PATH);
    } else {
        g_mutator.init("/dev/null", "", PRAGMA_PATH);
    }

    unlink(INIT_LIB_PATH.data());
    unlink(PRAGMA_PATH.data());
#endif
    // }

    // mutator = g_mutator;

    cout << "init_lib done" << endl;
}


extern "C" void *afl_custom_init(void *afl) {
    MutatorPlusPlus *mutator = new MutatorPlusPlus;

    do_libary_initialize(*mutator);

    return (void *) mutator;
}

vector<string> mutate_testcase_core(Mutator *mutator, const string &testcase) {

    vector<string> result;

    // if (testcase.size() > SQUIRREL_MUTATE_CORE_MAX_LIMIT) {
    //   return result;
    // }

    std::string parsable;

    if (!SQUIRREL_DISABLE_MERGE) {
        // std::cout << "[Original]: " << testcase << std::endl;
        parsable = SquirrelAdaptor::getSquirrelParsable(testcase);
        SquirrelAdaptor::newline2zero(parsable);
        parsable = SquirrelAdaptor::getSquirrelParsable(parsable);
        // std::cout << "[Parsable]: " << parsable << std::endl;
    } else {
        /***
         * For default squirrel, we do not get parsable.
         * However, current 'parser' function will auto get parsable.
         * We compare the translate result with the original one,
         * to know whether it can be parsed.
         ***/
        parsable = testcase;
        std::replace(parsable.begin(), parsable.end(), '\0', '\n');
    }

    SqlStmt *program = parser(parsable);
    vector<IR *> ir_set;
    vector<IR *> mutated_tree;

    if (program == NULL) {
        program = parser("SELECT 1;");
    }

    if (program == NULL) {
        return result;
        /*** TODO: What to do when failed to parse? ***/

    }

    try {
        program->translate(ir_set);
    } catch (...) {
        for (auto ir: ir_set) { //add
            delete ir;          //
        }                     //
        program->deep_delete();
        return result;
    }

    program->deep_delete();

    auto ir = ir_set.back();

    if (SQUIRREL_DISABLE_MERGE) {
        /***
         * For default squirrel, we need to check
         * if the original one is parsable by comparing the
         * translate result.
         ***/

        if (!SquirrelAdaptor::compareStringTokens(parsable, ir->to_string())) {
            /*** If not, force exit. otherwise continue. ***/
            std::cerr << "failed to compare string tokens: " << std::endl << parsable << std::endl;
            deep_delete(ir);
            return result;
        }
    }

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    mutator->add_ir_to_library(ir);
#elif defined(SQUIRREL_SQLITE)
    mutator->add_to_library(ir);
#endif

    // When disabling the validate, there is no other ways to make sure the statement keeping semantic correct.
    // So, we call the extract_struct method to make all tableNames/columnNames the string 'x'.
    // That is better than all of semantic incorrectness.
    if (SQUIRREL_DISABLE_VALIDATE) {
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
        mutator->extract_struct(ir_set.back());
#endif
    }

    // std::cerr << "[test extract struct] " << ir_set.back()->to_string() << std::endl;

    mutated_tree = mutator->mutate_all(ir_set);

    deep_delete(ir);

    for (auto &ir: mutated_tree) {

        // std::cerr << "[test extract struct MUTATION] " << ir->to_string() << std::endl;

        if (getenv("SQUIRREL_LIMIT_MUTATE_COUNT")) {
            if (rand() % mutated_tree.size() >= 10) {
                deep_delete(ir);
                continue;
            }
        }

        std::string new_case;

        if (SQUIRREL_DISABLE_VALIDATE) {
            new_case = ir->to_string();
        } else {
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
            if (mutator->validate(ir)) {
                new_case = ir->to_string();
            }
#elif defined(SQUIRREL_SQLITE)
            new_case = mutator->validate(ir);
#endif
        }

        SquirrelAdaptor::newline2zero(new_case);

        if (new_case != "") {
            auto all_to_oneline = [](string str) {
                std::replace(str.begin(), str.end(), '\n', ' ');
                return str;
            };

            /*
             * Here, 'MERGE' means whether using the diff3 algorithm to merge
             * the mutated test cases with the original one and parsable one.
             */
            if (!SQUIRREL_DISABLE_MERGE) {
                result.push_back(
                        SquirrelAdaptor::diff3MergeWithZeroReturn(testcase, parsable, new_case));
                /*** TODO: In merge mode, should we exclude the squirrel only test case?
                 ***/
                if (SQUIRREL_BOTH_MERGE_AND_UNMERGE) {
                    result.push_back(new_case);
                }
            } else {
                result.push_back(new_case);
            }

            // std::cout << "[ORIGIN]:   " << all_to_oneline(testcase) << std::endl;
            // std::cout << "[PARSABLE]: " << all_to_oneline(parsable) << std::endl;
            // std::cout << "[MUTATED]:  " << all_to_oneline(new_case) << std::endl;
            // std::cout << "[MERGED]: " << all_to_oneline(result.back())
            //           << std::endl;

            // std::cout << std::endl;
        }

        deep_delete(ir);
    }

    return result;
}

vector<string> mutate_testcase_universe(MutatorPlusPlus *mutator, const string &testcase) {

    vector<string> testcase_splitted;

    SquirrelAdaptor::split_statements_smart(testcase, testcase_splitted);

    // std::cout << "[" << __func__ << "]: testcase.size() = " << testcase.size()
    //           << ", number of stmt = " << testcase_splitted.size() << std::endl;

    vector<string> result_testcases;

    if (SQUIRREL_ENTRIE_PARSE_LIMIT) {
        if (testcase.size() > SQUIRREL_MUTATE_CORE_LIMIT) {
            return result_testcases;
        }

        return mutate_testcase_core(mutator, testcase);
    }

#if 0
    if (SQUIRREL_ENTRIE_PARSE_LIMIT) {
      auto testcase_no_zero = testcase;
      std::replace(testcase_no_zero.begin(), testcase_no_zero.end(), '\0', '\n');

      SqlStmt *program = parser(testcase_no_zero);
      vector<IR *> ir_set;

      if (program == NULL) {
      return result_testcases;
      }

      try {
      program->translate(ir_set);
      } catch (...) {
      for (auto ir : ir_set) {  // add
        delete ir;              //
      }                         //
      program->deep_delete();
      return result_testcases;
      }

      program->deep_delete();

      auto ir = ir_set.back();

      /***
       * For default squirrel, we need to check if the original one is parsable by
       *comparing the translate result.
       ***/
      if (!SquirrelAdaptor::compareStringTokens(testcase_no_zero,
                                                ir->to_string())) {
      /*** If not, force exit. otherwise continue. ***/
      deep_delete(ir);
      return result_testcases;
      }
      deep_delete(ir);
    }
#endif

    string current_testcase;

    if (testcase.size() <= SQUIRREL_MUTATE_CORE_MAX_LIMIT) {

        for (const auto &stmt: testcase_splitted) {
            current_testcase.push_back('\0');
            current_testcase += stmt;
        }

    } else {
        for (const auto &stmt: testcase_splitted) {
            if (stmt.size() > SQUIRREL_MUTATE_CORE_LIMIT) {
                // ignore `stmt` when it is too large.
                continue;
            }

            if (current_testcase.size() + stmt.size() > SQUIRREL_MUTATE_CORE_LIMIT) {
                auto cur_testcases = mutate_testcase_core(mutator, current_testcase);
                result_testcases.insert(result_testcases.end(), cur_testcases.begin(),
                                        cur_testcases.end());
                current_testcase = stmt;
            } else {
                current_testcase.push_back('\0');
                current_testcase += stmt;
            }
        }
    }

    auto cur_testcases = mutate_testcase_core(mutator, current_testcase);
    result_testcases.insert(result_testcases.end(), cur_testcases.begin(),
                            cur_testcases.end());

    return result_testcases;

}

void mutate_testcase(MutatorPlusPlus *mutator,
                     const string &testcase,
                     size_t max_size) {
    mutator->mutate_result_split = mutate_testcase_universe(mutator, testcase);
}

extern "C" unsigned int afl_custom_fuzz_count(MutatorPlusPlus *data, const unsigned char *buf, size_t buf_size) {
    string testcase((char *) buf, buf_size);

    if (data->orig_testcase != testcase) {
        // has mutated.
        // use the previous result.

        // data->add_testcase(testcase);
        data->orig_testcase = testcase;

        data->mutate_result.clear();
        data->mutate_result_split.clear();

        mutate_testcase(data, testcase, 0);
    }

    if (data->mutate_result_split.size() == 0) {
        data->orig_testcase = " ";
    }

    return data->mutate_result_split.size();
}

extern "C" size_t afl_custom_fuzz(MutatorPlusPlus *data, uint8_t *buf, size_t buf_size,
                                  uint8_t **out_buf, uint8_t *add_buf,
                                  size_t add_buf_size,  // add_buf can be NULL
                                  size_t max_size) {

    string testcase((char *) buf, buf_size);
    string new_testcase;

    if (data->orig_testcase != testcase) {
        // has mutated.
        // use the previous result.

        // data->add_testcase(testcase);
        data->orig_testcase = testcase;

        data->mutate_result.clear();
        data->mutate_result_split.clear();

        mutate_testcase(data, testcase, max_size);
    }

    if (data->mutate_result_split.empty()) {
        new_testcase = " ";
        data->orig_testcase = " ";
    } else {
        new_testcase = data->mutate_result_split.back();
        data->mutate_result_split.pop_back();
    }

    data->cur_testcase = std::move(new_testcase);

    /* Fix for MySQL and MariaDB: CAST (...) -> CAST(...) // remove the space. */
    // use the boost library.

    data->cur_testcase = SquirrelAdaptor::replaceAllSubstrings(data->cur_testcase, "CAST (", "CAST(");

    *out_buf = (uint8_t *) data->cur_testcase.data();

    lexyacc_delete();

    return data->cur_testcase.size();
}

/* Gets called afterwards */
extern "C" void afl_custom_deinit(MutatorPlusPlus *data) {
    SquirrelAdaptor::destroy_mutator(data);
    lexyacc_delete();
    delete data;
}

std::string writeStringToTempFile(const std::string &str) {
    char filename[] = "/tmp/tempfileXXXXXX";  // Template for the temporary filename
    int fd = mkstemp(filename);  // Create the temporary file
    if (fd == -1) {
        std::cerr << "Failed to create a temporary file." << std::endl;
        exit(1);
    }

    std::ofstream file(filename);  // Open the file for writing
    if (!file.is_open()) {
        std::cerr << "Failed to open the temporary file." << std::endl;
        close(fd);
        exit(1);
    }

    file << str;  // Write the string to the file
    file.close();

    return std::string(filename);
}

// force to use jemalloc.

#define JEMALLOC_NO_DEMANGLE
// #define JEMALLOC_NO_RENAME
#include <new>
#include <jemalloc/jemalloc.h>

// 单个对象的 new 和 delete
void *operator new(std::size_t size) {
    if (void *ptr = je_malloc(size))
        return ptr;
    throw std::bad_alloc{};
}

void operator delete(void *ptr) noexcept {
    je_free(ptr);
}

// 带对齐的单个对象 new 和 delete
void *operator new(std::size_t size, std::align_val_t align) {
    if (void *ptr = je_aligned_alloc(static_cast<size_t>(align), size))
        return ptr;
    throw std::bad_alloc{};
}

void operator delete(void *ptr, std::align_val_t) noexcept {
    je_free(ptr);
}

// 数组形式的 new[] 和 delete[]
void *operator new[](std::size_t size) {
    if (void *ptr = je_malloc(size))
        return ptr;
    throw std::bad_alloc{};
}

void operator delete[](void *ptr) noexcept {
    je_free(ptr);
}

// 带对齐的数组形式 new[] 和 delete[]
void *operator new[](std::size_t size, std::align_val_t align) {
    if (void *ptr = je_aligned_alloc(static_cast<size_t>(align), size))
        return ptr;
    throw std::bad_alloc{};
}

void operator delete[](void *ptr, std::align_val_t) noexcept {
    je_free(ptr);
}

void write_cb(void *cbopaque, const char *s) {
    std::cout << s; // 将jemalloc的统计信息输出到标准输出
}

void print_jemalloc() {
    malloc_stats_print(write_cb, nullptr, nullptr);
}