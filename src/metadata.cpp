#include "../include/metadata.hh"
#include "../include/utils.hh"
#include "../include/sqlsim_utils.hh"
#include "../include/debug_helper.hh"
#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>
#include <boost/serialization/list.hpp>
#include <boost/serialization/string.hpp>
#include <boost/serialization/version.hpp>
#include <boost/serialization/vector.hpp>
#include <sstream>
#include <unordered_map>

using namespace std;

Metadata::name_token_t const Metadata::npos = -1;
Metadata::name_token_t const Metadata::name_token_min = -0x3f3f3f3f;
Metadata::name_token_t const Metadata::name_token_max = 0x3f3f3f3f;
Metadata::type_token_t const Metadata::type_token_min = -0x3f3f3f3f;
Metadata::type_token_t const Metadata::type_token_max = 0x3f3f3f3f;

Metadata::MetadataRow::MetadataRow(name_token_t _parent_name,
		type_token_t _type,
		name_token_t _name)
  : parent_name(_parent_name), type(_type), name(_name) {}

bool Metadata::MetadataRow::operator== (MetadataRow const & x) const {
    return this->parent_name == x.parent_name && 
           this->type == x.type &&
           this->name == x.name;
}

void Metadata::Mapping::addRule(name_token_t old_global_name, name_token_t new_global_name) {
  
  mapping[old_global_name] = new_global_name;
}

void Metadata::Mapping::addRule(Metadata::MetadataRow old_row, Metadata::MetadataRow new_row) {
  
  mapping_rows[old_row] = new_row;
}

Metadata::name_token_t Metadata::Mapping::getRule(Metadata::name_token_t old_global_name) const {

  return mapping.at(old_global_name);
}

Metadata::MetadataRow Metadata::Mapping::getRule(Metadata::MetadataRow old_row) const {

  return mapping_rows.at(old_row);
}

bool Metadata::Mapping::isRuleExists(name_token_t old_global_name) const {
  
  return mapping.count(old_global_name);
}

bool Metadata::Mapping::isRuleExists(Metadata::MetadataRow old_row) const {

  return mapping_rows.count(old_row);
}

string Metadata::Mapping::toStringTokenLevel() const {

  string result;

  for (const auto & p : mapping) {

    result += "(" + std::to_string(p.first) + " -> " + std::to_string(p.second) + "), ";
    
  }

  for (const auto & p : mapping_rows) {

    result += "([" + std::to_string(p.first.parent_name) + "." + std::to_string(p.first.name) + "] -> [" +
      std::to_string(p.second.parent_name) + "." + std::to_string(p.second.name) + "]), ";
    
  }
  
  return result;
}

void Metadata::Mapping::clear() {
  
  mapping.clear();
  mapping_rows.clear();
}

bool Metadata::Mapping::stmtTransform(string const & orig_stmt, string & new_stmt) {

  unordered_map<name_token_t, name_token_t> mapping_orig;
  
  for (auto row_pair : this->mapping_rows) {

    mapping_orig[row_pair.first.name] = row_pair.second.name;
    
  }

  for (auto token_pair : this->mapping) {

    mapping_orig[token_pair.first] = token_pair.second;
    
  }

  mapping_stmt(orig_stmt, mapping_orig, new_stmt);

  return true;
  
}

void Metadata::MetadataSerializable::fromMetadata(Metadata const & x) {

  rows_parent_names.clear();
  rows_types.clear();
  rows_names.clear();

  for (auto row : x.rows)
  {
    this->rows_parent_names.push_back(name_to_string(row.parent_name, true));
    this->rows_types.push_back(type_to_string(row.type));
    this->rows_names.push_back(name_to_string(row.name, true));
  }
}

void Metadata::MetadataSerializable::toMetadata(Metadata & x) const {

  x.clear();

  for (size_t i = 0; i < this->rows_names.size(); ++ i) {

    auto parent_name = string_to_name(this->rows_parent_names[i], true);
    auto type = string_to_type(this->rows_types[i], true);
    auto name = string_to_name(this->rows_names[i], true);

    x.addMetadataRow(parent_name, type, name);
  }
}

