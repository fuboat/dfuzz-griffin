#include "../include/utils.h"
#include <dirent.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <unistd.h>

#include <sstream>

#define SKIP_KEYWORD_PATH "./skip_keyword"

void trim_string(string &res){
    int count = 0;
    int idx = 0;
    bool expect_space = false;
    for(int i = 0; i < res.size(); i++){
        if(res[i] == ';' && i != res.size() - 1){
            res[i+1] = '\n';
        }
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

string gen_string(){
    return string("x");
}

double gen_float(){
    return 1.2;
}

long gen_long(){
    return 1;
}

int gen_int(){
    return 1;
}


typedef unsigned long uint64_t;



SqlStmt * parser(string sql){

    yyscan_t scanner;
    YY_BUFFER_STATE state;

    SqlStmt * p = new SqlStmt();


    if (ff_lex_init(&scanner)) {
        return NULL;
    }
    state = ff__scan_string(sql.c_str(), scanner);

    //open debug
    // extern int ff_debug;
    // ff_debug = 1;

    int ret = ff_parse(p, scanner);

    ff__delete_buffer(state, scanner);
    ff_lex_destroy(scanner);
    if(ret != 0){
        // cerr<<"error:"<<ret<<endl;
        p->deep_delete();
        return NULL;
    }
    
    return p;
}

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

vector<string> get_all_files_in_dir( const char * dir_name  )
{
        vector<string> file_list;
         if( NULL == dir_name  )
         {
               cout<<" dir_name is null ! "<<endl;
                 return file_list;
                  
         }
          
          struct stat s;
           lstat( dir_name , &s  );
            if( ! S_ISDIR( s.st_mode  )  )
            {
                  cout<<"dir_name is not a valid directory !"<<endl;
                    return file_list;
                     
            }
             
             struct dirent * filename;    // return value for readdir()
               DIR * dir;                   // return value for opendir()
                dir = opendir( dir_name  );
                 if( NULL == dir  )
                 {
                       cout<<"Can not open dir "<<dir_name<<endl;
                         return file_list;
                          
                 }
                  cout<<"Successfully opened the dir !"<<endl;
                   
                   while( ( filename = readdir(dir)  ) != NULL  )
                   {
                         if( strcmp( filename->d_name , "."  ) == 0 || 
                                    strcmp( filename->d_name , ".." ) == 0    )
                                continue;
                           cout<<filename->d_name <<endl;
                                   file_list.push_back(string(filename->d_name));
                                    
                   }
                       return file_list;
                       
}


void strip(std::string &str ){
    if  (!(str.length() == 0)) {
    auto w = std::string(" ") ;
    auto n = std::string("\n") ;
    auto r = std::string("\t") ;
    auto t = std::string("\r") ;
    auto v = std::string(1 ,str.front()); 
    while((v == w) or(v==t)or(v==r)or(v==n)) {str.erase(str.begin()) ; if (str.empty()) return; v = std::string(1 ,str.front()); }
    v = std::string(1 , str.back()) ; 
    while((v ==w) or(v==t)or(v==r)or(v==n)) {str.erase(str.end() - 1 ); if (str.empty()) return; v = std::string(1 , str.back()) ;}
    // std::cout << str ; 
    }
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
