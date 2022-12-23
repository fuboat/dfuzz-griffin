#include "../../include/client.hh"
#include "../../include/sqlsim_utils.hh"
#include "../../include/utils.hh"
#include "../../include/metadata.hh"
#include "../../include/debug_helper.hh"
#include "sqlite3.h"
#include <vector>
#include <iostream>
#include <string>
#include <cassert>
#include <algorithm>

static int get_master_info_callback_metadata_version(void * metadata_void_p,
						     int count,
						     char **data,
						     char **columns) {

  if (data == NULL) { return 0; }
  
  Metadata * metadata_p = (Metadata *) metadata_void_p;
  
  type_name_p type_name;
  
  for (int i = 0; i < count; ++ i) {

    if (columns[i] && data[i] && string(columns[i]) == "type") {
      type_name.first = string_to_type(data[i]);
    }
    
    if (columns[i] && data[i] && string(columns[i]) == "name") {

      if (string(data[i]).find("sqlite") != string::npos) {
        // if sqlite exists in the name,
        // we think this is a built-in name.
        // skip it.

        return 0;
      }

      type_name.second = string_to_name(data[i]);
    }
  }
  
  if (is_name_valid(type_name.second)) {
    // we only consider non-auto index,column,view and trigger.
    metadata_p->addMetadataRow(Metadata::npos, type_name.first, type_name.second);
    // databaseInfo_p->master_info.insert(type_name);
  }
  
  return 0;  
  
}

struct column_info {
  name_t parent_name;
  Metadata * data;
};

static int get_column_info_callback_metadata_version(void * column_info_void_p,
					      int count,
					      char ** data,
					      char ** columns) {

  if (data == NULL) { return 0; }

  column_info * column_info_p = (column_info *) column_info_void_p;
  
  type_colname_p type_colname;
  
  for (int i = 0; i < count;  ++ i) {
    if (columns[i] && data[i] && string(columns[i]) == "type") {
      type_colname.first = string_to_type("TEXT");
    }
    // for sqlite, type is not important. So all consider as text.
    if (columns[i] && data[i] && string(columns[i]) == "name") {
      type_colname.second = string_to_name(data[i]);
    }
  }
  
  if (is_name_valid(type_colname.second)) {
    // we only consider non-auto index,column,view and trigger.

    column_info_p->data->addMetadataRow(column_info_p->parent_name,
					type_colname.first,
					type_colname.second);
  }

  return 0;  
  
}

vector<string> split_testcase_dynamic(void * client, const vector<string> & whole_testcase_statements, int timeout_ms) {
  
  static vector<int> accept_flags = { SQLITE_DONE, SQLITE_BUSY, SQLITE_ERROR };
  vector<string> result;
  
  sqlite3 * db = (sqlite3 *) client;

  for (const auto & whole_testcase : whole_testcase_statements) {

    if (whole_testcase.find("current_time") != string::npos ||
	whole_testcase.find("tablesample") != string::npos) {
      continue;
    }
    const char * cur_stmt = whole_testcase.data();
    const char * end = whole_testcase.data() + whole_testcase.size();

    // TODO: remove the testcode.

    // sqlite3_exec(db, cur_stmt, NULL, NULL, NULL);
    // std::cerr << sqlite3_errmsg(db);
    // std::terminate();
    // exit(1);
    // return result;
      
    while (*cur_stmt) {
    
      sqlite3_stmt * stmt = NULL;
      const char * next_stmt = NULL;
      int rc;
    
      sqlite3_prepare_v2(db, cur_stmt, end - cur_stmt, &stmt, &next_stmt);
    
      if (cur_stmt == next_stmt) {
	sqlite3_finalize(stmt);      
	break;
      }

      if (!stmt) {
	cur_stmt = next_stmt;
	continue;
      }
      
      while ((rc = sqlite3_step(stmt)) == SQLITE_ROW);
      sqlite3_finalize(stmt);

      if (std::find(accept_flags.begin(), accept_flags.end(), rc) !=
          accept_flags.end()) {
          result.push_back(string(cur_stmt, next_stmt));
      }

      cur_stmt = next_stmt;

      while (isspace((unsigned char)(*cur_stmt))) ++ cur_stmt;
    }
  }
  
  return result;
  
}

void get_db_status(void *client, Metadata *result) {

  sqlite3 * db = (sqlite3 *) client;
  
  sqlite3_exec(db,
	       "select * from sqlite_master union all select * from sqlite_temp_master",
	       get_master_info_callback_metadata_version,
	       (void*) result,
	       NULL);

  auto master_name_set = result->rows_1name_2type_3parent_name;
  
  for (const auto & type_name : master_name_set) {
    if (type_name.type == string_to_type("table")) {

      column_info column_info_v = (column_info) { type_name.name, result };
      
      sqlite3_exec(db,
		   ("pragma table_info(" + name_to_string(type_name.name) + ")").c_str(),
		   get_column_info_callback_metadata_version,
		   (void*) &column_info_v,
		   NULL);
    }
  }  
  
}
