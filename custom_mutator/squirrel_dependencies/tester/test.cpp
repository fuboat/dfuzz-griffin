#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutate.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutate.h"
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

#include "../custom_mutator/lego.hh"
#include "debug_helper.hh"
#include "dmp_diff.hpp"
#include "utils.hh"
#include "utils_string.hh"

extern const char *stmtStr;

#include <algorithm>
#include <vector>

using Point = std::pair<int, int>;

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

std::vector<std::pair<std::string, std::string> > remove_whitespace_token(
    std::vector<std::pair<std::string, std::string> > const
        &tokenname_and_content_list) {
    std::vector<std::pair<std::string, std::string> > result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != "whitespace") {
            result.push_back(token_content_p);
        }
    }

    return result;
}

std::vector<std::string> remove_whitespace_token(
    std::vector<std::string> const &token_list) {
    std::vector<std::string> result;

    for (const auto &token : token_list) {
        if (token != "whitespace") {
            result.push_back(token);
        }
    }

    return result;
}

using tokenname_content_list_t = std::vector<std::pair<std::string, std::string> >;
using tokenname_list_t = std::vector<std::string>;

tokenname_list_t tokennameContentList2tokennameList(tokenname_content_list_t const & content);

tokenname_content_list_t diff3(tokenname_content_list_t const &originContent,
                               tokenname_content_list_t const &mutableContent,
                               tokenname_content_list_t const &mutated);

tokenname_content_list_t lex_string(std::string const &content) {
    yyscan_t scanner;
    YY_BUFFER_STATE buffer;
    YYSTYPE yylval;
    YYLTYPE yylloc;
    ff_lex_init(&scanner);
    buffer = ff__scan_string(content.c_str(), scanner);
    while (ff_lex(&yylval, &yylloc, scanner) != 0)
        ;
    ff__delete_buffer(buffer, scanner);
    ff_lex_destroy(scanner);

    std::vector<std::string> token_list;

#if defined(SQUIRREL_SQLITE) || defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    return tokenname_content_list;
#endif

    return tokenname_content_list_t();
}

int main_1() {
    using namespace std;
    std::string v1 = "11235";
    std::string v2 = "11245";

    using Diff = MyersDiff<std::string>;

    Diff diff{v1, v2};

    for (const auto &i : diff) {
        cout << "length: " << i.text.size() << "\t" << op2chr(i.operation)
             << std::endl;
    }

    return 0;
}

