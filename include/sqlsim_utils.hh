#ifndef SQLSIM_UTILS
#define SQLSIM_UTILS

#include "sqlite3.h"
#include <vector>
#include <iostream>
#include <string>
#include <cassert>
#include <algorithm>
#include <set>
#include <map>
#include <unordered_map>

#include "../include/metadata.hh"

using namespace std;

namespace SQLSIM_MERGE {
enum MergeMode {
    IGNORE_DELETE_STMT = 1L << 0,  // skip stmts which may delete metadata.
    SKIP_DUPLICATE_OPT = 1L << 1,  // skip stmts which have similar operation
                                   // according to metadata's changes.

};

struct MergeConfig {
    float keep_ratio;                 // the ratio of stmts kept.
    bool ignore_delete_stmt = false;  // skip stmts which may delete metadata.
    bool skip_duplicate_opt = false;  // skip stmts which have similar operation
                                      // according to metadata's changes.
    bool keep_left_behavior = false;  // not change testcase1.
    bool disable_metadata_mutation = false;
                                      // do not change the variables inside statements.
                                      // only change their order.
    bool trace_stmt_token   = false;  // trace the token and output as the first stmt
                                      // of merge result.

    MergeConfig(int _merge_mode = 0, float _keep_ratio = 0.5) {
        if (_merge_mode & IGNORE_DELETE_STMT) {
            ignore_delete_stmt = true;
        }

        if (_merge_mode & skip_duplicate_opt) {
            skip_duplicate_opt = true;
        }

        keep_ratio = _keep_ratio;
    }

    // return true or false randomly according to $keep_ratio.
    // P(ret = 1) = $keep_ratio ;
    // P(ret = 0) = 1 - $keep_ratio ;
    bool keep_or_not() {
        float v = (double)rand() / RAND_MAX;

        if (v < keep_ratio) {
            return true;
        } else {
            return false;
        }
    }

    struct {
        bool is_first = true;
        Metadata old_add_prev, old_del_prev, old_use_prev;
    } skip_duplicate_opt_helper;

    bool duplicate_or_not(Metadata const &old_add, Metadata const &old_del,
                          Metadata const &old_use) {

		bool ret = false;
        if (!skip_duplicate_opt_helper.is_first) {
            if (skip_duplicate_opt_helper.old_add_prev.rows == old_add.rows &&
                skip_duplicate_opt_helper.old_del_prev.rows == old_del.rows &&
                skip_duplicate_opt_helper.old_use_prev.rows == old_use.rows) {
                ret = true;
            }
        }

        skip_duplicate_opt_helper.is_first = false;
        skip_duplicate_opt_helper.old_add_prev = old_add;
        skip_duplicate_opt_helper.old_del_prev = old_del;
        skip_duplicate_opt_helper.old_use_prev = old_use;

		return ret;
    }
};
}  // namespace SQLSIM_MERGE

using type_name_p = pair<type_t, name_t>; // ("table", "v0"), ("index", "v1"),
                                          // ("view", "v2"), ("trigger", "v3")

using type_colname_p = pair<type_t, colname_t>; // ("INT", "v5"), ("FLOAT", "v6")

struct DatabaseInfo {

  set<type_name_p> master_info;
  map<tablename_t, set<type_colname_p> > column_info;

  string to_string();
};

std::vector<std::string> split_testcase(std::string const &whole_testcase,
                                        std::vector<int> accept_flags);

void prune_testcase(std::vector<std::string> const &testcase_orig,
                    std::vector<std::string> &testcase_pruned,
                    std::vector<DatabaseInfo> &testcase_info);

bool is_type_valid(const type_t &type_inst);
bool is_name_valid(const type_t &type_inst);

void mutate_testcase_dynamic(const vector<string> & testcase1_pruned,
			     const vector<string> & testcase2_pruned,
			     const vector<DatabaseInfo> & testcase1_infos,
			     const vector<DatabaseInfo> & testcase2_infos,			    
			     vector<string> & result);

bool reform_sql_stmt(const DatabaseInfo & info_use,
		     const DatabaseInfo & info_target,
		     unordered_map<name_t, name_t> & reform_mapping);

bool reform_sql_stmt(const DatabaseInfo & info_use,
		     const DatabaseInfo & info_add,
		     const DatabaseInfo & info_target,
		     unordered_map<name_t, name_t> & reform_mapping);

bool reform_sql_stmt(const DatabaseInfo & info_prev,
		     const DatabaseInfo & info_next,
		     const DatabaseInfo & info_target,
		     const string & stmt_orig,
		     string & stmt_target);

