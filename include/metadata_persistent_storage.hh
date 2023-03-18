#ifndef __METADATA_PERSISTENT_STORAGE_HH__
#define __METADATA_PERSISTENT_STORAGE_HH__

#include <libpq-fe.h>

#include <string>

#include "../include/metadata.hh"

struct MetadataPersistentStorage {
    enum CommonResultFlag { SUCCESS, FAILED };

    struct CommonResult {
        CommonResultFlag flag;
        std::string msg;
    };

    struct QueryResult {
        CommonResultFlag flag;
        std::string msg;
        std::tuple<std::vector<std::string>, std::vector<Metadata>,
                   std::vector<Metadata>, std::vector<Metadata> >
            metadatainfo;
    };

    template <typename T>
    struct CommonDataResult {
        CommonResultFlag flag;
        std::string msg;
        T data;

        CommonDataResult(
            CommonResultFlag const& _flag = CommonResultFlag::FAILED,
            std::string const& _msg = "", T const& _data = T())
            : flag(_flag), msg(_msg), data(_data) {}

        bool is_success() { return flag == CommonResultFlag::SUCCESS; }

        static CommonDataResult fail_instance(std::string const & msg) {
            return CommonDataResult(CommonResultFlag::FAILED, msg);
        }

        static CommonDataResult succ_instance(T const & _data) {
            return CommonDataResult(CommonResultFlag::SUCCESS, "", _data);
        }
    };

    using metadata_add_del_use_t = std::tuple<Metadata, Metadata, Metadata>;

    CommonResult init(std::string const& pguri);
    CommonResult insert_testcase_info(
        std::string const& testcase,
        std::tuple<std::vector<std::string>, std::vector<Metadata>,
                   std::vector<Metadata>, std::vector<Metadata> >
            const & metadatainfo);
    QueryResult query_testcase_info(std::string const& testcase);
    QueryResult query_testcase_info_by_case_id(int case_id);
    CommonDataResult<metadata_add_del_use_t> query_metadata_info_by_stmt_id(int stmt_id);

    void generate_metadata_isomorphism();

    struct StmtInfo { std::string stmt; int stmt_id; };
    CommonDataResult<std::vector<StmtInfo> > query_stmts_by_isomorphism(
        std::string const& metadata_isomorphism);

    void unittest();

    std::string m_pguri;
    PGconn* conn;

    static const std::string g_create_table_stmt;
    static const std::string g_insert_stmt;
    static const std::string g_query_stmt;
};

#endif