// This is for mysql DBMS.

#include "../include/database_status.hh"

#include <vector>
#include <string>
#include <iostream>
#include <algorithm>
#include "../include/utils.h"

using std::string;
using std::vector;

bool TableField::loadFromVectorString(const vector<string> &items) {
  if (items.size() != 6u) {
    return false;
  } else {
    m_field = items[0];
    m_type = items[1];
    m_null = items[2];
    m_key = items[3];
    m_default = items[4];
    m_extra = items[5];
    return true;
  }
}

bool TableField::operator == (const TableField & a) const {
  // TODO: what to == ?
  // current is m_type.

  return m_type == a.m_type;
}

bool TableField::operator < (const TableField & a) const {
  // TODO: what to == ?
  // current is m_type.

  return m_type < a.m_type;
}

// TableFields TableFields::normalize(map<string, string> & field_map) const {
//   TableFields result = *this;
    
//   for (int i = 0; i < (int) result.size(); ++ i) {
//     auto new_field = "column" + std::to_string(i);
//     field_map[result[i].m_field] = new_field;
//     result[i].m_field = new_field;
//   }
  
//   return result;
// }

void getResResult(MYSQL_RES * result, vector<vector<string> > & row_results) {
  MYSQL_ROW row;
  unsigned int i;
  unsigned int num_fields;
  
  num_fields = mysql_num_fields(result);
  while ((row = mysql_fetch_row(result))) {
    unsigned long * lengths;
    vector<string> cur_row;
    
    lengths = mysql_fetch_lengths(result);
    
    for (i = 0; i < num_fields; ++ i) {
      if (row[i]) {
	cur_row.push_back(string(row[i], lengths[i]));
      } else {
	cur_row.push_back(string("NULL"));
      }
    }

    row_results.push_back(cur_row);
  }
}

// this will free result also.

void getMYSQLResult(MYSQL *mm, vector<vector<string> > & row_results) {
    int res = -1;
    do {
      auto q_result = mysql_store_result(mm);
      if (q_result) {
	getResResult(q_result, row_results);
	mysql_free_result(q_result);
      }
    } while ((res = mysql_next_result(mm))==0);
    
    // for (const auto & row_result : row_results)  {
    //   for (const auto & field : row_result) {
    // 	fprintf(stderr, "%s ", field.c_str());
    //   }
      
    //   fprintf(stderr, "\n");
    // }
}

void DatabaseStatus::readStatus(MysqlClient &client) {
  vector<vector<string> > show_tables;
  MYSQL & mm = *client.m_;
  
  mysql_query(&mm, "SHOW TABLES");
  getMYSQLResult(&mm, show_tables);
  
  for (int i = 0; i < (int) show_tables.size(); ++ i) {
    string table_name = show_tables[i][0];
    vector<TableField> field_vector;
    vector<vector<string> > table_fields;
    
    mysql_query(&mm, ("SHOW FIELDS FROM " + table_name).c_str());
    getMYSQLResult(&mm, table_fields);
    
    for (int j = 0; j < (int) table_fields.size(); ++ j) {
      TableField a_field;
      if (a_field.loadFromVectorString(table_fields[j])) {
	field_vector.push_back(std::move(a_field));
      }
    }

    this->tables.push_back(TableInfo(table_name, field_vector));
  }

  std::sort(tables.begin(), tables.end());
}

DatabaseStatus DatabaseStatus::normalize(map<string, string> &field_map) const {
  DatabaseStatus result = *this;
  int table_id = 0;
  int column_id = 0;
  
  for (int i = 0; i < (int) this->tables.size(); ++ i) {
    string new_table_name = "table" + std::to_string(table_id++);
    field_map[this->tables[i].m_table_name]
      = result.tables[i].m_table_name
      = new_table_name;

    for (int j = 0; j < (int) this->tables[i].m_fields.size(); ++ j) {
      string new_col_name = "column" + std::to_string(column_id++);

      field_map[this->tables[i].m_fields[j].m_field]
	= result.tables[i].m_fields[j].m_field
	= new_col_name;
    }
  }

  return result;
}

bool TableFields::operator == (const TableFields & x) const {
  return (const vector<TableField> &) *this == (const vector<TableField> &) x;
}

bool TableFields::operator < (const TableFields & x) const {
  return (const vector<TableField> &) *this <  (const vector<TableField> &) x;  
}

bool TableInfo::operator == (const TableInfo & x) const {
  return this->m_fields == x.m_fields;
}

bool TableInfo::operator <  (const TableInfo & x) const {
  return this->m_fields <  x.m_fields;
}

bool DatabaseStatus::operator==(const DatabaseStatus &x) const {
  return this->tables == x.tables;
}

bool DatabaseStatus::operator<(const DatabaseStatus &x) const {
  return this->tables < x.tables;
}

string& replace_all(string& str, const string& old_value, const string& new_value) {
  if (old_value == new_value) {
    return str;
  }

  string::size_type pos(0);
  
  while ((pos=str.find(old_value, pos)) != string::npos) {
    str.replace(pos,old_value.length(),new_value);
    pos += max(old_value.length(), new_value.length());
  }
  
  return str;
}

void normalize_testcase(MysqlClient & client,
			vector<string> testcase,
			vector<vector<string> > & normalize_results,
			vector<map<string, string> > & field_maps,
			vector<DatabaseStatus> & results_status) {

  vector<vector<string> > & result = normalize_results;

  result.clear();
  results_status.clear();
  field_maps.clear();

  // remove semantic error statements
  client.__end_a_connect();
  client.__start_a_connect();

  vector<string> testcase_correct;

  for (const auto & stmt : testcase) {
    auto run_result = client.__execute_one_statement(stmt.c_str());

    if (run_result == kNormal) {
      testcase_correct.push_back(stmt);
    }
  }

  testcase = testcase_correct;

  // cerr << "fuck\n";

  // Do normalize and store.
  for (int split_pos = 0; split_pos <= (int) testcase.size(); ++split_pos) {
    
    // stmts part 1: the normalize oracle.
    vector<string> testcase_after_previous_map = split_pos == 0? testcase : result.back();

    client.__end_a_connect();
    client.__start_a_connect();
    
    for (int i = 0; i < split_pos; ++ i) {
      client.__execute_one_statement(testcase_after_previous_map.at(i).c_str());
    }

    // cerr << "fuck2\n";
    
    // part 2: other statements.
    string stmt_after = unionlines(vector<string>
				   (testcase_after_previous_map.begin() + split_pos,
				    testcase_after_previous_map.end()));

    DatabaseStatus status;
    map<string, string> field_map;

    // get the normalize rename map.
    status.readStatus(client);
    status = status.normalize(field_map);

    // cerr << "fuck3\n";
    
    // do rename.
    vector<string> new_testcase = testcase_after_previous_map;
    
    for (auto & stmt : new_testcase) {
      for (const auto & p : field_map) {
	cerr << p.first << " " << p.second << endl;
	replace_all(stmt, p.first, p.second);
      }
    }

    // store the normalize state, rename pattern and rename result.
    result.push_back(new_testcase);
    field_maps.push_back(field_map);
    results_status.push_back(status);

    // cerr << "fuck4\n";
  }
}
