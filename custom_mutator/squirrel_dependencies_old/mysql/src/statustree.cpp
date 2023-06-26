#include "../include/statustree.h"
#include "../include/ast.h"
#include "../include/mutate.h"
#include "../include/client.h"
#include <string>
#include <sstream>
#include <algorithm>
#include <cassert>

extern Mutator g_mutator;

namespace StatusTree {
  using namespace std;

  StatusTreeNode * StatusTreeNode::locate_child_node(const string &statement) const {
    string stmt_struct;

    if (!extract_struct(statement, stmt_struct))
      stmt_struct = statement;
    
    if (stmt_to_child.count(stmt_struct)) {
      return stmt_to_child.at(stmt_struct);
    } else {
      return NULL;
    }
  }
  
  int StatusTreeNode::locate_self_statement(const string &statement) const {
    string stmt_struct;

    if (true /*!extract_struct(statement, stmt_struct)*/)
      stmt_struct = statement;
    
    if (stmt_to_self.count(stmt_struct)) {
      return stmt_to_self.at(stmt_struct);
    } else {
      return -1;
    }
  }

  void StatusTreeNode::_add_child_node(StatusTreeNode *u) {
    string stmt_struct;

    if (!extract_struct(u->get_statement(), stmt_struct))
      stmt_struct = u->get_statement();
    
    // for (auto child : m_childs) {
    //   assert(u->get_statement() != child->get_statement());
    // }
    
    m_childs.push_back(u);
    // assert(!stmt_to_child.count(u->get_statement()));
    stmt_to_child[stmt_struct] = u;
  }

  void StatusTreeNode::_add_self_stmt(const string &statement) {
    string stmt_struct;

    if (true /*!extract_struct(statement, stmt_struct)*/)
      stmt_struct = statement;
    
    if (stmt_to_self.count(stmt_struct) == 0) {
      stmt_to_self[stmt_struct] = m_repeatable_insert_like_statements.size();
      m_repeatable_insert_like_statements.push_back(statement);
    }
  }
  
  void StatusTreeNode::mutate_testcase(const vector<string> &testcase, vector<vector<string> > &mutate_result) const {
    _mutate_testcase__reverse(testcase, mutate_result);
    
    for (vector<string> & testcase : mutate_result) {
      std::reverse(testcase.begin(), testcase.end());
    }
  }
  
  void StatusTreeNode::_mutate_testcase__reverse(const vector<string> & testcase,
						 vector<vector<string> > & mutate_result_reversed) const {
    static const int LIMIT = 10;
    
    vector<string> stmts_cur_node;
    vector<vector<string> > child_mutate_result;
    
    auto mutate_rule =
      []() {
	// return 0: do nothing.
	// return 1: insert.
	// return 2: delete.
	// return 3: replace.
	return random() % 4;
      };

    // cerr << "show child: ";
    
    // for (auto child : this->m_childs) {
    //   cerr << child->get_statement() << " ";
    // }

    // cerr << "\n";
    
    for (int i = 0; i < (int) testcase.size(); ++ i) {
      auto stmt = testcase[i];

      auto child = this->locate_child_node(stmt);
      auto self_index = this->locate_self_statement(stmt);

      if (stmts_cur_node.size() == LIMIT) {
	break;
      }
      
      if (child != NULL) {
	// This statement locates to a child: do mutate recursively. TODO: any better choice?
	// For example, goto other child?

	// Why i + 1? because testcase[i] is the statement of child, which it needn't be matched anymore.
	
	child->_mutate_testcase__reverse(vector<string>(testcase.begin() + i + 1, testcase.end()),
					 child_mutate_result);
	
	break;
      } else if (self_index != -1) {
	// This statement locates current node: keep on current node. TODO: any better choice?

	auto cur_mutate_rule = mutate_rule();

	switch(cur_mutate_rule) {
	case 0:
	  if (stmts_cur_node.size() < LIMIT) stmts_cur_node.push_back(stmt);
	  
	  break;
	case 1:
	  if (stmts_cur_node.size() < LIMIT) stmts_cur_node.push_back(stmt);
	  if (stmts_cur_node.size() < LIMIT  && m_repeatable_insert_like_statements.size() > 0)
	    stmts_cur_node.push_back(m_repeatable_insert_like_statements[random() % m_repeatable_insert_like_statements.size()]);
	  
	  break;
	case 2:
	  break;
	case 3:
	  if (stmts_cur_node.size() < LIMIT  && m_repeatable_insert_like_statements.size() > 0)
	    stmts_cur_node.push_back(m_repeatable_insert_like_statements[random() % m_repeatable_insert_like_statements.size()]);
	  
	  break;
	}
      } else {
	// This statement never appears before at this node: ??? TODO?
	// current: not found? ignore.
	
	if (stmts_cur_node.size() < LIMIT) {
	  // stmts_cur_node.push_back(stmt);	  
	}
      }
    }

    if (child_mutate_result.empty()) {
      // // push_back an empty testcase, means do nothing on child.
      // child_mutate_result.push_back(vector<string>());

      // others?

      if (m_childs.empty() || random() & 1) {
	child_mutate_result.push_back(vector<string>());
      } else {
	m_childs[random() % m_childs.size()]->_mutate_testcase__reverse(testcase,
									child_mutate_result);
      }
    }
    
    // add statements on cur node to child results.
    // then we get cur node results.

    for (vector<string> & child_testcase : child_mutate_result) {
      // mutate reverse: need to insert reversely.
      
      child_testcase.insert(child_testcase.end(),
			    stmts_cur_node.rbegin(),
			    stmts_cur_node.rend());

      // then, push the statement of cur_node.
      
      child_testcase.push_back(this->get_statement());

      // now, it is already cur node result.
      // we push back to result. (std::move for performance)

      mutate_result_reversed.push_back(std::move(child_testcase));
    }
  }

