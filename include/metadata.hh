#ifndef META_DATA
#define META_DATA

#include <ostream>
#include <set>
#include <vector>
#include <iostream>
#include <cassert>
#include <unordered_map>
#include <string>
#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <boost/serialization/vector.hpp>
#include <boost/serialization/map.hpp>
#include <boost/archive/text_oarchive.hpp>
#include <boost/archive/text_iarchive.hpp>

using tablename_t = int;
using name_t = int;
using colname_t = int;
using type_t = int;

std::string name_to_string(const name_t &name_inst, bool create_when_not_exist = false);
std::string type_to_string(const type_t &type_inst);
name_t string_to_name(const std::string & name_str_orig, bool create_when_not_exist = true);
type_t string_to_type(const std::string & type_str_orig, bool create_when_not_exist = true);

struct Metadata {
  
  virtual ~Metadata() {}

  using type_token_t = int;
  using name_token_t = int;

  static name_token_t const npos = -1;
  static name_token_t const name_token_min = -0x3f3f3f3f;
  static name_token_t const name_token_max = 0x3f3f3f3f;
  static type_token_t const type_token_min = -0x3f3f3f3f;
  static type_token_t const type_token_max = 0x3f3f3f3f;
  
  struct MetadataRow {

    static name_token_t const npos = -1;
    
    name_token_t parent_name;
    type_token_t type;
    name_token_t name;

    MetadataRow(name_token_t _parent_name = npos,
		type_token_t _type = npos,
		name_token_t _name = npos);

    bool operator == (MetadataRow const & x) const;
  };
  
  // struct MetadataRowCmp {

  //   bool operator() (MetadataRow const &, MetadataRow const &);
    
  // };

  struct MetadataRowCmp1Type2Name3ParentName {

    bool operator() (MetadataRow const & x, MetadataRow const & y) const;
    
  };

  struct MetadataRowCmp1ParentName2Type3Name {
    
    bool operator() (MetadataRow const & x, MetadataRow const & y) const;
    
  };

  struct MetadataRowCmp1Name2Type3ParentName {
    
    bool operator() (MetadataRow const & x, MetadataRow const & y) const;
    
  };


  struct Mapping {

    std::unordered_map<name_token_t, name_token_t> mapping;
    std::map<MetadataRow, MetadataRow, MetadataRowCmp1Name2Type3ParentName> mapping_rows;
    
    void addRule(name_token_t old_global_name, name_token_t new_global_name);
    void addRule(MetadataRow old_row, MetadataRow new_row);
    name_token_t getRule(name_token_t old_global_name) const;
    MetadataRow getRule(MetadataRow old_row) const;
    bool isRuleExists(name_token_t old_global_name) const;
    bool isRuleExists(MetadataRow old_row) const;
    std::string toStringTokenLevel() const;
    void clear();
    bool stmtTransform(std::string const & orig_stmt, std::string & new_stmt);
  };  

  struct MetadataSerializable {

    std::vector<std::string> rows_parent_names;
    std::vector<std::string> rows_types;
    std::vector<std::string> rows_names;

    void fromMetadata(Metadata const &);
    void toMetadata(Metadata &) const;

    void toString(std::string &) const;
    void fromString(std::string const &);
  };

  std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName> rows;
  std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName> rows_1type_2name;
  std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name> rows_1parent_name_2type_3name;
  std::set<MetadataRow, MetadataRowCmp1Name2Type3ParentName> rows_1name_2type_3parent_name;
  std::vector<boost::dynamic_bitset<> > local_type_to_matched_master_name;
  std::vector<name_token_t> appeared_name_tokens;

  int total_type = 0;
  int total_name = 0;
  
  std::unordered_map<type_token_t, type_token_t> type_local2global, type_global2local;
  std::unordered_map<type_token_t, type_token_t> name_local2global, name_global2local;

  type_token_t new_local_type();  
  name_token_t new_local_name();
  name_token_t get_unused_global_name();
  
  virtual name_token_t localNameToken2GlobalNameToken(name_token_t local_name_token);
  
  virtual name_token_t globalNameToken2LocalNameToken(name_token_t global_name_token);
  
  virtual type_token_t localTypeToken2GlobalTypeToken(type_token_t local_type_token);
  
