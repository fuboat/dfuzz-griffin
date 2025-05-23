#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include <fstream>
#include <sstream>
#include <vector>
#include <iostream>
#include <algorithm>

#include <iostream>
#include <chrono>
#include <random>
#include <thread>

#define SQUIRREL_DISABLE_INIT_LIB       getenv("SQUIRREL_DISABLE_INIT_LIB")
#define SQUIRREL_DISABLE_MERGE          getenv("SQUIRREL_DISABLE_MERGE")
#define SQUIRREL_MUTATE_CORE_MAX_LIMIT  1000
#define SQUIRREL_MUTATE_CORE_LIMIT      500
#define SQUIRREL_BOTH_MERGE_AND_UNMERGE getenv("SQUIRREL_BOTH_MERGE_AND_UNMERGE")
#define SQUIRREL_ENTRIE_PARSE_LIMIT     getenv("SQUIRREL_ENTRIE_PARSE_LIMIT")
#define SQUIRREL_DISABLE_VALIDATE       getenv("SQUIRREL_DISABLE_VALIDATE")
#define SQUIRREL_DISABLE_EXTRACT_STRUCT getenv("SQUIRREL_DISABLE_EXTRACT_STRUCT")

// FOR DAMENG ONLY
/*std::random_device rd;
std::mt19937 gen(rd());
std::uniform_int_distribution<> dist(3600, 7200);
auto start_time = std::chrono::system_clock::now();
bool is_start_time_init = false;
auto wait_time = dist(gen);*/
#define SQLSIM_DAMENG_RATIO_BASE        getenv("SQLSIM_VERSION")
int sqlsim_dameng_ratio_base = 400;
bool running_dameng_poc = false;
// FOR DAMENG ONLY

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
    // FOR DAMENG ONLY
    if (SQLSIM_DAMENG_RATIO_BASE) {
        sqlsim_dameng_ratio_base = atoi(SQLSIM_DAMENG_RATIO_BASE);
        if (sqlsim_dameng_ratio_base < 10) {
            sqlsim_dameng_ratio_base = 10;
        }
    }
    // FOR DAMENG ONLY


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

// FOR DAMENG ONLY
extern std::vector<std::string> DAMENG_TESTCASE;

extern "C" unsigned int afl_custom_fuzz_count(MutatorPlusPlus *data, const unsigned char *buf, size_t buf_size) {
    string testcase((char *) buf, buf_size);

    //FOR DAMENG ONLY
    if (running_dameng_poc && data->mutate_result_split.size() != 0) {
        return data->mutate_result_split.size();
    }
    running_dameng_poc = false;

    if (rand() % sqlsim_dameng_ratio_base == 0 && DAMENG_TESTCASE.size() > 0) {
        running_dameng_poc = true;
        int idx = rand() % DAMENG_TESTCASE.size();
        testcase = DAMENG_TESTCASE[idx];
        DAMENG_TESTCASE.erase(DAMENG_TESTCASE.begin() + idx);
    }
    //FOR DAMENG ONLY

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

    //FOR DAMENG ONLY
    if (running_dameng_poc) {
        if (data->mutate_result_split.size() > 30) {
            int new_size = 20 + rand() % 10;
            // random select new_size elements.
            std::random_shuffle(data->mutate_result_split.begin(), data->mutate_result_split.end());
            data->mutate_result_split.resize(new_size);
        }
    }
    //FOR DAMENG ONLY

    // avoid too many mutations for one test case.
    if (data->mutate_result_split.size() > 1500) {
        // random select 1000-1500 elements.
        int new_size = 1000 + rand() % 500;
        std::random_shuffle(data->mutate_result_split.begin(), data->mutate_result_split.end());
        data->mutate_result_split.resize(new_size);
    }

    return data->mutate_result_split.size();
}