  string StatusTreeNode::export_to_graphviz(bool is_root) const {
    string result;
    string self_edge_label;
      
    if (!is_root) {
      result += export_graphiv_edge(to_string((unsigned long) get_pa()),
				    to_string((unsigned long) this),
				    get_statement());
    }

    for (auto stmt : this->m_repeatable_insert_like_statements) {
      if (self_edge_label.length() < 10000) {
	// This is because of the limit of graphviz label string.
	// Label cannot be too long.
	// TODO: newline here?
	self_edge_label += stmt + "\n";
      }
    }

    result += export_graphiv_edge(to_string((unsigned long) this),
				  to_string((unsigned long) this),
				  self_edge_label);
      
    for (auto child : m_childs) {
      result += child->export_to_graphviz(false);
    }

    if (is_root) {
      result = "digraph G {\n" + result + "}\n";
    }

    return result;    
  }

  bool StatusTreeNode::extract_struct(const string & statements, string & result) {
    try {
      vector<IR*> irs;
      auto ast = parser(statements.c_str());

      if (ast == NULL) return false;

      ast->translate(irs);
      ast->deep_delete();

      if (irs.empty() || irs.back() == NULL) return false;
    
      auto ir = irs.back();
      g_mutator.extract_struct(ir);
      result = unionlines(splitlines(ir->to_string()));
      deep_delete(ir);

      return true;
    } catch(...) {
      return false;
    }
  }
  
  bool StatusTreeNode::locate_min() const {
    bool locate_to_pa;
    bool locate_to_cur;
    bool run_delete_like_statements;
    
    if (this->m_pa != NULL) {
      locate_to_pa = this->m_pa->locate_min();
    } else {
      locate_to_pa = reset_database();
    }
    
    locate_to_cur = run_one_statement(this->m_statement);

    run_delete_like_statements = true;

    for (const string & str : this->m_repeatable_delete_like_statements) {
      run_delete_like_statements &= this->run_one_statement(str);
    }

    return locate_to_pa && locate_to_cur && run_delete_like_statements;
  }

