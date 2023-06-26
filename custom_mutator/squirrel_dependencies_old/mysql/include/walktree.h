#ifndef __WALKTREE_H__
#define __WALKTREE_H__

#include <cstdio>
#include <cassert>
#include <stack>
#include <string>
#include <vector>
#include <sstream>
#include <functional>

#include <sanitizer/common_interface_defs.h>

// #define assert(x) if (!(x)) { __sanitizer_print_stack_trace(); exit(1); }

#include "../include/client.h"
#include "../include/ast.h"
#include "../include/mutate.h"

#define LOG_FILE          "/tmp/walktree.log"
#define STRUCT_FILE       "/tmp/walkstruct.log"
#define CRASH_FILE        "/tmp/crash.log"
#define FRAME_LOG_FILE    "/tmp/frame.log"
#define UNKNOWN_LOG_FILE  "/tmp/unknown.log"
#define REJECT_LOG_FILE   "/tmp/reject.log"

extern Mutator g_mutator;

namespace WalkTree {
  using namespace std;
  
  extern MysqlClient g_mysqlclient;
  extern unsigned long long savepointCount; // the counter for savepoint.
  extern const char * reset_statement;
  extern FILE * f;

  enum StatementType
    {
     sUnknown = 0,
     sDataManipulation = 1,
     sImplicitCommit = 2,
     sDataDefinition = 3,
     sEmpty = 4,
    };
  
  class WalkTreeNode {
  public:
    int get_leaf_count() {
      return leaf_count;
    }
    
    bool add_lc(WalkTreeNode * _lc) {
      if (lc == NULL && _lc != NULL) {
	lc = _lc;
	lc->pa = this;
	this->maintain_leaf_count();
	return true;
      } else {
	return false;
      }
    }

    bool add_rc(WalkTreeNode * _rc) {
      if (rc == NULL && _rc != NULL) {
	rc = _rc;
	rc->pa = this;
	this->maintain_leaf_count();
	return true;
      } else {
	return false;
      }      
    }

    void set_lc(WalkTreeNode * _lc) {
      // HINT: must free the previous lc manually.
      lc = _lc;
      if (lc != NULL) lc->pa = this;
      this->maintain_leaf_count();
    }

    void set_rc(WalkTreeNode * _rc) {
      // HINT: must free the previous rc manually.
      rc = _rc;
      if (rc != NULL) rc->pa = this;
      this->maintain_leaf_count();      
    }
    
    const string & get_statement() const {
      return m_statement;
    }
    
    void set_statement(const string & statement) {
      m_statement = statement;
    }

    WalkTreeNode * get_lc() const {
      return lc;
    }

    WalkTreeNode * get_rc() const {
      return rc;
    }

    WalkTreeNode * get_pa() const {
      return pa;
    }

    string to_string() const {
      string lc_str = lc? lc->to_string() : "";
      string rc_str = rc? rc->to_string() : "";

      return "(" + m_statement + " " + lc_str + " " + rc_str + " )";
    }

    StatementType get_type() const {
      return m_type;
    }

    void set_type(StatementType type) {
      // assert(type != sUnknown);
      m_type = type;
    }

    void deep_delete() {
      // HINT:
      // This function will free ALL node IN THE SUBTREE of the node,
      // EXCEPT the node ITSELF.

      if (lc != NULL) { lc->deep_delete(); delete lc; lc = NULL; }
      if (rc != NULL) { rc->deep_delete(); delete rc; rc = NULL; }
    }

    WalkTreeNode * deep_copy() {
      // This function will copy the whole substree.

      auto result = new WalkTreeNode(*this);

      result->pa = NULL;
      if (lc != NULL) { result->lc = lc->deep_copy(); result->lc->pa = result; }
      if (rc != NULL) { result->rc = rc->deep_copy(); result->rc->pa = result; }

      return result;
    }

    WalkTreeNode * simple_copy() {
      // This function will copy the node itself only.
      // The child nodes will be ignored.

      auto result = new WalkTreeNode();

      result->m_statement = m_statement;
      result->m_type = m_type;

      return result;
    }

    WalkTreeNode(): lc(NULL), rc(NULL), pa(NULL), m_statement(""), m_type(sEmpty), leaf_count(1/* the node itself is a leaf. */) {}
    
