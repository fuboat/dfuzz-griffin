// This is for mysql DBMS.

#include "../include/database_status.hh"
#include "../include/utils.h"
#include "mutator_utils.hh"

#include <fcntl.h>

#include <map>
#include <set>
#include <fstream>

#define MARIADB_SCRIPT   "/root/mariadb_scripts.sh"
#define MYSQLCLIENT      "/root/bin_original/usr/local/mysql/bin/mysql"


int system2(const char * command);

void run_mysqld_background(string mariadb_helper_scripts_path,
			   string datadir, string socket_file, string log_err_file,
			   string pid_file, string port_number, string username,
			   string password);

void run_mysql_command(string mysqlclient_path,
		       string sql, string host, string port_number,
		       string username, string password);

struct SqlancerGenerator {
  // program can get select statements from this file.
  ifstream m_mysql_select_statements_fstream;
  
  // the database name used by this generator.
  string m_database_name;

  // the database DDL and DML.
  string m_ddl_dml;
  
  // the current testcase.
  string stmt_cur;
  string testcase_cur;

  string id;
  string m_log_error_file_path;
  string m_pid_file_path;
  string m_general_log_file_path;
  string m_statement_file_path;
  string m_socket_file_path;
  string m_mysql_data_dir;
  string m_host;
  string m_port;

  // for trim.
  vector<string> stmts_to_trim;
  string stmts_trimmed;

  int total_step;

  string testcase_trimming;
  
  SqlancerGenerator() {

    do {
      id = std::to_string(random() % 30000 + 10000);
      
      m_log_error_file_path   = "/usr/local/mysql/data/mysql.err"	+ id;
      m_pid_file_path	      = "/usr/local/mysql/data/mysql.pid"	+ id;
      m_general_log_file_path = "/usr/local/mysql/data/mysql.log"	+ id;
      m_socket_file_path      = "/usr/local/mysql/data/mysql.socket"    + id;
      m_mysql_data_dir	      = "/usr/local/mysql/data/mysql.data"	+ id;
      m_statement_file_path   = "/usr/local/mysql/data/mysql.stmt"	+ id;
      m_host                  = "127.0.0.1";
      m_port                  = id;

      // If the file already exists, we need to try random again.

      cout << "random port..." << endl;
      cout.flush();
      
    } while (access(m_socket_file_path.data(), F_OK) == 0);
  }

  // This queue save stmts in history.
  // However, the count of stmts maybe to large.
  // we only store the last 100 stmts.
  deque<string> stmts_history;
  
  string & get_cur_statement() {
    return stmt_cur;
  }
  
  void to_next_statement() {
    if (!getline(m_mysql_select_statements_fstream, stmt_cur)) {
      m_mysql_select_statements_fstream.clear();
      if (!getline(m_mysql_select_statements_fstream, stmt_cur)) {
	stmt_cur = "";
      }
    }

    if (!stmt_cur.empty()) {
      stmts_history.push_back(stmt_cur);
    }

    if (stmts_history.size() > 100) {
      stmts_history.pop_front();
    }
  }

  void to_next_statement_sync() {
    while (!getline(m_mysql_select_statements_fstream, stmt_cur)) {
      m_mysql_select_statements_fstream.clear();      
    }

    stmts_history.push_back(stmt_cur);
  }

  bool check_dql() {
    if (stmts_history.size() < 10) return false;

    auto it = stmts_history.rbegin();
    
    for (int i = 0; i < 10; ++ i) {
      if (it->find("SELECT") != 0) {
	// not start with SELECT: not DQL.
	// return false.

	return false;
      }
      
      ++ it;
    }

    return true;
  }
  
