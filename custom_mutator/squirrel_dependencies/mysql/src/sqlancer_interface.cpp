#include <string>
#include <vector>
#include <cstdlib>
#include <cstdio>

using namespace std;

const char *command =
    "java -jar /root/sqlancer/target/sqlancer-1.1.0.jar --print-statements "
    "true --username=root --port=3306 --host=127.0.0.1 --password=\"\" mariadb";

void sqlsmith_mutate(string testcase, vector<string> mutate_result) {
  auto stream = popen(command, "r");

  
}
