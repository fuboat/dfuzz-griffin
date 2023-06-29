#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || \
      defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutator.h"
#include "../mysql/parser/bison_parser.h"
#include "../mysql/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutator.h"
#include "../postgres/parser/bison_parser.h"
#include "../postgres/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#include "../sqlite/parser/bison_parser.h"
#include "../sqlite/parser/flex_lexer.h"
using SqlStmt = Program;
#endif

#include "../tester/dmp_diff.hpp"
#include "adaptor.hh"
#include "debug_helper.hh"

#include <fstream>

namespace SquirrelAdaptor {

#define WHITESPACE_TOKEN_NAME "whitespace"

using tokenname_content_list_t = std::vector<std::pair<std::string, std::string> >;
using tokenname_list_t = std::vector<std::string>;
using namespace std;

tokenname_content_list_t remove_whitespace_token(
    tokenname_content_list_t const
        &tokenname_and_content_list) {
    tokenname_content_list_t result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != WHITESPACE_TOKEN_NAME) {
            result.push_back(token_content_p);
        }
    }

    return result;
}

tokenname_content_list_t remove_noNewlineWhitespace_token(
    tokenname_content_list_t const
        &tokenname_and_content_list) {
    tokenname_content_list_t result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != WHITESPACE_TOKEN_NAME ||
            token_content_p.second.find('\n') != string::npos) {
            result.push_back(token_content_p);
        }
    }

    return result;
}

tokenname_list_t remove_whitespace_token(
    tokenname_list_t const &token_list) {
    tokenname_list_t result;

    for (const auto &token : token_list) {
        if (token != WHITESPACE_TOKEN_NAME) {
            result.push_back(token);
        }
    }

    return result;
}

tokenname_list_t tokennameContentList2tokennameList(tokenname_content_list_t const & content);
tokenname_list_t tokennameContentList2contentList(tokenname_content_list_t const & content);

tokenname_list_t tokennameContentList2tokennameList(tokenname_content_list_t const & content) {
    tokenname_list_t result;

    for (const auto & t : content) {
        result.push_back(t.first);
    }

    return result;
}

tokenname_list_t tokennameContentList2contentList(tokenname_content_list_t const & content) {
    tokenname_list_t result;

    for (const auto & t : content) {
        result.push_back(t.second);
    }

    return result;
}

tokenname_content_list_t diff3(tokenname_content_list_t const &originContent,
                               tokenname_content_list_t const &mutableContent,
                               tokenname_content_list_t const &mutated);

tokenname_content_list_t lex_string(std::string const &content) {

    tokenname_content_list.clear();
    tokenname_content_list_inner.clear();

    yyscan_t scanner;
    YY_BUFFER_STATE buffer;

    static YYSTYPE yylval_init_v;
    static YYLTYPE yylloc_init_v;
    YYSTYPE yylval = yylval_init_v;
    YYLTYPE yylloc = yylloc_init_v;

    ff_lex_init(&scanner);
    buffer = ff__scan_string(content.c_str(), scanner);
    while (ff_lex(&yylval, &yylloc, scanner) != 0)
        ;
    ff__delete_buffer(buffer, scanner);
    ff_lex_destroy(scanner);

    std::vector<std::string> token_list;

    // Check whether the length matches
    int tot_len = 0;
    for (const auto & tokenname_content_p : tokenname_content_list) {
        tot_len += tokenname_content_p.second.length();
    }

    if (tot_len != content.size()) {
        std::cout << "[[ ! tot_len != content.size() ]]" << std::endl;
        std::cout << content << std::endl;
        std::cout << tokenname_content_list << std::endl;
        std::cout << concat_string(tokennameContentList2contentList(tokenname_content_list), "") << std::endl;
    }

    assert(tot_len == content.size());

    return tokenname_content_list;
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
                /* Old Version.
                ++ index_of_origin;
                ++ diff1_curit_handled_length;
                */

                index_of_origin += diff1_it->text.size() - diff1_curit_handled_length;
                diff1_curit_handled_length = diff1_it->text.size();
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

vector<string> split_string_by_char(std::string const & str, char delimiter) {
    vector<string> result;
    result.push_back("");

    for (auto c : str) {
        if (c != delimiter) {
            result.back().push_back(c);
        } else {
            result.push_back("");
        }
    }

    return result;
}

string concat_string(vector<string> const & strs, string const & join_str) {
    string ret;

    bool is_first = true;
    for (const auto & str : strs) {
        if (!is_first) {
            ret += join_str;
        }
        ret += str;
        is_first = false;
    }

    return ret;
}

string getSquirrelParsable(string const& originalTestcase) {
    auto splitted = split_string_by_char(originalTestcase, '\0');

    if (splitted.size() == 1) {
        SqlStmt * sql = parser(splitted.back());

        if (sql != NULL) {
            std::vector<IR*> v;
            IR * ir = sql->translate(v);
            auto translate = ir->to_string();
            deep_delete(ir);
            return translate;
        } else {
            return "";
        }
    } else {
        vector<string> parsableList;

        for (const auto & str : splitted) {
            parsableList.push_back(getSquirrelParsable(str));
        }

        return concat_string(parsableList, "\n");
    }
}

std::string diff3Merge(std::string const &originCase,
                       std::string const &mutatedCase) {
    std::string parsableCase = getSquirrelParsable(originCase);

    return diff3Merge(originCase, parsableCase, mutatedCase);
}

std::string diff3Merge(std::string const &originCase,
                       std::string const &parsableCase,
                       std::string const &mutatedCase) {
    std::string originCaseNoZero = originCase;
    std::replace(originCaseNoZero.begin(), originCaseNoZero.end(), '\0', '\n');

    auto originList = remove_whitespace_token(lex_string(originCaseNoZero));
    auto parsableList = remove_whitespace_token(lex_string(parsableCase));
    auto mutatedList = remove_whitespace_token(lex_string(mutatedCase));

    // std::cout << "[originList]: " << originList << std::endl;
    // std::cout << "[parsableList]: " << parsableList << std::endl;
    // std::cout << "[mutatedList]: " << mutatedList << std::endl;

    auto mergedList = diff3(originList, parsableList, mutatedList);

    return concat_string(tokennameContentList2contentList(mergedList), " ");
}

std::string diff3MergeWithZeroReturn(std::string const &originCase,
                                     std::string const &parsableCase,
                                     std::string const &mutatedCase) {
    std::string originCaseNoZero = originCase;
    std::replace(originCaseNoZero.begin(), originCaseNoZero.end(), '\0', '\n');

    auto originList = remove_whitespace_token(lex_string(originCaseNoZero));
    auto parsableList = remove_whitespace_token(lex_string(parsableCase));
    auto mutatedList = remove_noNewlineWhitespace_token(lex_string(mutatedCase));

    // std::cout << "[originList]: " << originList << std::endl;
    // std::cout << "[parsableList]: " << parsableList << std::endl;
    // std::cout << "[mutatedList]: " << mutatedList << std::endl;

    auto mergedList = diff3(originList, parsableList, mutatedList);

    auto preResult = concat_string(tokennameContentList2contentList(mergedList), " ");
    std::replace(preResult.begin(), preResult.end(), '\n', '\0');

    return preResult;
}
}  // namespace SquirrelAdaptor