bool reform_sql_stmt(const DatabaseInfo & info_prev,
		     const DatabaseInfo & info_next,
		     const DatabaseInfo & info_target,
		     const string & stmt_orig,
		     string & stmt_target,
		     DatabaseInfo & info_target_next);

void split_statements(const string & stmts, vector<string> & result, char split_char = ';');
void mutate_testcase_static(const vector<string> & testcase1_pruned,
			    const vector<string> & testcase2_pruned,
			    const vector<DatabaseInfo> & testcase1_infos,
			    const vector<DatabaseInfo> & testcase2_infos,			    
			    vector<string> & result);

void analysis_testcase_used(vector<string> const &testcase_orig,
                            vector<string> &testcase_pruned,
                            vector<Metadata> &metadata_add,
                            vector<Metadata> &metadata_del,
                            vector<Metadata> &metadata_use);

void analysis_testcase_used(void *db, vector<string> const &testcase_orig,
                            vector<string> &testcase_pruned,
                            vector<Metadata> &metadata_add,
                            vector<Metadata> &metadata_del,
                            vector<Metadata> &metadata_use);

void analysis_testcase_used(vector<string> const &testcase_pruned,
                            vector<Metadata> const &metadata_prev,
                            vector<Metadata> &metadata_add,
                            vector<Metadata> &metadata_del,
                            vector<Metadata> &metadata_use);

bool analysis_testcase_used_with_timeout(vector<string> const &testcase_orig,
                            			 vector<string> &testcase_pruned,
                            			 vector<Metadata> &metadata_add,
                            			 vector<Metadata> &metadata_del,
                            			 vector<Metadata> &metadata_use,
										 int timeout_ms);

bool analysis_testcase_used_with_timeout_v2(vector<string> const &testcase_orig,
                                            vector<string> &testcase_pruned,
                                            vector<Metadata> &metadata_add,
                                            vector<Metadata> &metadata_del,
                                            vector<Metadata> &metadata_use,
                                            int timeout_ms);

void mutate_testcase_static_v3(
    vector<string> const &testcase1_pruned,
    vector<string> const &testcase2_pruned,
    vector<Metadata> const &metadata_add1,
    vector<Metadata> const &metadata_add2,
    vector<Metadata> const &metadata_del1,
    vector<Metadata> const &metadata_del2,
    vector<Metadata> const &metadata_use1,
    vector<Metadata> const &metadata_use2,
    vector<string> & result,
    SQLSIM_MERGE::MergeConfig merge_config,
    int stmt_behavior_to_replace /* range: 0-7 */);

void mutate_testcase_static_new(
    vector<string> const &testcase1_pruned,
    vector<string> const &testcase2_pruned,
    vector<Metadata> const &metadata_add1,
    vector<Metadata> const &metadata_add2,
    vector<Metadata> const &metadata_del1,
    vector<Metadata> const &metadata_del2,
    vector<Metadata> const &metadata_use1,
    vector<Metadata> const &metadata_use2,
    vector<string> & result,
	SQLSIM_MERGE::MergeConfig merge_config = SQLSIM_MERGE::MergeConfig());

void mutate_testcase_static_v4(
    vector<string> const &testcase1_pruned,
    vector<string> const &testcase2_pruned,
    vector<Metadata> const &metadata_add1,
    vector<Metadata> const &metadata_add2,
    vector<Metadata> const &metadata_del1,
    vector<Metadata> const &metadata_del2,
    vector<Metadata> const &metadata_use1,
    vector<Metadata> const &metadata_use2,
    vector<string> & result,
    SQLSIM_MERGE::MergeConfig merge_config = SQLSIM_MERGE::MergeConfig());

void mutate_testcase_static_new_with_display(
    vector<string> const &testcase1_pruned,
    vector<string> const &testcase2_pruned,
    vector<Metadata> const &metadata_add1,
    vector<Metadata> const &metadata_add2,
    vector<Metadata> const &metadata_del1,
    vector<Metadata> const &metadata_del2,
    vector<Metadata> const &metadata_use1,
    vector<Metadata> const &metadata_use2,
    vector<string> & result,
	SQLSIM_MERGE::MergeConfig merge_config = SQLSIM_MERGE::MergeConfig());

bool push_back_stmt(
    string const &stmt_orig, Metadata const &old_add, Metadata const &old_del,
    Metadata const &old_use, Metadata &info_cur, string &stmt_to_push,
    SQLSIM_MERGE::MergeConfig & merge_config);

unsigned long long hash_metadata(Metadata const & info);

#endif
