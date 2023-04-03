#include <boost/algorithm/string/join.hpp>
#include <boost/program_options.hpp>
#include <exception>
#include <iostream>
#include <iterator>
#include <string>

#include "../include/utils_odbc.hh"
#include "../include/utils_string.hh"
#include "../include/metadata_isomorphism.hh"

namespace po = boost::program_options;

auto env__SQLSIM_POSTGRES_URI = getenv("SQLSIM_POSTGRES_URI");

struct ArgConfig {
    po::options_description desc;

    ArgConfig() : desc("Allowed options") {
        desc.add_options()("help", "Print usage.")
        ("dsn",         po::value<std::string>()->required(),               "The name of dsn source.")
        ("case_path",   po::value<std::string>()->required(),               "The path of one testcase.")
        ("case_pg_uri", po::value<std::string>()->required(),               "The corresponding pg uri of the case.")
        ("pg_uri",      po::value<std::vector<std::string> >()->required(), "The pg uri to fix testcase transforming.")
        ("output_case_path", po::value<std::string>()->required(),          "The output file path to store the testcase after translate.");
    }
};
    
#define CHECK_RET_SUCCESS(ret_variable)                          \
    {                                                            \
        const auto& ____ret = ret_variable;                      \
                                                                 \
        if (____ret.flag != SUCCESS) {                           \
            std::cerr << "[ERROR] " << ____ret.msg << std::endl; \
            exit(1);                                             \
        }                                                        \
    }

int main(int argc, char** argv) {
    po::variables_map vm;
    po::store(po::parse_command_line(argc, argv, ArgConfig().desc), vm);
    po::notify(vm);

    auto dsn = vm["dsn"].as<std::string>();
    auto case_path = vm["case_path"].as<std::string>();
    auto case_content = getfilecontent(case_path);
    auto pg_uris = vm["pg_uri"].as<std::vector<std::string> >();
    auto case_pg_uri = vm["case_pg_uri"].as<std::string>();
    auto output_case_path = vm["output_case_path"].as<std::string>();

    std::vector<std::string> case_stmts;

    split_statements_smart(case_content, case_stmts);

    UtilsODBC::ShellManager shell;
    UtilsODBC::init_shell_manager(dsn, shell, false);


    MetadataPersistentStorage store;
    store.init(case_pg_uri);
    auto tcase_info = store.query_testcase_info(case_content);
    
    if (tcase_info.flag != 0) {
        assert(false);
    }

    shell.reset_db_with_success_check();

    ssize_t nstmt = std::get<0>(tcase_info.metadatainfo).size();

    int i;

    std::vector<std::string> testcase_translate;

    for (i = 0; i < nstmt; ++ i) {
        const auto & stmt = std::get<0>(tcase_info.metadatainfo)[i];
        const auto & m_add = std::get<1>(tcase_info.metadatainfo)[i];
        const auto & m_del = std::get<2>(tcase_info.metadatainfo)[i];
        const auto & m_use = std::get<3>(tcase_info.metadatainfo)[i];

        if (m_add.rows.empty() && m_del.rows.empty() && m_use.rows.empty()) {
            // empty?
            // try sqlglot?
            continue;
        }

        std::string errmsg;
        std::vector<std::string> query_result;
        shell.exe_with_result(stmt, errmsg, query_result);

        if (errmsg == "") {
            testcase_translate.push_back(stmt);
        } else {
            if (m_add.rows.empty() && m_del.rows.empty()) {
                // m_add and m_del are empty?
                // DQL.
                // we do not convert DQL.
                // DQL use sqlglot to convert.
                continue;
            }

            bool translate_success = false;

            std::cerr << "Error occurred : " << errmsg << std::endl;
            std::cerr << "Stmt :           " << UtilsString::string_to_one_line(stmt) << std::endl;
            std::cerr << "Metadata add:    " << m_add << std::endl;
            std::cerr << "Metadata del:    " << m_del << std::endl;
            std::cerr << "Metadata use:    " << m_use << std::endl;

            auto tpl = std::make_tuple(m_add, m_del, m_use);

            auto iso = MetadataIsomorphism::metadata_to_isomorphism_flag(tpl);

            auto q_stmts_by_iso = store.query_stmts_by_isomorphism(iso);

            if (q_stmts_by_iso.is_success()) {

                auto stmts = std::move(q_stmts_by_iso.data);
                // std::sort(stmts.begin(), stmts.end(),
                //           [](const auto& x, const auto& y) {
                //               return x.stmt < y.stmt;
                //           });
                stmts.resize(std::unique(stmts.begin(), stmts.end(),
                                         [](const auto& x, const auto& y) {
                                             return x.stmt == y.stmt;
                                         }) -
                             stmts.begin());
                std::random_shuffle(stmts.begin(), stmts.end());

                std::cerr << "Possible stmt to replace?" << std::endl;

                for (const auto& stmt_info : stmts) {
                    std::cerr << " * "
                              << UtilsString::string_to_one_line(stmt_info.stmt)
                              << std::endl;

                    auto metadata_info =
                        store.query_metadata_info_by_stmt_id(stmt_info.stmt_id);
                    
                    MetadataIsomorphism::metadata_add_del_use_t dest;
                    std::map<name_t, name_t> mapping_rule;
                    std::string stmt_after_translate;

                    bool succ = MetadataIsomorphism::mapping_metadata(
                        metadata_info.data, tpl, dest, mapping_rule);

                    if (succ) {
                        // std::cerr << get_debug_for_container(mapping_rule) <<
                        // std::endl;
                        mapping_stmt(
                            stmt_info.stmt,
                            std::unordered_map<int, int>(mapping_rule.begin(),
                                                         mapping_rule.end()),
                            stmt_after_translate);
                        std::cerr << " -> "
                                  << UtilsString::string_to_one_line(
                                         stmt_after_translate)
                                  << std::endl;

                        // try the stmt after translate...

                        std::string errmsg;
                        std::vector<std::string> query_result;
                        shell.exe_with_result(stmt_after_translate, errmsg,
                                              query_result);

                        if (errmsg == "") {
                            translate_success = 1;
                            testcase_translate.push_back(stmt_after_translate);
                            std::cerr << "[LOG] Translate success: "
                                      << UtilsString::string_to_one_line(
                                             stmt_info.stmt)
                                      << "->"
                                      << UtilsString::string_to_one_line(
                                             stmt_after_translate)
                                      << std::endl;
                            break;
                        }
                    }
                }
            }

            if (!translate_success) {
                std::cerr << "All possible stmt failed. Stop transform."
                          << std::endl;
                // break;
            }
        }
    }

    std::cerr << "The testcase after translate: " << std::endl;

    if (testcase_translate.size()) {
        std::ofstream of(output_case_path);

        for (const auto& stmt : testcase_translate) {
            const auto& stmt_after_format =
                UtilsString::string_to_one_line(stmt);
            std::cerr << stmt_after_format << std::endl;
            of << stmt_after_format << std::endl;
        }

        of.close();
    }

    return 0;
}