#ifndef __METADATA_PERSISTENT_STORAGE_FAST_HH__
#define __METADATA_PERSISTENT_STORAGE_FAST_HH__

#include <libpq-fe.h>

#include <string>

#include "../include/metadata.hh"

struct MetadataPersistentStorageFast {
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

    CommonResult init(std::string const& pguri);
    CommonResult insert_testcase_info(
        std::string const& testcase,
        std::tuple<std::vector<std::string>, std::vector<Metadata>,
                   std::vector<Metadata>, std::vector<Metadata> >
            const & metadatainfo);
    QueryResult query_testcase_info(std::string const& testcase);

    void unittest();

    std::string m_pguri;
    PGconn* conn = NULL;

    static const std::string g_create_table_stmt;
    static const std::string g_insert_stmt;
    static const std::string g_query_stmt;
};

#endif