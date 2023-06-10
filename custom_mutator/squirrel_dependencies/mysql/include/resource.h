#ifndef __RESOURCE_H__
#define __RESOURCE_H__

#include <set>
#include <sstream>
#include "../include/client.h"
#include "../include/mutate.h"

extern MysqlClient g_mysqlclient;
extern Mutator g_mutator;

class Resource {
public:
  
  string database_name;
  vector<string> statements_run;
  string statements_union;
  
  // Resource(const string & _database_name):
  //   database_name(_database_name) {
  //   g_mysqlclient.execute(("create database " + database_name).c_str());
  // }

  void __add_statement(const string & statement_validated);
  int append_statement(const string & statement_frame);
};

#endif
