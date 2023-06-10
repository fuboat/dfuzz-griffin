#include "../include/utils.hh"
#include "sqlite3.h"
#include <cstdlib>
#include <set>
#include <vector>
#include <iostream>
#include <map>
#include <unordered_map>
#include <algorithm>
#include <cassert>
#include "../include/sqlsim_utils.hh"
#include "../include/metadata.hh"
#include "../include/meta_data_manager.hh"
#include "../include/utils.hh"
#include "../include/colorful_testcase.hh"
#include "../include/utils_timeout.hh"

#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/version.hpp>
#include <boost/serialization/vector.hpp>

#include <string>
#include <vector>
#include <unordered_map>
#include <functional>
#include <thread>
#include <future>
#include "../include/debug_helper.hh"

// testcase_pruned.size() + 1 == metadata_prev.size()

void get_token_used(const string & stmts, set<Metadata::name_token_t> & token_used) {

   vector<string> tokens_str_in_stmt = split_string_by_w(stmts);

   for (const auto & token_str : tokens_str_in_stmt) {

     name_t token = string_to_name(token_str, false);

     if (token != Metadata::npos) {

       token_used.insert(token);
       
     }
     
   }
  
}

void analysis_testcase_used(vector<string> const &testcase_pruned,
                            vector<Metadata> const &metadata_prev,
                            vector<Metadata> &metadata_add,
                            vector<Metadata> &metadata_del,
                            vector<Metadata> &metadata_use)
{
  for (int i = 0; i < (int)testcase_pruned.size(); ++i)
  {
    Metadata add, del, use;

    add = metadata_prev[i + 1];
    add.subtract(metadata_prev[i]);
    // add.update();

    del = metadata_prev[i];
    del.subtract(metadata_prev[i + 1]);
    // del.del_update();

    // done: calc use

    set<Metadata::name_token_t> token_used;

    get_token_used(testcase_pruned[i], token_used);

    use = metadata_prev[i];
    use.subset_by_name_tokens(token_used);

    metadata_add.push_back(add);
    metadata_del.push_back(del);
    metadata_use.push_back(use);
  }
}

static string vector2string(vector<string> const & vec) {
  std::stringstream ofs;

  do {
    boost::archive::text_oarchive oa(ofs);
    oa << vec;

    // make sure the oa object destruct.
  } while(0);

  return ofs.str();
}

static vector<string> string2vector(string const & str) {

  vector<string> result;

  std::stringstream ifs(str);

  do {
    boost::archive::text_iarchive ia(ifs);
    ia >> result;

    // make sure the ia object destruct.
  } while (0);

  return result;
}

static void string2metadata(string const & str, Metadata & x) {
  Metadata::MetadataSerializable x_ser;
  x_ser.fromString(str);
  x_ser.toMetadata(x);
}

static void metadata2string(Metadata const & x, string & str) {
  Metadata::MetadataSerializable x_ser;
  x_ser.fromMetadata(x);
  x_ser.toString(str);
}

static void string2metadata_vector(string const & str, vector<Metadata> & x) {

  vector<string> strs = string2vector(str);

  x.clear();

  for (const auto & str : strs) {
    x.push_back(Metadata());
    string2metadata(str, x.back());
  }
  
}

static void metadata_vector2string(vector<Metadata> const & xs, string & str) {

  vector<string> strs;

  for (const auto & x : xs) {
    strs.push_back("");
    metadata2string(x, strs.back());
  }

  str = vector2string(strs);
}