  bool StatusTreeNode::locate_max() const {
    bool locate_to_pa;
    bool locate_to_cur;
    bool run_insert_like_statements;
    
    if (this->m_pa != NULL) {
      locate_to_pa = this->m_pa->locate_max();
    } else {
      locate_to_pa = reset_database();
    }

    if (!locate_to_pa) { return false; }
    
    locate_to_cur = run_one_statement(this->m_statement);

    if (!locate_to_cur) { return false; }

    run_insert_like_statements = true;

    // TODO:
    // for root, there are too many stmts?
    // Any better choices?

    if (this->m_repeatable_insert_like_statements.size() < 100) {
      for (const string & str : this->m_repeatable_insert_like_statements) {
	this->run_one_statement(str);
      }
    }

    return true;
  }

  /************************************************************************/

  MysqlClient g_mysqlclient((char *)"localhost", (char *)"root", NULL);

  static vector<string> AFLStatusTreeNode::stmts_run;
  static vector<string> AFLStatusTreeNode::meaningful_testcase;
  
  bool AFLStatusTreeNode::locate() const {
    return locate_max();
  }

  bool AFLStatusTreeNode::validate_frame_without_run(const string & statement_frame,
						     string & statement_validated) const {
    vector<StatusTreeNode*> ancestors;
    string statements_appended = "";
    
    ancestors.push_back((StatusTreeNode*) this);
    while (ancestors.back()->get_pa() != NULL) {
      ancestors.push_back(ancestors.back()->get_pa());
    }
    
    std::reverse(ancestors.begin(), ancestors.end());
    
    for (auto u : ancestors) {
      // TODO: only add parserable statements here.
      auto ast = parser(u->get_statement());

      if (ast != NULL) {
	ast->deep_delete();
	statements_appended += u->get_statement();
      }
    }
    
    statements_appended += statement_frame;
    
    auto ast = parser(statements_appended);
    
    if (ast == NULL)          return false;
    
    try {
      vector<IR*> irs;
      ast->translate(irs);
      ast->deep_delete();
      
      if (irs.empty())        return false;
      if (irs.back() == NULL) return false;
      
      auto validate_result = g_mutator.validate(irs.back());
      
      statements_appended = irs.back()->to_string();
      
      // fprintf(stderr, "%s\n", statements_appended.c_str());
      
      deep_delete(irs.back());
      
      if (!validate_result)   return false;
    } catch (...) {
      return false;
    }

    auto statements_appended_split = splitlines(statements_appended);

    if (statements_appended_split.empty())
      return false;
    
    statement_validated = statements_appended_split.back();
        
    if (statement_validated.empty() || count(statement_validated.begin(), statement_validated.end(), ';') != 1) {
      return false;
    } else {
      return true;
    }
  }

  bool AFLStatusTreeNode::locate_stmts(string const stmts [], int & n, StatusTreeNode * & location) const {
    if (n == 0) {
      location = (StatusTreeNode *) this;
      return true;
    }

    string stmt = stmts[0];
    trim_string(stmt);

    auto child = this->locate_child_node(stmt);

    if (child != NULL) {
      return child->locate_stmts(stmts + 1, -- n, location);
    }

    if (this->locate_self_statement(stmt) != -1) {
      return this->locate_stmts(stmts + 1, -- n, location);      
    }

    location = (StatusTreeNode *) this;
    return true;
  }

  bool AFLStatusTreeNode::locate_stmts_as_possible(string const stmts [], int n, StatusTreeNode * & location) const {
    if (n == 0) {
      location = (StatusTreeNode *) this;
      return true;
    }
    
    string stmt = stmts[0];
    trim_string(stmt);

    auto child = this->locate_child_node(stmt);
    
    if (child != NULL) {
      return child->locate_stmts_as_possible(stmts + 1, n - 1, location);
    } else {
      return this->locate_stmts_as_possible(stmts + 1, n - 1, location);
    }
  }

  bool AFLStatusTreeNode::add_statement_frame(const string &statement_frame,
					      const StatusTreeNode * mutate_origin,
					      string &statement_validated,
					      StatusTreeNode *&node_inserted,
					      const function<void ()> &before_callback,
					      const function<void ()> &after_callback,
					      const function<bool ()> &remain_or_not_callback) {
    // Try to validate statement.
    if (!validate_frame_without_run(statement_frame, statement_validated)) { return false; }
    return add_statement(statement_validated, mutate_origin, node_inserted, before_callback, after_callback, remain_or_not_callback);
  }