  private:
    void maintain_leaf_count() {
      int new_count = (lc == NULL && rc == NULL); // If itself is a leaf.

      if (lc != NULL) new_count += lc->leaf_count;
      if (rc != NULL) new_count += rc->leaf_count;

      if (new_count != leaf_count) {
	leaf_count = new_count;

	if (pa != NULL) pa->maintain_leaf_count();
      }
    }
    
    string m_statement;            // the statement this node keeps. If m_statement is empty, then do nothing.
    WalkTreeNode *lc, *rc;         // left child and right child.
    WalkTreeNode *pa;              // the father node.
    int leaf_count;
    StatementType m_type;          // the type of node: data definition, data mani, or implicit commit.
  };

  void _WalkDfs(WalkTreeNode * u);
  bool _Walk_EnterNode(WalkTreeNode * u,
		       vector<WalkTreeNode *> & dfs_stack,
		       const function<void()> & before_callback = [](){},
		       const function<void()> & after_callback = [](){}); // run relative statements when enter node u.
  bool _Walk_LeaveNode(WalkTreeNode * u, vector<WalkTreeNode *> & dfs_stack, bool strict = false); // run_relative statements when leave node u. If we need to rollback manually, we will use the statements in dfs_stack.
  void WalkAll(WalkTreeNode * u);
  StatementType getStatementType(const string & statement_or_frame);
  IR * strToIR(const string & statement);
  void reset_database();
  
  class WalkTreeDebugger {
  public:
    void AddStatement(const string & statement) {
      assert(current->get_lc() == NULL);
      assert(current->get_rc() == NULL);
      
      auto lc = new WalkTreeNode();
      auto rc = new WalkTreeNode();
      
      rc->set_statement(statement);
      
      current->add_lc(lc);
      current->add_rc(rc);
    }

    void GoLeft() {
      assert(current->get_lc());
      
      current = current->get_lc();
      
      root_path.push(current);
    }
    
    void GoRight() {
      assert(current->get_rc());
      
      current = current->get_rc();
      
      root_path.push(current);
    }
    
    void GoUp() {
      assert(root_path.top() == current);
      root_path.pop();
      assert(!root_path.empty());

      current = root_path.top();
    }

    void WalkTheTree() {
      WalkAll(root);
    }
    
    WalkTreeDebugger() {
      root = current = new WalkTreeNode();
      root_path.push(current);
    }

    WalkTreeNode * getRoot() {
      return root;
    }

  private:
    
    WalkTreeNode * current = NULL, * root = NULL;
    stack<WalkTreeNode*> root_path;
  };


  // This class can run to the next leaf node auto.
  class Walker {
    WalkTreeNode * m_cur; // the leaf node current staying.
    vector<WalkTreeNode *> m_walk_path;

  public:
    Walker(WalkTreeNode * root) {
      // walk to the min leaf.
      // keep go left.

      reset_database();
      // g_mysqlclient.__execute_one_statement(reset_statement);
      
      m_cur = root;
      _Walk_EnterNode(m_cur, m_walk_path);
      while (m_cur->get_lc()) {
	m_cur = m_cur->get_lc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }
    }

    bool validate_frame_without_run(const string & statement_frame,
				    string & statement_validated) {
      string statements_appended = "";

      for (auto u : m_walk_path) {
	statements_appended += u->get_statement();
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

	fprintf(stderr, "%s\n", statements_appended.c_str());
	
	deep_delete(irs.back());

	if (!validate_result)   return false;
      } catch (...) {
	return false;
      }
      
      string linestr_previous;
      stringstream stream(statements_appended);

      while (true) {
	string linestr;
	getline(stream, linestr);
	if (linestr.size() < 2) { // cur is empty string
	  statement_validated = linestr_previous;
	  break;
	}

	linestr_previous = linestr;
      }

      if (statement_validated.empty() || count(statement_validated.begin(), statement_validated.end(), ';') != 1) {
	return false;
      } else {
	return true;
      }
    }
    
