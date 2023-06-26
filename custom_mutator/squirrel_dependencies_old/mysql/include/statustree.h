#include <string>
#include <vector>
#include <functional>
#include <map>
#include "../include/utils.h"
#include "../include/client.h"

namespace StatusTree {
  using namespace std;

  extern MysqlClient g_mysqlclient;
  
  class StatusTreeNode {
  public:
    virtual bool extract_struct(const string & statements, string & result);
    
    // Locate to current status with statements as few as possible.
    virtual bool locate_min() const final;
    
    // Locate to current status with statements as more as possible.
    virtual bool locate_max() const final;

    // Locate to current status.
    virtual bool locate() const = 0;

    // locate the state after running a series of stmts.
    // when one stmt does not exist in the status tree,
    // the locating process will stop, and set n as the count of the rest stmts, which are not running yet.
    // the variable 'location' means the location located by these statements.
    // If return false, It means syntax or semtics error occurs.
    virtual bool locate_stmts(string const stmts [], int & n, StatusTreeNode * & location) const = 0;
    virtual bool locate_stmts_as_possible(string const stmts [], int n, StatusTreeNode * & location) const = 0;

    // get statements not repeatable when running them from current node.
    virtual void get_not_repeatable_stmts(const vector<string> & stmts, vector<int> & repeatable_indexes) const = 0;
    
    // The interface for run one statement.
    // If return true, it means the statement was running correctly (kNormal).
    // 
    // With before_callback and after_callback,
    // you can customize the behavior before and after running the statement.
    // For example, recording the trace_bits array for AFL.
    virtual bool run_one_statement(string const & statement,
				   function<void()> const & before_callback = []() {},
				   function<void()> const & after_callback = []() {}) const = 0;
    
    // Reset the database.
    // (Or, locate to the empty status.)
    virtual bool reset_database() const = 0;

    // try to add a statement as this->child.
    // return true when adding successfully.
    //
    // If adding successfully:
    // 1. statement_validated means the final statement inserted;
    // 2. node_inserted means the node added.
    virtual bool add_statement_frame(string const & statement_frame,
				     StatusTreeNode const * mutate_origin,
				     string & statement_validated,
				     StatusTreeNode * & node_inserted,
				     function<void()> const & before_callback = []() {},
				     function<void()> const & after_callback = []() {},
				     function<bool()> const & remain_or_not_callback = []() { return true; }) = 0;
    
    // try to add a statement as this->child.
    // return true when adding successfully.
    virtual bool add_statement(string const & statement_validated,
			       StatusTreeNode * mutate_origin,
			       StatusTreeNode * & node_inserted,
			       function<void()> const & before_callback,
			       function<void()> const & after_callback,
			       function<bool()> const & remain_or_not_callback) = 0;

    virtual void add_statements(const vector<string> & statements_validated,
				StatusTreeNode * mutate_origin,
				StatusTreeNode * & node_inserted,
				const function<void()> & before_callback,
				const function<void()> & after_callback,
				const function<bool()> & remain_or_not_callback) = 0;
    
    // use the squirrel frame and previous statements of current nodes to validate the statement.
    virtual bool validate_frame_without_run(string const & statement_frame,
					    string & statement_validated) const = 0;

    // random a tree node.
    virtual StatusTreeNode * random_node_in_subtree() = 0;

    // Insert statement list.
    // Return the statement list inserted successfully.
    virtual bool add_testcase(vector<string> const & testcase,
			      vector<string> & testcase_inserted) = 0;

    // Insert statement list.
    // Return the statement list inserted successfully.
    // Will make sure already locate at this node.
    virtual bool add_testcase__rec(vector<string> const & testcase,
				   vector<string> & testcase_inserted) = 0;
    
    static string export_graphiv_edge(const string & S,
				      const string & T,
				      const string & label) {
      return "u" + S + " -> " + "u" + T + "[ label=\"" + label  + "\"];\n";
    }

    // This is a special function.
    // It can generate graphviz code to show the structor of the sub tree.
    virtual string export_to_graphviz(bool is_root = true) const;

    // return a series of testcases mutated from the initial testcase.
    void mutate_testcase(const vector<string> & testcase,
			 vector<vector<string> > & mutate_result) const;


    // return a series of testcases mutated from the initial testcase.
    // For performance, the statements order in mutate_result_reverse is reversed.
    void _mutate_testcase__reverse(const vector<string> & testcase,
				   vector<vector<string> > & mutate_result_reversed) const;
    
    // mark a testcase good. TODO.
    void mark_testcase_good(const string & testcase) {}

    // mark a testcase bad. TODO.
    void mark_testcase_bad(const string & testcase) {}

    // auto mark a test case. TODO.
    void mark_testcase_auto(const string & testcase) {}

    StatusTreeNode * locate_child_node(const string & statement) const;

    int locate_self_statement(const string & statement) const;

    void _add_child_node(StatusTreeNode * u);

