#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutator.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"
#include "../postgres/parser/bison_parser.h"
#include "../postgres/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/parser/bison_parser.h"
#include "../sqlite/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#include <cassert>

// #include "../custom_mutator/lego.hh"
#include "../adaptor/adaptor.hh"
#include "debug_helper.hh"
#include "dmp_diff.hpp"
#include "utils.hh"
#include "utils_string.hh"
#include "file_utils.hh"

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

void usage() {
    std::cerr << "Please set $1 as the mode (optional: [squirrel_validate, "
                 "test_parsable])"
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