void Metadata::MetadataSerializable::fromString(string const & x) {

  rows_parent_names.clear();
  rows_types.clear();
  rows_names.clear();

  std::stringstream ifs(x);

  do {
    boost::archive::text_iarchive ia(ifs);
    ia >> this->rows_parent_names >> this->rows_types >> this->rows_names;

    // make sure the ia object destruct.
  } while (0);

}

void Metadata::MetadataSerializable::toString(string & x) const {

  std::stringstream ofs;

  do {
    boost::archive::text_oarchive oa(ofs);
    oa << this->rows_parent_names << this->rows_types << this->rows_names;

    // make sure the oa object destruct.
  } while(0);

  x = ofs.str();
}


bool Metadata::MetadataRowCmp1Type2Name3ParentName::operator() (MetadataRow const & x, MetadataRow const & y) const {

  if (x.type != y.type) {
    
    return x.type < y.type;
	
  } else if (x.name != y.name) {

    return x.name < y.name;

  } else {

    return x.parent_name < y.parent_name;

  }
}

bool Metadata::MetadataRowCmp1ParentName2Type3Name::operator() (MetadataRow const & x, MetadataRow const & y) const {

  if (x.parent_name != y.parent_name) {

    return x.parent_name < y.parent_name;
    
  } else if (x.type != y.type) {

    return x.type < y.type;
    
  } else {

    return x.name < y.name;
    
  }
}

bool Metadata::MetadataRowCmp1Name2Type3ParentName::operator() (MetadataRow const & x, MetadataRow const & y) const {

  if (x.name != y.name) {

    return x.name < y.name;
    
  } else if (x.type != y.type) {

    return x.type < y.type;
    
  } else {

    return x.parent_name < y.parent_name;
    
  }
  
}

Metadata::type_token_t Metadata::new_local_type() {

  local_type_to_matched_master_name.resize(total_type + 2);
  
  return ++ total_type;
}

Metadata::name_token_t Metadata::new_local_name() {

  return ++ total_name;
  
}

int get_name_token_size();

Metadata::name_token_t Metadata::get_unused_global_name() {

  name_token_t unused_global_name = name_token_min;

  if (!rows_1name_2type_3parent_name.empty()) {
    unused_global_name = max(unused_global_name, rows_1name_2type_3parent_name.rbegin()->name);
  }

  if (!rows_1parent_name_2type_3name.empty()) {
    unused_global_name = max(unused_global_name, rows_1parent_name_2type_3name.rbegin()->parent_name);
  }

  if (unused_global_name == name_token_min) {

    // no global name is used: use 0 as default.
    
    unused_global_name = 0;
    
  } else {

    // otherwise, use a value greater than all used value.
    // TODO warning...

    unused_global_name = unused_global_name + 1;

    // unused_global_name = randint(0, get_name_token_size());
    
  }
  
  return unused_global_name;
  
}

Metadata::name_token_t Metadata::localNameToken2GlobalNameToken(name_token_t local_name_token) {

  if (local_name_token == npos) {

    return npos;
    
  } else {
  
    return name_local2global[local_name_token];

  }
    
}

Metadata::name_token_t Metadata::globalNameToken2LocalNameToken(name_token_t global_name_token) {

  if (global_name_token == npos) {
    
    return npos;
    
  } else if (name_global2local.count(global_name_token)) {

    return name_global2local[global_name_token];
      
  } else {

    auto new_name = new_local_name();

    name_local2global[new_name] = global_name_token;
    
    return name_global2local[global_name_token] = new_name;
       
  }
    
}

Metadata::type_token_t Metadata::localTypeToken2GlobalTypeToken(type_token_t local_type_token) {

  if (local_type_token == npos) {

    return npos;
    
  } else {
    
    return type_local2global[local_type_token];

  }
    
}

