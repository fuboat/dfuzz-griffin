#include "../include/metadata_persistent_storage_fast.hh"
#include <openssl/md5.h>

const std::string MetadataPersistentStorageFast::g_create_table_stmt = R"SQL(
    CREATE TABLE IF NOT EXISTS testcasefast(
        case_hash_value uuid PRIMARY KEY,
        metadatainfo_ BYTEA);
)SQL";

const std::string g_insert_case_stmt = R"SQL(
    INSERT INTO testcasefast(case_hash_value, metadatainfo_) VALUES ($1::uuid, $2);
)SQL";

const std::string g_query_testcase = R"SQL(
    SELECT metadatainfo_
    FROM testcasefast 
    WHERE case_hash_value = $1::uuid
    LIMIT 1
)SQL";

std::string do_md5(std::string const & text) {
    unsigned char c[MD5_DIGEST_LENGTH];
    MD5_CTX mdContext;
    MD5_Init(&mdContext);
    MD5_Update(&mdContext, text.data(), text.length());
    MD5_Final(c, &mdContext);

    std::string ret;

    for (int i = 0; i < MD5_DIGEST_LENGTH; ++ i) {
        char ss[5];
        sprintf(ss, "%02x", c[i]);
        ret += ss;
    }

    return ret;
}

static PGresult* PQexecParamsCpp(PGconn* conn, std::string const & command,
                       std::vector<std::tuple<Oid, const std::string&, int>> const & params,
                       int result_format) {
    std::vector<Oid> paramTypes;
    std::vector<const char *> paramValues;
    std::vector<int> paramLengths;
    std::vector<int> paramFormats;

    for (const auto & t : params) {
        paramTypes.push_back(std::get<0>(t));
        paramValues.push_back(std::get<1>(t).data());
        paramLengths.push_back(std::get<1>(t).size());
        paramFormats.push_back(std::get<2>(t));
    }

    return PQexecParams(conn, command.data(), params.size(), paramTypes.data(),
                        paramValues.data(), paramLengths.data(),
                        paramFormats.data(), result_format);
}

MetadataPersistentStorageFast::CommonResult MetadataPersistentStorageFast::init(
    std::string const& pguri) {
    
    std::string msg;
    PGresult * ret;
    
    m_pguri = pguri;

    conn = PQconnectdb(pguri.data());

    if (PQstatus(conn) != CONNECTION_OK) {
       msg = PQerrorMessage(conn);
       PQfinish(conn);
       conn = NULL;
       goto FAILED;
    }

    ret = PQexec(conn, g_create_table_stmt.data());

    if (PQresultStatus(ret) == ExecStatusType::PGRES_COMMAND_OK) {
        PQclear(ret);
        goto SUCC;
    } else {
        PQclear(ret);
        msg = PQresultErrorMessage(ret);
        goto FAILED;
    }

SUCC:
    return CommonResult { .flag = CommonResultFlag::SUCCESS, .msg = msg };
FAILED:
    return CommonResult { .flag = CommonResultFlag::FAILED, .msg = msg };
}

#define CHECK_PQRET_OK()                                                     \
    {                                                                        \
        if (PQresultStatus(res) != ExecStatusType::PGRES_COMMAND_OK &&       \
            PQresultStatus(res) != ExecStatusType::PGRES_TUPLES_OK) {        \
            msg = std::string(__func__) + ", line " +                        \
                  std::to_string(__LINE__) + ": " + PQresultErrorMessage(res); \
            PQclear(res);                                                    \
            PQclear(PQexec(conn, "ROLLBACK"));                               \
            return fail_ret();                                               \
        }                                                                    \
    }


MetadataPersistentStorageFast::CommonResult
MetadataPersistentStorageFast::insert_testcase_info(
    std::string const& testcase,
    std::tuple<std::vector<std::string>, std::vector<Metadata>,
               std::vector<Metadata>, std::vector<Metadata>> const &
        metadatainfo_tuple) {

    std::string msg;

    auto succ_ret = [&]() { return CommonResult { .flag = CommonResultFlag::SUCCESS, .msg = msg }; };
    auto fail_ret = [&]() { return CommonResult { .flag = CommonResultFlag::FAILED, .msg = msg }; };

    PGresult* res;

    if (conn == NULL) {
        msg = "not init or init failed.";
        return fail_ret();
    }

    // start transaction.

    res = PQexec(conn, "BEGIN TRANSACTION");
    CHECK_PQRET_OK();
    PQclear(res);

    std::stringstream ofs;
    do {
        boost::archive::text_oarchive oa(ofs);
        oa << std::get<0>(metadatainfo_tuple) << std::get<1>(metadatainfo_tuple)
           << std::get<2>(metadatainfo_tuple)
           << std::get<3>(metadatainfo_tuple);
    } while (0);

    res =
        PQexecParamsCpp(conn, g_insert_case_stmt,
                        {{NULL, do_md5(testcase), 0}, {NULL, ofs.str(), 1}}, 0);
    CHECK_PQRET_OK();
    PQclear(res);

    res = PQexec(conn, "END");
    CHECK_PQRET_OK();
    PQclear(res);

    return succ_ret();
}

MetadataPersistentStorageFast::QueryResult
MetadataPersistentStorageFast::query_testcase_info(std::string const& testcase) {
    std::string msg;
    PGresult * res;
    std::tuple<std::vector<std::string>, std::vector<Metadata>,
               std::vector<Metadata>, std::vector<Metadata>>
        metadatainfo;

    auto succ_ret = [&]() {
        QueryResult result = {.flag = SUCCESS, .msg = msg};
        result.metadatainfo.swap(metadatainfo);
        return result;
    };
    auto fail_ret = [&]() { return QueryResult{.flag = FAILED, .msg = msg}; };

    if (conn == NULL) {
        msg = "not init or init failed.";
        return fail_ret();
    }

    res = PQexec(conn, "BEGIN TRANSACTION");
    CHECK_PQRET_OK();
    PQclear(res);

#define CHECK_PQRET_NONEMPTY()                          \
    {                                                   \
        if (PQnfields(res) > 0 && PQntuples(res) > 0) { \
            /*ok*/                                      \
        } else {                                        \
            msg = "Except non-empty result";            \
            PQclear(res);                               \
            PQclear(PQexec(conn, "ROLLBACK"));          \
            return fail_ret();                          \
        }                                               \
    }

    res = PQexecParamsCpp(conn, g_query_testcase, {{NULL, do_md5(testcase), 0}}, 1);
    CHECK_PQRET_OK();
    CHECK_PQRET_NONEMPTY();
    std::stringstream ifs(std::string(PQgetvalue(res, 0, 0), PQgetlength(res, 0, 0)));
    do {
        boost::archive::text_iarchive ia(ifs);
        ia >> std::get<0>(metadatainfo) >> std::get<1>(metadatainfo)
           >> std::get<2>(metadatainfo)
           >> std::get<3>(metadatainfo);
    } while (0);
    PQclear(res);

    res = PQexec(conn, "END");
    CHECK_PQRET_OK();
    PQclear(res);

    return succ_ret();
}

#undef CHECK_PQRET_OK