int main_2(int argc, char **argv) {
    assert(UtilsString::replace_char(std::string("\0\0", 2),
                                     std::string("\0", 1), '\n') == "\n\n");

    if (argc != 2) {
        std::cout << "Usage: <input_file>" << std::endl;
        exit(1);
    }

    /****************
     * STEP 1: parse token
     ****************/

    std::string content_orig = getfilecontent(argv[1]);
    std::string content =
        UtilsString::replace_char(content_orig, std::string("\0", 1), '\n');

    auto fromContent = remove_whitespace_token(lex_string(content));
    auto from = tokennameContentList2tokennameList(fromContent);
#if defined(SQUIRREL_SQLITE) || defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    assert(tokenname_content_list_inner.empty());

    int len_total = 0;
    for (const auto &t : tokenname_content_list) {
        std::cout << t.first << ": \"" << escape_string(t.second) << "\""
                  << std::endl;
        len_total += t.second.length();
    }
    assert(len_total == content.length());

    std::cout << "[Token list]: ";
    for (const auto &t : tokenname_content_list) {
        std::cout << t.first << " ";
    }
    std::cout << "\n";
#endif
    SqlStmt *sql = parser(content);

    assert(sql != NULL);

    std::vector<IR *> v;
    std::string translate = sql->translate(v)->to_string();
    std::cout << translate << std::endl;

    auto toContent = remove_whitespace_token(lex_string(translate));
    auto to = tokennameContentList2tokennameList(toContent);
#if defined(SQUIRREL_SQLITE) || defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    std::cout << "[Token list]: ";
    for (const auto &t : tokenname_content_list) {
        std::cout << t.first << " ";
    }
    std::cout << "\n";
#endif

    using Diff = MyersDiff<std::vector<std::string> >;

    Diff diff{from, to};

    std::cout << "[FROM]: " << from << std::endl;
    std::cout << "[TO]: " << to << std::endl;

    for (const auto &i : diff) {
        cout << op2chr(i.operation);

        int rangeIndexLeft, rangeIndexRight;

        if (from.begin() <= i.text.from && i.text.till <= from.end()) {
            rangeIndexLeft = i.text.from - from.begin();
            rangeIndexRight = i.text.till - from.begin();
        } else if (to.begin() <= i.text.from && i.text.till <= to.end()) {
            rangeIndexLeft = i.text.from - to.begin();
            rangeIndexRight = i.text.till - to.begin();      
        } else {
            assert(false);
        }

        cout << "\trangeIndex: [" << rangeIndexLeft << "," << rangeIndexRight << ")";
        cout << "\tlength: " << i.text.size() << std::endl;
    }

    /****************
     * STEP 2: do mutation
     ****************/

    Mutator mutator;

    do_libary_initialize(mutator);

    auto program = parser(translate);
    vector<IR *> ir_set;
    vector<IR *> mutated_tree;

    assert(program != NULL);

    try {
        program->translate(ir_set);
    } catch (...) {
        for (auto ir : ir_set) {  // add
            delete ir;            //
        }                         //
        program->deep_delete();
        return 0;
    }

    program->deep_delete();

    auto ir = ir_set.back();

    mutated_tree = mutator.mutate_all(ir_set);

    deep_delete(ir);

    for (auto &ir : mutated_tree) {
#if defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
        if (mutator.validate(ir)) {
            auto new_case = ir->to_string();
#elif defined(SQUIRREL_SQLITE)
        auto new_case = mutator.validate(ir);
        if (new_case != "") {
#endif
            // Get new test case !
            // Let us do something?

            std::string &new_testcase = new_case;
            auto mutatedContent = remove_whitespace_token(lex_string(new_testcase));
            auto mutated = tokennameContentList2tokennameList(mutatedContent);
            using Diff = MyersDiff<std::vector<std::string> >;

            Diff diff{from, mutated};

            std::cout << "[FROM]: " << "\"" << escape_string(content) << "\"" << std::endl;
            std::cout << "[MUTATED]: " << "\"" << escape_string(new_testcase) << "\"" << std::endl;
            std::cout << "[FROM TOKENS]: " << from << std::endl;
            std::cout << "[MUTATED TOKENS]: " << mutated << std::endl;

            for (const auto &i : diff) {
                cout << "length: " << i.text.size() << "\t"
                     << op2chr(i.operation) << std::endl;
            }

            /**************
             STEP 3: Try to merge the diff
             **************/

            auto mergedContent = diff3(fromContent, toContent, mutatedContent);
            std::cout << "[MERGED TOKENS]"
                      << tokennameContentList2tokennameList(mergedContent)
                      << std::endl;

            // Diff diff_to_origin { to, from };
            // Diff diff_to_mutate { to, mutated };

            // auto it_origin = diff_to_origin.begin();
            // auto it_mutate = diff_to_mutate.begin();


        }
        deep_delete(ir);
    }

    return 0;
}

int main() {
    std::string testcases[] = {
        "CREATE TABLE x (y) FUBOAT = PIG; INSERT INTO x VALUES (1, random(), 1);",
        "CREATE TABLE x (y); INSERT INTO x VALUES (1, 1);",
        "CREATE TABLE x (y, z);\nINSERT INTO x VALUES (10, 10);"
    };

    tokenname_content_list_t contents[3];
    tokenname_list_t tokens[3];

    for (int i = 0; i < 3; ++ i) {
        contents[i] = remove_whitespace_token(lex_string(testcases[i]));
        tokens[i] = tokennameContentList2tokennameList(contents[i]);
    }

    auto mergedContent = diff3(contents[0], contents[1], contents[2]);
    auto mergedContentTOkens = tokennameContentList2tokennameList(mergedContent);
    std::cout << "Tokens: " << mergedContentTOkens << std::endl;

    for (const auto & t : mergedContent) {
        std::cout << t.second << ' ';
    }

    return 0;
}

const char *stmtStr = R"SQL(SELECT /**/ 1)SQL";

tokenname_list_t tokennameContentList2tokennameList(tokenname_content_list_t const & content) {
    tokenname_list_t result;

    for (const auto & t : content) {
        result.push_back(t.first);
    }

    return result;
}

tokenname_content_list_t diff3(tokenname_content_list_t const &originContent,
                               tokenname_content_list_t const &mutableContent,
                               tokenname_content_list_t const &mutatedContent) {
    using Diff = MyersDiff<tokenname_list_t>;

    auto tokensOfOrigin = tokennameContentList2tokennameList(originContent);
    auto tokensOfMutable = tokennameContentList2tokennameList(mutableContent);
    auto tokensOfMutated = tokennameContentList2tokennameList(mutatedContent);

    Diff diff1{tokensOfMutable, tokensOfOrigin};
    Diff diff2{tokensOfMutable, tokensOfMutated};

    int index_of_origin = 0;
    int index_of_mutable = 0;
    int index_of_mutated = 0;

    auto diff1_it = diff1.begin();
    auto diff2_it = diff2.begin();

    int diff1_curit_handled_length = 0;
    int diff2_curit_handled_length = 0;

    auto getIndexOfMutated = [&]() {
        assert(diff2_it->operation == Operation::INSERT);
        return diff2_it->text.from - tokensOfMutated.begin() + diff2_curit_handled_length;
    };

    auto getIndexOfOrigin = [&]() {
        assert(diff1_it->operation == Operation::INSERT);
        return diff1_it->text.from - tokensOfOrigin.begin() + diff1_curit_handled_length;
    };

    tokenname_content_list_t result;

    while (true) {
        // printf("diff1 pos: %d in range(%d)    diff2 pos: %d in range(%d)     diff1_curit_len = %d, diff2_curit_len = %d\n",
        //        diff1_it - diff1.begin(), diff1.end() - diff1.begin(),
        //        diff2_it - diff2.begin(), diff2.end() - diff2.begin(),
        //        diff1_curit_handled_length,
        //        diff2_curit_handled_length);

        while (diff1_it < diff1.end() && diff1_curit_handled_length >= diff1_it->text.size()) {
            ++ diff1_it;
            diff1_curit_handled_length = 0;
        }

        while (diff2_it < diff2.end() && diff2_curit_handled_length >= diff2_it->text.size()) {
            ++ diff2_it;
            diff2_curit_handled_length = 0;
        }

        if (diff1_it != diff1.end() && diff2_it != diff2.end()) {
            bool diff1_keep = diff1_it->operation == Operation::EQUAL;
            bool diff1_add = diff1_it->operation == Operation::INSERT;
            bool diff1_del = diff1_it->operation == Operation::DELETE;

            bool diff2_keep = diff2_it->operation == Operation::EQUAL;
            bool diff2_add = diff2_it->operation == Operation::INSERT;
            bool diff2_del = diff2_it->operation == Operation::DELETE;

            if ((diff1_keep || diff1_del) && diff2_keep) {
                // result.push_back(mutableContent[index_of_mutable]);
                result.push_back(mutatedContent[index_of_mutated]);
                assert(mutableContent[index_of_mutable].first ==
                       mutatedContent[index_of_mutated].first);
                index_of_origin += diff1_keep;
                ++ index_of_mutable;
                ++ index_of_mutated;
                ++ diff1_curit_handled_length;
                ++ diff2_curit_handled_length;
            } else if ((diff1_keep || diff1_del) && diff2_add) {
                int cur_index_of_mutated = getIndexOfMutated();
                result.push_back(mutatedContent[cur_index_of_mutated]);
                assert(index_of_mutated == cur_index_of_mutated);
                ++ index_of_mutated;
                ++ diff2_curit_handled_length;
            } else if ((diff1_keep || diff1_del) && diff2_del) {
                index_of_origin += diff1_keep;
                ++ index_of_mutable;
                ++ diff1_curit_handled_length;
                ++ diff2_curit_handled_length;
            } else if (diff1_add && diff2_keep) {
                int cur_index_of_origin = getIndexOfOrigin();
                result.push_back(originContent[cur_index_of_origin]);
                assert(index_of_origin == cur_index_of_origin);
                ++ index_of_origin;
                ++ diff1_curit_handled_length;
            } else if (diff1_add && diff2_add) {
                int cur_index_of_mutated = getIndexOfMutated();
                result.push_back(mutatedContent[cur_index_of_mutated]);
                assert(index_of_mutated == cur_index_of_mutated);
                ++ index_of_mutated;
                ++ diff2_curit_handled_length;
            } else if (diff1_add && diff2_del) {
                ++ index_of_origin;
                ++ diff1_curit_handled_length;
            } else {
                assert(false);
            }
        } else if (diff1_it != diff1.end()) {
            bool diff1_keep = diff1_it->operation == Operation::EQUAL ||
                              diff1_it->operation == Operation::DELETE;
            bool diff1_add = diff1_it->operation == Operation::INSERT;
            
            assert(!diff1_keep);
            assert(diff1_add);
            assert(index_of_mutable == mutableContent.size());

            int index_of_origin = getIndexOfOrigin();
            result.push_back(originContent[index_of_origin]);

            ++ diff1_curit_handled_length;

        } else if (diff2_it != diff2.end()) {
            bool diff2_keep = diff2_it->operation == Operation::EQUAL;
            bool diff2_add = diff2_it->operation == Operation::INSERT;
            bool diff2_del = diff2_it->operation == Operation::DELETE;

            assert(!diff2_keep);
            assert(!diff2_del);
            assert(diff2_add);
            assert(index_of_mutable == mutableContent.size());

            int index_of_mutated = getIndexOfMutated();
            result.push_back(mutatedContent[index_of_mutated]);

            ++ diff2_curit_handled_length;
        } else {
            break;
        }
    }

    return result;
}