    bool validate_frame(const string & statement_frame,
			string & statement_validated,
			
			const function<void()> & before_callback = [](){},
			const function<void()> & after_callback = [](){},
			const function<bool()> & remain_or_not_callback = []() { return true; }) {
      validate_frame_without_run(statement_frame, statement_validated);
      
      // Try to run this statement.
      // If it cannot run successfully, will return false.

      fprintf(f, "statement_validated = %s, size = %lu\n", statement_validated.c_str(), statement_validated.size());
      fflush(f);
      
      auto new_node_tmp = new WalkTreeNode();

      new_node_tmp->set_statement(statement_validated);

      auto enter_result = _Walk_EnterNode(new_node_tmp, m_walk_path, before_callback, after_callback);
      auto leave_result = _Walk_LeaveNode(new_node_tmp, m_walk_path);

      delete new_node_tmp;

      return enter_result && leave_result && remain_or_not_callback();
    }

    WalkTreeNode  * get_cur() const {
      return m_cur;
    }
    
    void trimCurrentNode(WalkTreeNode * & node_trimmed,
			 const function<void()> & before_callback = []() {},
			 const function<void()> & after_callback = [](){},
			 const function<bool()> & is_trim_ok = []() { return true; }) {
      // can only trim node m_cur.
      // it is because, if the node have many child, it is dificult to do the trim operation.

      // is_trim_ok: if the function return true, it means that the trim operation is ok;


      node_trimmed = m_cur;
      auto statement = m_cur->get_statement();

      assert(!statement.empty());
      
      while (true) {
	auto old_node = m_cur;
	auto new_node_tmp = m_cur->simple_copy();
	
	// check: the old node is not statement-empty.
	assert(old_node->get_pa()->get_rc() == old_node);
	
	toNodeWithoutCurStatement(); // remove the statement cur.

	{
	  string last_statement;
	  WalkTreeNode * tmp;

	  findClosestStatement(last_statement, tmp);

	  if (last_statement.empty()) {
	    // There are no more statements before cur statement:
	    // Just return.
	    return ;
	  }
	}

	toNodeWithoutCurStatement(); // remove statement again: because we are trying to trim, there we just try to remove one extra statement.

	auto is_kNormal = _Walk_EnterNode(new_node_tmp, m_walk_path, before_callback, after_callback);

	// TODO: check server alive?
	if (is_kNormal && is_trim_ok() && g_mysqlclient.check_server_alive()) {
	  // add this node.
	  
	  auto lc = new WalkTreeNode();
	  auto rc = new_node_tmp;

	  lc->set_type(m_cur->get_type());
	  
	  m_cur->add_lc(lc);
	  m_cur->add_rc(rc);

	  m_cur = node_trimmed = new_node_tmp;

	  // remove the old node.

	  auto old_node_pa_lc = old_node->get_pa()->get_lc();

	  old_node->get_pa()->set_lc(old_node_pa_lc->get_lc());
	  old_node->get_pa()->set_rc(old_node_pa_lc->get_rc());
	  
	  delete old_node;
	  delete old_node_pa_lc;
	} else {
	  _Walk_LeaveNode(new_node_tmp, m_walk_path);
	  delete new_node_tmp;
	  break;
	}
      }
    }
    