  void to_next_dql() {
    // when there are 10 dql stmts,
    // we think the DQL part of sqlancer's output starts.

    bool refind = get_cur_statement().find("SELECT") != 0;
    
    to_next_statement();

    refind |= get_cur_statement().find("SELECT") != 0;

    if (refind) {
      int TRY_LIMIT = 200;

      // find DQL
      while (--TRY_LIMIT > 0 && !check_dql()) {
	to_next_statement();
      }

      if (TRY_LIMIT <= 0) {
	// Find DQL failed.
	// just return.

	return;
      }
      
      // set DDL and DML.

      auto it = stmts_history.rbegin();

      // First, find the last DQL.
      for (; it != stmts_history.rend(); ++ it) {
	if (it->find("SELECT") == string::npos) {
	  break;
	}
      }

      auto lst_dql = it;
      auto lst_ddl = it;

      // Second, find the last DDL/DML.
      // We think it starts with 'USE xxx' (exclude use statement).
      
      for (; lst_ddl != stmts_history.rend();  ++ lst_ddl)  {
	if (lst_ddl->find("USE") != string::npos) {
	  break;
	}
      }

      // Then, DDL/DML is reversed [lst_dql, lst_ddl)

      vector<string> ddl_dml_stmts(lst_dql, lst_ddl);

      std::reverse(ddl_dml_stmts.begin(), ddl_dml_stmts.end());

      m_ddl_dml = "";

      for (const auto & stmt : ddl_dml_stmts) {
	m_ddl_dml += stmt + "\n";
      }
    }
  }
};

struct SqlTrimmer {
  vector<string> stmts_to_trim;
  string stmts_trimmed;

  int total_step;

  string testcase_trimming;
};

struct StatusGraph {
  SqlTrimmer trimmer;
  SqlancerGenerator mysqld_instance;
  MysqlClient mysqlclient_instance = MysqlClient((char*) "127.0.0.1", 3306u, (char*) "root", (char*) NULL);

  set<string> history_testcases;
  
  map<DatabaseStatus, vector<DatabaseStatus> > outs_dest;
  map<DatabaseStatus, vector<map<string, string> > > outs_rename_pattern;
  map<DatabaseStatus, vector<string> > outs_trans_stmt;

  map<DatabaseStatus, vector<string> > self_circles;
  
  string cur_testcase;

  vector<string> testcase_split;

  void random_path(DatabaseStatus const & u,
		   vector<string> & testcase,
		   const int depth = 0) {

    if (depth > 10) return ;
    
    int count = 0;

    static const int LIMIT = 10;

    // random self circle

    for (int i = 0; i < LIMIT; ++ i) {
      int tot_choice = self_circles[u].size() + 1;
      int i_choice = random() % tot_choice;

      if (i_choice < self_circles[u].size()) {
	testcase.push_back(self_circles[u][i_choice]);
      }
    }
    
    // random out edge

    {
      int tot_choice = outs_dest[u].size() + 1;
      int i_choice = random() % tot_choice;

      if (outs_dest[u].size() != 0) {
	fprintf(stderr, "tot out choice = %d\n", (int) outs_dest[u].size());
      }
      
      if (i_choice == tot_choice - 1) {
	// End the path.
	return ;
      } else {
	// out edge.
	for (auto & stmt : testcase) {
	  for (const auto & p : outs_rename_pattern[u][i_choice]) {
	    replace_all(stmt, p.first, p.second);
	  }
	}
      
	cout << "random status size = " << u.tables.size()
	     << ", stmt = " << outs_trans_stmt[u][i_choice] << endl;
      
	testcase.push_back(outs_trans_stmt[u][i_choice]);
      
	random_path(outs_dest[u][i_choice], testcase, depth + 1);
      
	return ;
      }
    }
  }

  void random_path(vector<string> & testcase) {
    testcase.clear();

    for  (int i = 0; i < 10; ++ i) {
      random_path(DatabaseStatus(), testcase);
      if (!testcase.empty())
	break;
    }
  }
  
