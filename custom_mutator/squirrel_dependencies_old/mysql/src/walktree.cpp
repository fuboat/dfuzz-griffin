#include "../include/walktree.h"
#include "../include/statement_type.h"

#include <cstdlib>
#include <cassert>
#include <stack>
#include <vector>

namespace WalkTree {
  using namespace std;

  unsigned g_current_database_id = 0;
  
  MysqlClient g_mysqlclient((char *)"localhost", (char *)"root", NULL);
  unsigned long long savepointCount = 0; // the counter for savepoint.
  vector<WalkTreeNode *> _walk_dfs_stack;
  FILE * f = fopen(LOG_FILE, "w");

  bool _Walk_EnterNode(WalkTreeNode * u,
		       vector<WalkTreeNode *> & dfs_stack,
		       const function<void()> & before_callback,
		       const function<void()> & after_callback) {
    dfs_stack.push_back(u);
    
    const string savepointName = "savepoint" + std::to_string((unsigned long) u);
    
    const auto create_savepoint_statement = "SAVEPOINT "  + savepointName;
    const auto node_statement = u->get_statement();

    if (node_statement.empty()) {
      // For empty statement, we do nothing and return true.
      return true;
    } else {
      fprintf(f, "CREATE SAVEPOINT: %s\n", create_savepoint_statement.c_str());
      fprintf(f, "NODE STATEMENT: %s\n", node_statement.c_str());
      fflush(f);

#ifndef USE_SAVEPOINT
      const auto create_savepoint_result = kNormal;
#else
      const auto create_savepoint_result = g_mysqlclient.__execute_one_statement(create_savepoint_statement.c_str());
#endif
      
      before_callback();
      auto node_statement_result = g_mysqlclient.__execute_one_statement(node_statement.c_str());

      bool exec_result = false;
      
      if (node_statement_result == kServerCrash) {
	// If crash: print all the statements on the path
	auto crash_f = fopen(CRASH_FILE, "a");

	for (auto node : dfs_stack) {
	  fprintf(crash_f, "%s\n", node->get_statement());
	}

	fprintf(crash_f, "\n");
	
	fclose(crash_f);
      }

      // TODO: modify temporarily. Final version should use real node_statement_result instead of kNormal.
      node_statement_result = kNormal;

      if (create_savepoint_result == kNormal && node_statement_result == kNormal) {
	// Only collect run status when the result is normal.
	after_callback();
	return true;
      } else {
	return false;
      }
    }

    assert(false);
  }

  bool _Walk_LeaveNode(WalkTreeNode * u, vector<WalkTreeNode *> & dfs_stack, bool strict) {
    const string savepointName = "savepoint" + std::to_string((unsigned long) u);

    const auto node_statement = u->get_statement();
    const auto rollback_statement = "ROLLBACK TO " + savepointName;
    const auto release_statement = "RELEASE SAVEPOINT " + savepointName;

    if (!node_statement.empty()) {
#ifndef USE_SAVEPOINT
      const auto rollback_savepoint_result = (int) kNormal + 1;
      const auto release_savepoint_result = (int) kNormal + 1;
#else
      const auto rollback_savepoint_result = g_mysqlclient.__execute_one_statement(rollback_statement.c_str());
      const auto release_savepoint_result = g_mysqlclient.__execute_one_statement(release_statement.c_str());
#endif
      
      if (rollback_savepoint_result != kNormal) {	
	// Rollback failed: need to rollback manually.
	// Enum previous statements and run.

	fprintf(f, "ROLLBACK MANUALLY\n");
	fflush(f);


	if (strict) {
	  reset_database();
	  
	  for (auto node : dfs_stack) {
	    if (node != u) {
	      g_mysqlclient.__execute_one_statement(node->get_statement().c_str());
	    }
	  }
	}
      } else {
	fprintf(f, "ROLLBACK: %s\n", rollback_statement.c_str());
	fprintf(f, "RELEASE: %s\n", release_statement.c_str());

	fflush(f);
      }
    }

    assert(dfs_stack.back() == u);
    dfs_stack.pop_back();

    return true;
  }
  
  void _WalkDfs(WalkTreeNode * u) {
    if (u == NULL) {
      return ;
    }

    _Walk_EnterNode(u, _walk_dfs_stack);    
    
    _WalkDfs(u->get_lc());
    _WalkDfs(u->get_rc());

    _Walk_LeaveNode(u, _walk_dfs_stack);
  }
  
  void WalkAll(WalkTreeNode * u) {
    reset_database();

    _walk_dfs_stack.clear();

    _WalkDfs(u);
  }

  StatementType getIRstatementType(IR * ir) {
    
    if (ir == NULL) {
      return sUnknown;
    } else {
      if (dataManipulationTypes.count(ir->type_)) {
	return sDataManipulation;
      } else if (dataDefinitionTypes.count(ir->type_)) {
	return sDataDefinition;
      } else if (implicitCommitTypes.count(ir->type_)) {
	return sImplicitCommit;
      } else {
	return sUnknown;
      }
    }
  }

  StatementType getIRsStatementType(const vector<IR*> & irs) {
    StatementType result = sUnknown;
    
    for (auto ir : irs) {
      auto current_type = getIRstatementType(ir);

      if ((int) current_type > (int) result)
	result = current_type;
    }

    return result;
  }
  
