#ifndef META_DATA_MANAGER_INTERFACE
#define META_DATA_MANAGER_INTERFACE

#include <boost/dynamic_bitset.hpp>
#include "../include/sqlsim_utils.hh"
#include "../include/utils.hh"

#include <boost/dynamic_bitset/dynamic_bitset.hpp>
#include <vector>

struct MetadataManagerInterface {
  
  using type_token_t = int;
  using name_token_t = int;
  using token_t = int;

  struct Mapping {
  };
  
  struct String2TokenTransformer {

    string token2String(token_t);
    token_t string2token(string const &);
    
  };
  
  struct Token2TokenTransformer {

    token_t globalToken2localToken(token_t) const;
    token_t localToken2globalToken(token_t) const;
    
  };

  name_token_t name2LocalToken(string const & name) const;
  string localToken2name(string const & name) const;

  virtual name_token_t localNameToken2GlobalNameToken(name_token_t local_name_token) const;
  virtual name_token_t globalNameToken2LocalNameToken(name_token_t global_name_token) const;
  virtual type_token_t localTypeToken2GlobalTypeToken(type_token_t local_type_token) const;
  virtual type_token_t globalTypeToken2LocalTypeToken(type_token_t global_type_token) const;
  
  static name_token_t name2GlobalToken(string const & name);
  static string globalToken2Name(name_token_t global_name_token);

  static void preInfoNextInfo2addInfoDelInfo(MetadataManagerInterface const & pre,
					     MetadataManagerInterface const & next,
					     MetadataManagerInterface & add,
					     MetadataManagerInterface & del);
  
  static void preInfoAddInfoStmt2useInfo(MetadataManagerInterface const & pre,
					 MetadataManagerInterface const & add,
					 string const & stmt,
					 MetadataManagerInterface & use);

  // predict, and change this to cur_next
  void predictNextInfoUseInfo(MetadataManagerInterface const & old_add,
			      MetadataManagerInterface const & old_del,
			      MetadataManagerInterface const & old_use,
			      MetadataManagerInterface & cur_use,
			      Mapping & old_use2cur_use);

  // predict, and change this to cur_next
  void predictNextInfoUseInfo(MetadataManagerInterface const & old_use,
			      MetadataManagerInterface & cur_use,
			      Mapping & old_use2cur_use);  

  static void stmtTransfer(Mapping const & old_use2cur_use, string const & old_stmt, string & cur_stmt);

  void addMasterInfo(string const & type, string const & name);
  void addSubInfo(string const & parent_name, string const & type, string const & name);

  virtual void addMasterInfoLocal(type_token_t type, name_token_t name);
  virtual void addSubInfoLocal(name_token_t parent_name, type_token_t type, name_token_t name);

  void addMasterInfoGlobal(type_token_t type, name_token_t name);
  void addSubInfoGlobal(name_token_t parent_name, type_token_t type, name_token_t name);

  // void masterSubtract(MetadataManagerInterface const & x);
  // void subSubtract(MetadataManagerInterface const & x);
  void subtract(MetadataManagerInterface const & x);
  
  static void InfoSubtract(MetadataManagerInterface const & x,
			   MetadataManagerInterface const & y,
			   MetadataManagerInterface & res);

  void subset(vector<string> const & names, MetadataManagerInterface & res);
  void subsetGlobal(vector<name_token_t> const & names, MetadataManagerInterface & res);
  virtual void subsetLocal(vector<name_token_t> const & names, MetadataManagerInterface & res);

private:
  

  int tot_type;
  int tot_name;
  vector<name_token_t> local_names;
  vector<type_token_t> local_name_to_type;
  vector<vector<name_token_t> > local_type_to_master_names;             // map[list]
  
  vector<Token2TokenTransformer> local_master_name_to_sub_name_transformer;
  vector<Token2TokenTransformer> local_master_name_to_sub_type_transformer;
  vector<vector<name_token_t> > local_master_name_to_sub_names;         // map[list], local_name_token_t -> list[sub_name_token_t]
  vector<vector<type_token_t> > local_master_name_to__sub_name_to_type; // map[map],  local_name_token_t -> ( sub_name_token_t -> local_type_t )
  vector<vector<vector<name_token_t> > > local_master_name_to__sub_type_to_name; // map[map[list]], local_name_token_t -> ( sub_type_t ->  )
  
  vector<boost::dynamic_bitset<> > local_type_to_matched_master_name;
};

#endif