  void add_testcase(const string & testcase_str) {    
    if (history_testcases.count(testcase_str)) {
      return ;
    }
 
    auto f = fopen("/tmp/statusgraph", "a");
    fputs(testcase_str.c_str(), f);
    fclose(f);   

    history_testcases.insert(testcase_str);
    
    vector<string> testcase = splitlines(testcase_str);

    vector<vector<string> > normalize_results;
    vector<map<string, string> > field_maps;
    vector<DatabaseStatus> results_status;

    normalize_testcase(mysqlclient_instance,
		       testcase,
		       normalize_results,
		       field_maps,
		       results_status);

    for (int i = 0; i + 1 < results_status.size(); ++ i) {
      DatabaseStatus & cur_status = results_status[i];
      DatabaseStatus & nxt_status = results_status[i + 1];
      map<string, string> & field_map = field_maps[i + 1];
      string & transform_edge = normalize_results[i + 1][i];

      cout << "cur_status size = " << cur_status.tables.size() << endl;

      if (cur_status == nxt_status) {
	self_circles[cur_status].push_back(transform_edge);
      } else {
      
      // TODO: add to graph.

	outs_dest[cur_status].push_back(nxt_status);
	outs_rename_pattern[cur_status].push_back(field_map);
	outs_trans_stmt[cur_status].push_back(transform_edge);
      }
    }
  }
};

vector<string> splitTestcase(const string & testcase) {
  auto stmts = splitlines(testcase);
  
  for (int i = 1; i < stmts.size(); ++ i) {
    stmts[i] = stmts[i - 1] + "\n" + stmts[i];
  }
  
  return stmts;
}

extern "C" void *afl_custom_init(void *afl) {
  StatusGraph * graph = new StatusGraph;

  SqlancerGenerator * data = & graph->mysqld_instance;

  // start a mysqld instance.
  
  run_mysqld_background(MARIADB_SCRIPT, data->m_mysql_data_dir,
			data->m_socket_file_path,
			data->m_log_error_file_path,
			data->m_pid_file_path, data->m_port, "root", "");

  run_mysql_command(MYSQLCLIENT, "CREATE DATABASE fuck;", data->m_host, data->m_port, "root", "");
  
  // start a mysql client instance.

  graph->mysqlclient_instance = MysqlClient((char*) data->m_host.c_str(),
					    (unsigned int) std::stoi(data->m_port),
					    (char*) "root", (char*) NULL);
  
  return (void *) graph;
}

extern "C" unsigned int afl_custom_fuzz_count(StatusGraph * graph, const unsigned char *buf, size_t buf_size) {
  return 10u;
}

extern "C" size_t afl_custom_fuzz(StatusGraph *graph, uint8_t *buf, size_t buf_size,
				  uint8_t **out_buf, uint8_t *add_buf,
				  size_t add_buf_size,  // add_buf can be NULL
				  size_t max_size) {
  // TODO

  graph->add_testcase(string(string((char *) buf, buf_size).c_str()));
  
  if (!graph->testcase_split.empty()) {
    
    graph->cur_testcase = graph->testcase_split.back();
    graph->testcase_split.pop_back();
    
  } else {
    // try to write a generator here.
    
    vector<string> new_testcase;
    
    graph->random_path(new_testcase);
    graph->testcase_split = splitTestcase(unionlines(new_testcase));
    
    if (!graph->testcase_split.empty()) {
      graph->cur_testcase = graph->testcase_split.back();
      graph->testcase_split.pop_back();
    } else {
      graph->cur_testcase = "";
    }
  }

  fill_testcase(graph->cur_testcase);
  
  // graph->cur_testcase = "SELECT " + std::to_string(random()) + ";\n"  + graph->cur_testcase;  

  *out_buf = (uint8_t *) graph->cur_testcase.data();
  
  return graph->cur_testcase.size();
}

extern "C" void afl_custom_deinit(StatusGraph * graph) {
  delete graph;
}

// extern "C" int afl_custom_init_trim(StatusGraph *graph, unsigned char *buf,
//                                     size_t buf_size) {
//   SqlTrimmer *data = & graph->trimmer;

//   // init the trim stmts.

//   data->stmts_to_trim = splitlines(string((char*) buf, buf_size));
//   data->stmts_trimmed.clear();
//   data->total_step = data->stmts_to_trim.size();

//   return data->total_step;  
// }

// extern "C" size_t afl_custom_trim(StatusGraph *graph, unsigned char **out_buf) {
//   SqlTrimmer *data = & graph->trimmer;

