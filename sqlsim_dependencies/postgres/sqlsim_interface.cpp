#include <string>
#include <vector>
#include <iostream>
#include <cassert>
#include <cstring>
#include <ctime>
#include "../../include/utils.hh"
#include "../../include/client.hh"
#include "../../include/sqlsim_utils.hh"
#include "../../include/debug_helper.hh"
#include "libpq-fe.h"

#define MAX_SEMICOLON_COUNT 10

static vector<string> get_list_result(PGconn * conn, const string & query_stmt);

static void get_all_types(PGconn *conn, Metadata * result) {
  PGresult * res = PQexec(conn, "SELECT      n.nspname as schema, t.typname as type "
"FROM        pg_type t "
"LEFT JOIN   pg_catalog.pg_namespace n ON n.oid = t.typnamespace "
"WHERE       (t.typrelid = 0 OR (SELECT c.relkind = 'c' FROM pg_catalog.pg_class c WHERE c.oid = t.typrelid)) "
"AND     NOT EXISTS(SELECT 1 FROM pg_catalog.pg_type el WHERE el.oid = t.typelem AND el.typarray = t.oid) "
"AND     n.nspname NOT IN ('pg_catalog', 'information_schema');");

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  type_name_p type_name;

  for (int i = 0; i < ntuples; ++ i) {
    type_name.first = string_to_type("type");
    type_name.second = string_to_name(PQgetvalue(res, i, PQfnumber(res, "type")));

    result->addMetadataRow(Metadata::npos, type_name.first, type_name.second);
  }

  PQclear(res);
}

static void get_all_functions(PGconn * conn, Metadata * result)  {
  PGresult * res = PQexec(conn, R"XXX(SELECT routines.routine_name, parameters.data_type, parameters.ordinal_position 
  FROM information_schema.routines 
  LEFT JOIN information_schema.parameters ON routines.specific_name=parameters.specific_name 
  WHERE routines.specific_schema='public' 
  ORDER BY routines.routine_name, parameters.ordinal_position;)XXX");

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  map<string, string> functions_type_list;

  for (int i = 0; i < ntuples; ++ i) {

    string function_name = PQgetvalue(res, i, PQfnumber(res, "routine_name"));
    string next_arg_type = PQgetvalue(res, i, PQfnumber(res, "data_type"));

    functions_type_list[function_name] += next_arg_type;

  }

  for (const auto & functions_types_p : functions_type_list)
  {
    result->addMetadataRow(Metadata::npos,
                           string_to_type(functions_types_p.second),
                           string_to_name(functions_types_p.first));
  }

  PQclear(res);
}

static void get_all_indexes(PGconn * conn, Metadata * result) {
  PGresult * res = PQexec(conn, "select * \
from pg_indexes \
where tablename not like 'pg%';");
  
  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  for (int i = 0; i < ntuples; ++ i) {

    string indexname = PQgetvalue(res, i, PQfnumber(res, "indexname"));

    result->addMetadataRow(Metadata::npos, string_to_type("index"), string_to_name(indexname));
  }

  PQclear(res);

}

static void get_all_triggers(PGconn * conn, Metadata * result) {
  PGresult * res = PQexec(conn, "SELECT event_object_table\
      ,trigger_name \
      ,event_manipulation \
      ,action_statement \
      ,action_timing \
FROM  information_schema.triggers \
ORDER BY event_object_table \
     ,event_manipulation;");

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  for (int i = 0; i < ntuples; ++ i) {

    string trigger_name = PQgetvalue(res, i, PQfnumber(res, "trigger_name"));

    result->addMetadataRow(Metadata::npos, string_to_type("trigger"), string_to_name(trigger_name));
  }

  PQclear(res);
}

static void get_all_rules(PGconn * conn, Metadata * result) {

  char * stmt = R"OHHH(select rulename
from pg_rewrite r  
  join pg_class c on r.ev_class = c.oid 
  left join pg_namespace n on n.oid = c.relnamespace 
  left join pg_description d on r.oid = d.objoid
where n.nspname = 'public';
)OHHH";

  PGresult * res = PQexec(conn, stmt);

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  for (int i = 0; i < ntuples; ++ i) {

    string rule_name = PQgetvalue(res, i, PQfnumber(res, "rulename"));

    result->addMetadataRow(Metadata::npos, string_to_type("rule"), string_to_name(rule_name));
  }

  PQclear(res);
}

vector<string> get_list_result(PGconn * conn, const string & query_stmt) {

  vector<string> result;

  PGresult * res = PQexec(conn, query_stmt.c_str());

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);


  if (nfields > 0) {
    for (int i = 0; i < ntuples; ++ i) {

      string name = PQgetvalue(res, i, 0);
      result.push_back(name);
    }
  }

  PQclear(res);

  return result;
}