Metadata::type_token_t Metadata::globalTypeToken2LocalTypeToken(type_token_t global_type_token) {

  if (global_type_token == npos) {

    return npos;
    
  }
  
  if (type_global2local.count(global_type_token)) {

    return type_global2local[global_type_token];
      
  } else {

    auto new_type = new_local_type();

    name_local2global[new_type] = global_type_token;
    
    return type_global2local[global_type_token] = new_type;
       
  }
}

void Metadata::addMetadataRow(MetadataRow row) {

  addMetadataRow(row.parent_name, row.type, row.name);
}

void Metadata::addMetadataRow(name_token_t parent_name, type_token_t type_name, name_token_t name) {

  if (type_name == npos || name == npos) {
    // why?

    return;
  }

  rows.insert(MetadataRow(parent_name, type_name, name));
  rows_1type_2name.insert(MetadataRow(parent_name, type_name, name));
  rows_1parent_name_2type_3name.insert(MetadataRow(parent_name, type_name, name));
  rows_1name_2type_3parent_name.insert(MetadataRow(parent_name, type_name, name));

  // assert(rows.size() == rows_1name_2type_3parent_name.size());

  auto local_type = globalTypeToken2LocalTypeToken(type_name);
  auto local_name = globalNameToken2LocalNameToken(parent_name);

  if (local_type != npos && local_name != npos) {
  
    local_type_to_matched_master_name[local_type].resize(total_name + 1, false);
    local_type_to_matched_master_name[local_type].set(local_name);

  }
  
  appeared_name_tokens.push_back(name);
}

void Metadata::delMetadataRow(MetadataRow row) {

  delMetadataRow(row.parent_name, row.type, row.name);
}

void Metadata::delMetadataRow(name_token_t parent_name, type_token_t type_name, name_token_t name) {

  if (!rows.count(MetadataRow(parent_name, type_name, name))) {

    // target to erase not exists

    return ;
  }
  
  rows.erase(MetadataRow(parent_name, type_name, name));
  rows_1type_2name.erase(MetadataRow(parent_name, type_name, name));
  rows_1parent_name_2type_3name.erase(MetadataRow(parent_name, type_name, name));
  rows_1name_2type_3parent_name.erase(MetadataRow(parent_name, type_name, name));

  // assert(rows.size() == rows_1name_2type_3parent_name.size());

  auto local_type = globalTypeToken2LocalTypeToken(type_name);
  auto local_name = globalNameToken2LocalNameToken(parent_name);

  if (local_type != npos && local_name != npos) {

    local_type_to_matched_master_name[local_type].set(local_name, 0);
    
  }
}

Metadata & Metadata::plus(const Metadata & a) {

  for (const auto & row_in_a : a.rows) {

    this->addMetadataRow(row_in_a.parent_name, row_in_a.type, row_in_a.name);
    
  }

  return *this;
}

Metadata & Metadata::subtract(const Metadata & a) {

  for (const auto & row_in_a : a.rows) {

    this->delMetadataRow(row_in_a.parent_name, row_in_a.type, row_in_a.name);
    
  }

  return *this;
}

Metadata & Metadata::update() {

  // when *this means current metadata

  // assert(this->rows_1name_2type_3parent_name.size() == this->rows.size());

  auto row_to_check = this->rows;
  
  for (const auto & row : row_to_check) {

    if (row.parent_name != npos) {

      // sub row.

      // assert(this->rows_1name_2type_3parent_name.size() == this->rows.size());

      auto lft = this->rows_1name_2type_3parent_name.
      lower_bound(MetadataRow(name_token_min, type_token_min, row.parent_name));
      auto rht = this->rows_1name_2type_3parent_name.
      lower_bound(MetadataRow(name_token_max, type_token_max, row.parent_name));

      // assert(this->rows_1name_2type_3parent_name.size() == this->rows.size());

      if (lft == rht) {

	// the parent of this sub row is removed.
	// this sub row should not exist any more.

	this->delMetadataRow(row.parent_name, row.type, row.name);
	
      }
      
    }
    
  }
  
  return *this;
  
}

