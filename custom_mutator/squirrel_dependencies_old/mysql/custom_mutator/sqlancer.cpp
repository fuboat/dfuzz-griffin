#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sched.h>
#include <unistd.h>
#include <fcntl.h>

#include <fstream>
#include <iostream>
#include <thread>
#include <algorithm>
#include <vector>
#include <deque>

#include "../include/utils.h"
#include "mutator_utils.hh"

using namespace std;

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

pid_t system2(const char * command, int * infp, int * outfp)
{
    int p_stdin[2];
    int p_stdout[2];
    pid_t pid;

    if (pipe(p_stdin) == -1)
        return -1;

    if (pipe(p_stdout) == -1) {
        close(p_stdin[0]);
        close(p_stdin[1]);
        return -1;
    }

    pid = fork();

    if (pid < 0) {
        close(p_stdin[0]);
        close(p_stdin[1]);
        close(p_stdout[0]);
        close(p_stdout[1]);
        return pid;
    } else if (pid == 0) {
        close(p_stdin[1]);
        dup2(p_stdin[0], 0);
        close(p_stdout[0]);
        dup2(p_stdout[1], 1);
        dup2(open("/dev/null", O_RDONLY), 2);
        /// Close all other descriptors for the safety sake.
        for (int i = 3; i < 4096; ++i)
            close(i);

	cpu_set_t c;

	CPU_ZERO(&c);
	CPU_SET(0, &c);

	if (sched_setaffinity(0, sizeof(c), &c))
	  exit(1);
  
        setsid();
        execl("/bin/sh", "sh", "-c", command, NULL);
        _exit(1);
    }

    close(p_stdin[0]);
    close(p_stdout[1]);

    if (infp == NULL) {
        close(p_stdin[1]);
    } else {
        *infp = p_stdin[1];
    }

    if (outfp == NULL) {
        close(p_stdout[0]);
    } else {
        *outfp = p_stdout[0];
    }

    return pid;
}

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

#define MARIADB_SCRIPT   "/root/mariadb_scripts.sh"
#define SQLANCER_PATH    "/root/sqlancer/target/sqlancer-1.1.0.jar"
#define MYSQLCLIENT      "/root/bin_original/usr/local/mysql/bin/mysql"
#define LOG_TO_STATEMENT "/root/log_to_statement"