  bool AFLStatusTreeNode::add_statement(const string &statement_validated,
				        StatusTreeNode * mutate_origin,
					StatusTreeNode *&node_inserted,
					const function<void ()> &before_callback,
					const function<void ()> &after_callback,
					const function<bool ()> &remain_or_not_callback) {
    // locate to current node first.
    const auto locate_result = locate();
    if (!locate_result) { return false; }

    // Try to run the statement.

    /**** start record for repeatable statements. ****/
    before_callback();
    
    // run statement at head.
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { return false; }
    
    // Run statement normally and satisifys the remaining condition.
    // Run the statement again. If still run statement normally, then we consider this statement repeatable.

    bool is_repeatable = true;
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { is_repeatable = false; }
    else {
      for (const auto str : this->m_repeatable_insert_like_statements) {
	if (!run_one_statement(str, [](){}, [](){})) { is_repeatable = false; }
      }
    }
    
    // run statement at tail.
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { is_repeatable = false; }
    
    if (is_repeatable) {
      // Run statement normally again: repeatable.
      
      // TODO: insert to which node? maybe insert into ancestor is a better choice.
      // TODO: insert to which type of vector?
      // TODO: insert to which position of the vector?
      
      /**** end record for repeatable statements. ****/
      after_callback();
      
      if (!remain_or_not_callback()) { return false; }
      
      node_inserted = this;
      _add_self_stmt(statement_validated);
      return true;
    } else {
      // Cannot run again: create a new node to represent a new status.
      
      auto locate_result = locate();
      if (!locate_result) { return false; }
      if (!run_one_statement(statement_validated, before_callback, after_callback)) { return false; }
      if (!remain_or_not_callback()) { return false; }

      node_inserted = locate_child_node(statement_validated);

      // If the node does not exist, we create a new one.
      
      if (node_inserted == NULL) {
	node_inserted = new AFLStatusTreeNode(statement_validated, this);
	_add_child_node(node_inserted);	
      }
      
      // TODO: use mutate origin?

      if (mutate_origin != NULL) {
	for (const auto str : mutate_origin->m_repeatable_insert_like_statements) {
	  string tmp;
	  StatusTreeNode * tmp_insert;
	  
	  node_inserted->add_statement_frame(str, NULL, tmp, tmp_insert, before_callback, after_callback, remain_or_not_callback);
	}

	for (const StatusTreeNode * origin_child : mutate_origin->m_childs) {
	  string tmp;
	  StatusTreeNode * tmp_insert;
	  
	  node_inserted->add_statement_frame(origin_child->get_statement(), origin_child, tmp, tmp_insert, before_callback, after_callback, remain_or_not_callback);
	}
      }
      
      return true;
    }
    
    // TODO: Handle 'mutate_origin'.

    assert(false);
  }  
  
  bool AFLStatusTreeNode::add_testcase(vector<string> const & testcase,
				       vector<string> & testcase_inserted) {
    locate();
    add_testcase__rec(testcase, testcase_inserted);
  }
  
  bool AFLStatusTreeNode::add_testcase__rec(vector<string> const & testcase,
					    vector<string> & testcase_inserted) {
    // TODO: bad performance here.

    if (testcase.empty()) {
      testcase_inserted.clear();
      return true;
    }
    
    string stmt = testcase.front();
    
    for (auto child : m_childs) {
      if (child->get_statement() == stmt) {
	if (run_one_statement(stmt, [](){}, [](){}) &&
	    child->add_testcase__rec(vector<string>(testcase.begin() + 1, testcase.end()),
				     testcase_inserted)) {
	  testcase_inserted.insert(testcase_inserted.begin(), stmt);
	  return true;
	} else {
	  return false;
	}
      }
    }
    
    for (auto cur_stmt: m_repeatable_insert_like_statements) {
      if (stmt == cur_stmt) {
	if (run_one_statement(stmt, [](){}, [](){}) &&
	    this->add_testcase__rec(vector<string>(testcase.begin() + 1, testcase.end()),
				    testcase_inserted)) {
	  testcase_inserted.insert(testcase_inserted.begin(), stmt);
	  return true;
	} else {
	  return false;
	}
      }
    }
    
    StatusTreeNode * tmp_node;
    string tmp_str;
    
    if (add_statement(stmt, NULL, tmp_node, []() {}, []() {}, []() { return true; })) {
      testcase_inserted = vector<string>({ stmt });
      return true;
    } else {
      return false;
    }
  }
    
