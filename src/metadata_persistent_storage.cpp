#include "../include/metadata_persistent_storage.hh"


const std::string MetadataPersistentStorage::g_create_table_stmt = R"SQL(
    CREATE TABLE IF NOT EXISTS testcase(
        case_id SERIAL PRIMARY KEY,
        case_content BYTEA);
    
    CREATE TABLE IF NOT EXISTS stmt(
        stmt_id SERIAL PRIMARY KEY, 
        case_id SERIAL REFERENCES testcase(case_id), 
        order_id INT, 
        stmt_content TEXT);
    
    CREATE TABLE IF NOT EXISTS mtuple(
        tuple_id SERIAL PRIMARY KEY, 
        name VARCHAR(80), 
        type VARCHAR(80), 
        parent_name VARCHAR(80));
    
    CREATE TABLE IF NOT EXISTS stmt_use_mtuple(
        stmt_id SERIAL REFERENCES stmt(stmt_id), 
        tuple_id SERIAL REFERENCES mtuple(tuple_id), 
        operation INT);
    
    CREATE INDEX IF NOT EXISTS case_content_index ON testcase(case_content);
    CREATE INDEX IF NOT EXISTS stmt_id_index ON stmt_use_mtuple(stmt_id);
    CREATE INDEX IF NOT EXISTS tuple_id_index ON stmt_use_mtuple(tuple_id);
    CREATE INDEX IF NOT EXISTS case_id_index ON stmt(case_id);
)SQL";

const std::string g_insert_case_stmt = R"SQL(
    INSERT INTO testcase(case_content) values ($1) RETURNING case_id;
)SQL";

const std::string g_insert_stmt_stmt = R"SQL(
    INSERT INTO stmt(case_id, order_id, stmt_content) values ($1, $2, $3)  RETURNING stmt_id;
)SQL";

const std::string g_insert_tuple_stmt = R"SQL(
    INSERT INTO mtuple(name, type, parent_name) VALUES ($1, $2, $3) RETURNING tuple_id;
)SQL";

const std::string g_insert_stmt_use_tuple = R"SQL(
    INSERT INTO stmt_use_mtuple(stmt_id, tuple_id, operation) VALUES ($1, $2, $3);
)SQL";

const std::string g_query_testcase_id = R"SQL(
    SELECT case_id 
    FROM testcase 
    WHERE case_content = $1::BYTEA
    LIMIT 1
)SQL";

const std::string g_query_testcase_stmts = R"SQL(
    SELECT order_id, stmt_content 
    FROM stmt
    where case_id = $1
    ORDER BY order_id
)SQL";

const std::string g_query_testcase_tuples = R"SQL(
    SELECT order_id, name, type, parent_name, operation 
    FROM stmt natural join mtuple natural join stmt_use_mtuple 
    where case_id = $1
)SQL";

// const std::string g_query_testcase_tuples = R"SQL(
//     SELECT order_id, operation 
//     FROM stmt natural join mtuple natural join stmt_use_mtuple 
//     where case_id = $1
// )SQL";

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

#define CHECK_PQRET_OK()                                                      \
    {                                                                         \
        if (PQresultStatus(res) != ExecStatusType::PGRES_COMMAND_OK &&        \
            PQresultStatus(res) != ExecStatusType::PGRES_TUPLES_OK) {         \
            msg = PQresultErrorMessage(res);                                  \
            PQclear(res);                                                     \
            PQclear(PQexec(conn, "ROLLBACK"));                                \
            return fail_ret();                                                \
        }                                                                     \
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

    res = PQexec(conn, "END");
    CHECK_PQRET_OK();
    PQclear(res);

    return succ_ret();
}

MetadataPersistentStorage::QueryResult
MetadataPersistentStorage::query_testcase_info(std::string const& testcase) {
    std::string msg;
    PGresult * res;
    std::tuple<std::vector<std::string>, std::vector<Metadata>,
               std::vector<Metadata>, std::vector<Metadata>>
        metadatainfo;
    std::vector<std::string> & stmts = std::get<0>(metadatainfo);
    std::vector<Metadata> & metadata_adds = std::get<1>(metadatainfo);
    std::vector<Metadata> & metadata_dels = std::get<2>(metadatainfo);
    std::vector<Metadata> & metadata_uses = std::get<3>(metadatainfo);

    auto succ_ret = [&]() {
        QueryResult result = {.flag = SUCCESS, .msg = msg};
        result.metadatainfo.swap(metadatainfo);
        return result;
    };
    auto fail_ret = [&]() { return QueryResult{.flag = FAILED, .msg = msg}; };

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

    res = PQexecParamsCpp(conn, g_query_testcase_id, {{NULL, testcase, 1}}, 0);
    CHECK_PQRET_OK();
    CHECK_PQRET_NONEMPTY();
    int case_id = atoi(PQgetvalue(res, 0, 0));
    PQclear(res);

    // std::cerr << "case_id = " << case_id << std::endl;

    res = PQexecParamsCpp(conn, g_query_testcase_stmts,
                          {{NULL, std::to_string(case_id), 0}}, 0);
    CHECK_PQRET_OK();
    {
        assert(PQnfields(res) == 2);
        for (int i = 0; i < PQntuples(res); ++ i) {
            int order_id = atoi(PQgetvalue(res, i, 0));
            std::string stmt = PQgetvalue(res, i, 1);

            stmts.resize(std::max(order_id + 1, (int) stmts.size()));
            stmts[order_id] = stmt;
        }
    }
    PQclear(res);


    res = PQexecParamsCpp(conn, g_query_testcase_tuples,
                          {{NULL, std::to_string(case_id), 0}}, 0);
    {
        // TODO
        PQclear(res);
        res = PQexec(conn, "END");
        CHECK_PQRET_OK();
        PQclear(res);
        return succ_ret();


        assert(PQnfields(res) == 5);
        metadata_adds.resize(stmts.size());
        metadata_dels.resize(stmts.size());
        metadata_uses.resize(stmts.size());
        
        for (int i = 0; i < PQntuples(res); ++ i) {
            int order_id = atoi(PQgetvalue(res, i, 0));
            std::string name = PQgetvalue(res, i, 1);
            std::string type = PQgetvalue(res, i, 2);
            std::string parent_name = PQgetvalue(res, i, 3);
            int opt = atoi(PQgetvalue(res, i, 4));

            assert(-1 <= opt && opt <= 1);

            Metadata* metadatasBody[] = {
                &metadata_dels[order_id], &metadata_uses[order_id], &metadata_adds[order_id]};
            Metadata** metadatas = metadatasBody + 1;

            metadatas[opt]->addMetadataRow(string_to_name(parent_name),
                                           string_to_type(type),
                                           string_to_name(name));
        }
    }
    PQclear(res);

    res = PQexec(conn, "END");
    CHECK_PQRET_OK();
    PQclear(res);

    return succ_ret();
}

#undef CHECK_PQRET_OK