    bool addStatementFrame(const string & statement_frame,
			   string & statement_validated,
			   WalkTreeNode * & node_inserted,
			   const function<void()> & before_callback = [](){},
			   const function<void()> & after_callback = [](){},
			   const function<bool()> & remain_or_not_callback = []() { return true; }) {
      // before_callback: the help function for remain_or_not_callback. will call before running nodes' statements.
      // after_callback: the help function for remain_or_not_callback. will call after running nodes' statements.
      // remain_or_not_callback: check if to remain the statement_frame.
      
      static FILE * frame_f = fopen(FRAME_LOG_FILE, "w");
      static FILE * unknown_f = fopen(UNKNOWN_LOG_FILE, "w");
      static FILE * reject_f = fopen(REJECT_LOG_FILE, "w");

      fprintf(frame_f, "%s;\n", statement_frame.c_str());
      fflush(frame_f);
      
      // Check statement type.
      const auto current_type = m_cur->get_type();
      const auto add_type = getStatementType(statement_frame);

      // TODO: modify temporarily. final version should limit the type.
      /*
      if (add_type == sUnknown || ((int) add_type > (int) current_type)) {
	if (add_type == sUnknown) {
	  fprintf(unknown_f, "%s;\n", statement_frame.c_str());
	  fflush(unknown_f);
	} else {
	  fprintf(reject_f, "%s;\n", statement_frame.c_str());
	  fflush(reject_f);
	}
	
	return false;
      }
      */

      // If pass statement type check, then valid the statement_frame.
      // TODO: check server alive? 
      
      if (validate_frame(statement_frame, statement_validated, before_callback, after_callback, remain_or_not_callback) &&
	  g_mysqlclient.check_server_alive()) {
	assert(m_cur->get_lc() == NULL);
	assert(m_cur->get_rc() == NULL);

	auto lc = new WalkTreeNode();
	auto rc = new WalkTreeNode();

	lc->set_type(current_type);
	rc->set_type(add_type);
	
	rc->set_statement(statement_validated);
	
	m_cur->add_lc(lc);
	m_cur->add_rc(rc);

	node_inserted = rc;

	assert(node_inserted->get_statement() == statement_validated);
	
	// move to lc, to keep m_cur a leaf node.
	
	m_cur = m_cur->get_lc();
	
	_Walk_EnterNode(m_cur, m_walk_path);

	return true;
      } else {
	return false;
      }

      assert(false);
    }

    bool checkTypeLimit(StatementType typelimit) {
      return (int) m_cur->get_type() >= (int) typelimit;
    }

    void moveToLeftest() {
      // Keep moving to the left node, until lc == NULL.

      assert (!m_walk_path.empty() && m_cur == m_walk_path.back());
      
      while (m_cur->get_lc() != NULL) {
	m_cur = m_cur->get_lc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }
    }
    
    bool toAncience(StatementType typelimit) {
      // This is a special function.
      // the aim is to rollback the last no-empty statement on the path root -> m_cur.
			  

      while (true) {
	_Walk_LeaveNode(m_cur, m_walk_path, false);

	if (m_walk_path.empty()) {
	  // is empty now: no ancience.
	  // reset all.
	  // no more statements.
	  // it is ok for any statement.
	  
	  reset_database();
	  // g_mysqlclient.__execute_one_statement(reset_statement);

	  break;
	}

	if (m_cur == m_walk_path.back()->get_rc() && (int) m_walk_path.back()->get_type() >= (int) typelimit) {
	  // If we leave rc, it means we rollback an statement already.
	  // If current node_type satisifys the statementTypeLimit,
	  // We can return.
	  // But we should walk to the leftest node.

	  m_cur = m_walk_path.back()->get_lc();

	  break;
	}
	
	m_cur = m_walk_path.back();
      }

      reset_to_cur_force();
      
      bool reach_root = m_walk_path.empty();

      _Walk_EnterNode(m_cur, m_walk_path);
      while (m_cur->get_lc()) {
	m_cur = m_cur->get_lc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }

      return !reach_root;
    }

    void print() {
      auto struct_string = m_walk_path.front()->to_string();
      auto struct_f = fopen(STRUCT_FILE, "w");
      fprintf(struct_f, "%s", struct_string.c_str());
      fclose(struct_f);      
    }

    void reset_to_cur_force() {
      reset_database();
      // g_mysqlclient.__execute_one_statement(reset_statement);
      for (auto node : m_walk_path) {
	g_mysqlclient.__execute_one_statement(node->get_statement().c_str());
      }
    }

    void reset_to_root_force() {
      m_walk_path = vector<WalkTreeNode*>({ m_walk_path[0] });
      reset_to_cur_force();
    }

    void random_a_node() {
      // First, walk to root.

      m_cur = m_walk_path.front();
      m_walk_path.clear();
      m_walk_path.push_back(m_cur);
      reset_to_cur_force();

      // Second, keep walking down. Random to left or right.

      while (m_cur->get_lc() && m_cur->get_rc()) {
	int random_v = random() % m_cur->get_leaf_count();
	
	m_cur = random_v < m_cur->get_lc()->get_leaf_count() ? m_cur->get_lc() : m_cur->get_rc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }
    }

    string get_statements_until_cur() {
      string result;

      for (auto u : m_walk_path) {
	result.append(u->get_statement());
      }

      return result;
    }