  bool AFLStatusTreeNode::reset_database() const {
    stmts_run.clear();
    
    g_mysqlclient.__end_a_connect();
    g_mysqlclient.__start_a_connect();

    static int g_current_database_id;
    ++ g_current_database_id;
    
    string reset_statement = "UNLOCK TABLES; COMMIT; DROP DATABASE IF EXISTS walktreedatabase" +
      to_string(g_current_database_id - 1) +
      "; DROP DATABASE IF EXISTS walktreedatabase" +
      to_string(g_current_database_id) +
      "; CREATE DATABASE IF NOT EXISTS walktreedatabase" +
      to_string(g_current_database_id) +
      ";";

    string use_statement = "USE walktreedatabase" +
      to_string(g_current_database_id) +
      ";";

    g_mysqlclient.__execute_one_statement(reset_statement.c_str());
    auto result = g_mysqlclient.__execute_one_statement(use_statement.c_str());
    return result == kNormal;
  }

  bool AFLStatusTreeNode::run_one_statement(const string &statement,
					    const function<void ()> &before_callback,
					    const function<void ()> &after_callback) const {
    // fprintf(stderr, "[RUN ONE STATEMENT] %s\n", statement.c_str());
    
    if (statement.empty()) { /*fprintf(stderr, "EMPTY STATEMENT\n");*/ return true; }
    
    before_callback();
    auto result = g_mysqlclient.__execute_one_statement(statement.c_str());

    if (result == kNormal) {
      stmts_run.push_back(statement);
    }
    
    return result == kNormal? after_callback(), true : false;
  }

  StatusTreeNode * AFLStatusTreeNode::random_node_in_subtree() {
    if (m_childs.empty() || random() % 2 == 0) {
      // No child or random % 2 == 0: return self.

      return this;
    } else {
      // random choose a child.

      auto index = random() % m_childs.size();
      return m_childs[index]->random_node_in_subtree();
    }
  }

  bool FastAFLStatusTreeNode::locate() const {
    return locate_max();
    
    // bool locate_to_cur = locate_min();
    
    // if (!locate_to_cur) { return false; }

    // TODO: better choices ?
    
    // for (int i = 0; i < min(3, (int) m_repeatable_insert_like_statements.size()); ++ i) {
    //   auto index = random() % m_repeatable_insert_like_statements.size();
    //   auto str = m_repeatable_insert_like_statements[index];
    //   if (!run_one_statement(str, [](){}, [](){})) { return false; }
    // }
    
    // return true;
  }

  void FastAFLStatusTreeNode::get_not_repeatable_stmts(const vector<string> &stmts, vector<int> &repeatable_indexes) const {
    locate_min();
    repeatable_indexes.clear();
    
    int index = -1;
    int repeatable_stmts_count = 0;

    static const int repeat_limit = 100;
    
    for (const auto & stmt : stmts) {
      bool is_repeatable = true;

      ++ index;

      if (!run_one_statement(stmt, [](){}, [](){})) { continue; }
      // TODO
      if (!run_one_statement(stmt, [](){}, [](){})) { is_repeatable = false; }

      // TODO: stop condition ?
      if (is_repeatable) {
	++ repeatable_stmts_count;
      } else {
	repeatable_stmts_count = 0;
      }

      if (repeatable_stmts_count > repeat_limit) {
	break;
      }
      
      if (is_really_repeatable(stmt))               { is_repeatable = true; }
      if (is_really_not_repeatable(stmt))           { is_repeatable = false; }
      if (!is_repeatable)                           { repeatable_indexes.push_back(index); }

      if (!is_repeatable) {
	fprintf(stderr, "stmt: %s, is_repeatable: %d\n", stmt.c_str(), (int) is_repeatable);
      }
    }
  }
  