//   if (data->stmts_to_trim.size() > 1) {
//     data->testcase_trimming = unionlines(vector<string>(data->stmts_to_trim.begin(),
// 							data->stmts_to_trim.end() - 1));
//   } else {
//     data->testcase_trimming = "";
//   }
  
//   data->testcase_trimming += data->stmts_trimmed;
  
//   *out_buf = (unsigned char *) data->testcase_trimming.data();
  
//   return data->testcase_trimming.size();  
// }

// extern "C" int afl_custom_post_trim(StatusGraph *graph, unsigned char success) {
//   SqlTrimmer *data = & graph->trimmer;

//   if (!success && data->stmts_to_trim.size() > 0)
//     data->stmts_trimmed = data->stmts_to_trim.back() + "\n" + data->stmts_trimmed;

//   if (data->stmts_to_trim.size() > 0)
//     data->stmts_to_trim.pop_back();

//   // When a trim success:
//   // Add the testcase to our graph.

//   // if (data->stmts_to_trim.size() == 0) {
//   //   graph->add_testcase(data->stmts_trimmed);
//   // }
  
//   return data->total_step - data->stmts_to_trim.size();  
// }


// Other functions.

int system2(const char * command) {
  cpu_set_t old_c;
  cpu_set_t new_c;

  CPU_ZERO(&new_c);
  CPU_SET(0, &new_c);
  
  sched_getaffinity(0, sizeof(old_c), &old_c);
  sched_setaffinity(0, sizeof(new_c), &new_c);

  int ret = system(command);

  sched_setaffinity(0, sizeof(old_c), &old_c);

  return ret;
}

void run_mysqld_background(string mariadb_helper_scripts_path,
			   string datadir, string socket_file, string log_err_file,
			   string pid_file, string port_number, string username,
			   string password) {
  
  string command = mariadb_helper_scripts_path + " " +
    "-d " + datadir      + " " +
    "-s " + socket_file  + " " +
    "-l " + log_err_file + " " +
    "-i " + pid_file     + " " +
    "-P " + port_number  + " " +
    "-u " + username     + " " +
    "-p " + password;

  system2(command.c_str());
}

void run_mysql_command(string mysqlclient_path,
		       string sql, string host, string port_number,
		       string username, string password) {

  string command = "echo \""    + sql + "\" | " +
    mysqlclient_path            + " " +
    "--user="     + username    + " " +
    "--password=" + password    + " " +
    "--host="     + host        + " " +
    "--port="     + port_number + " " +
    "--protocol=tcp";

  cerr << command << endl;
  
  system2(command.c_str());
}

int main() {
  // vector<string> testcase = {"CREATE TABLE v0 (v1 INT);",
  // 			     "INSERT INTO v0 VALUES (100);",
  // 			     "SELECT * FROM v0;",
  // 			     "SELECT v3 FROM v0;",
  // 			     "CREATE TABLE v3 (v2 INT);"};

  char const * testcase[] = {
		       R"FUCK(CREATE TABLE v0 (v1 INT);
INSERT INTO v0 VALUES (100);
SELECT * FROM v0;
SELECT v3 FROM v0;
CREATE TABLE v3 (v2 INT);)FUCK",
		       
		       R"FUCK(CREATE TABLE hhh (lalala INT UNIQUE);
INSERT INTO hhh VALUES (998244353);
SELECT * FROM hhh;
SELECT lalala FROM hhh;
CREATE TABLE xxxx (gagaga INT);)FUCK",

  };

  

  void * it = afl_custom_init(NULL);
  uint8_t * outbuf;

  for (int t = 0; t < 100; ++ t) {  
    for (int i = 0; i < 2; ++ i) {
      afl_custom_fuzz((StatusGraph*) it,
		      (uint8_t*) testcase[i], strlen(testcase[i]),
		      &outbuf,
		      NULL, 0,
		      10000);

      fprintf(stderr, "%s\n-----------\n", (char*) outbuf);
    }
  
  }

  afl_custom_deinit((StatusGraph*) it);
  
  return 0;
}