  StatementType getStatementType(const string & statement_or_frame) {
    if (statement_or_frame.empty()) { return sEmpty; }
    
    auto ast = parser(statement_or_frame);

    if (ast == NULL) { return sUnknown; }

    vector<IR*> irs;

    try {
      ast->translate(irs);
      ast->deep_delete();
      
      if (irs.empty())        { return sUnknown; }
      if (irs.back() == NULL) { return sUnknown; }

      auto result = getIRsStatementType(irs);
      
      deep_delete(irs.back());

      return result;
    } catch (...) {
      return sUnknown;
    }
  }

  IR * strToIR(const string & statement_or_frame) {
    if (statement_or_frame.empty()) { return NULL; }
    
    auto ast = parser(statement_or_frame);

    if (ast == NULL) { return NULL; }

    vector<IR*> irs;

    try {
      ast->translate(irs);
      ast->deep_delete();
      
      if (irs.empty())        { return NULL; }
      if (irs.back() == NULL) { return NULL; }

      return irs.back();
    } catch (...) {
      return NULL;
    }
  }

  void reset_database(void) {
#ifndef NOT_RECONNECT
    g_mysqlclient.__end_a_connect();
    g_mysqlclient.__start_a_connect();
#endif
    
    ++ g_current_database_id;
    
    string reset_statement = "UNLOCK TABLES; COMMIT; DROP DATABASE IF EXISTS walktreedatabase" +
      to_string(g_current_database_id - 1) +
      "; CREATE DATABASE IF NOT EXISTS walktreedatabase" +
      to_string(g_current_database_id) +
      "; USE walktreedatabase" +
      to_string(g_current_database_id) +
#ifndef USE_SAVEPOINT
      ";";
#else
      ";set @@autocommit=0";
#endif

    // Force remove the previous database. To avoid too many useless folders.
    
    string physics_rm_database_command = "rm -rf /usr/local/mysql/data/walktreedatabase" + to_string(g_current_database_id - 1); 
    
    // system(physics_rm_database_command.c_str());
    g_mysqlclient.__execute_one_statement(reset_statement.c_str());
  }

  bool Walker::mutate_cur_node_new(const string & new_statement_frame,
				   string & statement_validated,
				   WalkTreeNode * & node_mutated,
				   const function<void()> & before_callback,
				   const function<void()> & after_callback,
				   const function<bool()> & remain_or_not_callback) {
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

      if (!is_valid) {
	return false;
      } else {
	/************************* SPECIAL:    ****************************/
	// <del> These statements are for speed improvement. </del>
	// HINT: If use this improvement, it is almost impossible to mutate insert statement.
	// So I decided to disable it.
	
	/*
	
	{
	  auto cur_copy = old_node->simple_copy();
	
	  Walker tmp_walker(cur_copy);
	
	  cur_copy->set_statement(all_statement_until_cur + new_statement);

	  // Remove nodes which cannot be run correctly and cannot run out new cover.
	  // This may happen due to the changes of statements' dependencies.

	  bool is_tmp_root_useful = tmp_walker.cut_useless_node(before_callback, after_callback, remain_or_not_callback);

	  delete cur_copy;
	  
	  if (!is_tmp_root_useful) {
	    return false;
	  }
	}

	*/
	
	/************************** END SPECIAL. **************************/
	
	// Third, deep copy the subtree of cur,
	// and modify the copy's statements to all_statement_until_cur + new_statement_frame.
	// Then we get a good copy.
	// And replace the statement to ancestors' statements + new_statement.

	// TODO: this modification is temporary. deep_copy() should be the final version.
	auto cur_copy = old_node->deep_copy();
	// auto cur_copy = old_node->simple_copy();
	
	Walker tmp_walker(cur_copy);
	
	cur_copy->set_statement(all_statement_until_cur + new_statement);

	// Remove nodes which cannot be run correctly and cannot run out new cover.
	// This may happen due to the changes of statements' dependencies.

	bool is_tmp_root_useful = tmp_walker.cut_useless_node(before_callback, after_callback, remain_or_not_callback);

	// after cut operation, the state of database has changed.
	// so we need to reset it forcely.
	reset_to_cur_force();

	// HINT: because of the special code above, we should NOT check is_tmp_root_useful here, as it has been checked.
	// TODO: limit the statement type? check server alive?
	if (/* true */ is_tmp_root_useful /* && getStatementType(new_statement) != sUnknown */ && g_mysqlclient.check_server_alive()) {
	  // link the new copying tree to the origin tree.
	  // for the copying node cur, we do NOT need the acestors' statements anymore
	  // because it will be the children node of them.

	  cur_copy->set_statement(new_statement);

	  auto lc = new WalkTreeNode();
	  auto rc = cur_copy;

	  lc->set_type(m_cur->get_type());
	  rc->set_type(getStatementType(new_statement));

	  auto result1 = m_cur->add_lc(lc);
	  auto result2 = m_cur->add_rc(rc);

	  assert(result1);
	  assert(result2);

	  // move to rc, to keep m_cur a leaf node.

	  m_cur = m_cur->get_rc();

	  // set return value.
	  statement_validated = new_statement;
	  node_mutated = m_cur;

	  // record the trace_bits.
	  _Walk_EnterNode(m_cur, m_walk_path, before_callback, after_callback);

	  moveToLeftest();
	  
	  return true;
	} else {
	  // delete the copying tree.

	  cur_copy->deep_delete();
	  delete cur_copy;

	  return false;
	}
      }

      assert(false);    
  }
}