    void _add_self_stmt(const string & statement);
    
    // get pa.
    StatusTreeNode * get_pa() const {
      return m_pa;
    }
    
    // get statement.
    string get_statement() const {
      return m_statement;
    }
    
    StatusTreeNode(string const & statement,
		   StatusTreeNode * pa):
      m_statement(statement),
      m_pa(pa) {
      trim_string(m_statement);
    }
    
    StatusTreeNode(StatusTreeNode const &) = delete;
    
    // The father node.
    // pa == NULL when *this is the root.
    StatusTreeNode * m_pa;
    
    // The statement of this node.
    string m_statement;
    
    // The following 3 vectors means the statements which can be run multiple times at this node.
    // (Or, we consider that these statements will not change the database status).
    // 1. insert-like statements
    vector<string> m_repeatable_insert_like_statements;
    // 2. update-like statements
    vector<string> m_repeatable_update_like_statements;
    // 3. delete-like statements
    vector<string> m_repeatable_delete_like_statements;
    
    // The child nodes of *this.
    vector<StatusTreeNode *> m_childs;

    map<string, StatusTreeNode *> stmt_to_child;
    
    map<string, int> stmt_to_self;
  };

  class AFLStatusTreeNode : public StatusTreeNode {
  public:
    virtual bool locate() const override;
    
    virtual bool reset_database() const override;

    virtual bool locate_stmts(string const stmts [], int & n, StatusTreeNode * & location) const override;
    virtual bool locate_stmts_as_possible(string const stmts [], int n, StatusTreeNode * & location) const override;
    virtual void get_not_repeatable_stmts(const vector<string> & stmts, vector<int> & repeatable_indexes) const override {}
    
    virtual bool run_one_statement(const string & statement,
				   const function<void()> & before_callback,
				   const function<void()> & after_callback) const override;

    virtual bool add_statement_frame(const string & statement_frame,
				     const StatusTreeNode * mutate_origin,
				     string & statement_validated,
				     StatusTreeNode * & node_inserted,
				     const function<void()> & before_callback,
				     const function<void()> & after_callback,
				     const function<bool()> & remain_or_not_callback) override;
    
    virtual bool validate_frame_without_run(const string & statement_frame,
					    string & statement_validated) const override;

    virtual bool add_statement(const string & statement_validated,
			       StatusTreeNode * mutate_origin,
			       StatusTreeNode * & node_inserted,
			       const function<void()> & before_callback,
			       const function<void()> & after_callback,
			       const function<bool()> & remain_or_not_callback) override;

    virtual void add_statements(const vector<string> & statements_validated,
				StatusTreeNode * mutate_origin,
				StatusTreeNode * & node_inserted,
				const function<void()> & before_callback,
				const function<void()> & after_callback,
				const function<bool()> & remain_or_not_callback) override {};    
    
    virtual bool add_testcase(vector<string> const & testcase,
			      vector<string> & testcase_inserted) override;

    virtual bool add_testcase__rec(vector<string> const & testcase,
				   vector<string> & testcase_inserted) override;
    
    virtual StatusTreeNode * random_node_in_subtree() override;

    void pop_meaningful_case(vector<string> & output) {
      output.clear();
      meaningful_testcase.swap(output);
    }
    
    AFLStatusTreeNode(const string & statement, StatusTreeNode * pa):
      StatusTreeNode(statement, pa) {}

    // The statements being run since the last reset database operation. (kNormal only)
    static vector<string> stmts_run;
    static vector<string> meaningful_testcase;
  };

  class FastAFLStatusTreeNode : public AFLStatusTreeNode {
  public:
    virtual bool locate() const override;
    
    virtual bool add_statement(const string & statement_validated,
			       StatusTreeNode * mutate_origin,
			       StatusTreeNode * & node_inserted,
			       const function<void()> & before_callback,
			       const function<void()> & after_callback,
			       const function<bool()> & remain_or_not_callback) override;

    virtual void get_not_repeatable_stmts(const vector<string> & stmts, vector<int> & repeatable_indexes) const override;
    
    // Some statement cannot be run twice, but it does not change the status.
    // For example, INSERT with primary key.
    // This function is to distinguish these statements.
    bool is_really_repeatable(const string & stmt);

    // Some statement can be run twice, but changes status actually.
    // For example, REPLACE or CREATE IF NOT EXISTS.
    // This function is to distinguish these statements.
    bool is_really_not_repeatable(const string & stmt);

    void add_statements(const vector<string> & statements_validated,
			StatusTreeNode * mutate_origin,
			StatusTreeNode * & node_inserted,
			const function<void()> & before_callback,
			const function<void()> & after_callback,
			const function<bool()> & remain_or_not_callback) override;
    
    
    FastAFLStatusTreeNode(const string & statement, StatusTreeNode * pa):
      AFLStatusTreeNode(statement, pa) {}    
  };
}