  virtual type_token_t globalTypeToken2LocalTypeToken(type_token_t global_type_token);

  void addMetadataRow(MetadataRow row);
  void addMetadataRow(name_token_t parent_name, type_token_t type_name, name_token_t name);
  void delMetadataRow(MetadataRow row);  
  void delMetadataRow(name_token_t parent_name, type_token_t type_name, name_token_t name);

  Metadata & plus(Metadata const &);
  Metadata & subtract(Metadata const &);
  Metadata & update();
  Metadata & del_update();
  void clear();

  void subset_by_name_tokens(std::set<name_token_t> & tokens);
  
  bool predictNextInfoUseInfo(Metadata const & old_use,
			      Mapping & old2cur);

  bool doTransformer(Metadata const & old_add,
		     Metadata const & old_del,
		     Metadata const & old_use,
		     Mapping & old2cur);

  bool doFakeTransformer(Metadata const & old_add,
		     Metadata const & old_del,
		     Metadata const & old_use,
		     Mapping & old2cur);

  std::string to_string() const;

  static bool random_1_pos(boost::dynamic_bitset<> const &, std::size_t & pos);

  static bool random_row(
    std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName> const & rows, 
    std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName>::iterator random_range_begin,
    std::set<MetadataRow, MetadataRowCmp1Type2Name3ParentName>::iterator random_range_end,
    MetadataRow & result);

  static bool random_row(
    std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name> const & rows, 
    std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name>::iterator random_range_begin,
    std::set<MetadataRow, MetadataRowCmp1ParentName2Type3Name>::iterator random_range_end,
    MetadataRow & result);
  
  template <class CmpClass, class Iterator>
  static void adjust_name(
    std::set<MetadataRow, CmpClass> const &  rows,
    Iterator & random_range_begin,
    Iterator & random_range_end,
    MetadataRow & result_min,
    MetadataRow & result_max
    );

  template <class CmpClass, class Iterator>
  static void adjust_type(
    std::set<MetadataRow, CmpClass> const &  rows,
    Iterator & random_range_begin,
    Iterator & random_range_end,
    MetadataRow & result_min,
    MetadataRow & result_max
    );

  template <class CmpClass, class Iterator>
  static void adjust_parent_name(std::set<MetadataRow, CmpClass> const &rows,
                                 Iterator &random_range_begin,
                                 Iterator &random_range_end,
                                 MetadataRow &result_min,
                                 MetadataRow &result_max);

  static int randint(int begin, int end);
  static void unittest();

  // for serialization

  template <class Archive>
  void save(Archive &ar, const unsigned int version) const {
      auto & m = *this;
      ar &(int)m.rows.size();

      for (const auto &row : m.rows) {
          ar &name_to_string(row.name) & type_to_string(row.type) &
              name_to_string(row.parent_name);
      }
  }

  template <class Archive>
  void load(Archive &ar, const unsigned int version) {
      auto & m = *this;
      int size = 0;
      ar &size;

      for (int i = 0; i < size; ++i) {
          std::string name, type, parent_name;
          ar &name &type &parent_name;

          m.addMetadataRow(string_to_name(parent_name), string_to_type(type),
                           string_to_name(name));
      }
  }

  BOOST_SERIALIZATION_SPLIT_MEMBER()
};

std::ostream & operator << (std::ostream & out, const std::tuple<Metadata, Metadata, Metadata> & v);
std::ostream & operator << (std::ostream & out, const Metadata & v);
std::ostream & operator << (std::ostream & out, const Metadata::MetadataRow & v);
bool operator == (Metadata const & x, Metadata const & y);

/////////////////////////////
// definition of template  //
/////////////////////////////