void wait_file_exist(string filename) {
  while (access(filename.data(), F_OK) != 0) {
    cout << "waiting file: " << filename << endl;
    cout.flush();
    sleep(1);
  }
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

void run_sqlancer_background(string sqlancer_path, string host, string port,
			     string username, string password, string seed) {
  
  string command = "java -jar " + sqlancer_path + " " +
    "--host=" + host         + " " +
    "--port=" + port         + " " +
    "--username=" + username + " " +
    "--password=" + password + " " +
    "--random-seed=" + seed  + " " +
    "--random-string-generation=NUMERIC --num-threads=1 --max-num-inserts=100 --max-expression-depth=20 --num-tries=1000 --num-queries=100000 mariadb &";
  
  system2(command.c_str());
}

void run_sqlancer_foreground(string sqlancer_path, string host, string port,
			     string username, string password, string seed) {
  
  string command = "java -jar " + sqlancer_path + " " +
    "--host=" + host         + " " +
    "--port=" + port         + " " +
    "--username=" + username + " " +
    "--password=" + password + " " +
    "--random-seed=" + seed  + " " +
    "--random-string-generation=NUMERIC --num-threads=1 --max-num-inserts=100 --max-expression-depth=20 --num-tries=1000 --num-queries=100000 mariadb";
  
  system2(command.c_str());
}

extern "C" void * afl_custom_init(void * afl, unsigned int seed) {
  
  SqlancerGenerator * data = new SqlancerGenerator();
  // TODO
  // return (void *) data;
  
  // start mysqld
  
  run_mysqld_background(MARIADB_SCRIPT, data->m_mysql_data_dir,
			data->m_socket_file_path,
			data->m_log_error_file_path,
			data->m_pid_file_path, data->m_port, "root", "");

  // clean the log   file
  // clean the stmts file
  remove(data->m_general_log_file_path.c_str());
  remove(data->m_statement_file_path.c_str());  
  
  // open the log mode
  run_mysql_command(MYSQLCLIENT, "SET global log_output = 'FILE';"
		    "SET global general_log = 1;"
		    "SET global general_log_file = '" +
		    data->m_general_log_file_path +
		    "';",
		    data->m_host, data->m_port, "root", "");  
  
  // start sqlancer
  run_sqlancer_background(SQLANCER_PATH, data->m_host, data->m_port,
			  "root", "", to_string(seed));
  
  wait_file_exist(data->m_general_log_file_path);
  
  // convert log file to SQL statements
  system((LOG_TO_STATEMENT" " + data->m_general_log_file_path + " " + data->m_statement_file_path + " &").c_str());

  // waiting file data->m_statement_file_path

  wait_file_exist(data->m_statement_file_path);
  
  // read statements from this file while fuzzing
  data->m_mysql_select_statements_fstream.open(data->m_statement_file_path);
  
  return (void *) data;
}

extern "C" unsigned int afl_custom_fuzz_count(SqlancerGenerator *data,
					      const unsigned char *buf, size_t buf_size) {
  // TODO

  // Which number is the best choice?
  
  return 300u;
}

extern "C" size_t afl_custom_fuzz(SqlancerGenerator *data, uint8_t *buf, size_t buf_size,
				  uint8_t **out_buf, uint8_t *add_buf,
				  size_t add_buf_size,  // add_buf can be NULL
				  size_t max_size) {
  // we only consider DQL.
  data->to_next_dql();
  
  // empty: no more stmt in the sqlancer instance.
  // just return the original data.
  
  if (data->get_cur_statement().empty()) {
    
    *out_buf = buf;
    
    return buf_size;
  } else {
    data->testcase_cur = data->m_ddl_dml + data->get_cur_statement() + "\n";
    fill_testcase(data->testcase_cur);
    
    *out_buf = (unsigned char *) data->testcase_cur.data();
    
    return data->testcase_cur.size();
    
    // *out_buf = (uint8_t*) data->get_cur_statement().data();
    
    // return data->get_cur_statement().size();
  }  
}

/*
extern "C" int afl_custom_init_trim(SqlancerGenerator *data, unsigned char *buf, size_t buf_size) {
  // init the trim stmts.

  data->stmts_to_trim = splitlines(string((char*) buf, buf_size));
  data->stmts_trimmed.clear();
  data->total_step = data->stmts_to_trim.size();

  return data->total_step;
}

extern "C" size_t afl_custom_trim(SqlancerGenerator *data, unsigned char **out_buf) {
  if (data->stmts_to_trim.size() > 1) {
    data->testcase_trimming = unionlines(vector<string>(data->stmts_to_trim.begin(),
							data->stmts_to_trim.end() - 1));
  } else {
    data->testcase_trimming = "";
  }
  
  data->testcase_trimming += data->stmts_trimmed;
  
  *out_buf = (unsigned char *) data->testcase_trimming.data();
  
  return data->testcase_trimming.size();
}

extern "C" int afl_custom_post_trim(SqlancerGenerator *data, unsigned char success) {
  if (!success && data->stmts_to_trim.size() > 0)
    data->stmts_trimmed = data->stmts_to_trim.back() + "\n" + data->stmts_trimmed;

  if (data->stmts_to_trim.size() > 0)
    data->stmts_to_trim.pop_back();

  return data->total_step - data->stmts_to_trim.size();
}
*/

// extern "C" size_t afl_custom_post_process(SqlancerGenerator *data, unsigned char *buf,
// 					  size_t buf_size, unsigned char **out_buf) {
//   // Add the ddl and dml here.

//   data->testcase_cur = data->m_ddl_dml + string((char*) buf, buf_size) + "\n";
  
//   *out_buf = (unsigned char *) data->testcase_cur.data();

//   return data->testcase_cur.size();
// }


extern "C" void afl_custom_deinit(SqlancerGenerator * data) {
  // run_mysql_command(MYSQLCLIENT, "shutdown;", data->m_host,
  // 		    data->m_port, "root", "");

  // TODO
  // delete data;
  // return ;

  if (access(data->m_pid_file_path.c_str(), F_OK) == 0) {
    string command = "kill -9 $(cat " + data->m_pid_file_path + ") &";
    
    system(command.c_str());
  }
  
  delete data;
}

// int main() {
//   SqlancerGenerator * data;
//   uint8_t * out_buf;

//   data = (SqlancerGenerator *) afl_custom_init(NULL, 0);

//   afl_custom_fuzz(data, NULL, 0, &out_buf, NULL, 0, 100);

//   return 0;
// }