Metadata & Metadata::del_update() {

  // when *this means metadata to delete in the future

  auto row_to_check = this->rows;
  
  for (const auto & row : row_to_check) {

    if (row.parent_name != npos) {

      // sub row.

      auto lft = this->rows_1name_2type_3parent_name.lower_bound(MetadataRow(npos, type_token_min, row.parent_name));
      auto rht = this->rows_1name_2type_3parent_name.lower_bound(MetadataRow(npos, type_token_max, row.parent_name));

      if (lft != rht) {

	// the parent of this sub row is also ready to remove.
	// no need to match this sub row.

	this->delMetadataRow(row.parent_name, row.type, row.name);
	
      }
      
    }
    
  }
  
  return *this;
  
}

void Metadata::subset_by_name_tokens(set<name_token_t> & tokens) {

  // assert(this->rows_1name_2type_3parent_name.size() == this->rows.size());

  set<MetadataRow, Metadata::MetadataRowCmp1Name2Type3ParentName> old_rows;
  
  old_rows.swap(rows_1name_2type_3parent_name);

  this->clear();

  SQLSIM_DEBUG_VAR(get_debug_for_container(tokens));
  SQLSIM_DEBUG_VAR(get_debug_for_container(old_rows));

  for (const auto name_token : tokens) {

    auto row_this_name_token_begin =
      old_rows.lower_bound(MetadataRow(name_token_min, type_token_min, name_token));
    auto row_this_name_token_end =
      old_rows.lower_bound(MetadataRow(name_token_max, type_token_max, name_token));

    for (auto it = row_this_name_token_begin; it != row_this_name_token_end; ++ it) {

      this->addMetadataRow(*it);
      
    }
    
  }

  SQLSIM_DEBUG_VAR((*this));
  
  this->update();

  SQLSIM_DEBUG_VAR((*this));

}

void Metadata::clear() {

  rows.clear();
  rows_1type_2name.clear();
  rows_1parent_name_2type_3name.clear();
  rows_1name_2type_3parent_name.clear();
  local_type_to_matched_master_name.clear();

  total_name = 0;
  total_type = 0;

  type_local2global.clear();
  type_global2local.clear();
  name_local2global.clear();
  name_global2local.clear();
  
}