#if 0 // Deprecated.
// return true when timeout.
bool analysis_testcase_used_with_timeout(vector<string> const &testcase_orig,
                                         vector<string> &testcase_pruned,
                                         vector<Metadata> &metadata_add,
                                         vector<Metadata> &metadata_del,
                                         vector<Metadata> &metadata_use,
                                         int timeout_ms)
{

  static persistence_kvtree t;
  string key = vector2string(testcase_orig);

  do {
    string value;

    vector<Metadata> tmp;
    vector<string> tmp2;

    if (!t.persistence_kv_get(key, value)) {
      // no result:
      // need to calc.
      // stop here.

      break;
    }

    if (value == "") {
      // timeout in the past.
      return true;
    }

    tmp2 = string2vector(value);

    assert(tmp2.size() == 2);

    string const & metadata_value = tmp2[0];
    string const & testcase_pruned_value = tmp2[1];

    testcase_pruned = string2vector(testcase_pruned_value);
    string2metadata_vector(metadata_value, tmp);

    assert(tmp.size() % 3 == 0);

    fprintf(stderr, "tmp.size() = %zu\n", tmp.size());

    for (size_t i = 0; i < tmp.size() / 3; ++ i) {
      metadata_add.push_back(tmp[i]);
    }

    for (size_t i = tmp.size() / 3; i < tmp.size() / 3 * 2; ++ i) {
      metadata_del.push_back(tmp[i]);
    }

    for (size_t i = tmp.size() / 3 * 2; i < tmp.size(); ++ i) {
      metadata_use.push_back(tmp[i]);
    }

    return false;
  } while(0);

  makesure_server_normal();

  auto func = [testcase_orig, key]()
  {
    
    persistence_kvtree t;

    string value;

    if (t.persistence_kv_get(key, value))
    {
      // already has result.
      // skip.
      return;
    }

    vector<string> testcase_pruned;
    vector<Metadata> metadata_add;
    vector<Metadata> metadata_del;
    vector<Metadata> metadata_use;

    analysis_testcase_used(testcase_orig, testcase_pruned,
                           metadata_add, metadata_del, metadata_use);

    string testcase_pruned_value;
    string metadata_value;

    vector<Metadata> tmp;
    tmp.insert(tmp.end(), metadata_add.begin(), metadata_add.end());
    tmp.insert(tmp.end(), metadata_del.begin(), metadata_del.end());
    tmp.insert(tmp.end(), metadata_use.begin(), metadata_use.end());
    metadata_vector2string(tmp, metadata_value);
    testcase_pruned_value = vector2string(testcase_pruned);
    value = vector2string({ metadata_value, testcase_pruned_value });
    t.persistence_kv_set(key, value);
  };

  bool timeout = run_function_in_fork_with_timeout(func, 10000);

  t.persistence_kv_set(key, "");

  if (timeout) {
    return true;
  } else
  {
    return analysis_testcase_used_with_timeout(testcase_orig, testcase_pruned,
                                               metadata_add, metadata_del, metadata_use, timeout_ms);
  }
}
#endif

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
    int stmt_behavior_to_replace /* range: 0-7 */
) {

  int j = 0;

  Metadata info_cur;

  SQLSIM_DEBUG_VAR(testcase1_pruned);

  for (int i = 0; i < (int) testcase1_pruned.size(); ++ i) {

      SQLSIM_DEBUG_VAR(testcase1_pruned[i]);

      auto stmt_behavior_1 = ((int)!metadata_add1[i].rows.empty()) |
                             ((int)!metadata_del1[i].rows.empty()) << 1 |
                             ((int)!metadata_use1[i].rows.empty()) << 2;

        string const * stmt_orig = NULL;
        Metadata const * old_add, *old_del, *old_use;

      if (stmt_behavior_1 == stmt_behavior_to_replace) {

        for (; j < (int) testcase2_pruned.size(); ++ j) {
            auto stmt_behavior_2 = ((int)!metadata_add2[j].rows.empty()) |
                                   ((int)!metadata_del2[j].rows.empty()) << 1 |
                                   ((int)!metadata_use2[j].rows.empty()) << 2;

            if (stmt_behavior_2 == stmt_behavior_to_replace) {
              // use testcase2[j] to replace.
              break;
            }
        }

        if (j < (int)testcase2_pruned.size()) {
            // replace.

            stmt_orig = & testcase2_pruned[j];
            old_add = & metadata_add2[j];
            old_del = & metadata_del2[j];
            old_use = & metadata_use2[j];

        }
      }

      // not replace.

      if (stmt_orig == NULL) {
      stmt_orig = &testcase1_pruned[i];
      old_add = &metadata_add1[i];
      old_del = &metadata_del1[i];
      old_use = &metadata_use1[i];
      }

      string stmt_to_push;

      if (push_back_stmt(*stmt_orig, *old_add, *old_del, *old_use, info_cur,
                         stmt_to_push, merge_config))
      {
        result.push_back(stmt_to_push);
      }

      // not replace.
  }

}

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
    SQLSIM_MERGE::MergeConfig merge_config) {

  if (merge_config.disable_metadata_mutation) {

    // For experiment.

    for (int i = 0; i < (int) (testcase1_pruned.size() + testcase2_pruned.size()); ++ i) {
      if (merge_config.keep_or_not()) {
        int stmt_id = Metadata::randint(0, (testcase1_pruned.size() + testcase2_pruned.size()));

        if (stmt_id < testcase1_pruned.size()) {
          result.push_back(testcase1_pruned[stmt_id]);
        } else {
          result.push_back(testcase2_pruned[stmt_id - testcase1_pruned.size()]);
        }
      }
    }

    return ;
  }

  Metadata info_cur;

  int i1 = 0, i2 = 0;

  while (true) {

    if (i1 >= (int) testcase1_pruned.size() && i2 >= (int) testcase2_pruned.size()) {
      break;
    }

    Metadata old_add, old_del, old_use;
    string stmt_orig;

    if (i1 < (int) testcase1_pruned.size() && (i2 >= (int) testcase2_pruned.size() || rand() % 2 == 0)) {
      old_add = metadata_add1[i1];
      old_del = metadata_del1[i1];
      old_use = metadata_use1[i1];
      stmt_orig = testcase1_pruned[i1];
      ++ i1;

      // keep behavior ?

      if (merge_config.keep_left_behavior) {
        
          for (const auto &row : old_add.rows) {
              info_cur.addMetadataRow(row);
          }

          for (const auto &row : old_del.rows) {
              info_cur.delMetadataRow(row);
          }

          info_cur.update();
          result.push_back(stmt_orig);

          continue;
      }
    } else {
      old_add = metadata_add2[i2];
      old_del = metadata_del2[i2];
      old_use = metadata_use2[i2];
      stmt_orig = testcase2_pruned[i2];
      ++ i2;
    }

    string stmt_to_push;

    SQLSIM_DEBUG_VAR(stmt_orig);
    SQLSIM_DEBUG_VAR(old_add);
    SQLSIM_DEBUG_VAR(old_del);
    SQLSIM_DEBUG_VAR(old_use);
    SQLSIM_DEBUG_VAR(info_cur);

    if (push_back_stmt(stmt_orig, old_add, old_del, old_use, info_cur,
                       stmt_to_push, merge_config)) {
        result.push_back(stmt_to_push);

        // SQLSIM_DEBUG_VAR(("success push", stmt_to_push));
    }

    SQLSIM_DEBUG_VAR(stmt_to_push);

    /*
    Metadata cur_use;
    Metadata::Mapping mapping;
    string stmt_cur;

    // for debug
    
    // SQLSIM_DEBUG_VAR(info_cur);
    // SQLSIM_DEBUG_VAR((debug_for_container<unordered_map<name_t, name_t> >(mapping.mapping)));
    // SQLSIM_DEBUG_VAR(info_cur);    
    // SQLSIM_DEBUG_VAR((debug_for_container<unordered_map<name_t, name_t> >(mapping.mapping)));
    
    bool success = info_cur.doTransformer(old_add, old_del, old_use, mapping);

    SQLSIM_DEBUG_VAR(success);
    
    if (!success) {

      // cannot find matched transfomation
      
      continue;
      
    }

    // SQLSIM_DEBUG_VAR(info_cur);
    // SQLSIM_DEBUG_VAR((debug_for_container<unordered_map<name_t, name_t> >(mapping.mapping)));

    unordered_map<name_t, name_t> mapping_map_version;

    mapping_map_version = mapping.mapping;
    
    for (auto row_pair : mapping.mapping_rows) {
      mapping_map_version[row_pair.first.name] = row_pair.second.name;
    }

    debug_for_container<unordered_map<name_t, name_t> > mapping_map_version_container(mapping_map_version);
    
    // done: stmt_cur transform
    
    mapping_stmt(stmt_orig, mapping_map_version, stmt_cur);

    // for debug
    SQLSIM_DEBUG_VAR(stmt_orig);
    SQLSIM_DEBUG_VAR(mapping_map_version_container);
    SQLSIM_DEBUG_VAR(stmt_cur);
    
    result.push_back(stmt_cur);
   */

  }

  if (merge_config.trace_stmt_token) {

    string stmt_token = "&";

    for (auto name_token : info_cur.appeared_name_tokens) {
      stmt_token += name_to_string(name_token);
      stmt_token += " ";
    }

    result.insert(result.begin(), stmt_token);
  }

}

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
    SQLSIM_MERGE::MergeConfig merge_config) {

  Metadata info_cur;

  vector<int> reshuffle_choices(testcase1_pruned.size() + testcase2_pruned.size());

  std::fill_n(reshuffle_choices.begin(), testcase1_pruned.size(), 1);
  std::fill_n(reshuffle_choices.begin() + testcase1_pruned.size(),
              testcase2_pruned.size(), 2);
  std::random_shuffle(reshuffle_choices.begin(), reshuffle_choices.end());

  int i1 = 0, i2 = 0;

  for (auto choice : reshuffle_choices) {
    Metadata old_add, old_del, old_use;
    string stmt_orig;

    if (choice == 1) {
      old_add = metadata_add1[i1];
      old_del = metadata_del1[i1];
      old_use = metadata_use1[i1];
      stmt_orig = testcase1_pruned[i1];
      ++ i1;
    } else {
      old_add = metadata_add2[i2];
      old_del = metadata_del2[i2];
      old_use = metadata_use2[i2];
      stmt_orig = testcase2_pruned[i2];
      ++ i2;
    }

    string stmt_to_push;

    SQLSIM_DEBUG_VAR(stmt_orig);
    SQLSIM_DEBUG_VAR(old_add);
    SQLSIM_DEBUG_VAR(old_del);
    SQLSIM_DEBUG_VAR(old_use);
    SQLSIM_DEBUG_VAR(info_cur);

    if (push_back_stmt(stmt_orig, old_add, old_del, old_use, info_cur,
                       stmt_to_push, merge_config)) {
        result.push_back(stmt_to_push);

        // SQLSIM_DEBUG_VAR(("success push", stmt_to_push));
    }

    SQLSIM_DEBUG_VAR(stmt_to_push);
  }
}