    bool visitNode(WalkTreeNode * u,
		   const function<void()> & before_callback = [](){},
		   const function<void()> & after_callback = [](){}) {
      vector<WalkTreeNode*> u_to_root_path;

      WalkTreeNode * v = u;
      while (v->get_pa() != NULL) {
	v = v->get_pa();
	u_to_root_path.push_back(v);
      }

      reverse(u_to_root_path.begin(), u_to_root_path.end());

      if (u_to_root_path.front() != m_walk_path.front()) {
	// If the root is not the same as the root of m_cur,
	// then do nothing and return.

	return false;
      } else {
	m_walk_path = u_to_root_path;
	m_cur = m_walk_path.back();

	reset_to_cur_force();

	m_cur = u;

	_Walk_EnterNode(m_cur, m_walk_path, before_callback, after_callback);

	moveToLeftest();
	
	return true;
      }

      assert(false);
    }
    
    bool toPrevious() {
      while (true) {
	_Walk_LeaveNode(m_cur, m_walk_path, false);
	if (m_walk_path.empty()) {
	  // Walk all node already.
	  // Goto the first leaf.

	  reset_database();
	  // g_mysqlclient.__execute_one_statement(reset_statement);
	  
	  _Walk_EnterNode(m_cur, m_walk_path);
	  while (m_cur->get_rc()) {
	    m_cur = m_cur->get_rc();
	    _Walk_EnterNode(m_cur, m_walk_path);
	  }
	  
	  return false;
	}

	if (m_walk_path.back()->get_rc() == m_cur)  {
	  // walk to right and break, to find next.

	  reset_to_cur_force();
	  m_cur = m_walk_path.back()->get_lc();
	  _Walk_EnterNode(m_cur, m_walk_path);
	  break;
	} else {
	  // otherwise, walk to up.
	  
	  m_cur = m_walk_path.back();
	}
      }

      while (m_cur->get_rc()) {
	m_cur = m_cur->get_rc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }

      return true;      
    }
    
    bool toNext() {
      // auto struct_string = m_walk_path.front()->to_string();
      // auto struct_f = fopen(STRUCT_FILE, "w");
      // fprintf(struct_f, "%s", struct_string.c_str());
      // fclose(struct_f);
      
      while (true) {
	_Walk_LeaveNode(m_cur, m_walk_path, false);
	if (m_walk_path.empty()) {
	  // Walk all node already.
	  // Goto the first leaf.

	  reset_database();
	  // g_mysqlclient.__execute_one_statement(reset_statement);
	  
	  _Walk_EnterNode(m_cur, m_walk_path);
	  while (m_cur->get_lc()) {
	    m_cur = m_cur->get_lc();
	    _Walk_EnterNode(m_cur, m_walk_path);
	  }
	  
	  return false;
	}

	if (m_walk_path.back()->get_lc() == m_cur)  {
	  // walk to right and break, to find next.

	  reset_to_cur_force();
	  m_cur = m_walk_path.back()->get_rc();
	  _Walk_EnterNode(m_cur, m_walk_path);
	  break;
	} else {
	  // otherwise, walk to up.
	  
	  m_cur = m_walk_path.back();
	}
      }

      while (m_cur->get_lc()) {
	m_cur = m_cur->get_lc();
	_Walk_EnterNode(m_cur, m_walk_path);
      }

      return true;
    }

    string to_string() {
      return m_walk_path.front()->to_string();
    }
    
    bool cut_useless_node(const function<void()> & before_callback = []() {},
			  const function<void()> & after_callback = []() {},
			  const function<bool()> & remain_or_not_callback = []() { return true; }) {

      // this option will reset the status.
      // clean nodes whose running results are not kNormal.
      // clean: will free as well.

      // 'cause we CANNOT free root, the result of root will return by this call.
      // the caller to decide if to free this root node.

      while (!m_walk_path.empty()) {
	m_cur = m_walk_path.back();
	_Walk_LeaveNode(m_cur, m_walk_path);
      }

      // now, m_cur == root.
      
      reset_to_cur_force();

      assert(m_walk_path.empty());
      
      bool is_root_normal = _cut_dfs(m_cur, before_callback, after_callback, remain_or_not_callback);

      // Maintain the status of the tree.
      _Walk_EnterNode(m_cur, m_walk_path);
      moveToLeftest();

      return is_root_normal;
    }
    