bool Metadata::predictNextInfoUseInfo(Metadata const & old_use,
				      Mapping & old2cur) {

  SQLSIM_DEBUG_VAR((*this));
  SQLSIM_DEBUG_VAR(old_use);
  
  unordered_map<name_token_t, boost::dynamic_bitset<> > matched_local_master_names;
    
  // for subname ------ use bitset to calculate all possible matched names.
    
  for (auto row : old_use.rows) {
      
    if (row.parent_name != MetadataRow::npos) {

      // old_global_name: row.parent_name
      // new_global_name: this->localNameToken2GlobalNameToken(x), where matched_local_master_names[old_global_name][x] = 1

      auto local_type = globalTypeToken2LocalTypeToken(row.type);

      if (matched_local_master_names.count(row.parent_name) == 0) {
	matched_local_master_names[row.parent_name].resize(total_name + 1, true);
      }

      local_type_to_matched_master_name[local_type].resize(total_name + 1, false);
      matched_local_master_names[row.parent_name] &= local_type_to_matched_master_name[local_type];
	
    }
    
  }

  // for subname ------ add match result to mapping.
    
  for (auto row : old_use.rows) {

    if (row.parent_name == MetadataRow::npos) {

      continue;
	
    }
      
    auto old_global_name = row.parent_name;

    if (old2cur.isRuleExists(old_global_name)) {
	
      continue;
	
    }

    auto new_local_name = matched_local_master_names[old_global_name].find_first(); // done : random

    if (new_local_name == boost::dynamic_bitset<>::npos) {

      // cerr << "sub types match set is empty." << endl;
	
      return false;
    } else {
      
#ifndef SQLSIM_NO_RANDOM
      auto is_success = random_1_pos(matched_local_master_names[old_global_name], new_local_name);
      assert(is_success);
#endif

      auto new_global_name = this->localNameToken2GlobalNameToken(new_local_name);
	
      old2cur.addRule(old_global_name, new_global_name);

      // done : sub mapping
      // loop the sub of old_global_name of old_use

      auto old_sub_begin = old_use.rows_1parent_name_2type_3name.
	lower_bound(MetadataRow(old_global_name, type_token_min, name_token_min));

      auto old_sub_end = old_use.rows_1parent_name_2type_3name.
	lower_bound(MetadataRow(old_global_name, type_token_max, name_token_max));
      
      for (auto it = old_sub_begin; it != old_sub_end; ++ it) {

	auto sub_info_row = *it;

	// find the matched subname in new_global_name

	auto matched_sub_begin = this->rows_1parent_name_2type_3name.
	  lower_bound(MetadataRow(new_global_name, sub_info_row.type, name_token_min));

	auto matched_sub_end = this->rows_1parent_name_2type_3name.
	  lower_bound(MetadataRow(new_global_name, sub_info_row.type, name_token_max));

	if (matched_sub_begin == matched_sub_end) {

	  // -- empty matched set

	  return false;
	  
	}

	// todo : random in [matched_sub_begin, matched_sub_end]

#ifdef SQLSIM_NO_RANDOM
	old2cur.addRule(sub_info_row, *matched_sub_begin);
#else
  MetadataRow row_select;

  bool is_success = random_row(
    this->rows_1parent_name_2type_3name,
    matched_sub_begin, matched_sub_end, row_select);
  assert(is_success);

  old2cur.addRule(sub_info_row, row_select);
#endif

      }
    }
      
  }

  // for mastername

  for (auto row : old_use.rows) {

    if (row.parent_name == MetadataRow::npos) {

      auto old_global_name = row.name;

      if (old2cur.isRuleExists(old_global_name)) {

	continue;
	  
      }
	
      auto type_to_match = row.type;

      // find all possible matched master names to row.name .
      // in [lft, rht)

      auto lft = this->rows_1type_2name.lower_bound(MetadataRow(npos, type_to_match, name_token_min));
      auto rht = this->rows_1type_2name.lower_bound(MetadataRow(npos, type_to_match, name_token_max));

      // done : random

      if (lft == rht) {
	// possible range is empty:

	// cerr << "master type match set is empty." << endl;
	  
	return false;
	  
      } else { 

#ifdef SQLSIM_NO_RANDOM
	auto new_global_name = lft->name;
#else
  MetadataRow row_random;

  bool is_random_success = random_row(this->rows_1type_2name, lft, rht, row_random);
  assert(is_random_success);
  auto new_global_name = row_random.name;

#endif

	old2cur.addRule(old_global_name, new_global_name);
	  
      }
    }
      
  }

  return true;
}

