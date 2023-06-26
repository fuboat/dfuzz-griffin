#include "../include/resource.h"

void Resource::__add_statement(const string & statement_validated) {
  statements_run.push_back(statement_validated);
  statements_union.append(statement_validated);
}

int Resource::append_statement(const string & statement_frame) {
  // try to validate it.

  fprintf(stderr, "resource statement = %s\n", statement_frame.c_str());
  
  string statements_appended = statements_union + statement_frame;
  vector<IR*> tmp;
    
  auto ast = parser(statements_appended);

  if (ast == NULL) {
    return -1;
  }
  
  IR * ir;

  try {
    ir = ast->translate(tmp);
    ast->deep_delete();
    
    if (tmp.empty()) {
      return -1;
    }
    ir = tmp.back();
    if (ir == NULL) {
      return -1;
    }
    if (!g_mutator.validate(ir)) {
      deep_delete(ir);
      return -1;
    }

    statements_appended = ir->to_string();

    string linestr;
    stringstream stream(statements_appended);
    string statement_to_append;
      
    for (int lineid = 0; ; ++ lineid) {
      getline(stream, linestr);
      if (lineid == statements_run.size()) {
	statement_to_append = linestr;
	break;
      }
    }

    if (statement_to_append.empty()) {
      deep_delete(ir);
      return -1;
    }


    g_mysqlclient.__start_a_connect();
    g_mysqlclient.__execute_one_statement(("use " + database_name).c_str());

    fprintf(stderr, "Statement To Append : %s\n", statement_to_append.c_str());
    
    auto result = g_mysqlclient.__execute_one_statement(statement_to_append.c_str());
    g_mysqlclient.__end_a_connect();

    if (result == kNormal) {
      __add_statement(statement_to_append);
    }

    deep_delete(ir);
    return result;
  } catch (...) {
    return -1;
  }
}
