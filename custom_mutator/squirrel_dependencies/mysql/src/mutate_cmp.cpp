#include "../include/utils.h"
#include "../include/mutate.h"
#include "../include/mutate_cmp.hh"
#include "../include/ast.h"
#include <vector>

extern Mutator g_mutator;

IR *MutateOpt::getStmtIR(const string & testcase) {
  SqlStmt* program = parser(testcase);
  vector<IR*> ir_set;
  vector<IR*> mutated_tree;

  if(program == NULL) {
    return NULL;
  }
  
  try{
    program->translate(ir_set);
  }catch(...){
    for(auto ir: ir_set){ //add
      delete ir;          //
    }                     // 
    program->deep_delete();
    return NULL;
  }

  program->deep_delete();

  return ir_set.back();
}

IR *MutateOpt::getStmtStructIR(const string & testcase) {
  auto ir = getStmtIR(testcase);

  if (ir == NULL) { return NULL; }
  
  g_mutator.extract_struct(ir);
  return ir;
}

bool MutateOpt::validateStmtStruct(const string & testcase_struct, string & testcase) {
  auto ir = getStmtStructIR(testcase_struct);

  if (ir == NULL) { return false; }
  
  if (g_mutator.validate(ir)) {
    testcase = ir->to_string();
    deep_delete(ir);  
    return true;
  }
  
  deep_delete(ir);
  return false;
}

bool MutateOpt::getStmtStruct(const string & testcase, string & testcase_struct) {
  auto ir = getStmtStructIR(testcase);

  if (ir == NULL) { return false; }
  
  testcase_struct = ir->to_string();
  deep_delete(ir);
  
  return true;
}

bool MutateOpt::readOption(const string &orig, const string &cur) {
  // TODO: before_position, after_position.
  
  string orig_struct, cur_struct;
  
  if (!getStmtStruct(orig, orig_struct)) { return false; }
  if (!getStmtStruct(cur, cur_struct))   { return false; }
  
  auto orig_stmts = splitlines(orig_struct);
  auto cur_stmts = splitlines(cur_struct);

  for (int i = 0, j = 0;
       i < (int) orig_stmts.size() || j < (int) cur_stmts.size(); ) {
    bool i_end = i == (int) orig_stmts.size();
    bool j_end = j == (int) cur_stmts.size();
    bool i_more = i + 1 < (int) orig_stmts.size();
    bool j_more = j + 1 < (int) cur_stmts.size();

    if (!i_end && !j_end && orig_stmts[i] == cur_stmts[j]) {
      ++ i, ++ j;
    } else {
      if ((i_more && !j_end && orig_stmts[i + 1] == cur_stmts[j]) ||
	  (!i_more && j_end)) {
	// DELETE OPT at pos i;
	// position = i, position_prev = i - 1, position_next = i + 1;

	this->setDeleteOptAtP(orig_stmts, i);

	// type = DELETE;
	// position = orig_stmts[i];
	// position_prev = orig_stmts[i];
	// change = "";
	
	return true;
      } else if ((!i_end && j_more && orig_stmts[i] == cur_stmts[j + 1]) ||
		 (i_end && !j_more)) {
	// INSERT OPT after i - 1;
	// position_prev = i - 1, position_next = i;

	this->setInsertOptAfterP(orig_stmts, i - 1, cur_stmts[j]);

	// type = INSERT;
	// position = i_end ? "" : orig_stmts[i];
	// position_prev = i == 0? "" : orig_stmts[i - 1];
	// change = cur_stmts[j];

	return true;
      } else if ((i_more && j_more && orig_stmts[i + 1] == cur_stmts[j + 1]) ||
		 (!i_more && !j_more)) {
	// REPLACE OPT at pos i;
	// position = i, position_prev = i - 1, position_next = i + 1;

	this->setReplaceOptAtP(orig_stmts, i, cur_stmts[j]);
	
	// type = REPLACE;
	// position = orig_stmts[i];
	// change = cur_stmts[j];
	
	return true;
      } else {
	return false;
      }
    }
  }
  
  return false;
}

bool MutateOpt::writeOption(const string &orig, string &cur) {
  string orig_struct;
  bool write_success = false;
  
  if (!getStmtStruct(orig, orig_struct)) { return false; }
  
  auto orig_stmts = splitlines(orig_struct);
  
  for (int i = 0; i < orig_stmts.size(); ++ i) {
    vector<string>::iterator opt_pos;
    
    if (orig_stmts[i] == position) {
      write_success = true;
      opt_pos = orig_stmts.begin() + i;
    } else if (orig_stmts[i] == position_prev) {
      write_success = true;
      opt_pos = orig_stmts.begin() + i + 1;
    } else if (orig_stmts[i] == position_next) {
      write_success = true;
      opt_pos = type == INSERT?
	orig_stmts.begin() + i :
	orig_stmts.begin() + i - 1;
    }

    if (write_success) {
      switch (type) {
      case REPLACE:
	if (opt_pos + 1 == orig_stmts.begin()) {
	  orig_stmts.insert(orig_stmts.begin(), change);
	} else if (opt_pos == orig_stmts.end()) {
	  orig_stmts.insert(orig_stmts.end(), change);
	} else if (orig_stmts.begin() <= opt_pos && opt_pos < orig_stmts.end()) {
	  *(opt_pos) = change;
	}
	break;
	
      case INSERT:
	if (orig_stmts.begin() <= opt_pos && opt_pos <= orig_stmts.end())
	  orig_stmts.insert(opt_pos, change);
	break;
	
      case DELETE:
	if (orig_stmts.begin() <= opt_pos && opt_pos < orig_stmts.end())
	  orig_stmts.erase(opt_pos);
	break;
      }

      break;
    }
  }

  if (write_success) {
    validateStmtStruct(unionlines(orig_stmts), cur);
    cur = unionlines(splitlines(cur));
    return true;
  }
  
  return false;
}

#define safe_at(stmts, p) ((0 <= (p) && (p) < (int) stmts.size())? stmts[p] : "*END FUCK*")

void MutateOpt::setDeleteOptAtP(const vector<string> &stmts, int p) {
  type          = DELETE;
  position      = safe_at(stmts, p);
  position_prev = safe_at(stmts, p-1);
  position_next = safe_at(stmts, p+1);
  this->change  = "";
}

void MutateOpt::setInsertOptAfterP(const vector<string> &stmts, int p, const string &change) {
  type          = INSERT;
  position      = "";
  position_prev = safe_at(stmts, p);
  position_next = safe_at(stmts, p+1);
  this->change  = change;
}

void MutateOpt::setReplaceOptAtP(const vector<string> &stmts, int p, const string &change) {
  type          = REPLACE;
  position      = safe_at(stmts, p);
  position_prev = safe_at(stmts, p-1);
  position_next = safe_at(stmts, p+1);
  this->change  = change;
}
