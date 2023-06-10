#ifndef __CLIENT_H__
#define __CLIENT_H__

#include "mysql.h"
#include "mysqld_error.h"
#include "errmsg.h"
#include <deque>


enum SQLSTATUS{
  kConnectFailed, kExecuteError, kServerCrash, kNormal, kTimeout, kSyntaxError, kSemanticError
};


class MysqlClient{
  public:
    MysqlClient(char * host, char * user_name, char * passwd):
      host_(host), port(0u), user_name_(user_name), passwd_(passwd), counter_(0), m_(NULL){
    }

    MysqlClient(char * host, unsigned int port, char * user_name, char * passwd):
      host_(host), port(port), user_name_(user_name), passwd_(passwd), counter_(0), m_(NULL){
    }  

    bool connect();
    void disconnect();
    
    bool fix_database();
    SQLSTATUS clean_up_connection(MYSQL &mm);
    SQLSTATUS execute(char * cmd);
    bool check_server_alive();
    int reset_database(char *cmd);
    char * get_next_database_name();

    SQLSTATUS __start_a_connect();
    SQLSTATUS __execute_one_statement(const char * cmd);
    SQLSTATUS __execute_one_statement_no_clean(const char * cmd);
    SQLSTATUS __execute_one_statement_with_check(const char * cmd);
    SQLSTATUS __end_a_connect();

    unsigned int database_id = 1;
    MYSQL *m_;
  
    char * host_;
    unsigned int port;
    //string db_name_;
    char * user_name_;
    char * passwd_;

    bool is_connecting = false;
    bool is_first_time;
    unsigned counter_; //odd for "test", even for "test2"
};

#endif