void mutate_testcase_static_new_with_display(
    vector<string> const &testcase1_pruned,
    vector<string> const &testcase2_pruned,
    vector<Metadata> const &metadata_add1,
    vector<Metadata> const &metadata_add2,
    vector<Metadata> const &metadata_del1,
    vector<Metadata> const &metadata_del2,
    vector<Metadata> const &metadata_use1,
    vector<Metadata> const &metadata_use2, vector<string> &result,
    SQLSIM_MERGE::MergeConfig merge_config) {
    Metadata info_cur;

    vector<string> start_strs_1;
    vector<string> start_strs_2;

    start_strs_1.resize(testcase1_pruned.size(), "* ");
    start_strs_2.resize(testcase2_pruned.size(), "@ ");

    vector<string> testcase_after_reshuffle;
    vector<Metadata> metadata_add_after_reshuffle;
    vector<Metadata> metadata_del_after_reshuffle;
    vector<Metadata> metadata_use_after_reshuffle;
    vector<string> start_strs_after_reshuffle;

    vector<string> testcase_after_mutation;
    vector<Metadata> metadata_add_after_mutation;
    vector<Metadata> metadata_del_after_mutation;
    vector<Metadata> metadata_use_after_mutation;
    vector<string> start_strs_after_mutation;

    int i1 = 0, i2 = 0;

    string cur_start_str;

    while (true) {
        if (i1 >= (int)testcase1_pruned.size() &&
            i2 >= (int)testcase2_pruned.size()) {
            break;
        }

        Metadata old_add, old_del, old_use;
        string stmt_orig;

        if (i1 < (int)testcase1_pruned.size() &&
            (i2 >= (int)testcase2_pruned.size() || rand() % 2 == 0)) {
            old_add = metadata_add1[i1];
            old_del = metadata_del1[i1];
            old_use = metadata_use1[i1];
            stmt_orig = testcase1_pruned[i1];
            cur_start_str = start_strs_1[i1];
            ++i1;

            // keep behavior ?

            if (merge_config.keep_left_behavior) {
                for (const auto &row : old_add.rows) {
                    info_cur.addMetadataRow(row);
                }

                for (const auto &row : old_del.rows) {
                    info_cur.delMetadataRow(row);
                }

                info_cur.update();
                result.push_back(stmt_orig);

                continue;
            }
        } else {
            old_add = metadata_add2[i2];
            old_del = metadata_del2[i2];
            old_use = metadata_use2[i2];
            stmt_orig = testcase2_pruned[i2];
            cur_start_str = start_strs_2[i2];
            ++i2;
        }

        string stmt_to_push;

        SQLSIM_DEBUG_VAR(stmt_orig);
        SQLSIM_DEBUG_VAR(old_add);
        SQLSIM_DEBUG_VAR(old_del);
        SQLSIM_DEBUG_VAR(old_use);
        SQLSIM_DEBUG_VAR(info_cur);

        auto info_prev = info_cur;

        if (push_back_stmt(stmt_orig, old_add, old_del, old_use, info_cur,
                           stmt_to_push, merge_config)) {
            result.push_back(stmt_to_push);

            testcase_after_reshuffle.push_back(stmt_orig);
            metadata_add_after_reshuffle.push_back(old_add);
            metadata_del_after_reshuffle.push_back(old_del);
            metadata_use_after_reshuffle.push_back(old_use);
            start_strs_after_reshuffle.push_back(cur_start_str);

            Metadata new_add, new_del, new_use;

            new_add = info_cur;
            new_add.subtract(info_prev);

            new_del = info_prev;
            new_del.subtract(info_cur);

            set<Metadata::name_token_t> token_used;

            get_token_used(stmt_to_push, token_used);

            new_use = info_prev;
            new_use.subset_by_name_tokens(token_used);

            testcase_after_mutation.push_back(stmt_to_push);
            metadata_add_after_mutation.push_back(new_add);
            metadata_del_after_mutation.push_back(new_del);
            metadata_use_after_mutation.push_back(new_use);
            start_strs_after_mutation.push_back(cur_start_str);

            // SQLSIM_DEBUG_VAR(("success push", stmt_to_push));
        }

        SQLSIM_DEBUG_VAR(stmt_to_push);
    }

    auto testcase1_colored =
        color_testcase(testcase1_pruned, metadata_add1, metadata_del1,
                       metadata_use1, start_strs_1);
    auto testcase2_colored =
        color_testcase(testcase2_pruned, metadata_add2, metadata_del2,
                       metadata_use2, start_strs_2);
    auto testcase_after_reshuffle_colored = color_testcase(
        testcase_after_reshuffle, metadata_add_after_reshuffle,
        metadata_del_after_reshuffle, metadata_use_after_reshuffle,
        start_strs_after_reshuffle);
    auto testcase_after_mutation_colored =
        color_testcase(testcase_after_mutation, metadata_add_after_mutation,
                       metadata_del_after_mutation, metadata_use_after_mutation,
                       start_strs_after_mutation);

    auto f = fopen("/dev/shm/testcase_once_tmp", "w");
    auto f1 = fopen("/dev/shm/testcase1_colored", "w");
    auto f2 = fopen("/dev/shm/testcase2_colored", "w");
    auto f_after_reshuffle = fopen("/dev/shm/testcase_after_reshuffle", "w");
    auto f_after_mutation = fopen("/dev/shm/testcase_after_mutation", "w");

    fputs(testcase1_colored.c_str(), f1);
    fputs(testcase2_colored.c_str(), f2);
    fputs(testcase_after_reshuffle_colored.c_str(), f_after_reshuffle);
    fputs(testcase_after_mutation_colored.c_str(), f_after_mutation);

    string delimiter = ">>>>>>>>>>";

    fputs((testcase1_colored + delimiter + testcase2_colored + delimiter +
           testcase_after_reshuffle_colored + delimiter +
           testcase_after_mutation_colored)
              .c_str(),
          f);

    fclose(f);
    fclose(f1);
    fclose(f2);
    fclose(f_after_reshuffle);
    fclose(f_after_mutation);

    rename("/dev/shm/testcase_once_tmp", "/dev/shm/testcase_once");
}