template <class CmpClass, class Iterator>
void Metadata::adjust_type(
  std::set<MetadataRow, CmpClass> const &  rows,
  Iterator & random_range_begin,
  Iterator & random_range_end,
  MetadataRow & result_min,
  MetadataRow & result_max
  ) {
  // decide type.

  result_min.type = random_range_begin->type;
  result_max.type = random_range_end->type;

  auto type_random = randint(result_min.type, result_max.type + 1);

  if (
    type_random != random_range_begin->type && 
    type_random != random_range_end->type) {

      auto type_random_adjustor = result_min;
      type_random_adjustor.type = type_random;
      type_random = rows.lower_bound(type_random_adjustor)->type;
  }

  if (type_random == random_range_begin->type) {
    // same as random_range_begin's type:
    // keep the random_range_begin.
    // keep the result_min.type.

  } else {
    // otherwise:
    // change random_range_begin to lower_bound(Metarow(type=type_random, other=min)).

    result_min.type = type_random;
    random_range_begin = rows.lower_bound(result_min);
    result_min.type = random_range_begin->type;
  }

  if (type_random == random_range_end->type) {
    // same as random_range_end's type:
    // keep the random_range_end.

  } else {
    // otherwise:
    // change random_range_end to lower_bound(Metarow(type=type_random, other=max)).

    result_max.type = type_random;
    random_range_end = rows.upper_bound(result_max);
    -- random_range_end;
    result_max.type = random_range_end->type;
  }

  // check they are the same.
  assert(result_min.type == result_max.type);  
}

template <class CmpClass, class Iterator>
void Metadata::adjust_name(
  std::set<MetadataRow, CmpClass> const &  rows,
  Iterator & random_range_begin,
  Iterator & random_range_end,
  MetadataRow & result_min,
  MetadataRow & result_max
  ) {
  // decide name.

  result_min.name = random_range_begin->name;
  result_max.name = random_range_end->name;

  auto name_random = randint(result_min.name, result_max.name + 1);

  if (
    name_random != random_range_begin->name && 
    name_random != random_range_end->name) {

      auto name_random_adjustor = result_min;
      name_random_adjustor.name = name_random;
      name_random = rows.lower_bound(name_random_adjustor)->name;
  }

  if (name_random == random_range_begin->name) {
    // same as random_range_begin's name:
    // keep the random_range_begin.
    // keep the result_min.name.

  } else {
    // otherwise:
    // change random_range_begin to lower_bound(Metarow(name=name_random, other=min)).

    result_min.name = name_random;
    random_range_begin = rows.lower_bound(result_min);
    assert (result_min.name == random_range_begin->name);
  }

  if (name_random == random_range_end->name) {
    // same as random_range_end's name:
    // keep the random_range_end.

  } else {
    // otherwise:
    // change random_range_end to lower_bound(Metarow(name=name_random, other=max)).

    result_max.name = name_random;
    random_range_end = rows.upper_bound(result_max);
    -- random_range_end;
    assert (result_max.name == random_range_end->name);
  }

  // check they are the same.
  assert(result_min.name == result_max.name);  
}

template <class CmpClass, class Iterator>
void Metadata::adjust_parent_name(
  std::set<MetadataRow, CmpClass> const & rows,
  Iterator & random_range_begin,
  Iterator & random_range_end,
  MetadataRow & result_min,
  MetadataRow & result_max
  ) {
  // decide parent_name.

  result_min.parent_name = random_range_begin->parent_name;
  result_max.parent_name = random_range_end->parent_name;

  auto parent_name_random = randint(result_min.parent_name, result_max.parent_name + 1);

  if (
    parent_name_random != random_range_begin->parent_name && 
    parent_name_random != random_range_end->parent_name) {

      auto parent_name_random_adjustor = result_min;
      parent_name_random_adjustor.parent_name = parent_name_random;
      parent_name_random = rows.lower_bound(parent_name_random_adjustor)->parent_name;
  }

  if (parent_name_random == random_range_begin->parent_name) {
    // same as random_range_begin's parent_name:
    // keep the random_range_begin.
    // keep the result_min.parent_name.

  } else {
    // otherwise:
    // change random_range_begin to lower_bound(Metarow(parent_name=parent_name_random, other=min)).

    result_min.parent_name = parent_name_random;
    random_range_begin = rows.lower_bound(result_min);
    result_min.parent_name = random_range_begin->parent_name;
  }

  if (parent_name_random == random_range_end->parent_name) {
    // same as random_range_end's parent_name:
    // keep the random_range_end.

  } else {
    // otherwise:
    // change random_range_end to lower_bound(Metarow(parent_name=parent_name_random, other=max)).

    result_max.parent_name = parent_name_random;
    random_range_end = rows.upper_bound(result_max);
    -- random_range_end;
    result_max.parent_name = random_range_end->parent_name;
  }

  // check they are the same.
  assert(result_min.parent_name == result_max.parent_name);  
}


#endif
