#ifndef MUTATE_CMP
#define MUTATE_CMP

#include <string>
#include <vector>

using std::string;
using std::vector;

enum MutateOptType {
   REPLACE = 1,
   INSERT = 2,
   DELETE = 3,
};

struct MutateOpt {
  MutateOptType type;
  string position;
  string position_prev;
  string position_next;
  string change;

  static IR* getStmtIR(const string &);        // remember to deep_delete the return value.
  static IR* getStmtStructIR(const string &);  // remember to deep_delete the return value.
  static bool validateStmtStruct(const string &, string &);
  static bool getStmtStruct(const string &, string &);
  
  bool readOption(const string & orig, const string & cur);
  bool writeOption(const string & orig, string & cur);

  void setReplaceOptAtP(const vector<string> & stmts, int p, const string & change);
  void setInsertOptAfterP(const vector<string> & stmts, int p, const string & change);
  void setDeleteOptAtP(const vector<string> & stmts, int p);
};

#endif
