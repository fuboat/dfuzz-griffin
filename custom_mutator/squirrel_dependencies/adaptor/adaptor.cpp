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

#include <fstream>

#include "../tester/dmp_diff.hpp"
#include "adaptor.hh"
#include "debug_helper.hh"

namespace SquirrelAdaptor {

#define WHITESPACE_TOKEN_NAME "whitespace"
#define ZERO_TOKEN_NAME "ZERO_CHAR"

using tokenname_content_t = std::pair<std::string, std::string>;
using tokenname_content_list_t =
    std::vector<std::pair<std::string, std::string> >;
using tokenname_list_t = std::vector<std::string>;
using namespace std;

tokenname_content_list_t remove_whitespace_token(
    tokenname_content_list_t const &tokenname_and_content_list) {
    tokenname_content_list_t result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != WHITESPACE_TOKEN_NAME) {
            result.push_back(token_content_p);
        }
    }

    return result;
}

tokenname_content_list_t remove_whitespace_and_zero_token(
    tokenname_content_list_t const &tokenname_and_content_list) {
    tokenname_content_list_t result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != WHITESPACE_TOKEN_NAME &&
            token_content_p.first != ZERO_TOKEN_NAME) {
            result.push_back(token_content_p);
        }
    }

    return result;
}

tokenname_content_list_t remove_noNewlineWhitespace_token(
    tokenname_content_list_t const &tokenname_and_content_list) {
    tokenname_content_list_t result;

    for (const auto &token_content_p : tokenname_and_content_list) {
        if (token_content_p.first != WHITESPACE_TOKEN_NAME ||
            token_content_p.second.find('\n') != string::npos) {
            result.push_back(token_content_p);
        }
    }

    return result;
}

tokenname_list_t remove_whitespace_token(tokenname_list_t const &token_list) {
    tokenname_list_t result;

    for (const auto &token : token_list) {
        if (token != WHITESPACE_TOKEN_NAME) {
            result.push_back(token);
        }
    }

    return result;
}

tokenname_list_t tokennameContentList2tokennameList(
    tokenname_content_list_t const &content);
tokenname_list_t tokennameContentList2contentList(
    tokenname_content_list_t const &content);

tokenname_list_t tokennameContentList2tokennameList(
    tokenname_content_list_t const &content) {
    tokenname_list_t result;

    for (const auto &t : content) {
        result.push_back(t.first);
    }

    return result;
}