bool Metadata::doTransformer(Metadata const & old_add,
			     Metadata const & old_del,
			     Metadata const & old_use,
			     Mapping & old2cur) {
  
  bool predict_result = predictNextInfoUseInfo(old_use, old2cur);

  SQLSIM_DEBUG_VAR(predict_result);
  SQLSIM_DEBUG_VAR(old_add);  
  SQLSIM_DEBUG_VAR(old_del);
  SQLSIM_DEBUG_VAR(old_use);
  
  if (!predict_result) {
    
    return false;
  }

  // add master info first
  
  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name == npos) {

      if (!old2cur.isRuleExists(old_add_row.name)) {

	auto unused_global_name = get_unused_global_name();

	old2cur.addRule(old_add_row.name, unused_global_name);
      }
      
    }
    
  }
  
  // check sub info
  for (auto old_add_row : old_add.rows) {
    
    if (old_add_row.parent_name != npos) {
      
      if (!old2cur.isRuleExists(old_add_row.parent_name)) {
	
	// unknown parent.
	// transformer failed.
	
	return false;
	
      }
    }
  }

  // if transform is ok,
  // start to add MetadataRow
  // add master info first
  
  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name == npos) {

      this->addMetadataRow(npos, old_add_row.type, old2cur.getRule(old_add_row.name));
      
    }
    
  }

  // then add sub info

  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name != npos) {

      assert(old2cur.isRuleExists(old_add_row.parent_name));
      
      if (!old2cur.isRuleExists(old_add_row)) {
	
	auto unused_global_name = get_unused_global_name();
	auto new_row = MetadataRow(old2cur.getRule(old_add_row.parent_name),
				   old_add_row.type,
				   unused_global_name);
	
	this->addMetadataRow(new_row.parent_name, new_row.type, new_row.name);
	old2cur.addRule(old_add_row, new_row);
      }
      
    }
    
  }

  // enum the old info to delete.
  // transform them to new info, and then delete.

  for (auto old_del_row : old_del.rows) {

    if (old_del_row.parent_name == npos) {

      // master info to delete

      if (old2cur.isRuleExists(old_del_row.name)) {

	auto new_del_row = MetadataRow(npos, old_del_row.type, old2cur.getRule(old_del_row.name));

	this->delMetadataRow(new_del_row);
      }
      
    } else {

      // sub info to delete

      if (old2cur.isRuleExists(old_del_row)) {

	this->delMetadataRow(old2cur.getRule(old_del_row));
	
      }
      
    }
        
  }

  this->update();
  
  return true;
}

bool Metadata::doFakeTransformer(Metadata const & old_add,
			     Metadata const & old_del,
			     Metadata const & old_use,
			     Mapping & old2cur) {
  
  for (auto row : old_use.rows) {
    if (total_name == 0) continue;
    int x = randint(0, total_name);
    if (name_local2global.find(x) != name_local2global.end()) {
      auto new_name = name_local2global.find(x)->second;
      old2cur.addRule(row.name, new_name);
    }
  }

  SQLSIM_DEBUG_VAR(old_add);  
  SQLSIM_DEBUG_VAR(old_del);
  SQLSIM_DEBUG_VAR(old_use);
  
  // add master info first
  
  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name == npos) {

      if (!old2cur.isRuleExists(old_add_row.name)) {

	auto unused_global_name = get_unused_global_name();

	old2cur.addRule(old_add_row.name, unused_global_name);
      }
      
    }
    
  }
  
  // if transform is ok,
  // start to add MetadataRow
  // add master info first
  
  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name == npos) {

      this->addMetadataRow(npos, old_add_row.type, old2cur.getRule(old_add_row.name));
      
    }
    
  }

  // then add sub info

  for (auto old_add_row : old_add.rows) {

    if (old_add_row.parent_name != npos) {

      if (!old2cur.isRuleExists(old_add_row.parent_name)) {
        continue;
      }
      
      if (!old2cur.isRuleExists(old_add_row)) {
	
	auto unused_global_name = get_unused_global_name();
	auto new_row = MetadataRow(old2cur.getRule(old_add_row.parent_name),
				   old_add_row.type,
				   unused_global_name);
	
	this->addMetadataRow(new_row.parent_name, new_row.type, new_row.name);
	old2cur.addRule(old_add_row, new_row);
      }
      
    }
    
  }

  // enum the old info to delete.
  // transform them to new info, and then delete.

  for (auto old_del_row : old_del.rows) {

    if (old_del_row.parent_name == npos) {

      // master info to delete

      if (old2cur.isRuleExists(old_del_row.name)) {

	auto new_del_row = MetadataRow(npos, old_del_row.type, old2cur.getRule(old_del_row.name));

	this->delMetadataRow(new_del_row);
      }
      
    } else {

      // sub info to delete

      if (old2cur.isRuleExists(old_del_row)) {

	this->delMetadataRow(old2cur.getRule(old_del_row));
	
      }
      
    }
        
  }

  this->update();
  
  return true;
}


string Metadata::to_string() const {

  string result;
  
  for (auto row : rows) {

    result += (string) "(" +
      name_to_string(row.parent_name) + "," +
      type_to_string(row.type) + "," +
      name_to_string(row.name) + ")";

  }

  return result;
  
}