extern "C" size_t afl_custom_fuzz(MutatorPlusPlus *data, uint8_t *buf, size_t buf_size,
                                  uint8_t **out_buf, uint8_t *add_buf,
                                  size_t add_buf_size,  // add_buf can be NULL
                                  size_t max_size) {

    string testcase((char *) buf, buf_size);
    string new_testcase;

    // FOR DAMENG ONLY
    /*
    if (!is_start_time_init) {
        is_start_time_init = true;
        start_time = std::chrono::system_clock::now();
    }

    auto current_time = std::chrono::system_clock::now();

    // 计算已经过去的时间（秒）
    auto elapsed_time = std::chrono::duration_cast<std::chrono::seconds>(current_time - start_time).count();

    // 检查是否到达指定时间
    if (elapsed_time >= wait_time) {
        testcase = DAMENG_TESTCASE[rand() % DAMENG_TESTCASE.size()];
        start_time = std::chrono::system_clock::now();
        wait_time = dist(gen);
    }*/
    // FOR DAMENG ONLY

    // FOR DAMENG ONLY
    if (running_dameng_poc && data->mutate_result_split.size() != 0) {
        (void) 0; // do nothing.
    }
    else 
    // FOR DAMENG ONLY    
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

// FOR DAMENG ONLY
std::vector<std::string> DAMENG_TESTCASE = {
    "select COUNT(*) from x limit ( concat ( concat ( concat ( regexp_replace ( concat ( concat ( concat ( '1 ' , '2 ' ) , md5 ( NULL ) ) , '4 ' ) , '5 ' ) , '6 ' ) , '7 ' ) , '8 ' ) ) ",
    "SELECT 2 FROM x WHERE ( SELECT x FROM ( SELECT 10 + sum ( x ) OVER ( ORDER BY x ROWS BETWEEN 2 FOLLOWING AND 4 FOLLOWING ) AS x FROM x GROUP BY x ) WHERE x IN ( SELECT x FROM x UNION SELECT x FROM ( SELECT CAST( NULL AS INT ) , 'wr3' , 1 , 2 FROM x EXCEPT SELECT CAST( NULL AS INT ) , 'wr3' , 1 , 2 FROM x ) WHERE x = 3 ) ) >= CONCAT ( x , ( -2147483648 ) / '-9223372036854780000' AS x ) ",
    "SELECT max ( x ) OVER ( ORDER BY 1 NULLS FIRST , 2 NULLS FIRST , 3 NULLS FIRST ) , min ( '7' ) OVER ( ORDER BY x NULLS FIRST ) , count ( x ) OVER ( ORDER BY MONTHNAME ( ( SELECT IFNULL ( max ( x ) , lead ( x , 10 ) OVER ( PARTITION BY x , x , x ORDER BY x ) ) ) + 1 ) NULLS FIRST ) FROM x GROUP BY cube ( x , x , x ) ORDER BY 1 NULLS FIRST , 2 NULLS FIRST , 3 NULLS FIRST ",
    "SELECT * FROM x WHERE MOD ( x , CAST( CAST( COALESCE ( NULL , '' ) AS BINARY ) AS FLOAT ) ) * x * 2 NOT IN ( SELECT mod ( '100000.000002' , 0 - x ) FROM ( SELECT NULL , 'x1' , 0 , 0 UNION SELECT NULL , 'y2' , 1 , 1 UNION SELECT NULL , 'x3' , 2 , 2 ORDER BY SUM ( ( x - SUBSTR ( '_' , 1 , 2 ) ) ^ 2 ) - ( COUNT ( x ) - 1 ) ) , x ) ",
    "SELECT x , x * ( SELECT 1 FROM x AS x ) , count ( * ) , max ( x ) , max ( x ) FROM x GROUP BY CUBE ( x , x ) ORDER BY x , x ; SELECT CASE WHEN x != TRUE THEN 'true' ELSE 'false' END AS x , ( SELECT x FROM x WHERE x = 'x' ) , ( SELECT x FROM ( SELECT SUM ( 0 ) OVER ( ORDER BY SUM ( 0 ) ) FROM x GROUP BY rollup ( x , x ) ORDER BY x , x , x ) , ( SELECT x AS x ) WHERE x = 'x' ) , 'x' FROM x GROUP BY ROLLUP ( x , x ) ORDER BY min ( '7' ) OVER ( ORDER BY SUM ( 0 ) ROWS BETWEEN 3 PRECEDING AND truncate ( x , 4 ) PRECEDING ) , x = 'TEMPORARY' ASC ",
    R"SQL(SELECT SUM ( 0 ) OVER ( ORDER BY SUM ( 0 ) ) FROM ( SELECT * FROM ( SELECT count ( * ) AS x FROM x GROUP BY x , x HAVING x = x OR x = 'x' ) NATURAL LEFT OUTER JOIN ( SELECT x FROM x WHERE x < 1 ORDER BY x ) NATURAL LEFT JOIN x AS x NATURAL JOIN ( SELECT count ( substr ( x , 1 , 1 ) ) AS x FROM x GROUP BY x ORDER BY x , ( SELECT 1 WHERE ( SELECT x FROM x WHERE x != 1 GROUP BY x ) != x ) DESC ) NATURAL INNER JOIN ( SELECT 1 ) ) NATURAL LEFT JOIN x GROUP BY rollup ( x , x ) ORDER BY x * 10 NOT LIKE ( SELECT '["abc"]' FROM ( SELECT 1 ) ) , x , x )SQL",
    "SELECT IFNULL ( max ( ( SELECT 1 AS x FROM x UNION SELECT IFNULL ( MIN ( CAST( ( ( 0 ) * 2 ) AS FLOAT ) AS x ) , 0 ) FROM x ) ) OVER ( ) , 0 ) ORDER BY 1",
    "SELECT x * ( SELECT DISTINCT x FROM ( SELECT 1 ) , ( SELECT * FROM ( SELECT 1 UNION SELECT CASE ( x , x ) = ( SELECT 1 , 1 % ( SELECT * FROM ( SELECT 1 UNION SELECT CAST ( 1 AS REAL ) UNION SELECT CAST ( 1 + 1 AS CHAR ) ) WHERE 1 / x + 1 > 1 * ( SELECT - x WHERE ( x , 1 / 1 / 1.000000 ) = ( SELECT 1 , CAST ( CASE 1.000000 > 1 * 1 WHEN 'x' THEN 'x' WHEN 'x' THEN 'x' ELSE NULL END AS NATIONAL CHAR ) ) GROUP BY x ) ) ) WHEN 1 THEN 'x' WHEN 'x' THEN 'x' ELSE NULL END ) ) NATURAL LEFT JOIN ( SELECT 1 ) WHERE x IS NOT NULL GROUP BY ( 1 % 1 ) ) FROM ( SELECT 1.000000 AS x , 1 AS y UNION SELECT 1 AS p , 3 AS q UNION SELECT 1 AS a , 5 AS b ) AS temp_table ORDER BY x - - 1 LIMIT 1 ",
    "SELECT MAX ( CASE WHEN ( SELECT ( 1 ) WHERE x IS NULL OR ( 1 = x ) GROUP BY 'x' ) - 1 THEN ( 1 ^ x ) ELSE CASE WHEN CASE WHEN 1 NOT IN ( SELECT 1.000000 WHERE x IN ( 1 , 1 , 1 , 1 ) GROUP BY x HAVING x >= 1 UNION SELECT CAST ( ( 1 ) AS VARCHAR ( 1 ) ) ) THEN 1 ELSE 1 END THEN 1 WHEN 'x' LIKE 'x' THEN 1 END END ) OVER ( ORDER BY 'x' , 'x' ROWS BETWEEN 1 + 1 PRECEDING AND 1 PRECEDING ) FROM ( ( WITH x ( x ) AS ( SELECT 1 * ( 1.000000 ^ 1 ) AS x UNION SELECT 1 ) SELECT CASE WHEN 1 % 1 != 1 THEN CAST ( 1 AS FLOAT ) WHEN 1 THEN 'x' END AS x FROM ( SELECT CAST ( ( 1 ) AS DOUBLE ) FROM x ) NATURAL JOIN x ) ) JOIN ( SELECT 1 ) ON 1 = 1 ORDER BY 1 , CASE x WHEN CAST ( ( x ) AS VARCHAR ( 1 ) ) THEN 1 ELSE 1 END * 1 , 1 , 1 , 'x' , 1 , 1 , 'x' , 1 , 1 + x , x ",
    "SELECT * FROM ( SELECT 1 AS t , 2 AS x UNION SELECT 1 AS t , 4 AS x ) ss WHERE ( SELECT - - 1 UNION SELECT * FROM ( SELECT 1 UNION SELECT 1 * ( 1 - CASE 1 WHEN 1 THEN ( SELECT 1 FROM ( SELECT 1 + 1 , 1.000000 + 1 ORDER BY x , x ) NATURAL JOIN ( ( SELECT * FROM ( SELECT 1 UNION SELECT 1 UNION SELECT 1 ) ) NATURAL LEFT JOIN ( SELECT 1 ) ) ) WHEN 1 THEN 'x' WHEN 1 THEN 'x' END ) UNION SELECT 1 UNION SELECT FALSE UNION SELECT 1 ) WHERE ( x , x + CASE x WHEN 1 THEN 'x' END ) NOT IN ( SELECT * FROM ( SELECT 1 , 1 UNION SELECT 1 , 1 ) ) INTERSECT SELECT 'x' ) > x ",
    "SELECT nth_value ( 'aaaa(12.123484502750487)' , 17 ) OVER ( ORDER BY CASE WHEN x LIKE x THEN 1 ELSE 16383 END RESPECT NULLS OVER ( ) , REPLACE ( '0b42cfc3dd3d3198f06c30e087837ec6a6dd35d08e54e886c682709f8f42457a' ) ) GROUP BY x ",
    "SELECT * FROM ( WITH x ( x ) AS ( SELECT 1 UNION ALL SELECT ( SELECT DISTINCT CASE WHEN CASE WHEN NOT x THEN 1 ELSE x + 1 END ^ 1 + 1 + 1 + 1 + 1 + 1 + 1 ^ 1 + 1 + 1 + 1 + 1 + 1 + 1 <= 1 THEN x ELSE 1 END AS x ORDER BY 'x' LIMIT 1 ) + 1 + 1 + 1 + 1 + 1 * 1 + 1 + 1 + 1 + 1 FROM ( SELECT 1 , 1 UNION SELECT 1 , 1.000000 + 1 ORDER BY 1 ) , x ) SELECT x FROM x WHERE x LIKE x ) AS x WHERE 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + x > 1 / 1.000000 + 1 + 1 + 1 + 1 + ( SELECT 1 WHERE x = x ) + 1 + 1 * CASE x * ( CAST ( 1 AS REAL ) ) + 1 + 1 + 1 + 1 + 1 + 1 + 1.000000 - ( SELECT CAST ( 1 AS CHAR ( 1 ) ) AS x WHERE x LIKE 1.000000 ) + 1 + 1 * x * ( SELECT 1 ) + x + 1 + 1 + 1.000000 + 1 + 1 + 1 WHEN x THEN 1 WHEN 'x' THEN 'x' END + 1 + 1 + 1 + 1 + 1 + 1.000000 / x LIMIT 1 ",
};
// FOR DAMENG ONLY