tokenname_list_t tokennameContentList2contentList(
    tokenname_content_list_t const &content) {
    tokenname_list_t result;

    for (const auto &t : content) {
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

    int lex_ret;

    ff_lex_init(&scanner);
    buffer = ff__scan_string(content.c_str(), scanner);
    while ((lex_ret = ff_lex(&yylval, &yylloc, scanner)) != 0) {
// #if defined(SQUIRREL_SQLITE)
//         if (lex_ret == SQL_IDENTIFIER || lex_ret == SQL_STRING) {
//             free(yylval.sval);
//             yylval.sval = NULL;
//         }
// #elif (defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES))
//         if (lex_ret == SQL_IDENTIFIER || lex_ret == SQL_STRINGLITERAL) {
//             free(yylval.sval);
//             yylval.sval = NULL;
//         }
// #endif
    }
    ff__delete_buffer(buffer, scanner);
    ff_lex_destroy(scanner);

    std::vector<std::string> token_list;

    // Check whether the length matches
    int tot_len = 0;
    for (const auto &tokenname_content_p : tokenname_content_list) {
        tot_len += tokenname_content_p.second.length();
    }

    if (tot_len != content.size()) {
        std::cout << "[[ ! tot_len != content.size() ]]" << std::endl;
        std::cout << content << std::endl;
        std::cout << tokenname_content_list << std::endl;
        std::cout << concat_string(tokennameContentList2contentList(
                                       tokenname_content_list),
                                   "")
                  << std::endl;
    }

    assert(tot_len == content.size());

    return tokenname_content_list;
}

tokenname_content_list_t lex_string_with_zero(std::string const &content) {
    auto stmts = split_string_by_char(content);

    tokenname_content_list_t whole_result;

    for (const auto &stmt : stmts) {
        auto result = lex_string(stmt);

        bool all_is_whitespace = 1;

        for (const auto &p : result) {
            if (p.first != WHITESPACE_TOKEN_NAME) {
                all_is_whitespace = false;
            }
        }

        // Empty statement is useless.
        if (!all_is_whitespace) {
            whole_result.insert(whole_result.end(), result.begin(),
                                result.end());
            whole_result.push_back(
                tokenname_content_t(ZERO_TOKEN_NAME, std::string("\0", 1)));
        }
    }

    return whole_result;
}

string concatTokens2stringSmart(
    tokenname_content_list_t const &tokenContentList) {
    string ret;

    for (int i = 0; i < (int)tokenContentList.size(); ++i) {
        if (i > 0) {
            // Whitelist: in which situation, do not insert whitespace?
            if (tokenContentList[i].second == ":" &&
                tokenContentList[i - 1].second == ":") {
            } else {
                ret += " ";
            }
        }
        ret += tokenContentList[i].second;
    }

    return ret;
}

tokenname_content_list_t diff3(tokenname_content_list_t const &originContent,
                               tokenname_content_list_t const &mutableContent,
                               tokenname_content_list_t const &mutatedContent) {
    using Diff = MyersDiff<tokenname_content_list_t>;

    auto tokensOfOrigin = originContent;
    auto tokensOfMutable = mutableContent;
    auto tokensOfMutated = mutatedContent;

    // using Diff = MyersDiff<tokenname_list_t>;

    // auto tokensOfOrigin = tokennameContentList2tokennameList(originContent);
    // auto tokensOfMutable =
    // tokennameContentList2tokennameList(mutableContent); auto tokensOfMutated
    // = tokennameContentList2tokennameList(mutatedContent);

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
        return diff2_it->text.from - tokensOfMutated.begin() +
               diff2_curit_handled_length;
    };

    auto getIndexOfOrigin = [&]() {
        assert(diff1_it->operation == Operation::INSERT);
        return diff1_it->text.from - tokensOfOrigin.begin() +
               diff1_curit_handled_length;
    };

    tokenname_content_list_t result;

    bool diff2_recent_delete_identifier = false;
    bool diff2_recent_add_identifier = false;
    tokenname_content_p diff2_deleted_identifier_str;
    tokenname_content_p *diff2_added_identifier_str_ptr = NULL;

    while (true) {
        // printf("diff1 pos: %d in range(%d)    diff2 pos: %d in range(%d)
        // diff1_curit_len = %d, diff2_curit_len = %d\n",
        //        diff1_it - diff1.begin(), diff1.end() - diff1.begin(),
        //        diff2_it - diff2.begin(), diff2.end() - diff2.begin(),
        //        diff1_curit_handled_length,
        //        diff2_curit_handled_length);

        while (diff1_it < diff1.end() &&
               diff1_curit_handled_length >= diff1_it->text.size()) {
            ++diff1_it;
            diff1_curit_handled_length = 0;
        }

        while (diff2_it < diff2.end() &&
               diff2_curit_handled_length >= diff2_it->text.size()) {
            ++diff2_it;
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
                diff2_recent_add_identifier = false;
                diff2_recent_delete_identifier = false;

                // result.push_back(mutableContent[index_of_mutable]);
                result.push_back(mutatedContent[index_of_mutated]);
                assert(mutableContent[index_of_mutable].first ==
                       mutatedContent[index_of_mutated].first);
                index_of_origin += diff1_keep;
                ++index_of_mutable;
                ++index_of_mutated;
                ++diff1_curit_handled_length;
                ++diff2_curit_handled_length;
            } else if ((diff1_keep || diff1_del) && diff2_add) {
                int cur_index_of_mutated = getIndexOfMutated();
                result.push_back(mutatedContent[cur_index_of_mutated]);
                assert(index_of_mutated == cur_index_of_mutated);

                if (diff2_recent_delete_identifier) {
                    if (result.back().second == "x") {
                        result.back() = diff2_deleted_identifier_str;
                    }
                }
                diff2_recent_add_identifier = true;
                diff2_recent_delete_identifier = false;
                diff2_added_identifier_str_ptr = &result.back();

                ++index_of_mutated;
                ++diff2_curit_handled_length;
            } else if ((diff1_keep || diff1_del) && diff2_del) {
                if (diff2_recent_add_identifier) {
                    if (diff2_added_identifier_str_ptr->second == "x") {
                        *diff2_added_identifier_str_ptr =
                            originContent[index_of_origin];
                    }
                }

                diff2_recent_add_identifier = false;
                diff2_recent_delete_identifier = true;
                diff2_deleted_identifier_str = originContent[index_of_origin];

                index_of_origin += diff1_keep;
                ++index_of_mutable;
                ++diff1_curit_handled_length;
                ++diff2_curit_handled_length;
            } else if (diff1_add && diff2_keep) {
                int cur_index_of_origin = getIndexOfOrigin();
                result.push_back(originContent[cur_index_of_origin]);
                assert(index_of_origin == cur_index_of_origin);
                ++index_of_origin;
                ++diff1_curit_handled_length;
            } else if (diff1_add && diff2_add) {
                int cur_index_of_mutated = getIndexOfMutated();
                result.push_back(mutatedContent[cur_index_of_mutated]);
                assert(index_of_mutated == cur_index_of_mutated);

                if (diff2_recent_delete_identifier) {
                    if (result.back().second == "x") {
                        result.back() = diff2_deleted_identifier_str;
                    }
                }
                diff2_recent_add_identifier = true;
                diff2_recent_delete_identifier = false;
                diff2_added_identifier_str_ptr = &result.back();

                ++index_of_mutated;
                ++diff2_curit_handled_length;
            } else if (diff1_add && diff2_del) {
                /* Old Version.
                ++ index_of_origin;
                ++ diff1_curit_handled_length;
                */

                index_of_origin +=
                    diff1_it->text.size() - diff1_curit_handled_length;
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

            ++diff1_curit_handled_length;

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

            ++diff2_curit_handled_length;
        } else {
            break;
        }
    }

    return result;
}