    void dfs_all_and_collect(const function<void()> & before_callback = []() {},
			     const function<void()> & after_callback = []() {}) {
      // this option will reset the status.
      // run all statement one by one with callback function.

      while (!m_walk_path.empty()) {
	m_cur = m_walk_path.back();
	_Walk_LeaveNode(m_cur, m_walk_path);
      }

      // now, m_cur == root.
      
      reset_to_cur_force();

      assert(m_walk_path.empty());
      
      _collect_dfs(m_cur, before_callback, after_callback);

      // Maintain the status of the tree.
      _Walk_EnterNode(m_cur, m_walk_path);
      moveToLeftest();
    }

    void findClosestStatement(string & statement, WalkTreeNode * & node) {
      // find the node holding the last statement.

      for (auto it = m_walk_path.rbegin(); it != m_walk_path.rend(); ++ it) {
	auto u = *it;
	if (!(u->get_statement().empty())) {
	  node = u;
	  statement = u->get_statement();
	  return ;
	}
      }

      statement = "";
      node = m_walk_path[0];
    }

    void toNodeWithoutCurStatement() {
      WalkTreeNode * u;
      string statement;

      findClosestStatement(statement, u);

      while (m_cur != u) {
	_Walk_LeaveNode(m_cur, m_walk_path, false);
	m_cur = m_walk_path.back();
      }

      if (m_walk_path.size() > 1) {
	// not root
	
	_Walk_LeaveNode(m_cur, m_walk_path, true);
	m_cur = m_walk_path.back();
      } else {
	// root

	reset_to_cur_force();
      }

      moveToLeftest();
    }

    bool mutate_cur_node_new(const string & new_statement_frame,
			     string & statement_validated,
			     WalkTreeNode * & node_mutated,
			     const function<void()> & before_callback = []() {},
			     const function<void()> & after_callback = []() {},
			     const function<bool()> & remain_or_not_callback = []() { return true; });
    
    void mutate_cur_node(const string & new_statement_frame,
			 const function<void()> & before_callback = []() {},
			 const function<void()> & after_callback = []() {},
			 const function<bool()> & remain_or_not_callback = []() { return true; }) {
      // HINT: we only support to mutate the node cur.
      // before_callback: the help function for remain_or_not_callback. will call before running nodes' statements.
      // after_callback: the help function for remain_or_not_callback. will call after running nodes' statements.
      // remain_or_not_callback: check if to remain this mutate.

      // First, collect all statements of the ancestors of cur node.
      // Put these statements into one node to represident the nodes' all ancestors.

      string closest_statement;
      WalkTreeNode * old_node;
      findClosestStatement(closest_statement, old_node);
      toNodeWithoutCurStatement();
      
      string all_statement_until_cur = "";
      
      for (auto node : m_walk_path) {
	all_statement_until_cur.append(node->get_statement().c_str());
      }

      auto node_like_all_ancestors = new WalkTreeNode();
      
      node_like_all_ancestors->set_statement(all_statement_until_cur);
            
      // Second, cause we only have a statement frame, we need to validate it before mutating.

      string new_statement;
      Walker tmp(node_like_all_ancestors);
      fprintf(stderr, "IS valid\n");
      bool is_valid = tmp.validate_frame_without_run(new_statement_frame, new_statement);
      delete node_like_all_ancestors;

      if (is_valid) {

	// Third, deep copy the subtree of cur,
	// and modify the copy's statements to all_statement_until_cur + new_statement_frame.
	// Then we get a good copy.
	// And replace the statement to ancestors' statements + new_statement.
      
	auto cur_copy = old_node->deep_copy();
	
	Walker tmp_walker(cur_copy);
	
	cur_copy->set_statement(all_statement_until_cur + new_statement);

	// Remove nodes which cannot be run correctly.
	// This may happen due to the changes of statements' dependencies.

	bool is_tmp_root_normal = tmp_walker.cut_useless_node();
	
	// Then, run statements one by one in this new subtree.
	// Use the callback funcion to collect some necessary information
	// in order to decide if keep the mutation or not.
	// For example: coverage (for AFL, trace_bits).

	tmp_walker.dfs_all_and_collect(before_callback, after_callback);

	// use callback to check if to remain or not.
	// TODO: check server alive?

	if (is_tmp_root_normal && remain_or_not_callback() && g_mysqlclient.check_server_alive()) {
	  // link the new copying tree to the origin tree.
	  // for the copying node cur, we do NOT need the acestors' statements anymore
	  // because it will be the children node of them.

	  cur_copy->set_statement(new_statement);

	  auto lc = new WalkTreeNode();
	  auto rc = cur_copy;

	  lc->set_type(m_cur->get_type());
	  rc->set_type(getStatementType(new_statement));

	  m_cur->add_lc(lc);
	  m_cur->add_rc(rc);

	  // move to rc, to keep m_cur a leaf node.

	  m_cur = m_cur->get_lc();

	  _Walk_EnterNode(m_cur, m_walk_path);
	} else {
	  // delete the copying tree.

	  cur_copy->deep_delete();
	  delete cur_copy;
	}
      }
    }

