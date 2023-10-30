#include "../include/utils.h"
#include <dirent.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>
#include <sstream>

#define SKIP_KEYWORD_PATH "./skip_keyword"

string ltrim(const string& str){
    int pos = str.find_first_not_of(" \n\r\t");
    if(pos>0)
        return str.substr(pos);
    else
        return str;
}

string rtrim(const string& str){
    return str.substr(0,str.find_last_not_of(" \n\r\t")+1);
}

string trim(const string& str){
    return ltrim(rtrim(str));
}

bool startWith(const string &str, const string &head) {
	return str.compare(0, head.size(), head) == 0;
}

string get_string_by_type(IRTYPE type){
    
#define DECLARE_CASE(classname) \
    if (type == k##classname) return #classname ;
    
    ALLCLASS(DECLARE_CASE);
#undef DECLARE_CASE

    return "";
}

string magic_string_generator(string &s){
    unsigned int i = get_rand_int(100);
    if(i < 80) return s;
    return "**%s**";
}

void print_v_ir(vector<IR *> &v_ir_collector){
    for(auto ir: v_ir_collector){
        if(ir->operand_num_ == 0){
            if(ir->type_ == kconst_int)
                cout << ir->name_ << " = .int." << ir->int_val_ << endl;
            else if(ir->type_ == kconst_float)
                cout << ir->name_ << " = .float." << ir->f_val_ << endl;
            else if(ir->type_ == kBoolLiteral)
                cout << ir->name_ << " = .bool." << ir->b_val_ << endl; 
            else
                cout << ir->name_ << " = .str." << ir->str_val_ << endl;
            
        }
        else if(ir->operand_num_ == 1){      
            string res = "";        
            if(ir->op_ != NULL){
                res += ir->op_->prefix_ + " ";
                res += ir->left_->name_ + " ";
                res += ir->op_->middle_ + " ";
                res += ir->op_->suffix_ + " ";
            } 
            cout << ir->name_ << " = " << res << endl;
        }
        else if(ir->operand_num_ == 2){
            string res = "";
            if(ir->op_ != NULL){
                res += ir->op_->prefix_ + " ";
                res += ir->left_->name_ + " ";
                res += ir->op_->middle_ + " ";
                res += ir->right_->name_ + " ";
                res += ir->op_->suffix_ + " ";
            }
            cout << ir->name_ << " = " << res << endl;
        }
    } 

    return;  
}

void print_ir(IR * ir){
    
    if(ir->left_ != NULL) print_ir(ir->left_);
    if(ir->right_ != NULL) print_ir(ir->right_);
    
    if(ir->operand_num_ == 0){
        if(ir->type_ == kconst_int)
                cout << ir->name_ << " = .int." << ir->int_val_ << endl;
            else if(ir->type_ == kconst_float)
                cout << ir->name_ << " = .float." << ir->f_val_ << endl;
            else if(ir->type_ == kBoolLiteral)
                cout << ir->name_ << " = .bool." << ir->b_val_ << endl; 
            else
                cout << ir->name_ << " = .str." << ir->str_val_ << endl;
    }
    else if(ir->operand_num_ == 1){      
        string res = "";        
        if(ir->op_ != NULL){
            res += ir->op_->prefix_ + " ";
            res += ir->left_->name_ + " ";
            res += ir->op_->middle_ + " ";
            res += ir->op_->suffix_ + " ";
        }
        cout << ir->name_ << " = " << res << endl;
    }
    else if(ir->operand_num_ == 2){
        string res = "";
        if(ir->op_ != NULL){
            res += ir->op_->prefix_ + " ";
            res += ir->left_->name_ + " ";
            res += ir->op_->middle_ + " ";
            res += ir->right_->name_ + " ";
            res += ir->op_->suffix_ + " ";
        }
        cout << ir->name_ << " = " << res << endl;
    }


    return;
}

extern std::vector<std::string> lex_string_literals;  // need to release manually (e.g. lex_string_literals.clear()).

void lexyacc_delete() {
  lex_string_literals.clear();
  for (auto ptr : lex_alloc_spaces) {
    delete ptr;
  }
  lex_alloc_spaces.clear();
}

Program * parser(string sql){

    lexyacc_delete();

    yyscan_t scanner;
    YY_BUFFER_STATE state;
    Program * p = new Program();

    if (ff_lex_init(&scanner)) {
        return NULL;
    }
    state = ff__scan_string(sql.c_str(), scanner);

    int ret = ff_parse(p, scanner);

    ff__delete_buffer(state, scanner);
    ff_lex_destroy(scanner);
    if(ret != 0){
        p->deep_delete();
        return NULL;
    }
    
    return p;
}

typedef unsigned long uint64_t;

uint64_t fucking_hash ( const void * key, int len )
{
	const uint64_t m = 0xc6a4a7935bd1e995;
	const int r = 47;
	uint64_t h = 0xdeadbeefdeadbeef ^ (len * m);

	const uint64_t * data = (const uint64_t *)key;
	const uint64_t * end = data + (len/8);

	while(data != end)
	{
		uint64_t k = *data++;

		k *= m; 
		k ^= k >> r; 
		k *= m; 
		
		h ^= k;
		h *= m; 
	}

	const unsigned char * data2 = (const unsigned char*)data;

	switch(len & 7)
	{
	case 7: h ^= uint64_t(data2[6]) << 48;
	case 6: h ^= uint64_t(data2[5]) << 40;
	case 5: h ^= uint64_t(data2[4]) << 32;
	case 4: h ^= uint64_t(data2[3]) << 24;
	case 3: h ^= uint64_t(data2[2]) << 16;
	case 2: h ^= uint64_t(data2[1]) << 8;
	case 1: h ^= uint64_t(data2[0]);
	        h *= m;
	};
 
	h ^= h >> r;
	h *= m;
	h ^= h >> r;

	return h;
} 

void trim_string(string &res){
    int count = 0;
    int idx = 0;
    bool expect_space = false;
    for(int i = 0, sz = res.size(); i < sz; i++){
        if(res[i] == ' '){
            if(expect_space == false){
                continue;
            }else{
                expect_space = false;
                res[idx++] = res[i];
                count ++;
            }
        }else{
            expect_space = true;
            res[idx++] = res[i];
            count ++;
        }
    }
    res.resize(count);
}


vector<string> get_all_files_in_dir( const char * dir_name )
{
    vector<string> file_list;
	// check the parameter !
	if( NULL == dir_name )
	{
		cout<<" dir_name is null ! "<<endl;
		return file_list;
	}
 
	// check if dir_name is a valid dir
	struct stat s;
	lstat( dir_name , &s );
	if( ! S_ISDIR( s.st_mode ) )
	{
		cout<<"dir_name is not a valid directory !"<<endl;
		return file_list;
	}
	
	struct dirent * filename;    // return value for readdir()
 	DIR * dir;                   // return value for opendir()
	dir = opendir( dir_name );
	if( NULL == dir )
	{
		cout<<"Can not open dir "<<dir_name<<endl;
		return file_list;
	}
	cout<<"Successfully opened the dir !"<<endl;
	
	/* read all the files in the dir ~ */
	while( ( filename = readdir(dir) ) != NULL )
	{
		// get rid of "." and ".."
		if( strcmp( filename->d_name , "." ) == 0 || 
			strcmp( filename->d_name , "..") == 0    )
			continue;
		cout<<filename->d_name <<endl;
        file_list.push_back(string(filename->d_name));
	}
	closedir(dir);
    	return file_list;
} 


IR * deep_copy(const IR * root){
    IR * left = NULL, * right = NULL, * copy_res;

    if(root->left_) left = deep_copy(root->left_); // do you have a second version for deep_copy that accept only one argument?                                                  
    if(root->right_) right = deep_copy(root->right_);//no I forget to update here

    if(root->op_ != NULL)
        copy_res = new IR(root->type_, OP3(root->op_->prefix_, root->op_->middle_, root->op_->suffix_), 
                    left, right, root->f_val_, root->str_val_, root->name_, root->mutated_times_);
    else
        copy_res = new IR(root->type_, NULL, left, right, root->f_val_, root->str_val_, root->name_, root->mutated_times_);
    
    copy_res->id_type_ = root->id_type_;

    return copy_res;

}

void deep_delete(IR * root){
    if(root->left_) deep_delete(root->left_);
    if(root->right_) deep_delete(root->right_);
    
    if(root->op_) delete root->op_;

    delete root;
}

void split_string(char *str,char *delim,vector<string> &strs_out){

    string sstr,sdelim(delim),tmp; 
    stringstream sstream(str);
    
	if("" == std::string(str)) return ;  

    while(getline(sstream,tmp)){
        // tmp = ltrim(tmp);
        tmp = trim(tmp);
        if(!startWith(tmp,"#") && !startWith(tmp,"--")){
            sstr.append(tmp);
        }
    }

    char *tmp_str = new char[sstr.length() + 1];
    memset(tmp_str,0,sstr.length() + 1);
    strcpy(tmp_str, sstr.c_str());  

	char *p = strtok(tmp_str, delim);  
	while(p) {  
		string s = p;  

        if(s.length()>3 ){
            // cout<<"==>"<<s<<","<<s.length()<<endl;
            s = ltrim(s);

            if(startWith(s,"#") || startWith(s,"--")){
                int pos = s.find('\n');
                if(pos==-1){
                    pos = s.find('\0');
                }
                if(pos==-1){
                    pos = s.length()-1;
                }
                // cout<<"-->"<<s<<","<<pos<<endl;
                s.erase(0,pos+1);
            }
            if( trim(s).length()>2){
                strs_out.push_back(trim(s));  
            }
                
        }
		    
		p = strtok(NULL, delim);  
	}  
 
	return ;  
}

std::vector<std::string> splitlines(const std::string & str) {
  FILE * skip_keyword_f = fopen(SKIP_KEYWORD_PATH, "r");
  vector<string> skip_keywords;
  
  if (skip_keyword_f != NULL) {
    static char key[100];
    while (fscanf(skip_keyword_f, "%s", key) == 1) {
      skip_keywords.push_back(string(key));
    }
    fclose(skip_keyword_f);
  }
  
  stringstream stream(str);
  string line_str;

  std::vector<std::string> stmts;
  
  while (std::getline(stream, line_str)) {
    // TODO: Is the empty str check right?

    bool will_skip = false;

    // discard stmt too long
    
    if (line_str.size() > 200) {
      continue;
    }
    
    trim_string(line_str);
    
    // For common testcase, we need to check skip keywords to avoid infinity loop.
    for (const auto & keyword : skip_keywords) {
      if (line_str.find(keyword) != string::npos) {
	will_skip = true;
	break;
      }
    }

    // convert "" to ''
    for (auto & c : line_str)
      if (c == '"')
	c = '\'';
    
    if (!will_skip && line_str.size() > 5) {
      if (line_str.back() != ';')
	line_str.push_back(';');    
      stmts.push_back(line_str);
    }
  }

  return stmts;
}

string unionlines(const vector<string> & stmts) {
  string result;

  for (const auto & stmt : stmts) {
    result += stmt + "\n";
  }

  return result;
}
