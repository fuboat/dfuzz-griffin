#include "../include/metadata_persistent_storage.hh"
#include "metadata_persistent_storage.hh"


const std::string MetadataPersistentStorage::g_create_table_stmt = R"SQL(
    CREATE TABLE testcase(case_id SERIAL PRIMARY KEY, case_content TEXT);
    CREATE TABLE stmt(stmt_id SERIAL PRIMARY KEY, case_id SERIAL REFERENCES testcase(case_id), order_id INT, stmt_content TEXT);
    CREATE TABLE mtuple(tuple_id SERIAL  PRIMARY KEY, name VARCHAR(80), type VARCHAR(80), parent_name VARCHAR(80));
    CREATE TABLE stmt_use_mtuple(stmt_id SERIAL REFERENCES stmt(stmt_id), tuple_id SERIAL REFERENCES mtuple(tuple_id), operation INT);
    CREATE INDEX ON testcase(case_content);
)SQL";

const std::string g_insert_case_stmt = R"SQL(
    INSERT INTO testcase(case_content) values ($1) RETURNING case_id;
)SQL";

const std::string g_insert_stmt_stmt = R"SQL(
    INSERT INTO stmt(case_id, order_id, stmt_content) values ($1, $2, $3) RETURNING stmt_id;
)SQL";

const std::string g_insert_tuple_stmt = R"SQL(
    INSERT INTO mtuple(name, type, parent_name) VALUES ($1, $2, $3) RETURNING tuple_id;
)SQL";

const std::string g_insert_stmt_use_tuple = R"SQL(
    INSERT INTO stmt_use_tuple(stmt_id, tuple_id, operation) VALUES ($1, $2, $3);
)SQL";

PGresult* PQexecParamsCpp(PGconn* conn, std::string const & command,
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

MetadataPersistentStorage::CommonResult MetadataPersistentStorage::init(
    std::string const& pguri) {
    
    std::string msg;
    
    m_pguri = pguri;

    conn = PQconnectdb(pguri.data());

    if (PQstatus(conn) != CONNECTION_OK) {
       msg = PQerrorMessage(conn);
       PQfinish(conn);
       conn = NULL;
       goto FAILED;
    }

SUCC:
    return CommonResult { .flag = CommonResultFlag::SUCCESS, .msg = msg };
FAILED:
    return CommonResult { .flag = CommonResultFlag::FAILED, .msg = msg };
}

MetadataPersistentStorage::CommonResult
MetadataPersistentStorage::insert_testcase_info(
    std::string const& testcase,
    std::tuple<std::vector<std::string>, std::vector<Metadata>,
               std::vector<Metadata>, std::vector<Metadata>> const &
        metadatainfo) {

    std::string msg;

    auto succ_ret = [&]() { return CommonResult { .flag = CommonResultFlag::SUCCESS, .msg = msg }; };
    auto fail_ret = [&]() { return CommonResult { .flag = CommonResultFlag::FAILED, .msg = msg }; };

    PGresult* res;

    // start transaction.

#define CHECK_PQRET_OK()                                               \
    {                                                                  \
        if (PQresultStatus(res) != ExecStatusType::PGRES_COMMAND_OK && \
            PQresultStatus(res) != ExecStatusType::PGRES_TUPLES_OK) {  \
            msg = PQresultErrorMessage(res);                           \
            PQclear(res);                                              \
            PQclear(PQexec(conn, "ROLLBACK"));                         \
            return fail_ret();                                         \
        }                                                              \
    }

    res = PQexec(conn, "BEGIN TRANSACTION");
    CHECK_PQRET_OK();
    PQclear(res);

    res = PQexecParamsCpp(conn, g_insert_case_stmt, { { NULL, testcase, 1 } }, 0);
    CHECK_PQRET_OK();
    int case_id = atoi(PQgetvalue(res, 0, 0));
    PQclear(res);

    const auto & stmts = std::get<0>(metadatainfo);
    const auto & metadata_adds = std::get<1>(metadatainfo);
    const auto & metadata_dels = std::get<2>(metadatainfo);
    const auto & metadata_uses = std::get<3>(metadatainfo);

    for (int i = 0; i < (int)stmts.size(); ++i) {

        const auto & stmt = stmts[i];
        std::string case_id_str = std::to_string(case_id);
        std::string order_id_str = std::to_string(i);

        res = PQexecParamsCpp(conn, g_insert_stmt_stmt,
                              {{NULL, case_id_str, NULL},
                               {NULL, order_id_str, NULL},
                               {NULL, stmt, NULL}},
                              0);
        CHECK_PQRET_OK();
        int stmt_id = atoi(PQgetvalue(res, 0, 0));
        PQclear(res);

        const auto& metadata_add = metadata_adds[i];
        const auto& metadata_del = metadata_dels[i];
        const auto& metadata_use = metadata_uses[i];

        const Metadata* metadatasBody[] = {&metadata_del, &metadata_use,
                                           &metadata_add};
        const Metadata** metadatas = metadatasBody + 1;

        for (int opt = -1; opt <= 1; ++opt) {
            for (const auto& row : metadatas[opt]->rows) {
                auto parent_name = name_to_string(row.parent_name);
                auto name = name_to_string(row.name);
                auto type = type_to_string(row.type);

                res = PQexecParamsCpp(conn, g_insert_tuple_stmt,
                                      {{NULL, name, NULL},
                                       {NULL, type, NULL},
                                       {NULL, parent_name, NULL}},
                                      0);
                CHECK_PQRET_OK();
                int tuple_id = atoi(PQgetvalue(res, 0, 0));
                PQclear(res);

                res = PQexecParamsCpp(conn, g_insert_stmt_use_tuple,
                                      {{NULL, std::to_string(stmt_id), NULL},
                                       {NULL, std::to_string(tuple_id), NULL},
                                       {NULL, std::to_string(opt), NULL}},
                                      0);
                CHECK_PQRET_OK();
                PQclear(res);
            }
        }
    }

    return succ_ret();

#undef CHECK_PQRET_SUCCESS
}
