// #undef SQUIRREL_MYSQL
// #define SQUIRREL_SQLITE
#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutator.h"
#include "../mysql/include/define.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"
#include "../postgres/include/define.h"
#include "../postgres/parser/bison_parser.h"
#include "../postgres/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/include/define.h"
#include "../sqlite/parser/bison_parser.h"
#include "../sqlite/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#include <stdlib.h>
#include <unistd.h>
#include <sys/signal.h>
#include <sys/wait.h>
#include <cassert>
#include <fcntl.h>

// #include "../custom_mutator/lego.hh"
#include "../adaptor/adaptor.hh"
#include "trimmer.hh"
#include "trimmer_bruteforce.hh"
#include "debug_helper.hh"
#include "dmp_diff.hpp"
#include "utils.hh"
#include "utils_string.hh"
#include "file_utils.hh"
#include "uni_clientsProcessor.hh"

extern const char *stmtStr;

#include <algorithm>
#include <vector>

using Point = std::pair<int, int>;

void do_libary_initialize(Mutator & mutator);

std::string escape_string(const std::string &s) {
    std::string res;
    for (char c : s) {
        switch (c) {
            case '\\':
                res.append("\\\\");
                break;
            case '\n':
                res.append("\\n");
                break;
            case '\r':
                res.append("\\r");
                break;
            case '\t':
                res.append("\\t");
                break;
            case '\"':
                res.append("\\\"");
                break;
            default:
                res.push_back(c);
                break;
        }
    }
    return res;
}

namespace SquirrelAdaptor {
    std::vector<std::string> lex_string(std::string const &content);
};

std::string validate_test_case(std::string const & content, Mutator & mutator) {
    auto parsable = SquirrelAdaptor::getSquirrelParsable(content);
    SquirrelAdaptor::newline2zero(parsable);
    parsable = SquirrelAdaptor::getSquirrelParsable(parsable);

    // std::cerr << "[Parsable]:" << std::endl << parsable;
 
    vector<IR *> ir_set;
    auto program = parser(parsable);

    if (program == NULL) {
        std::cerr << "Failed to parse. Switch to 'SELECT 1'." << std::endl;
        program = parser("SELECT 1;");
    }

    if (program == NULL) {
        std::cerr << "Failed to parse." << std::endl;
        return "";
    }

    IR * ir;

    try {
        ir = program->translate(ir_set);
    } catch (...) {
        for (auto ir : ir_set) {  // add
            delete ir;            //
        }                         //
        program->deep_delete();
        std::cerr << "Failed to translate." << std::endl;
        return "";
    }

    /*** Extract the structor of the ir.  ***/
    mutator.extract_struct(ir);

    /*** Validating the case. ***/
    string new_case;
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    if (mutator.validate(ir)) {
        new_case = ir->to_string();
    } else {
        std::cerr << "Failed to validate." << std::endl;
        new_case = "SELECT 1;";
    }
#elif defined(SQUIRREL_SQLITE)
    new_case = mutator.validate(ir);
    if (new_case == "") {
        std::cerr << "Failed to validate." << std::endl;
        new_case = "SELECT 1;";
    }
#endif

    /*** Get the merged version. ***/
    auto merged = SquirrelAdaptor::diff3MergeWithZeroReturn(content, parsable, new_case);

    auto all_to_oneline = [](string str) {
        std::replace(str.begin(), str.end(), '\n', ' ');
        return str;
    };

    std::cout << "[ORIGIN]:   " << all_to_oneline(content) << std::endl;
    std::cout << "[PARSABLE]: " << all_to_oneline(parsable) << std::endl;
    std::cout << "[MUTATED]:  " << all_to_oneline(new_case) << std::endl;
    std::cout << "[MERGED]: " << all_to_oneline(merged) << std::endl;

    std::cout << std::endl;

    return merged;
}

void test1();
int main_convert_to_squirrel_validated_case(int argc, char ** argv);
int main_test_parsable(int argc, char ** argv);
int main_test_mem(int argc, char ** argv);
int main_test_trim(int argc, char ** argv, bool use_bf = 0);
int main_test_trim_sample(int argc, char ** argv);
int main_test_checktype(int argc, char ** argv);
int main_convert_function_only(int argc, char ** argv);
int main_test_validate(int argc, char ** argv);
int main_check_function_nesting(int argc, char ** argv);
int main_test_squirrel_mutation(int argc, char ** argv);