  private:
    void _collect_dfs(WalkTreeNode * u,
		      const function<void()> & before_callback = []() {},
		      const function<void()> & after_callback = []() {}) {
      if (u == NULL) {
	return ;
      }

      _Walk_EnterNode(u, m_walk_path, before_callback, after_callback);

      _collect_dfs(u->get_lc(), before_callback, after_callback);
      _collect_dfs(u->get_rc(), before_callback, after_callback);
      
      _Walk_LeaveNode(u, m_walk_path, true);
    }
    
    bool _cut_dfs(WalkTreeNode * u,
		  const function<void()> & before_callback = []() {},
		  const function<void()> & after_callback = []() {},
		  const function<bool()> & remain_or_not_callback = []() { return true; }) {
      // return : if to remain the node / if useful.
      // call this funcion from root node.
      // clean the m_walk_path.
      
      if (u == NULL) {
	return false;
      }

      bool is_kNormal = _Walk_EnterNode(u, m_walk_path);
      bool is_cur_useful = remain_or_not_callback();
      bool is_lc_useful = false;
      bool is_rc_useful = false;

      // HINT: the condition (is_kNormal && is_cur_useful) is for speed performance.
      // If we continue the steps above easily, the program will be very slow.
      // We only choose the statements that have the most possibility covering new node.
      // TODO: adjust the random value.
      if (is_kNormal && (u->get_statement().empty() || is_cur_useful || random() % 2 == 0)) {
	is_lc_useful = _cut_dfs(u->get_lc(), before_callback, after_callback, remain_or_not_callback);
	is_rc_useful = _cut_dfs(u->get_rc(), before_callback, after_callback, remain_or_not_callback);

	if (!is_rc_useful && u->get_rc() != NULL) {
	  // If rc is useless: remove rc node.
	  // rc is NOT null, as well as lc. Or the call above will return true, which means this branch will be ignored.
	  
	  // to keep the shape of the tree,
	  // we set (u->lc, u->rc) = (u->lc->lc, u->lc->rc).

	  auto old_lc = u->get_lc();
	  auto old_rc = u->get_rc();
	  
	  u->set_lc(old_lc->get_lc());
	  u->set_rc(old_lc->get_rc());

	  assert(old_lc->get_pa()->get_lc() != old_lc);
	  assert(old_rc->get_pa()->get_rc() != old_rc);
	  
	  delete old_lc;
	  old_rc->deep_delete(); // the whole right subtree is useless, deep delete the subtree of old_rc except old_rc itself.
	  delete old_rc;         // delete old_rc.
	}
      }
      
      _Walk_LeaveNode(u, m_walk_path, true);
      
      // If the node itself is not useful, but the node in the subtree is useful, we also need to remain it to keep the nodes in the subtree still a part of the whole tree.

      // fprintf(stderr, "%d %d %d\n", is_cur_useful, is_lc_useful, is_rc_useful);
      
      return is_kNormal && (is_cur_useful || is_lc_useful || is_rc_useful);
    }

    // void import_statements(vector<string> statements) {
    //   // Insert a serious of statements into the walktree.
    //   // Ingore statements whose results are not "kNormal".
      
    //   // First, force goto root.
    // }
  };
}

#endif
