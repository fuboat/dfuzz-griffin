#include "../include/metadata_persistent_storage.hh"
#include "../include/metadata_isomorphism.hh"
#include "../include/logging_output.hh"

const std::string MetadataPersistentStorage::g_create_table_stmt = R"SQL(
    CREATE TABLE IF NOT EXISTS testcase(
        case_id SERIAL PRIMARY KEY,
        case_content BYTEA);
    
    CREATE TABLE IF NOT EXISTS stmt(
        stmt_id SERIAL PRIMARY KEY, 
        case_id SERIAL REFERENCES testcase(case_id), 
        order_id INT, 
        stmt_content BYTEA);
    
    CREATE TABLE IF NOT EXISTS mtuple(
        tuple_id SERIAL PRIMARY KEY, 
        name VARCHAR(80), 
        type VARCHAR(80), 
        parent_name VARCHAR(80));
    
    CREATE TABLE IF NOT EXISTS stmt_use_mtuple(
        stmt_id SERIAL REFERENCES stmt(stmt_id), 
        tuple_id SERIAL REFERENCES mtuple(tuple_id), 
        operation INT);
    
    CREATE TABLE IF NOT EXISTS stmt_metadata_isomorphism(
        stmt_id SERIAL PRIMARY KEY REFERENCES stmt(stmt_id),
        metadata_isomorphism TEXT
    );

    CREATE INDEX IF NOT EXISTS metadata_isomorphism_index ON stmt_metadata_isomorphism(metadata_isomorphism);
    CREATE INDEX IF NOT EXISTS case_content_index ON testcase(md5(case_content));
    CREATE INDEX IF NOT EXISTS stmt_id_index ON stmt_use_mtuple(stmt_id);
    CREATE INDEX IF NOT EXISTS tuple_id_index ON stmt_use_mtuple(tuple_id);
    CREATE INDEX IF NOT EXISTS case_id_index ON stmt(case_id);
    CREATE INDEX IF NOT EXISTS stmt_content_index ON stmt(md5(stmt_content));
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

const std::string g_insert_stmt_metadata_isomorphism = R"SQL(
    INSERT INTO stmt_metadata_isomorphism(stmt_id, metadata_isomorphism) VALUES ($1, $2);
)SQL";

const std::string g_query_testcase_id = R"SQL(
    SELECT case_id 
    FROM testcase 
    WHERE md5(case_content) = md5($1::BYTEA)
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

const std::string g_query_metadata_by_stmt_id = R"SQL(
    SELECT name, type, parent_name, operation 
    FROM stmt natural join mtuple natural join stmt_use_mtuple 
    WHERE stmt_id = $1
)SQL";

const std::string g_get_all_stmt_id = R"SQL(
    SELECT stmt_id FROM stmt;
)SQL";

const std::string g_interactive_query_stmt_isomorphism = R"SQL(
    SELECT convert_from(stmt_content, 'UTF-8'), metadata_isomorphism
    FROM stmt NATURAL JOIN stmt_metadata_isomorphism;
)SQL";

const std::string g_get_all_stmts_by_stmt_isomorphism = R"SQL(
    SELECT stmt_content, stmt_id 
    FROM stmt NATURAL JOIN stmt_metadata_isomorphism
    WHERE metadata_isomorphism = $1;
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

#define IS_PG_RET_OK(ret)                                         \
    (!(PQresultStatus(ret) != ExecStatusType::PGRES_COMMAND_OK && \
       PQresultStatus(ret) != ExecStatusType::PGRES_TUPLES_OK))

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
                               {NULL, stmt, 1}},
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

MetadataPersistentStorage::CommonDataResult<
    MetadataPersistentStorage::metadata_add_del_use_t>
MetadataPersistentStorage::query_metadata_info_by_stmt_id(int stmt_id) {
    using data_type = MetadataPersistentStorage::metadata_add_del_use_t;
    using ret_type = MetadataPersistentStorage::CommonDataResult<data_type>;

#define CHECK_PQRET_OK_v2()                                            \
    {                                                                  \
        if (PQresultStatus(res) != ExecStatusType::PGRES_COMMAND_OK && \
            PQresultStatus(res) != ExecStatusType::PGRES_TUPLES_OK) {  \
            auto msg = std::string(__func__) + ", line " +             \
                       std::to_string(__LINE__) + ": " +               \
                       PQresultErrorMessage(res);                      \
            PQclear(res);                                              \
            PQclear(PQexec(conn, "ROLLBACK"));                         \
            return ret_type::fail_instance(msg);                       \
        }                                                              \
    }

    PGresult * res;

    res = PQexecParamsCpp(conn, g_query_metadata_by_stmt_id,
                          {{NULL, std::to_string(stmt_id), 0}}, 0);

    CHECK_PQRET_OK_v2();

    data_type data;

    for (int i = 0; i < PQntuples(res); ++i) {
        std::string name = PQgetvalue(res, i, 0);
        std::string type = PQgetvalue(res, i, 1);
        std::string parent_name = PQgetvalue(res, i, 2);
        int opt = atoi(PQgetvalue(res, i, 3));

        Metadata * target = NULL;

        if (opt == -1) {
            target = &std::get<1>(data);
        } else if (opt == 0) {
            target = &std::get<2>(data);
        } else {
            assert(opt == +1);
            target = &std::get<0>(data);
        }

        target->addMetadataRow(string_to_name(parent_name),
                               string_to_type(type), string_to_name(name));
    }

    PQclear(res);

    return ret_type::succ_instance(std::move(data));
}