bool push_back_stmt(string const &stmt_orig, Metadata const &old_add,
                    Metadata const &old_del, Metadata const &old_use,
                    Metadata &info_cur, string &stmt_to_push,
                    SQLSIM_MERGE::MergeConfig &merge_config) {
    if (!merge_config.keep_or_not()) {
        // sometimes we should ignore some stmts.
        // otherwise, the size of testcases will be larger and larger. That
        // is not a good thing.

        SQLSIM_DEBUG_VAR("NOT KEEP ACCORDING RATIO.");
        return false;
    }

    if (merge_config.ignore_delete_stmt) {
        if (!old_del.rows.empty() && old_add.rows.empty()) {

            SQLSIM_DEBUG_VAR("IGNORE DELETE STMT.");
            return false;
        }
    }

    if (merge_config.skip_duplicate_opt) {
        if (merge_config.duplicate_or_not(old_add, old_del, old_use)) {

            SQLSIM_DEBUG_VAR("SKIP DUPLICATE OPT.");
            return false;
        }
    }

    if (merge_config.disable_metadata_mutation) {
        // stmt_to_push = stmt_orig;
        // return true;
    }

    Metadata cur_use;
    Metadata::Mapping mapping;
    string stmt_cur;

    bool success;
    
    if (merge_config.disable_metadata_mutation) {
       success = info_cur.doFakeTransformer(old_add, old_del, old_use, mapping);
    } else {
       success = info_cur.doTransformer(old_add, old_del, old_use, mapping);
    }

    SQLSIM_DEBUG_VAR(success);

    if (!success) {
        return false;
    }

    unordered_map<name_t, name_t> mapping_map_version;

    mapping_map_version = mapping.mapping;

    for (auto row_pair : mapping.mapping_rows) {
        mapping_map_version[row_pair.first.name] = row_pair.second.name;
    }

    mapping_stmt(stmt_orig, mapping_map_version, stmt_cur);

    SQLSIM_DEBUG_VAR(stmt_orig);
    SQLSIM_DEBUG_VAR((debug_for_container<unordered_map<name_t, name_t> > (mapping_map_version)));
    SQLSIM_DEBUG_VAR(stmt_cur);

    stmt_to_push = stmt_cur;

    return true;
}

unsigned long long hash_metadata(Metadata const & info) {

  unsigned long long hash_v = 0;

  for (const auto & row : info.rows_1type_2name) {

    hash_v = ((hash_v * 299) + (row.type + 2)) % 10000000000037;
  }

  return hash_v;

}