  void FastAFLStatusTreeNode::add_statements(const vector<string> &statements_validated,
					     StatusTreeNode *mutate_origin,
					     StatusTreeNode *&node_inserted,
					     const function<void ()> &before_callback,
					     const function<void ()> &after_callback,
					     const function<bool ()> &remain_or_not_callback) {
    const auto locate_result = locate();
    auto & u = node_inserted;
    
    if (!locate_result) { return false; }

    u = this;
    
    for (const auto & stmt : statements_validated) {
      bool is_repeatable = true;

      if (!run_one_statement(stmt, before_callback, after_callback)) { continue; }
      if (!run_one_statement(stmt, [](){}, [](){})) { is_repeatable = false; }
      if (is_really_repeatable(stmt))               { is_repeatable = true; }
      if (is_really_not_repeatable(stmt))           { is_repeatable = false; }

      // TODO: the skip condition?
      if (!remain_or_not_callback() && is_repeatable)                { continue; }
      
      if (is_repeatable) {
	u->_add_self_stmt(stmt);
      } else {
	u = u->locate_child_node(stmt);
	if (u == NULL) {
	  u = new FastAFLStatusTreeNode(stmt, u);
	  u->_add_child_node(u);
	}
      }
    }
  }
  
  bool FastAFLStatusTreeNode::add_statement(const string &statement_validated,
					    StatusTreeNode * mutate_origin,
					    StatusTreeNode *&node_inserted,
					    const function<void ()> &before_callback,
					    const function<void ()> &after_callback,
					    const function<bool ()> &remain_or_not_callback) {
    // TODO: enable? disable?
    // try insert into pa first.
    // if success, then return.

    // if (get_pa() != NULL && get_pa()->add_statement(statement_validated,
    // 						    mutate_origin,
    // 						    node_inserted,
    // 						    before_callback,
    // 						    after_callback,
    // 						    remain_or_not_callback)) {
    //   return true;
    // }

    // locate to current node first.
    const auto locate_result = locate();
    if (!locate_result) { return false; }

    // Try to run the statement.

    /**** start record for repeatable statements. ****/
    before_callback();
    
    // run statement at head.
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { return false; }
    
    // Run statement normally and satisifys the remaining condition.
    // Run the statement again. If still run statement normally, then we consider this statement repeatable.

    bool is_repeatable = true;
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { is_repeatable = false; }
    else {
      // TODO: is 10 a good number? any other choice?
      // TODO: as the statements be more and more, is there any idea to weight them?
      // TODO: enable? disable?

      // TODO: is running all statement a good choice?
      
      if (!m_repeatable_insert_like_statements.empty() && m_repeatable_insert_like_statements.size() < 100u) {
	for (const auto & stmt : m_repeatable_insert_like_statements) {
	  
	}
	
	/*
      	for (int i = 0; i < 10; ++ i) {
      	  auto index = random() % m_repeatable_insert_like_statements.size();
      	  auto str = m_repeatable_insert_like_statements[index];
	  auto run_result = run_one_statement(str, [](){}, [](){});

	  // TODO: this is for check repeatable.
	  // However, it cannot handle some statements.
	  // remove it.
      	  // if (!run_result) { is_repeatable = false; break; }
      	}
	*/
      }
    }
    
    // run statement at tail.
    
    if (!run_one_statement(statement_validated, [](){}, [](){})) { is_repeatable = false; }
    
    if (is_really_repeatable(statement_validated)) { is_repeatable = true; }
    if (is_really_not_repeatable(statement_validated)) { is_repeatable = false; }
    
    if (is_repeatable) {
      // Run statement normally again: repeatable.
      
      // TODO: insert to which node? maybe insert into ancestor is a better choice.
      // TODO: insert to which type of vector?
      // TODO: insert to which position of the vector?
      
      /**** end record for repeatable statements. ****/
      after_callback();
      
      if (!remain_or_not_callback()) { return false; }
      
      // TODO: Add it to meaningful testcase.
      
      meaningful_testcase.push_back(unionlines(stmts_run));
      
      node_inserted = this;
      _add_self_stmt(statement_validated);

      if (get_pa() != NULL && get_pa()->m_childs.size() > 1) {
	// TODO: delete it.
	// TODO: use mutate_origin.
	// assert(false);

#ifdef FAST_VERSION
      	while (true) {
      	  while (true) {
      	    mutate_origin = get_pa()->m_childs[random() % get_pa()->m_childs.size()];
      	    if (mutate_origin != this) {
      	      break;
      	    }
      	  }

      	  string tmp;
      	  StatusTreeNode * tmp_insert;	
	
      	  if (!mutate_origin->add_statement_frame(statement_validated,
      						 NULL,
      						 tmp,
      						 tmp_insert,
      						 before_callback,
      						 after_callback,
      						 remain_or_not_callback)) {
      	    // Cannot find anymore.
      	    break;
      	  }
      	}
#else

	for (auto u_child : get_pa()->m_childs) {
	  string tmp;
	  StatusTreeNode * tmp_insert;
	
	  u_child->add_statement_frame(statement_validated,
				       NULL,
				       tmp,
				       tmp_insert,
				       before_callback,
				       after_callback,
				       remain_or_not_callback);
	}
      
#endif
      }
      
      return true;
    } else {
      // Cannot run again: create a new node to represent a new status.
      
      auto locate_result = locate();
      if (!locate_result) { return false; }
      if (!run_one_statement(statement_validated, before_callback, after_callback)) { return false; }
      if (!remain_or_not_callback()) { return false; }
      
      meaningful_testcase.push_back(unionlines(stmts_run));
      
      node_inserted = locate_child_node(statement_validated);

      // If the node does not exist, we create a new one.
      
      if (node_inserted == NULL) {
	node_inserted = new FastAFLStatusTreeNode(statement_validated, this);
	_add_child_node(node_inserted);	
      }
      
      if (get_pa() != NULL && get_pa()->m_childs.size() > 1) {
      	// TODO: delete it.
      	// TODO: use mutate_origin.
      	// assert(false);

      	while (true) {
      	  mutate_origin = get_pa()->m_childs[random() % get_pa()->m_childs.size()];
      	  if (mutate_origin != this) {
      	    break;
      	  }
      	}

	// TODO: how about this?

      	for (int i = 0; i < 20; ++ i) {
      	  auto mutate2 = get_pa()->m_childs[random() % get_pa()->m_childs.size()];
      	  if (mutate2 != this &&
	      mutate2->m_childs.size() > mutate_origin->m_childs.size()) {
	    mutate_origin = mutate2;
      	  }
      	}	

      	for (const auto str : mutate_origin->m_repeatable_insert_like_statements) {
      	  string tmp;
      	  StatusTreeNode * tmp_insert;
	  
      	  if (!node_inserted->add_statement_frame(str, NULL, tmp, tmp_insert, before_callback, after_callback, remain_or_not_callback)) {
      	    break;
      	  }
      	}
	
      	for (const StatusTreeNode * origin_child : mutate_origin->m_childs) {
      	  string tmp;
      	  StatusTreeNode * tmp_insert;
	  
      	  if (!node_inserted->add_statement_frame(origin_child->get_statement(), origin_child, tmp, tmp_insert, before_callback, after_callback, remain_or_not_callback)) {
      	    break;
      	  }
      	}
      }
      
      return true;
    }
    
    // TODO: Handle 'mutate_origin'.

    assert(false);
  }

  bool FastAFLStatusTreeNode::is_really_repeatable(const string &stmt) {
    if (stmt.size() >= 6 &&
	(stmt.substr(0, 6) == "INSERT" ||
	 stmt.substr(0, 6) == "insert" ||
	 stmt.substr(0, 6) == "SELECT" ||
	 stmt.substr(0, 6) == "select")) {
      return true;
    } else {
      return false;
    }
  }

  bool FastAFLStatusTreeNode::is_really_not_repeatable(const string &stmt) {
    if (stmt.find("REPLACE") != string::npos || stmt.find("EXISTS") != string::npos) {
      return true;
    } else {
      return false;
    }
  }
}