MetadataPersistentStorage::QueryResult
MetadataPersistentStorage::query_testcase_info_by_case_id(int case_id) {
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

    res = PQexecParamsCpp(conn, g_query_testcase_stmts,
                          {{NULL, std::to_string(case_id), 0}}, 0);
    CHECK_PQRET_OK();
    {
        assert(PQnfields(res) == 2);
        for (int i = 0; i < PQntuples(res); ++ i) {
            int order_id = atoi(PQgetvalue(res, i, 0));
            size_t len = -1;
            auto str = PQunescapeBytea((const unsigned char *) PQgetvalue(res, i, 1), &len);
            std::string stmt((const char *) str, len);
            PQfreemem(str);

            stmts.resize(std::max(order_id + 1, (int) stmts.size()));
            stmts[order_id] = stmt;
        }
    }
    PQclear(res);


    res = PQexecParamsCpp(conn, g_query_testcase_tuples,
                          {{NULL, std::to_string(case_id), 0}}, 0);
    {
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

    return succ_ret();
}

MetadataPersistentStorage::CommonDataResult<
    std::vector<MetadataPersistentStorage::StmtInfo> >
MetadataPersistentStorage::query_stmts_by_isomorphism(
    std::string const& metadata_isomorphism) {
    using data_type = std::vector<MetadataPersistentStorage::StmtInfo>;
    using ret_type = MetadataPersistentStorage::CommonDataResult<data_type>;

    auto res = PQexecParamsCpp(conn, g_get_all_stmts_by_stmt_isomorphism,
                               {{NULL, metadata_isomorphism, NULL}}, 0);

    if (IS_PG_RET_OK(res)) {
        data_type data;

        auto ntuples = PQntuples(res);
        for (ssize_t i = 0; i < ntuples; ++i) {
            size_t len = -1;
            auto str = PQunescapeBytea((const unsigned char *) PQgetvalue(res, i, 0), &len);
            data.push_back({.stmt = std::string((const char*) str, len),
                            .stmt_id = atoi(PQgetvalue(res, i, 1))});
            PQfreemem(str);
        }

        PQclear(res);

        return ret_type::succ_instance(std::move(data));
    } else {
        std::string msg = PQresultErrorMessage(res);
        PQclear(res);
        return ret_type::fail_instance(std::move(msg));
    }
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
            size_t len = -1;
            auto str = PQunescapeBytea((const unsigned char *) PQgetvalue(res, i, 1), &len);
            std::string stmt((const char *) str, len);
            PQfreemem(str);

            stmts.resize(std::max(order_id + 1, (int) stmts.size()));
            stmts[order_id] = stmt;
        }
    }
    PQclear(res);


    res = PQexecParamsCpp(conn, g_query_testcase_tuples,
                          {{NULL, std::to_string(case_id), 0}}, 0);
    {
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

void MetadataPersistentStorage::generate_metadata_isomorphism() {
    // TODO

    auto succ_ret = [&]() {};
    auto fail_ret = [&]() {};

    std::string msg;
    PGresult* res;

    res = PQexec(conn, g_get_all_stmt_id.data());
    CHECK_PQRET_OK();

    for (int i = 0; i < PQntuples(res); ++ i) {
        int stmt_id = atoi(PQgetvalue(res, i, 0));
        auto q = query_metadata_info_by_stmt_id(stmt_id);

        if (q.is_success()) {
            auto iso_flag = MetadataIsomorphism::metadata_to_isomorphism_flag(q.data);
            PGresult * res;

            res = PQexecParamsCpp(conn, g_insert_stmt_metadata_isomorphism,
                                  {{NULL, std::to_string(stmt_id), NULL},
                                   {NULL, iso_flag, NULL}},
                                  0);

            if (PQresultStatus(res) != ExecStatusType::PGRES_COMMAND_OK) {
                LOG_(5) << PQresultErrorMessage(res) << std::endl;
            }

            PQclear(res);
            // TODO.
        }
    }

    PQclear(res);
}

#undef CHECK_PQRET_OK