void usage() {
    std::cerr << "Please set $1 as the mode (optional: [squirrel_validate, "
                 "test_parsable test_mem test_trim test_trim_bf test_trim_sample])"
              << std::endl;
}

void lexyacc_delete();

int main(int argc, char ** argv) {
    if (argc < 2) {
        usage();
        return 1;
    }

    if (std::string(argv[1]) == "squirrel_validate") {
        main_convert_to_squirrel_validated_case(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_parsable") {
        main_test_parsable(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_mem") {
        main_test_mem(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_trim") {
        main_test_trim(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_trim_bf") {
        main_test_trim(argc - 1, argv + 1, 1);
    } else if (std::string(argv[1]) == "test_trim_sample") {
        main_test_trim_sample(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_checktype") {
        main_test_checktype(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "convert_function_only") {
        main_convert_function_only(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_validate") {
        main_test_validate(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "check_function_nesting") {
        main_check_function_nesting(argc - 1, argv + 1);
    } else if (std::string(argv[1]) == "test_squirrel_mutation") {
        main_test_squirrel_mutation(argc - 1, argv + 1);
    } else {
        usage();
        return 1;
    }

    lexyacc_delete();

    return 0;
}

int main_test_parsable(int argc, char ** argv) {
    if (argc != 2) {
        std::cerr
            << "Please set $1 after " + std::string(argv[0]) +
                   " as the input dir of test cases for parsability testing.";
        return 1;
    }

    string indir(argv[1]);

    vector<string> testcases;
    vector<string> filenames;

    FileUtils::get_testsuite(indir, testcases, filenames);

    int global_tot_stmts = 0;
    int global_tot_parsable_by_sedar = 0;
    int global_tot_parsable_by_squirrel = 0;

    for (int i = 0; i < (int) testcases.size(); ++ i) {
        std::cerr << "Processing file [" << filenames[i] << "]" << std::endl;

        int tot_stmts = 0;
        int tot_parsable_by_sedar = 0;
        int tot_parsable_by_squirrel = 0;

        std::vector<std::string> stmts;
        split_statements_smart(testcases[i], stmts);

        for (const auto & stmt : stmts) {

            if (stmt.size() > 500) {
                continue;
            }

            ++ tot_stmts;

            auto ir = SquirrelAdaptor::sql2IR(stmt);
            if (ir != NULL) {
                ++ tot_parsable_by_sedar;

                if (SquirrelAdaptor::compareStringTokens(stmt,
                                                         ir->to_string())) {
                    ++ tot_parsable_by_squirrel;
                }

                deep_delete(ir);
            }
            // {
            //     static int x = 0;
            //     ++ x;
            //     if (x == 84) {
            //         std::cerr << "<<<<" << std::endl;
            //         std::cerr << stmt << std::endl;
            //         std::cout << ">>>>" << std::endl;
            //         exit(0);
            //     }
            // }
        }

        std::cerr << "Current testcase stmts: tot = " << tot_stmts
                  << ", parsableBySedar = " << tot_parsable_by_sedar
                  << ", parsableBySquirrel = " << tot_parsable_by_squirrel
                  << std::endl;
        
        global_tot_stmts += tot_stmts;
        global_tot_parsable_by_sedar += tot_parsable_by_sedar;
        global_tot_parsable_by_squirrel += tot_parsable_by_squirrel;
    }

    std::cerr << "[GLOBAL] tot = " << global_tot_stmts
              << ", parsableBySedar = " << global_tot_parsable_by_sedar
              << ", parsableBySquirrel = " << global_tot_parsable_by_squirrel
              << std::endl;

    return 0;
}

int main_convert_to_squirrel_validated_case(int argc, char ** argv) {

    if (argc != 3) {
        std::cerr << "Please set $1 as the dir of test cases, and $2 as the dir of output dir." << std::endl;
        exit(1);
    }

    string indir(argv[1]);
    string outdir(argv[2]);

    vector<string> testcases;
    vector<string> filenames;

    FileUtils::get_testsuite(indir, testcases, filenames);

    srand(time(0));

    Mutator mutator;

    do_libary_initialize(mutator);

    for (int i = 0; i < (int) testcases.size(); ++ i) {
        std::cerr << "Processing file [" << filenames[i] << "]" << std::endl;

        auto validated_case = validate_test_case(testcases[i], mutator);
        auto outfilepath = outdir + "/" + filenames[i];
        ofstream outf(outfilepath);

        if (!outf) {
            std::cerr << "Error to open file [" << outfilepath << "]: " << strerror(errno) << std::endl;
            exit(1);
        }

        outf << validated_case;
        outf.close();
    }

    return 0;
}

int main_test_mem(int argc, char ** argv) {

    Mutator mutator;

    do_libary_initialize(mutator);
    
    auto ir = SquirrelAdaptor::sql2IR("select json_object_agg (0, '12345678');");
    mutator.extract_struct(ir);
    std::cerr << ir->to_string();
    deep_delete(ir);

    SquirrelAdaptor::destroy_mutator(&mutator);
    
    lexyacc_delete();

    return 0;
}

bool target_crash(string const & input, string const & target_path);

void test_trim(std::string const & content,
               std::function<bool(std::string const &)> const &is_case_crash,
               SquirrelTrimmer::TrimmerInterface &trimmer) {
    if (!is_case_crash(content)) {
        std::cerr << "[[Not a crash.]]" << std::endl;
        exit(1);
    }

    std::cerr << "[[Is a crash. start trim.]]" << std::endl;

    std::string result = content;

    std::map<std::string, bool> content_to_whetherSuccess;

    while (!trimmer.is_trim_done()) {
        auto cur = trimmer.get_cur_trim_case();
        std::cerr << "[TRY TRIM]: " << cur << std::endl;
        // std::cerr << "[OPERATION]: " << (int) trimmer.m_current_trim_opt << std::endl;
        // std::cerr << "(current pos:" << trimmer.m_current_pos->to_string() << ")" << std::endl;

        if (content_to_whetherSuccess.count(cur)) {
            if (content_to_whetherSuccess[cur]) {
                trimmer.trim_succeed();
            } else {
                trimmer.trim_fail();
            }
        } else if (is_case_crash(cur)) {
            content_to_whetherSuccess[cur] = true;
            result = cur;
            trimmer.trim_succeed();
            std::cerr << "-- One step of trim succeed. --" << std::endl;
        } else {
            content_to_whetherSuccess[cur] = false;
            trimmer.trim_fail();
        }
    }

    std::cout << std::endl << result << std::endl;
    std::cerr << "[[Trim finished.]]" << std::endl;
}

int main_test_trim(int argc, char ** argv, bool use_bf) {

    signal(SIGPIPE, SIG_IGN);

    std::function<bool(std::string const &)> is_case_crash = [&](std::string const &)->bool { return false; };

    if (argc == 2 && getenv("SQLSIM_DSN_NAME") != NULL) {
        static UniClientsProcessor uniClientProcessor;
        is_case_crash = [&](std::string const & testcase) -> bool {
            auto ret = uniClientProcessor.run_testcase(testcase);
            std::cerr << "is_case_crash: " << (int) ret << std::endl;
            if (ret != UniClientsProcessor::SUCCESS &&
                ret != UniClientsProcessor::TIMEOUT) {
                return true;
            } else {
                return false;
            }
        };
    } else if (argc == 3) {
        is_case_crash = [&](std::string const &testcase) -> bool {
            return target_crash(testcase, argv[2]);
        };
    } else {
        std::cerr << "set $1 as poc to trim, $2 as the target binary path";
        exit(1);
    }

    Mutator mutator;
    // do_libary_initialize(mutator);

    std::cerr << "File trim target: " << argv[1] << std::endl;

    auto content = getfilecontent(argv[1]);
    SquirrelTrimmer::TrimmerInterface * trimmer;

    if (use_bf) {
        trimmer = new SquirrelTrimmer::TrimmerBurteForce(content);
    } else {
        trimmer = new SquirrelTrimmer::Trimmer(content, &mutator);
    }

    test_trim(content, is_case_crash, *trimmer);

    delete trimmer;

    return 0;
}

int main_test_trim_sample(int argc, char ** argv) {

    auto content = "select 1 / x ;";

    // SquirrelTrimmer::Trimmer trimmer(content, NULL);
    SquirrelTrimmer::TrimmerBurteForce trimmer(content);

    while (!trimmer.is_trim_done()) {
        auto cur = trimmer.get_cur_trim_case();
        // std::cerr << "[OPERATION]: " << (int) trimmer.m_current_trim_opt << std::endl;
        std::cerr << "[TRY TRIM]: " << cur << std::endl;
        // std::cerr << "[CURRENT POS]:" << trimmer.cur_pa() << " " << trimmer.m_current_pos->to_string() << std::endl;
        std::cerr << "-------------------------------------" << std::endl;
        if (0) {
            trimmer.trim_succeed();
        } else {
            trimmer.trim_fail();
        }
    }

    return 0;
}

void loopIR(IR * ir, std::function<void(IR*)> const & func) {
    if (ir == NULL) {
        return;
    }

    func(ir);

    loopIR(ir->left_, func);
    loopIR(ir->right_, func);
}

int main_test_checktype(int argc, char ** argv) {
    
    auto ir = SquirrelAdaptor::sql2IR("select json_object_agg (b());");

    auto func = [](IR *ir) {
#if defined(SQUIRREL_SQLITE)
        std::cerr << SquirrelAdaptor::getTypeNameById(ir->type_) << " : ";
#elif defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
        std::cerr << SquirrelAdaptor::getTypeNameById(ir->type_) << ", "
                  << SquirrelAdaptor::getDataTypeNameById(ir->data_type_) << " : ";
#endif
        std::cerr << ir->to_string() << std::endl;
    };

    loopIR(ir, func);

    deep_delete(ir);

    return 0;
}

std::string convert_testcase_function_only(std::string const & testcase) {

    std::vector<std::string> stmts, result_stmts;
    SquirrelAdaptor::split_statements_smart(testcase, stmts);

    for (const auto & stmt : stmts) {
        auto ir = SquirrelAdaptor::sql2IR(stmt);

        bool has_func = false;
        auto func = [&](IR *ir) {
            if (SquirrelAdaptor::getTypeNameById(ir->type_).find("Func") !=
                std::string::npos) {
                has_func = true;
            }
        };

        loopIR(ir, func);

        if (has_func) {
            result_stmts.push_back(stmt);
        }

        if (ir != NULL) {
            deep_delete(ir);
        }
    }

    std::string result;
    for (const auto & stmt : result_stmts) {
        result += stmt;
        result.push_back('\0');
    }

    return result;
}

int main_convert_function_only(int argc, char ** argv) {

    if (argc != 3) {
        std::cerr << "Please set $1 as the dir of test cases, and $2 as the dir of output dir." << std::endl;
        exit(1);
    }

    string indir(argv[1]);
    string outdir(argv[2]);

    vector<string> testcases;
    vector<string> filenames;

    FileUtils::get_testsuite(indir, testcases, filenames);

    for (int i = 0; i < (int) testcases.size(); ++ i) {
        std::cerr << "Processing file [" << filenames[i] << "]" << std::endl;

        auto converted_case = convert_testcase_function_only(testcases[i]);
        auto outfilepath = outdir + "/" + filenames[i];
        ofstream outf(outfilepath);

        if (!outf) {
            std::cerr << "Error to open file [" << outfilepath << "]: " << strerror(errno) << std::endl;
            exit(1);
        }

        outf << converted_case;
        outf.close();
    }

    return 0;
}

int main_test_validate(int argc, char ** argv) {

    auto ir = SquirrelAdaptor::sql2IR("select json_object_agg (0, '12345678');");

    Mutator mutator;

    do_libary_initialize(mutator);

    auto origin = ir->to_string();

    mutator.validate(ir);

    auto validated = ir->to_string();
    deep_delete(ir);

    std::cerr << "[Origin]: " << origin << std::endl
              << "[Validated]" << validated << std::endl;

    SquirrelAdaptor::destroy_mutator(&mutator);
    lexyacc_delete();

    return 0;
}

struct dfsRet {
    bool is_self_function = 0, is_sub_has_function = 0, is_nesting = 0;
};


#if defined(SQUIRREL_SQLITE)

dfsRet dfs_IR_for_nesting_function(IR *ir) {
    if (ir == NULL) {
        return (dfsRet) { .is_self_function = 0, .is_sub_has_function = 0, .is_nesting = 0 };
    }

    dfsRet ret;

    auto lft_ret = dfs_IR_for_nesting_function(ir->left_);
    auto rht_ret = dfs_IR_for_nesting_function(ir->right_);

    if (ir->type_ == kFunctionExpr && ir->left_ &&
        ir->left_->type_ == kFunctionExpr && ir->left_->left_ &&
        ir->left_->left_->type_ == kFunctionExpr) {
        ret.is_self_function = 1;
    }

    ret.is_sub_has_function =
        lft_ret.is_self_function || lft_ret.is_sub_has_function ||
        rht_ret.is_self_function || rht_ret.is_sub_has_function;

    ret.is_nesting = lft_ret.is_nesting || rht_ret.is_nesting || (ret.is_self_function && ret.is_sub_has_function);

    return ret;
}
#elif defined(SQUIRREL_MYSQL)
dfsRet dfs_IR_for_nesting_function(IR *ir) {
    if (ir == NULL) {
        return (dfsRet) { .is_self_function = 0, .is_sub_has_function = 0, .is_nesting = 0 };
    }

    dfsRet ret;

    auto lft_ret = dfs_IR_for_nesting_function(ir->left_);
    auto rht_ret = dfs_IR_for_nesting_function(ir->right_);

    if (ir->type_ == kFunctionExpr) {
        ret.is_self_function = 1;
    }

    ret.is_sub_has_function =
        lft_ret.is_self_function || lft_ret.is_sub_has_function ||
        rht_ret.is_self_function || rht_ret.is_sub_has_function;

    ret.is_nesting = lft_ret.is_nesting || rht_ret.is_nesting || (ret.is_self_function && ret.is_sub_has_function);

    return ret;
}
#elif defined(SQUIRREL_POSTGRES)
dfsRet dfs_IR_for_nesting_function(IR *ir) {
    // TODO
    return dfsRet();
}
#endif

int main_check_function_nesting(int argc, char ** argv) {

    std::string testcase = "select json_object_agg (0, '12345678');";

    auto ir = SquirrelAdaptor::sql2IR(testcase);

    std::cerr << "testcase: " << testcase << std::endl;

    if (dfs_IR_for_nesting_function(ir).is_nesting) {
        std::cerr << "has nesting." << std::endl;
    } else {
        std::cerr << "no nesting." << std::endl;
    }

    deep_delete(ir);

    lexyacc_delete();

    if (argc != 3) {
        std::cerr << "Please set $1 as the dir of test cases, and $2 as the dir of output dir." << std::endl;
        exit(1);
    }

    string indir(argv[1]);
    string outdir(argv[2]);

    vector<string> testcases;
    vector<string> filenames;

    FileUtils::get_testsuite(indir, testcases, filenames);

    int has_nesting_total = 0, no_nesting_total = 0;

    for (int i = 0; i < (int) testcases.size(); ++ i) {

        int has_nesting = 0, no_nesting = 0;

        std::cerr << "Processing file [" << filenames[i] << "]" << std::endl;

        auto & testcase = testcases[i];
        std::vector<std::string> stmts;

        split_statements_smart(testcase, stmts);

        for (auto const & stmt : stmts) {
            auto ir = SquirrelAdaptor::sql2IR(stmt);
            auto ret = dfs_IR_for_nesting_function(ir);
            if (ir) {
                deep_delete(ir);
            } else {
                // ignore unparsable.
                continue;
            }

            if (ret.is_nesting) {
                ++ has_nesting;
                std::cerr << stmt << std::endl;
            } else {
                ++ no_nesting;
            }
        }

        std::cerr << "Has Nesting: " << has_nesting << "/"
                  << has_nesting + no_nesting << std::endl;
        
        has_nesting_total += has_nesting;
        no_nesting_total += no_nesting;
    }

    std::cerr << "Has Nesting Total: " << has_nesting_total << "/"
              << has_nesting_total + no_nesting_total << std::endl;

    lexyacc_delete();

    return 0;    
}

void test1() {

    vector<string> stmts = {
        "CREATE TABLE t1(a INTEGER PRIMARY KEY);",
        "INSERT INTO t1(a) VALUES(1),(2),(3);",
        "CREATE TABLE t2(x INTEGER PRIMARY KEY, y INT);",
        "INSERT INTO t2(y) VALUES(2),(3);",
        "SELECT * FROM t1, t2 WHERE a=y AND y=3;"
    };

    auto testcase = SquirrelAdaptor::concat_string(stmts, std::string("\0", 1));

    std::replace(testcase.begin(), testcase.end(), '\0', '\n');

    Program *program = parser(testcase);
    vector<IR *> ir_set;
    vector<IR *> mutated_tree;

    program->translate(ir_set);
    auto ir = ir_set.back();

    auto parsable = ir->to_string();

    std::cerr << "testcase: " << std::endl << testcase << std::endl;

    std::cerr << "-----------------------------" << std::endl;

    std::cerr << "parsable: " << std::endl << parsable << std::endl;

    assert(SquirrelAdaptor::compareStringTokens(testcase, ir->to_string()));
}

bool target_crash(string const & input, string const & target_path) {
    
    int des_p[2], ch_in, ch_out, pid;

    if (pipe(des_p) == -1) {
        perror("pipe failed");
        exit(1);
    }

    if ((pid = fork()) == 0) {
        close(des_p[1]);

        // int close_p[2];
        // if (pipe(close_p) == -1) {
        //     perror("pipe failed");
        //     exit(1);
        // }

        // dup2(close_p[1], STDOUT_FILENO);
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

#define SQUIRREL_DISABLE_VALIDATE       getenv("SQUIRREL_DISABLE_VALIDATE")
#define SQUIRREL_DISABLE_EXTRACT_STRUCT getenv("SQUIRREL_DISABLE_EXTRACT_STRUCT")

int main_test_squirrel_mutation(int argc, char ** argv) {

    Mutator mutator;

    do_libary_initialize(mutator);

    // Parse the statement.
    std::string testcase = "SELECT 1 FROM t2 WHERE NULL < ( SELECT 1 FROM t2 ) LIMIT 1 ;";
    auto program = parser(testcase);
    if (program == NULL) {
        std::cerr << "Parsing failed." << std::endl;
        return 0;
    }

    vector<IR*> ir_set;
    program->translate(ir_set);
    program->deep_delete();

    // add to ir library
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    mutator.add_ir_to_library(ir_set.back());
#elif defined(SQUIRREL_SQLITE)
    mutator.add_to_library(ir_set.back());
#endif

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    // Test Extraction
    {
        auto ir = deep_copy(ir_set.back());
        mutator.extract_struct(ir);
        auto extracted_testcase = ir->to_string();
        std::cerr << "------" << extracted_testcase << std::endl;
        deep_delete(ir);
    }
#endif

    // Test Validation.
    auto ir = deep_copy(ir_set.back());

#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    mutator.validate(ir);
    auto validated_testcase = ir->to_string();
#elif defined(SQUIRREL_SQLITE)
    auto validated_testcase = mutator.validate(ir);
#endif
    deep_delete(ir);

    std::cerr << "<<<>>>" << validated_testcase << std::endl;

    // Test Mutation.
    auto mutated_tree = mutator.mutate_all(ir_set);
    deep_delete(ir_set.back());

    for (auto & ir : mutated_tree) {
        std::string new_case;

        if (SQUIRREL_DISABLE_VALIDATE) {
            new_case = ir->to_string();
        } else {
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
            if (mutator.validate(ir)) {
                new_case = ir->to_string();
            }
#elif defined(SQUIRREL_SQLITE)
            new_case = mutator.validate(ir);
#endif
        }

        if (new_case != "") {
            std::cerr << new_case << std::endl;
        }
        deep_delete(ir);
    }

    return 0;
}