void get_master_info(PGconn * conn, Metadata * result, const string & type_str, const string & query_stmt) {

  PGresult * res = PQexec(conn, query_stmt.c_str());

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  for (int i = 0; i < ntuples; ++ i) {

    string name = PQgetvalue(res, i, 0);

    result->addMetadataRow(Metadata::npos, string_to_type(type_str), string_to_name(name));
  }

  PQclear(res);
}

void get_all_tables(PGconn * conn, Metadata * result) {
  PGresult * res = PQexec(conn, "SELECT * FROM information_schema.tables "
			  "WHERE table_schema NOT IN ('pg_catalog', 'information_schema');");

  int ntuples = PQntuples(res);
  int nfields = PQnfields(res);

  type_name_p type_name;

  vector<string> table_names;
  
  for (int i = 0; i < ntuples; ++ i) {
    type_name.first = string_to_type("table");
    type_name.second = string_to_name(PQgetvalue(res, i, PQfnumber(res, "table_name")));

    result->addMetadataRow(Metadata::npos, type_name.first, type_name.second);
    table_names.push_back(PQgetvalue(res, i, PQfnumber(res, "table_name")));
  }

  PQclear(res);

  for (const auto & table_name : table_names) {
    
    if (type_name.first == string_to_type("table"))
    {
      
      string command =
	"select column_name, data_type from INFORMATION_SCHEMA.COLUMNS "
	"where table_name = '" + table_name + "';";
      
      res = PQexec(conn, command.c_str());

      // cerr << PQerrorMessage(conn) << endl;

      ntuples = PQntuples(res);
      nfields = PQnfields(res);

      type_colname_p type_colname;

      for (int i = 0; i < ntuples; ++ i) {
	type_colname.first = string_to_type(PQgetvalue(res, i, PQfnumber(res, "data_type")));
	type_colname.second = string_to_name(PQgetvalue(res, i, PQfnumber(res, "column_name")));
	result->addMetadataRow(string_to_name(table_name),
			       type_colname.first,
			       type_colname.second);
	// result->column_info[string_to_name(table_name)].insert(type_colname);
      }

      PQclear(res);
    }
    
  }
}

void get_db_status(void * client, Metadata * result) {

  // TODO
  // for debug
  // auto begin = clock();

  PGconn * conn = (PGconn*) client;

  get_all_tables(conn, result);
  get_all_types(conn, result);
  get_all_functions(conn, result);
  get_all_triggers(conn, result);
  get_all_indexes(conn, result);
  get_all_rules(conn, result);

  get_master_info(conn, result, "view", R"SQL(select viewname from pg_catalog.pg_views
where schemaname NOT IN ('pg_catalog', 'information_schema')
order by schemaname, viewname;)SQL");

//   get_master_info(conn, result, "schema", R"SQL(SELECT n.nspname 
// FROM pg_catalog.pg_namespace n 
// WHERE n.nspname !~ '^pg_' AND n.nspname <> 'information_schema';)SQL");

  // for debug

  // auto end = clock();
  // if ((double) (end - begin) / CLOCKS_PER_SEC > 0.2) {
  //   assert(("run statements too slow", false));
  // }
}

std::vector<std::string>
split_testcase_dynamic(void *client, std::vector<std::string> const &whole_testcase_statements,
                       int timeout_ms)
{

  PGconn *conn = (PGconn *)client;
  PGresult *result;
  vector<string> result_stmt_vec;

  for (const auto &stmts : whole_testcase_statements)
  {

    vector<string> stmts_split_simple;
    split_statements_simple(stmts, stmts_split_simple);

    for (size_t i = 0; i < stmts_split_simple.size(); ++i)
    {

      string stmt;
      for (size_t j = i;
           j < stmts_split_simple.size() && j - i < MAX_SEMICOLON_COUNT;
           ++j)
      {
        stmt.append(stmts_split_simple[j]);

        SQLSIM_DEBUG_VAR(stmt);

        result = PQprepare(conn, "", stmt.c_str(), 0, NULL);
        bool is_runnable = (strlen(PQerrorMessage(conn)) == 0);
        SQLSIM_DEBUG_VAR(PQerrorMessage(conn));
        
        PQclear(result);

        if (is_runnable)
        {
          // No error:

          // SIZE < 3? consider it as an empty statement.

          if (stmt.size() < 3) {
            break;
          }

          // split here, and run this stmt.

          result_stmt_vec.push_back(stmt);
          PQexec(conn, stmt.c_str());
          i = j;

          break;
        }
        else
        {
          // otherwise:
          // continue the trying loop

          continue;
        }
      }
    }
  }

  return result_stmt_vec;
}