#ifndef DATABASE_STATUS
#define DATABASE_STATUS

#include "../include/client.h"

#include <string>
#include <vector>
#include <map>
#include <algorithm>

#include <cassert>

using std::string;
using std::vector;
using std::map;

struct TableField {
  string m_field, m_type, m_null, m_key, m_default, m_extra;

  bool loadFromVectorString(const vector<string> & items);

  bool operator == (const TableField &) const;
  bool operator < (const TableField &) const;
};

struct TableFields : vector<TableField> {  
  TableFields(const vector<TableField> & x):
    vector<TableField>(x) {
    std::sort(begin(), end());
  }

  TableFields(vector<TableField> && x):
    vector<TableField>(x) {
    std::sort(begin(), end());
  }  

  // field_map: when normalize, the field name will change.
  // this map will maintain the map from old field name to new field name.

  // TableFields normalize(map<string, string> & field_map) const;

  bool operator == (const TableFields &) const;
  bool operator <  (const TableFields &) const;
};

struct TableInfo {
  string m_table_name;
  TableFields m_fields;

  TableInfo(const string & table_name,
	    const TableFields & fields):
    m_table_name(table_name),
    m_fields(fields) {}
  
  bool operator == (const TableInfo &) const;
  bool operator <  (const TableInfo &) const;
};

struct DatabaseStatus {
  vector<TableInfo> tables;
  
  void readStatus(MysqlClient & client);
  DatabaseStatus normalize(map<string, string> & field_map) const; // the field map is for rename.

  bool operator == (const DatabaseStatus &) const;
  bool operator <  (const DatabaseStatus &) const;
};

// core function.
//
// normalize_results[i]: means the normalize_result of the testcase
// whose statements list is (testcase[0], testcase[1], ..., testcase[i]).
//
// field_maps[i]: means the rename pattern
// for coverting normalize_results[i-1] to normalize_results[i].
//
// results_status[i]: means the DatabaseStatus
// After running normalize_results[i] from an empty status.
void normalize_testcase(MysqlClient & client,
			vector<string> testcase,
			vector<vector<string> > & normalize_results,
			vector<map<string, string> > & field_maps,
			vector<DatabaseStatus> & results_status);

string& replace_all(string& str, const string& old_value, const string& new_value);

#endif