bool Metadata::random_1_pos(boost::dynamic_bitset<> const & v, std::size_t & pos) {

  if (v.find_first() == boost::dynamic_bitset<>::npos) {
    return false;
  }

  int search_length = 1;
  int first_1_pos = v.find_first();
  int random_1_pos = first_1_pos;

  while (true) {

    int next_1_pos = v.find_next(first_1_pos + search_length);

    if (next_1_pos == boost::dynamic_bitset<>::npos) {
      break;
    }

    random_1_pos = randint(first_1_pos, next_1_pos);

    do {
      search_length *= 2;
    } while (first_1_pos + search_length < next_1_pos);

  }

  if (random_1_pos != first_1_pos) {
    random_1_pos = v.find_next(random_1_pos - 1);
  }

  assert(random_1_pos != boost::dynamic_bitset<>::npos);
  assert(v[random_1_pos]);

  pos = random_1_pos;

  return true;
}

bool Metadata::random_row(
  std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName> const & rows,
  std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName>::iterator random_range_begin,
  std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName>::iterator random_range_end,
  MetadataRow &result) {
  
  if (random_range_begin == random_range_end) {
    return false;
  }

  -- random_range_end;

  MetadataRow result_min(name_token_min, type_token_min, name_token_min);
  MetadataRow result_max(name_token_max, type_token_max, name_token_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);

  adjust_type(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);

  // SQLSIM_DEBUG_VAR((*random_range_begin));
  // SQLSIM_DEBUG_VAR((*random_range_end));

  // SQLSIM_DEBUG_VAR(get_debug_for_container(rows));

  adjust_name(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);  

  // SQLSIM_DEBUG_VAR((*random_range_begin));
  // SQLSIM_DEBUG_VAR((*random_range_end));

  // result_min.parent_name = random_range_begin->parent_name;
  // result_max.parent_name = random_range_end->parent_name;

  adjust_parent_name(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);  
  
  result = result_min;

  return true;
}

bool Metadata::random_row(
  std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name> const & rows,
  std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name>::iterator random_range_begin,
  std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name>::iterator random_range_end,
  MetadataRow &result) {
  
  if (random_range_begin == random_range_end) {
    return false;
  }

  -- random_range_end;

  MetadataRow result_min(name_token_min, type_token_min, name_token_min);
  MetadataRow result_max(name_token_max, type_token_max, name_token_max);

  adjust_parent_name(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  adjust_type(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);

  // SQLSIM_DEBUG_VAR((*random_range_begin));
  // SQLSIM_DEBUG_VAR((*random_range_end));

  // SQLSIM_DEBUG_VAR(get_debug_for_container(rows));

  adjust_name(rows,
    random_range_begin, random_range_end,
    result_min, result_max);

  // SQLSIM_DEBUG_VAR(result_min);
  // SQLSIM_DEBUG_VAR(result_max);
  
  result = result_min;

  return true;
}

int Metadata::randint(int begin_v, int end_v) {

  // SQLSIM_DEBUG_VAR(begin_v);
  // SQLSIM_DEBUG_VAR(end_v);

  assert(end_v > begin_v);

  return begin_v + random() % (end_v - begin_v);

}

std::ostream & operator << (std::ostream & out, const std::tuple<Metadata, Metadata, Metadata> & v) {
  out << "add: " << std::get<0>(v) << std::endl
      << "del: " << std::get<1>(v) << std::endl
      << "use: " << std::get<2>(v);

  return out;
  
}

std::ostream & operator << (std::ostream & out, const Metadata & v) {

  out << v.to_string();
  
  return out;
  
}

std::ostream & operator << (std::ostream & out, const Metadata::MetadataRow & v) {
  out << "[" << v.parent_name << "," << v.type << "," << v.name << "]";
  return out;
}

bool operator == (Metadata const & x, Metadata const & y) {
  return x.rows == y.rows;
}