vector<string> split_string_by_char(std::string const &str, char delimiter) {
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

string concat_string(vector<string> const &strs, string const &join_str) {
    string ret;

    bool is_first = true;
    for (const auto &str : strs) {
        if (!is_first) {
            ret += join_str;
        }
        ret += str;
        is_first = false;
    }

    return ret;
}

char getLastVisibleChar(const std::string &str) {
    for (int i = (int)str.length() - 1; i >= 0; i--) {
        if (!std::isspace(str[i])) {
            return str[i];
        }
    }
    return '\0';  // Return null character if no visible character is found
}

string getSquirrelParsable(string const &originalTestcase) {
    auto splitted = split_string_by_char(originalTestcase, '\0');

    if (splitted.size() == 1) {
        for (int i = 0; i < 2; ++i) {
            SqlStmt *sql = parser(splitted.back());

            if (sql != NULL) {
                std::vector<IR *> v;
                IR *ir = sql->translate(v);
                sql->deep_delete();
                auto translate = ir->to_string();
                deep_delete(ir);

                if (getLastVisibleChar(translate) != ';') {
                    translate.push_back(';');
                }

                return translate;
            }

            // Try to add a ';' char to the end of testcase.
            // Maybe it can be parsable.
            /*** TODO: other better idea? ***/

            splitted.back().push_back(';');
        }

        return "";
    } else {
        vector<string> parsableList;

        for (const auto &str : splitted) {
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

    return concatTokens2stringSmart(mergedList);
}

std::string diff3MergeWithZeroReturn(std::string const &originCase,
                                     std::string const &parsableCase,
                                     std::string const &mutatedCase) {
    std::string const &originCaseWithZero = originCase;

    std::string parsableCaseWithZero = parsableCase;
    newline2zero(parsableCaseWithZero);

    std::string mutatedCaseWithZero = mutatedCase;
    newline2zero(mutatedCaseWithZero);

    auto originList =
        remove_whitespace_token(lex_string_with_zero(originCaseWithZero));
    auto parsableList =
        remove_whitespace_token(lex_string_with_zero(parsableCaseWithZero));
    auto mutatedList =
        remove_whitespace_token(lex_string_with_zero(mutatedCaseWithZero));

    // std::cerr << "[originList]: " << originList << std::endl;
    // std::cerr << "[parsableList]: " << parsableList << std::endl;
    // std::cerr << "[mutatedList]: " << mutatedList << std::endl;

    auto mergedList = diff3(originList, parsableList, mutatedList);

    auto preResult = concatTokens2stringSmart(mergedList);

    return preResult;
}

bool compareStringTokens(std::string const &a, std::string const &b) {
    auto aTokens = lex_string_with_zero(a);
    auto bTokens = lex_string_with_zero(b);

    aTokens = remove_whitespace_and_zero_token(aTokens);
    bTokens = remove_whitespace_and_zero_token(bTokens);

    auto aTokenNames = tokennameContentList2tokennameList(aTokens);
    auto bTokenNames = tokennameContentList2tokennameList(bTokens);

    // std::cerr << aTokenNames << std::endl;
    // std::cerr << bTokenNames << std::endl;

    return aTokenNames == bTokenNames;
}

std::string IR2stringWithZero(IR *ir) {
    auto testcase = ir->to_string();
    std::replace(testcase.begin(), testcase.end(), '\n', '\0');
    return testcase;
}

void newline2zero(std::string &str) {
    std::replace(str.begin(), str.end(), '\n', '\0');
}

IR *sql2IR(std::string const &testcase) {
    SqlStmt *program = parser(testcase);

    vector<IR *> ir_set;

    if (program == NULL) {
        return NULL;
    }

    try {
        program->translate(ir_set);
    } catch (...) {
        for (auto ir : ir_set) {  // add
            delete ir;            //
        }                         //
        program->deep_delete();
        return NULL;
    }

    program->deep_delete();

    auto ir = ir_set.back();

    return ir;
}

std::string sql2IR2sql(std::string const &testcase) {
    auto ir = sql2IR(testcase);

    if (ir != NULL) {
        auto result = ir->to_string();

        deep_delete(ir);

        return result;
    } else {
        return "";
    }
}

int count_sub_str(const std::string & S, const std::string & T) {

  size_t p = 0;
  int ret = 0;

  while (true)
  {
    p = S.find(T, p);

    if (p != string::npos) {
      ++ ret;
      p += T.size();
    } else {
      break;
    }
  }
  
  return ret;
}

string all_to_upper(string stmt) {
  for (auto & c : stmt) c = toupper(c);
  return stmt;
}

string all_to_lower(string stmt) {
  for (auto & c : stmt) c = tolower(c);
  return stmt;
}

void split_statements_smart_v0(string const & stmts, vector<string> & result, int max_semicolon_count) {

  // first step: split by ';'

  vector<string> stmt_by_semi;

  split_statements_simple(stmts, stmt_by_semi);

  // second step: pair END; for each BEGIN (no semicolon).

  for (int i = 0; i < (int) stmt_by_semi.size(); ++ i) {

    string stmt_to_insert;

    int c_begin = 0, c_end = 0, j, pair_success = 0;
    for (j = i; j < (int) stmt_by_semi.size() && j < i + max_semicolon_count; ++ j) {
      c_begin += count_sub_str(all_to_upper(stmt_by_semi[j]), "BEGIN");
      c_end += count_sub_str(all_to_upper(stmt_by_semi[j]), "END;");
      stmt_to_insert.append(stmt_by_semi[j]);

      if (c_begin <= c_end) {
        i = j;
        pair_success = 1;
        break;
      }
    }

    if (!pair_success) {
      stmt_to_insert = stmt_by_semi[i];
    }

    result.push_back(stmt_to_insert);
  }

}


void split_statements_smart(string const & stmts, vector<string> & result, int max_semicolon_count) {

  // zero step: split by '\0'?

  vector<std::string> stmts_by_zero;

  split_statements_simple(stmts, stmts_by_zero, '\0');

  if (stmts_by_zero.size() > 1) {
    result.clear();

    for (auto & stmt : stmts_by_zero) {

      if (stmt.size() == 0) continue;
      if (stmt.size() == 1 && stmt.back() == '\0') continue;

      result.push_back(std::move(stmt));
      result.back().pop_back();
    }
  } else {
    // otherwise: split by ';'.

    split_statements_smart_v0(stmts, result, max_semicolon_count);
  }
}

void split_statements_simple(const char * begin, const char * end, vector<string> & result, char split_char) {

  if (begin == end) {
    // empty stmts.
    
    return ;
  }
  
  const char * last_p = begin;

  for (const char * it = begin; it < end; ++ it) {
    if (*it == split_char) {
      result.push_back(string(last_p, it + 1));
      last_p = it + 1;
    }
  }

  result.push_back(string(last_p, end));
}

void split_statements_simple(const string & stmts, vector<string> & result, char split_char) {
  return split_statements_simple(stmts.data(), stmts.data() + stmts.size(), result, split_char);
}

void destroy_IRs_inner(const std::vector<IR*> & irs) {
    std::set<IR*> deleted_irs;

    for (auto ir : irs) {
        if (!deleted_irs.count(ir)) {
            delete ir->op_;
            delete ir;
            deleted_irs.insert(ir);
        }
    }
}

void eat_IR(IR * ir, std::vector<IR*> & result) {
    if (ir == NULL) {
        return ;
    }

    result.push_back(ir);

    eat_IR(ir->left_, result);
    eat_IR(ir->right_, result);
}

void destroy_IRs(const std::vector<IR*> & irs) {
    std::vector<IR*> irs_inner;

    for (const auto ir : irs) {
        eat_IR(ir, irs_inner);
    }

    destroy_IRs_inner(irs_inner);
}

void destroy_mutator(Mutator * mutator) {
#if defined(SQUIRREL_SQLITE)
    std::vector<IR*> irs;
    for (auto & ppp : mutator->ir_libary_3D_) {
        for (auto & irvpp : ppp.second) {
            irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
        }
    }

    for (auto & irvpp : mutator->ir_libary_2D_) {
        irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
    }

    for (auto & irvpp : mutator->left_lib) {
        irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
    }

    for (auto & irvpp : mutator->right_lib) {
        irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
    }

    destroy_IRs(irs);

    mutator->ir_libary_3D_.clear();
    mutator->ir_libary_2D_.clear();
    mutator->left_lib.clear();
    mutator->right_lib.clear();

#elif defined(SQUIRREL_MYSQL) || defined(SQUIRREL_POSTGRES)
    std::vector<IR*> irs;
    // for (auto & ppp : mutator->scope_library_) {
    //     for (auto & irvpp : ppp.second) {
    //         irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
    //     }
    // }

    for (auto & irvpp : mutator->ir_library_) {
        irs.insert(irs.end(), irvpp.second.begin(), irvpp.second.end());
    }

    destroy_IRs(irs);

    // mutator->scope_library_.clear();
    mutator->ir_library_.clear();
#endif
}


static std::map<std::string, int> typename2id;
static std::map<int, std::string> typeid2name;
static std::map<std::string, int> datatypename2id;
static std::map<int, std::string> datatypeid2name;


void init_squirrel_types_and_names() {
#define TYPE_NAME2ID_PAIR(TYPE) { #TYPE , (int) TYPE },
#define TYPE_ID2NAME_PAIR(TYPE) { (int) TYPE , #TYPE },
#define DATATYPE_NAME2ID_PAIR(TYPE) { #TYPE , (int) k##TYPE },
#define DATATYPE_ID2NAME_PAIR(TYPE) { (int) k##TYPE , #TYPE },

    typename2id = std::map<std::string, int>({
        ALLTYPE(TYPE_NAME2ID_PAIR)        
    });

#if !defined(SQUIRREL_SQLITE)
    datatypename2id = std::map<std::string, int>({
        ALLDATATYPE(DATATYPE_NAME2ID_PAIR)        
    });
#endif

    typeid2name = std::map<int, std::string>({
        ALLTYPE(TYPE_ID2NAME_PAIR)        
    });

#if !defined(SQUIRREL_SQLITE)
    datatypeid2name = std::map<int, std::string>({
        ALLDATATYPE(DATATYPE_ID2NAME_PAIR)        
    });
#endif
}

struct Startup { Startup() {init_squirrel_types_and_names();} } globalObject;

int getTypeIdByName(std::string const & name) {
    auto it = typename2id.find(name);
    return it == typename2id.end()? -1 : it->second;
}

int getDataTypeIdByName(std::string const & name) {
    auto it = datatypename2id.find(name);
    return it == datatypename2id.end()? -1 : it->second;
}

std::string getTypeNameById(int id) {
    auto it = typeid2name.find(id);
    return it == typeid2name.end()? "" : it->second;
}

std::string getDataTypeNameById(int id) {
    auto it = datatypeid2name.find(id);
    return it == datatypeid2name.end()? "" : it->second;
}

std::string replaceAllSubstrings(std::string str, const std::string& from, const std::string& to) {
    size_t startPos = 0;
    while ((startPos = str.find(from, startPos)) != std::string::npos) {
        str.replace(startPos, from.length(), to);
        startPos += to.length(); // Move past the last occurrence to avoid infinite loop
    }
    return str;
}

}  // namespace SquirrelAdaptor