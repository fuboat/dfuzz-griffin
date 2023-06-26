#ifndef __AST_H__
#define __AST_H__
#include <vector>
#include <string>
#include "define.h"
#include <iostream>
#include <memory>
using namespace std;

enum NODETYPE{
#define DECLARE_TYPE(v)  \
    v,
ALLTYPE(DECLARE_TYPE)
#undef DECLARE_TYPE
};
typedef NODETYPE IRTYPE;

enum CASEIDX{
    CASE0,CASE1,CASE2,CASE3,CASE4,CASE5,CASE6,CASE7,CASE8,CASE9,CASE10,CASE11,CASE12,CASE13,CASE14,CASE15,CASE16,CASE17,CASE18,CASE19,CASE20,CASE21,CASE22,CASE23,CASE24,CASE25,CASE26,CASE27,CASE28,CASE29,CASE30,CASE31,CASE32,CASE33,CASE34,CASE35,CASE36,CASE37,CASE38,CASE39,CASE40,CASE41,CASE42,CASE43,CASE44,CASE45,CASE46,CASE47,CASE48,CASE49,CASE50,CASE51,CASE52,CASE53,CASE54,CASE55,CASE56,CASE57,CASE58,CASE59,CASE60,CASE61,CASE62,CASE63,CASE64,CASE65,CASE66,CASE67,CASE68,CASE69,CASE70,CASE71,CASE72,CASE73,CASE74,CASE75,CASE76,CASE77,CASE78,CASE79,CASE80,CASE81,CASE82,CASE83,CASE84,CASE85,CASE86,CASE87,CASE88,CASE89,CASE90,CASE91,CASE92,CASE93,CASE94,CASE95,CASE96,CASE97,CASE98,CASE99,CASE100,CASE101,CASE102,CASE103,CASE104,CASE105,CASE106,CASE107,CASE108,CASE109,CASE110,CASE111,CASE112,CASE113,CASE114,CASE115,CASE116,CASE117,CASE118,CASE119,CASE120,CASE121,CASE122,CASE123,CASE124,CASE125,CASE126,CASE127,CASE128,CASE129,CASE130,CASE131,CASE132,CASE133,CASE134,CASE135,CASE136,CASE137,CASE138,CASE139,CASE140,CASE141,CASE142,CASE143,CASE144,CASE145,CASE146,CASE147,CASE148,CASE149,CASE150,CASE151,CASE152,CASE153,CASE154,CASE155,CASE156,CASE157,CASE158,CASE159,CASE160,CASE161,CASE162,CASE163,CASE164,CASE165,CASE166,CASE167,CASE168,CASE169,CASE170,CASE171,CASE172,CASE173,CASE174,CASE175,CASE176,CASE177,CASE178,CASE179,CASE180,CASE181,CASE182,CASE183,CASE184,CASE185,CASE186,CASE187,CASE188,CASE189,CASE190,CASE191,CASE192,CASE193,CASE194,CASE195,CASE196,CASE197,CASE198,CASE199,CASE200,CASE201,CASE202,CASE203,CASE204,CASE205,CASE206,CASE207,CASE208,CASE209,CASE210,CASE211,CASE212,CASE213,CASE214,CASE215,CASE216,CASE217,CASE218,CASE219,CASE220,CASE221,CASE222,CASE223,CASE224,CASE225,CASE226,CASE227,CASE228,CASE229,CASE230,CASE231,CASE232,CASE233,CASE234,CASE235,CASE236,CASE237,CASE238,CASE239,CASE240,CASE241,CASE242,CASE243,CASE244,CASE245,CASE246,CASE247,CASE248,CASE249,CASE250,CASE251,CASE252,CASE253,CASE254,CASE255,CASE256,CASE257,CASE258,CASE259,CASE260,CASE261,CASE262,CASE263,CASE264,CASE265,CASE266,CASE267,CASE268,CASE269,CASE270,CASE271,CASE272,CASE273,CASE274,CASE275,CASE276,CASE277,CASE278,CASE279,CASE280,CASE281,CASE282,CASE283,CASE284,CASE285,CASE286,CASE287,CASE288,CASE289,CASE290,CASE291,CASE292,CASE293,CASE294,CASE295,CASE296,CASE297,CASE298,CASE299,CASE300,CASE301,CASE302,CASE303,CASE304,CASE305,CASE306,CASE307,CASE308,CASE309,CASE310,CASE311,CASE312,CASE313,CASE314,CASE315,CASE316,CASE317,CASE318,CASE319,CASE320,CASE321,CASE322,CASE323,CASE324,CASE325,CASE326,CASE327,CASE328,CASE329,CASE330,CASE331,CASE332,CASE333,CASE334,CASE335,CASE336,CASE337,CASE338,CASE339,CASE340,CASE341,CASE342,CASE343,CASE344,CASE345,CASE346,CASE347,CASE348,CASE349,CASE350,CASE351,CASE352,CASE353,CASE354,CASE355,CASE356,CASE357,CASE358,CASE359,CASE360,CASE361,CASE362,CASE363,CASE364,CASE365,CASE366,CASE367,CASE368,CASE369,CASE370,CASE371,CASE372,CASE373,CASE374,CASE375,CASE376,CASE377,CASE378,CASE379,CASE380,CASE381,CASE382,CASE383,CASE384,CASE385,CASE386,CASE387,CASE388,CASE389,CASE390,CASE391,CASE392,CASE393,CASE394,CASE395,CASE396,CASE397,CASE398,CASE399,CASE400,CASE401,CASE402,CASE403,CASE404,CASE405,CASE406,CASE407,CASE408,CASE409,CASE410,CASE411,CASE412,CASE413,CASE414,CASE415,CASE416,CASE417,CASE418,CASE419,CASE420,CASE421,CASE422,CASE423,CASE424,CASE425,CASE426,CASE427,CASE428,CASE429,CASE430,CASE431,CASE432,CASE433,CASE434,CASE435,CASE436,CASE437,CASE438,CASE439,CASE440,CASE441,CASE442,CASE443,CASE444,CASE445,CASE446,CASE447,CASE448,CASE449,CASE450,CASE451,CASE452,CASE453,CASE454,CASE455,CASE456,CASE457,CASE458,CASE459,CASE460,CASE461,CASE462,CASE463,CASE464,CASE465,CASE466,CASE467,CASE468,CASE469,CASE470,CASE471,CASE472,CASE473,CASE474,CASE475,CASE476,CASE477,CASE478,CASE479,CASE480,CASE481,CASE482,CASE483,CASE484,CASE485,CASE486,CASE487,CASE488,CASE489,CASE490,CASE491,CASE492,CASE493,CASE494,CASE495,CASE496,CASE497,CASE498,CASE499,CASE500,CASE501,CASE502,CASE503,CASE504,CASE505,CASE506,CASE507,CASE508,CASE509,CASE510,CASE511,CASE512,CASE513,CASE514,CASE515,CASE516,CASE517,CASE518,CASE519,CASE520,CASE521,CASE522,CASE523,CASE524,CASE525,CASE526,CASE527,CASE528,CASE529,CASE530,CASE531,CASE532,CASE533,CASE534,CASE535,CASE536,CASE537,CASE538,CASE539,CASE540,CASE541,CASE542,CASE543,CASE544,CASE545,CASE546,CASE547,CASE548,CASE549,CASE550,CASE551,CASE552,CASE553,CASE554,CASE555,CASE556,CASE557,CASE558,CASE559,CASE560,CASE561,CASE562,CASE563,CASE564,CASE565,CASE566,CASE567,CASE568,CASE569,CASE570,CASE571,CASE572,CASE573,CASE574,CASE575,CASE576,CASE577,CASE578,CASE579,CASE580,CASE581,CASE582,CASE583,CASE584,CASE585,CASE586,CASE587,CASE588,CASE589,CASE590,CASE591,CASE592,CASE593,CASE594,CASE595,CASE596,CASE597,CASE598,CASE599,CASE600,CASE601,CASE602,CASE603,CASE604,CASE605,CASE606,CASE607,CASE608,CASE609,CASE610,CASE611,CASE612,CASE613,CASE614,CASE615,CASE616,CASE617,CASE618,CASE619,CASE620,CASE621,CASE622,CASE623,CASE624,CASE625,CASE626,CASE627,CASE628,CASE629,CASE630,CASE631,CASE632,CASE633,CASE634,CASE635,CASE636,CASE637,CASE638,CASE639,CASE640,CASE641,CASE642,CASE643,CASE644,CASE645,CASE646,CASE647,CASE648,CASE649,CASE650,CASE651,CASE652,CASE653,CASE654,CASE655,CASE656,CASE657,CASE658,CASE659,CASE660,CASE661,CASE662,CASE663,CASE664,CASE665,CASE666,CASE667,CASE668,CASE669,CASE670,CASE671,CASE672,CASE673,CASE674,CASE675,CASE676,CASE677,CASE678,CASE679,CASE680,CASE681,CASE682,CASE683,CASE684,CASE685,CASE686,CASE687,CASE688,CASE689,CASE690,CASE691,CASE692,CASE693,CASE694,CASE695,CASE696,CASE697,CASE698,CASE699,CASE700,CASE701,CASE702,CASE703,CASE704,CASE705,CASE706,CASE707,CASE708,CASE709,CASE710,CASE711,CASE712,CASE713,CASE714,CASE715,CASE716,CASE717,CASE718,CASE719,CASE720,CASE721,CASE722,CASE723,CASE724,CASE725,CASE726,CASE727,CASE728,CASE729,CASE730,CASE731,CASE732,CASE733,CASE734,CASE735,CASE736,CASE737,CASE738,CASE739,CASE740,CASE741,CASE742,CASE743,CASE744,CASE745,CASE746,CASE747,CASE748,CASE749,CASE750,CASE751,CASE752,CASE753,CASE754,CASE755,CASE756,CASE757,CASE758,CASE759,CASE760,CASE761,CASE762,CASE763,CASE764,CASE765,CASE766,CASE767,CASE768,CASE769,CASE770,CASE771,CASE772,CASE773,CASE774,CASE775,CASE776,CASE777,CASE778,CASE779,CASE780,CASE781,CASE782,CASE783,CASE784,CASE785,CASE786,CASE787,CASE788,CASE789,CASE790,CASE791,CASE792,CASE793,CASE794,CASE795,CASE796,CASE797,CASE798,CASE799
};

enum DATATYPE{
#define DECLARE_TYPE(v)  \
    k##v,
ALLDATATYPE(DECLARE_TYPE)
#undef DECLARE_TYPE
};



#define GEN_NAME() \
    name_ = gen_id_name();


static unsigned long g_id_counter;

static inline void reset_id_counter(){
    g_id_counter = 0;
}

static string gen_id_name(){
    return "v" + to_string(g_id_counter++);
}

class IROperator{
public:
    IROperator(string prefix="", string middle="", string suffix=""): 
        prefix_(prefix), middle_(middle), suffix_(suffix) {}

    string prefix_;
    string middle_;
    string suffix_;
};

enum UnionType{
    kUnionUnknown = 0,
    kUnionString = 1,
    kUnionFloat,
    kUnionInt,
    kUnionLong,
    kUnionBool,
};


enum DATAFLAG {
	 kUse = 0x8,
	 kMapToClosestOne = 0x10,
	 kNoSplit = 0x100,
	 kGlobal = 0x4,
	 kReplace = 0x40,
	 kUndefine = 0x2,
	 kAlias = 0x80,
	 kMapToAll = 0x20,
	 kDefine = 0x1,
};
#define isUse(a) ((a) & kUse)
#define isMapToClosestOne(a) ((a) & kMapToClosestOne)
#define isNoSplit(a) ((a) & kNoSplit)
#define isGlobal(a) ((a) & kGlobal)
#define isReplace(a) ((a) & kReplace)
#define isUndefine(a) ((a) & kUndefine)
#define isAlias(a) ((a) & kAlias)
#define isMapToAll(a) ((a) & kMapToAll)
#define isDefine(a) ((a) & kDefine)

class IR;
typedef IR *IR_ptr;
class IR{
public:
  
 IR(const IR & ir)
  {
    *this = ir;
    if (this->op_ != NULL)
      this->op_ = new IROperator(*(this->op_));
  }
  
    IR(IRTYPE type,  IROperator * op, IR_ptr left=NULL, IR_ptr right=NULL):
        type_(type), op_(op), left_(left), right_(right), operand_num_((!!right)+(!!left)), data_type__(kDataWhatever){
            GEN_NAME();
        }

    IR(IRTYPE type, string str_val, DATATYPE data_type=kDataWhatever, int scope = -1, DATAFLAG flag = kUse):
        type_(type), str_val_(str_val), op_(NULL), left_(NULL), right_(NULL), operand_num_
    (0), data_type__(data_type), scope_(scope) , data_flag_(flag){
            GEN_NAME();
        }

    IR(IRTYPE type, bool b_val, DATATYPE data_type=kDataWhatever, int scope = -1, DATAFLAG flag = kUse):
        type_(type), bool_val_(b_val),left_(NULL), op_(NULL), right_(NULL), operand_num_(0), data_type__(kDataWhatever), scope_(scope) , data_flag_(flag){
            GEN_NAME();
        }
    
    IR(IRTYPE type, unsigned long long_val, DATATYPE data_type=kDataWhatever, int scope = -1, DATAFLAG flag = kUse):
        type_(type), long_val_(long_val),left_(NULL), op_(NULL), right_(NULL), operand_num_(0), data_type__(kDataWhatever), scope_(scope) , data_flag_(flag){
            GEN_NAME();
        }
    
    IR(IRTYPE type, int int_val, DATATYPE data_type=kDataWhatever, int scope = -1, DATAFLAG flag = kUse):
        type_(type), int_val_(int_val),left_(NULL), op_(NULL), right_(NULL), operand_num_(0), data_type__(kDataWhatever), scope_(scope) , data_flag_(flag){
            GEN_NAME();
    }

    IR(IRTYPE type, double f_val, DATATYPE data_type=kDataWhatever, int scope = -1, DATAFLAG flag = kUse):
        type_(type), float_val_(f_val),left_(NULL), op_(NULL), right_(NULL), operand_num_(0), data_type__(kDataWhatever), scope_(scope) , data_flag_(flag){
            GEN_NAME();
        }

    IR(IRTYPE type, IROperator * op, IR_ptr left, IR_ptr right, double f_val, string str_val, string name, unsigned int mutated_times, int scope, DATAFLAG flag):
        type_(type), op_(op), left_(left), right_(right), operand_num_((!!right)+(!!left)), name_(name), str_val_(str_val),
        float_val_(f_val), mutated_times_(mutated_times), data_type__(kDataWhatever), scope_(scope), data_flag_(flag){

        }

    IR(const IR_ptr ir, IR_ptr left, IR_ptr right){
        this->type_ = ir->type_;
        if(ir->op_ != NULL)
            this->op_ = OP3(ir->op_->prefix_, ir->op_->middle_, ir->op_->suffix_);
        else{
            this->op_ = OP0();
        }
        this->left_ = left;
        this->right_ = right;
        this->str_val_ = ir->str_val_;
        this->long_val_ = ir->long_val_;
        this->data_type__ = ir->data_type__;
        this->scope_ = ir->scope_;
        this->data_flag_ = ir->data_flag_;
        this->name_ = ir->name_;
        this->operand_num_ = ir->operand_num_;
        this->mutated_times_ = ir->mutated_times_;
    }

    union{
        int int_val_;
        unsigned long long_val_;
        double float_val_;
        bool bool_val_;
    };


    int scope_;
    DATAFLAG data_flag_;
    DATATYPE data_type__;
    IRTYPE type_;
    string name_;

    string str_val_;
    //int int_val_ = 0xdeadbeef;
    //double float_val_ = 1.234;

    IROperator* op_;
    IR_ptr left_;
    IR_ptr right_;
    int operand_num_;
    unsigned int mutated_times_ = 0;

    string to_string();
    string to_string_core();
    unsigned long to_hash_value();
};

class Node{
public:
    void set_sub_type(unsigned int i){case_idx_ = i;}
    NODETYPE type_;
    DATATYPE data_type__;
    DATAFLAG data_flag_;
    int scope_;
    unsigned int case_idx_;
    virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
    virtual int generate(int depth){}
    virtual void deep_delete(){}
    Node(){};
    ~Node(){};
};

Node* generate_ast_node_by_type(IRTYPE);

DATATYPE get_datatype_by_string(string s);

NODETYPE get_nodetype_by_string(string s);

string get_string_by_nodetype(NODETYPE tt);
string get_string_by_datatype(DATATYPE tt);
IR_ptr deep_copy(IR_ptr root);

void deep_delete(IR_ptr root);


#define DECLARE_CLASS(v) \
    class v ; 
ALLCLASS(DECLARE_CLASS);
#undef DECLARE_CLASS

class SqlStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ParseToplevel * parse_toplevel_;
};

class ParseToplevel:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Plassignstmt * plassignstmt_;
        PlpgsqlExpr * plpgsql_expr_;
        Typename * typename_;
        Stmtmulti * stmtmulti_;
};

class Stmtmulti:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ToplevelStmt * toplevel_stmt_;
        Stmtmulti * stmtmulti_;
};

class ToplevelStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Transactionstmtlegacy * transactionstmtlegacy_;
        Stmt * stmt_;
};

class Stmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Createfdwstmt * createfdwstmt_;
        Dropopclassstmt * dropopclassstmt_;
        Deallocatestmt * deallocatestmt_;
        Dropcaststmt * dropcaststmt_;
        Altercompositetypestmt * altercompositetypestmt_;
        Createstmt * createstmt_;
        Createforeignserverstmt * createforeignserverstmt_;
        Createschemastmt * createschemastmt_;
        Viewstmt * viewstmt_;
        Deletestmt * deletestmt_;
        Altersubscriptionstmt * altersubscriptionstmt_;
        Createrolestmt * createrolestmt_;
        Grantstmt * grantstmt_;
        Alterfdwstmt * alterfdwstmt_;
        Alterfunctionstmt * alterfunctionstmt_;
        Rulestmt * rulestmt_;
        Variableshowstmt * variableshowstmt_;
        Alterextensionstmt * alterextensionstmt_;
        Closeportalstmt * closeportalstmt_;
        Createtransformstmt * createtransformstmt_;
        Analyzestmt * analyzestmt_;
        Altertsdictionarystmt * altertsdictionarystmt_;
        Lockstmt * lockstmt_;
        Alteropfamilystmt * alteropfamilystmt_;
        Revokestmt * revokestmt_;
        Altertablestmt * altertablestmt_;
        Alterenumstmt * alterenumstmt_;
        Altersystemstmt * altersystemstmt_;
        Variableresetstmt * variableresetstmt_;
        Dropstmt * dropstmt_;
        Createtablespacestmt * createtablespacestmt_;
        Alterseqstmt * alterseqstmt_;
        Dropopfamilystmt * dropopfamilystmt_;
        Alterpublicationstmt * alterpublicationstmt_;
        Clusterstmt * clusterstmt_;
        Createplangstmt * createplangstmt_;
        Droprolestmt * droprolestmt_;
        Createforeigntablestmt * createforeigntablestmt_;
        Createfunctionstmt * createfunctionstmt_;
        Createamstmt * createamstmt_;
        Dostmt * dostmt_;
        Dropownedstmt * dropownedstmt_;
        Dropsubscriptionstmt * dropsubscriptionstmt_;
        Refreshmatviewstmt * refreshmatviewstmt_;
        Alterrolestmt * alterrolestmt_;
        Discardstmt * discardstmt_;
        Dropusermappingstmt * dropusermappingstmt_;
        Createeventtrigstmt * createeventtrigstmt_;
        Droptransformstmt * droptransformstmt_;
        Seclabelstmt * seclabelstmt_;
        Alterownerstmt * alterownerstmt_;
        Createdomainstmt * createdomainstmt_;
        Createseqstmt * createseqstmt_;
        Alteroperatorstmt * alteroperatorstmt_;
        Createcaststmt * createcaststmt_;
        Createopclassstmt * createopclassstmt_;
        Alterextensioncontentsstmt * alterextensioncontentsstmt_;
        Createusermappingstmt * createusermappingstmt_;
        Declarecursorstmt * declarecursorstmt_;
        Createsubscriptionstmt * createsubscriptionstmt_;
        Insertstmt * insertstmt_;
        Removeoperstmt * removeoperstmt_;
        Renamestmt * renamestmt_;
        Alterdomainstmt * alterdomainstmt_;
        Creategroupstmt * creategroupstmt_;
        Removeaggrstmt * removeaggrstmt_;
        Createpublicationstmt * createpublicationstmt_;
        Truncatestmt * truncatestmt_;
        Updatestmt * updatestmt_;
        Fetchstmt * fetchstmt_;
        Alterdatabasestmt * alterdatabasestmt_;
        Createopfamilystmt * createopfamilystmt_;
        Alterobjectschemastmt * alterobjectschemastmt_;
        Alterrolesetstmt * alterrolesetstmt_;
        Preparestmt * preparestmt_;
        Constraintssetstmt * constraintssetstmt_;
        Creatematviewstmt * creatematviewstmt_;
        Reassignownedstmt * reassignownedstmt_;
        Alterstatsstmt * alterstatsstmt_;
        Executestmt * executestmt_;
        Callstmt * callstmt_;
        Removefuncstmt * removefuncstmt_;
        Createasstmt * createasstmt_;
        Altergroupstmt * altergroupstmt_;
        Createuserstmt * createuserstmt_;
        Altertsconfigurationstmt * altertsconfigurationstmt_;
        Unlistenstmt * unlistenstmt_;
        Alterusermappingstmt * alterusermappingstmt_;
        Explainstmt * explainstmt_;
        Commentstmt * commentstmt_;
        Copystmt * copystmt_;
        Loadstmt * loadstmt_;
        Altereventtrigstmt * altereventtrigstmt_;
        Altertblspcstmt * altertblspcstmt_;
        Alterobjectdependsstmt * alterobjectdependsstmt_;
        Alterdefaultprivilegesstmt * alterdefaultprivilegesstmt_;
        Notifystmt * notifystmt_;
        Transactionstmt * transactionstmt_;
        Createassertionstmt * createassertionstmt_;
        Vacuumstmt * vacuumstmt_;
        Createpolicystmt * createpolicystmt_;
        Definestmt * definestmt_;
        Listenstmt * listenstmt_;
        Revokerolestmt * revokerolestmt_;
        Variablesetstmt * variablesetstmt_;
        Alterdatabasesetstmt * alterdatabasesetstmt_;
        Alterpolicystmt * alterpolicystmt_;
        Selectstmt * selectstmt_;
        Createextensionstmt * createextensionstmt_;
        Createtrigstmt * createtrigstmt_;
        Grantrolestmt * grantrolestmt_;
        Checkpointstmt * checkpointstmt_;
        Createstatsstmt * createstatsstmt_;
        Createconversionstmt * createconversionstmt_;
        Importforeignschemastmt * importforeignschemastmt_;
        Alterforeignserverstmt * alterforeignserverstmt_;
        Altertypestmt * altertypestmt_;
        Altercollationstmt * altercollationstmt_;
        Droptablespacestmt * droptablespacestmt_;
        Dropdbstmt * dropdbstmt_;
        Indexstmt * indexstmt_;
        Reindexstmt * reindexstmt_;
        Createdbstmt * createdbstmt_;
};

class Callstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncApplication * func_application_;
};

class Createrolestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optrolelist * optrolelist_;
        Roleid * roleid_;
        OptWith * opt_with_;
};

class OptWith:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Optrolelist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Createoptroleelem * createoptroleelem_;
        Optrolelist * optrolelist_;
};

class Alteroptrolelist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Alteroptroleelem * alteroptroleelem_;
        Alteroptrolelist * alteroptrolelist_;
};

class Alteroptroleelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
        Sconst * sconst_;
        Signediconst * signediconst_;
        Ident * ident_;
};

class Createoptroleelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
        Alteroptroleelem * alteroptroleelem_;
        Iconst * iconst_;
};

class Createuserstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optrolelist * optrolelist_;
        Roleid * roleid_;
        OptWith * opt_with_;
};

class Alterrolestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        OptWith * opt_with_;
        Alteroptrolelist * alteroptrolelist_;
};

class OptInDatabase:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Alterrolesetstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        OptInDatabase * opt_in_database_;
        Setresetclause * setresetclause_;
};

class Droprolestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
};

class Creategroupstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optrolelist * optrolelist_;
        Roleid * roleid_;
        OptWith * opt_with_;
};

class Altergroupstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        RoleList * role_list_;
        AddDrop * add_drop_;
};

class AddDrop:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createschemastmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        Optschemaeltlist * optschemaeltlist_;
        Colid * colid_;
        Optschemaname * optschemaname_;
};

class Optschemaname:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class Optschemaeltlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optschemaeltlist * optschemaeltlist_;
        SchemaStmt * schema_stmt_;
};

class SchemaStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Createseqstmt * createseqstmt_;
        Grantstmt * grantstmt_;
        Viewstmt * viewstmt_;
        Createstmt * createstmt_;
        Createtrigstmt * createtrigstmt_;
        Indexstmt * indexstmt_;
};

class Variablesetstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetRest * set_rest_;
};

class SetRest:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransactionModeList * transaction_mode_list_;
        SetRestMore * set_rest_more_;
};

class GenericSet:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VarName * var_name_;
        VarList * var_list_;
};

class SetRestMore:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        VarName * var_name_;
        DocumentOrContent * document_or_content_;
        GenericSet * generic_set_;
        ZoneValue * zone_value_;
        OptEncoding * opt_encoding_;
        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class VarName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VarName * var_name_;
        Colid * colid_;
};

class VarList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VarValue * var_value_;
        VarList * var_list_;
};

class VarValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Numericonly * numericonly_;
        OptBooleanOrString * opt_boolean_or_string_;
};

class IsoLevel:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptBooleanOrString:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class ZoneValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Constinterval * constinterval_;
        Sconst * sconst_;
        Ident * ident_;
        OptInterval * opt_interval_;
        Numericonly * numericonly_;
        Iconst * iconst_;
};

class OptEncoding:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class NonreservedwordOrSconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Nonreservedword * nonreservedword_;
};

class Variableresetstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ResetRest * reset_rest_;
};

class ResetRest:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericReset * generic_reset_;
};

class GenericReset:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VarName * var_name_;
};

class Setresetclause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetRest * set_rest_;
        Variableresetstmt * variableresetstmt_;
};

class Functionsetresetclause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetRestMore * set_rest_more_;
        Variableresetstmt * variableresetstmt_;
};

class Variableshowstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VarName * var_name_;
};

class Constraintssetstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ConstraintsSetList * constraints_set_list_;
        ConstraintsSetMode * constraints_set_mode_;
};

class ConstraintsSetList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedNameList * qualified_name_list_;
};

class ConstraintsSetMode:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Checkpointstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Discardstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Altertablestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterTableCmds * alter_table_cmds_;
        Name * name_1_;
        Name * name_2_;
        IndexPartitionCmd * index_partition_cmd_;
        RoleList * role_list_;
        QualifiedName * qualified_name_;
        RelationExpr * relation_expr_;
        OptNowait * opt_nowait_;
        PartitionCmd * partition_cmd_;
};

class AlterTableCmds:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterTableCmds * alter_table_cmds_;
        AlterTableCmd * alter_table_cmd_;
};

class PartitionCmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        Partitionboundspec * partitionboundspec_;
        OptConcurrently * opt_concurrently_;
};

class IndexPartitionCmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
};

class AlterTableCmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptCollateClause * opt_collate_clause_;
        GeneratedWhen * generated_when_;
        Optparenthesizedseqoptlist * optparenthesizedseqoptlist_;
        OptColumn * opt_column_;
        QualifiedName * qualified_name_;
        AnyName * any_name_;
        Name * name_;
        Rolespec * rolespec_;
        Iconst * iconst_;
        AlterIdentityColumnOptionList * alter_identity_column_option_list_;
        Colid * colid_1_;
        Colid * colid_2_;
        Optcolumncompression * optcolumncompression_;
        OptSetData * opt_set_data_;
        Constraintattributespec * constraintattributespec_;
        Tableconstraint * tableconstraint_;
        AlterGenericOptions * alter_generic_options_;
        Columndef * columndef_;
        ReplicaIdentity * replica_identity_;
        AlterColumnDefault * alter_column_default_;
        OptDropBehavior * opt_drop_behavior_;
        Typename * typename_;
        Reloptions * reloptions_;
        AlterUsing * alter_using_;
        Signediconst * signediconst_;
};

class AlterColumnDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class OptDropBehavior:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptCollateClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class AlterUsing:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class ReplicaIdentity:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Reloptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReloptionList * reloption_list_;
};

class OptReloptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Reloptions * reloptions_;
};

class ReloptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReloptionElem * reloption_elem_;
        ReloptionList * reloption_list_;
};

class ReloptionElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_1_;
        Collabel * collabel_2_;
        DefArg * def_arg_;
};

class AlterIdentityColumnOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterIdentityColumnOption * alter_identity_column_option_;
        AlterIdentityColumnOptionList * alter_identity_column_option_list_;
};

class AlterIdentityColumnOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Numericonly * numericonly_;
        OptWith * opt_with_;
        GeneratedWhen * generated_when_;
        Seqoptelem * seqoptelem_;
};

class Partitionboundspec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        HashPartbound * hash_partbound_;
        ExprList * expr_list_1_;
        ExprList * expr_list_2_;
};

class HashPartboundElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
        Nonreservedword * nonreservedword_;
};

class HashPartbound:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        HashPartboundElem * hash_partbound_elem_;
        HashPartbound * hash_partbound_;
};

class Altercompositetypestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterTypeCmds * alter_type_cmds_;
        AnyName * any_name_;
};

class AlterTypeCmds:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterTypeCmds * alter_type_cmds_;
        AlterTypeCmd * alter_type_cmd_;
};

class AlterTypeCmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptCollateClause * opt_collate_clause_;
        Colid * colid_;
        Tablefuncelement * tablefuncelement_;
        OptDropBehavior * opt_drop_behavior_;
        OptSetData * opt_set_data_;
        Typename * typename_;
};

class Closeportalstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CursorName * cursor_name_;
};

class Copystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptBinary * opt_binary_;
        Preparablestmt * preparablestmt_;
        CopyOptions * copy_options_;
        OptWith * opt_with_;
        WhereClause * where_clause_;
        OptProgram * opt_program_;
        CopyDelimiter * copy_delimiter_;
        CopyFileName * copy_file_name_;
        OptColumnList * opt_column_list_;
        QualifiedName * qualified_name_;
        CopyFrom * copy_from_;
};

class CopyFrom:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptProgram:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class CopyFileName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class CopyOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CopyGenericOptList * copy_generic_opt_list_;
        CopyOptList * copy_opt_list_;
};

class CopyOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CopyOptItem * copy_opt_item_;
        CopyOptList * copy_opt_list_;
};

class CopyOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAs * opt_as_;
        Sconst * sconst_;
        Columnlist * columnlist_;
};

class OptBinary:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class CopyDelimiter:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        OptUsing * opt_using_;
};

class OptUsing:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class CopyGenericOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CopyGenericOptList * copy_generic_opt_list_;
        CopyGenericOptElem * copy_generic_opt_elem_;
};

class CopyGenericOptElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        CopyGenericOptArg * copy_generic_opt_arg_;
};

class CopyGenericOptArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Numericonly * numericonly_;
        OptBooleanOrString * opt_boolean_or_string_;
        CopyGenericOptArgList * copy_generic_opt_arg_list_;
};

class CopyGenericOptArgList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CopyGenericOptArgList * copy_generic_opt_arg_list_;
        CopyGenericOptArgListItem * copy_generic_opt_arg_list_item_;
};

class CopyGenericOptArgListItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptBooleanOrString * opt_boolean_or_string_;
};

class Createstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Optwith2 * optwith2_;
        TableAccessMethodClause * table_access_method_clause_;
        Optinherit * optinherit_;
        Opttablespace * opttablespace_;
        Oncommitoption * oncommitoption_;
        Optpartitionspec * optpartitionspec_;
        Opttypedtableelementlist * opttypedtableelementlist_;
        QualifiedName * qualified_name_1_;
        QualifiedName * qualified_name_2_;
        Opttemp * opttemp_;
        Opttableelementlist * opttableelementlist_;
        Partitionboundspec * partitionboundspec_;
};

class Opttemp:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Opttableelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tableelementlist * tableelementlist_;
};

class Opttypedtableelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Typedtableelementlist * typedtableelementlist_;
};

class Tableelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tableelement * tableelement_;
        Tableelementlist * tableelementlist_;
};

class Typedtableelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Typedtableelement * typedtableelement_;
        Typedtableelementlist * typedtableelementlist_;
};

class Tableelement:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columndef * columndef_;
        Tablelikeclause * tablelikeclause_;
        Tableconstraint * tableconstraint_;
};

class Typedtableelement:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnoptions * columnoptions_;
        Tableconstraint * tableconstraint_;
};

class Columndef:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        Optcolumncompression * optcolumncompression_;
        Colquallist * colquallist_;
        Typename * typename_;
        CreateGenericOptions * create_generic_options_;
};

class Columnoptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colquallist * colquallist_;
        Colid * colid_;
};

class Optcolumncompression:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Colquallist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colquallist * colquallist_;
        Colconstraint * colconstraint_;
};

class Colconstraint:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        Constraintattr * constraintattr_;
        Colconstraintelem * colconstraintelem_;
};

class Colconstraintelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optconstablespace * optconstablespace_;
        BExpr * b_expr_;
        GeneratedWhen * generated_when_;
        AExpr * a_expr_;
        KeyMatch * key_match_;
        OptDefinition * opt_definition_;
        Optparenthesizedseqoptlist * optparenthesizedseqoptlist_;
        QualifiedName * qualified_name_;
        OptColumnList * opt_column_list_;
        OptNoInherit * opt_no_inherit_;
        KeyActions * key_actions_;
};

class GeneratedWhen:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Constraintattr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Tablelikeclause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        Tablelikeoptionlist * tablelikeoptionlist_;
};

class Tablelikeoptionlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tablelikeoptionlist * tablelikeoptionlist_;
        Tablelikeoption * tablelikeoption_;
};

class Tablelikeoption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Tableconstraint:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Constraintelem * constraintelem_;
};

class Constraintelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optconstablespace * optconstablespace_;
        AccessMethodClause * access_method_clause_;
        Columnlist * columnlist_;
        Existingindex * existingindex_;
        AExpr * a_expr_;
        Constraintattributespec * constraintattributespec_;
        KeyMatch * key_match_;
        OptCInclude * opt_c_include_;
        OptDefinition * opt_definition_;
        Optwhereclause * optwhereclause_;
        OptColumnList * opt_column_list_;
        QualifiedName * qualified_name_;
        Exclusionconstraintlist * exclusionconstraintlist_;
        KeyActions * key_actions_;
};

class OptNoInherit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnlist * columnlist_;
};

class Columnlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnelem * columnelem_;
        Columnlist * columnlist_;
};

class Columnelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class OptCInclude:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnlist * columnlist_;
};

class KeyMatch:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Exclusionconstraintlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Exclusionconstraintlist * exclusionconstraintlist_;
        Exclusionconstraintelem * exclusionconstraintelem_;
};

class Exclusionconstraintelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
        IndexElem * index_elem_;
};

class Optwhereclause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class KeyActions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        KeyDelete * key_delete_;
        KeyUpdate * key_update_;
};

class KeyUpdate:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        KeyAction * key_action_;
};

class KeyDelete:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        KeyAction * key_action_;
};

class KeyAction:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Optinherit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedNameList * qualified_name_list_;
};

class Optpartitionspec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Partitionspec * partitionspec_;
};

class Partitionspec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PartParams * part_params_;
        Colid * colid_;
};

class PartParams:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PartParams * part_params_;
        PartElem * part_elem_;
};

class PartElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        OptClass * opt_class_;
        AExpr * a_expr_;
        FuncExprWindowless * func_expr_windowless_;
        OptCollate * opt_collate_;
};

class TableAccessMethodClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Optwith2:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Reloptions * reloptions_;
};

class Oncommitoption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Opttablespace:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Optconstablespace:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Existingindex:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Createstatsstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptNameList * opt_name_list_;
        FromList * from_list_;
        AnyName * any_name_;
        StatsParams * stats_params_;
};

class StatsParams:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        StatsParams * stats_params_;
        StatsParam * stats_param_;
};

class StatsParam:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        FuncExprWindowless * func_expr_windowless_;
        AExpr * a_expr_;
};

class Alterstatsstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Signediconst * signediconst_;
};

class Createasstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Selectstmt * selectstmt_;
        Opttemp * opttemp_;
        OptWithData * opt_with_data_;
        CreateAsTarget * create_as_target_;
};

class CreateAsTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optwith2 * optwith2_;
        TableAccessMethodClause * table_access_method_clause_;
        Opttablespace * opttablespace_;
        Oncommitoption * oncommitoption_;
        OptColumnList * opt_column_list_;
        QualifiedName * qualified_name_;
};

class OptWithData:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Creatematviewstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optnolog * optnolog_;
        Selectstmt * selectstmt_;
        OptWithData * opt_with_data_;
        CreateMvTarget * create_mv_target_;
};

class CreateMvTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptReloptions * opt_reloptions_;
        TableAccessMethodClause * table_access_method_clause_;
        Opttablespace * opttablespace_;
        OptColumnList * opt_column_list_;
        QualifiedName * qualified_name_;
};

class Optnolog:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Refreshmatviewstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        OptWithData * opt_with_data_;
        OptConcurrently * opt_concurrently_;
};

class Createseqstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Optseqoptlist * optseqoptlist_;
        QualifiedName * qualified_name_;
        Opttemp * opttemp_;
};

class Alterseqstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        Seqoptlist * seqoptlist_;
};

class Optseqoptlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Seqoptlist * seqoptlist_;
};

class Optparenthesizedseqoptlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Seqoptlist * seqoptlist_;
};

class Seqoptlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Seqoptelem * seqoptelem_;
        Seqoptlist * seqoptlist_;
};

class Seqoptelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Simpletypename * simpletypename_;
        AnyName * any_name_;
        OptWith * opt_with_;
        Numericonly * numericonly_;
        OptBy * opt_by_;
};

class OptBy:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Numericonly:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Fconst * fconst_;
        Signediconst * signediconst_;
};

class NumericonlyList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NumericonlyList * numericonly_list_;
        Numericonly * numericonly_;
};

class Createplangstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        OptProcedural * opt_procedural_;
        OptOrReplace * opt_or_replace_;
        HandlerName * handler_name_;
        OptInlineHandler * opt_inline_handler_;
        OptTrusted * opt_trusted_;
        OptValidator * opt_validator_;
};

class OptTrusted:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class HandlerName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Attrs * attrs_;
        Name * name_;
};

class OptInlineHandler:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        HandlerName * handler_name_;
};

class ValidatorClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        HandlerName * handler_name_;
};

class OptValidator:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ValidatorClause * validator_clause_;
};

class OptProcedural:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createtablespacestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptReloptions * opt_reloptions_;
        Sconst * sconst_;
        Name * name_;
        Opttablespaceowner * opttablespaceowner_;
};

class Opttablespaceowner:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
};

class Droptablespacestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Createextensionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        OptWith * opt_with_;
        CreateExtensionOptList * create_extension_opt_list_;
};

class CreateExtensionOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreateExtensionOptItem * create_extension_opt_item_;
        CreateExtensionOptList * create_extension_opt_list_;
};

class CreateExtensionOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class Alterextensionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterExtensionOptList * alter_extension_opt_list_;
        Name * name_;
};

class AlterExtensionOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterExtensionOptList * alter_extension_opt_list_;
        AlterExtensionOptItem * alter_extension_opt_item_;
};

class AlterExtensionOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class Alterextensioncontentsstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_1_;
        Name * name_2_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        FunctionWithArgtypes * function_with_argtypes_;
        AddDrop * add_drop_;
        ObjectTypeAnyName * object_type_any_name_;
        Typename * typename_1_;
        Typename * typename_2_;
        OperatorWithArgtypes * operator_with_argtypes_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
        ObjectTypeName * object_type_name_;
};

class Createfdwstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptFdwOptions * opt_fdw_options_;
        Name * name_;
        CreateGenericOptions * create_generic_options_;
};

class FdwOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        HandlerName * handler_name_;
};

class FdwOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FdwOptions * fdw_options_;
        FdwOption * fdw_option_;
};

class OptFdwOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FdwOptions * fdw_options_;
};

class Alterfdwstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FdwOptions * fdw_options_;
        Name * name_;
        AlterGenericOptions * alter_generic_options_;
        OptFdwOptions * opt_fdw_options_;
};

class CreateGenericOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericOptionList * generic_option_list_;
};

class GenericOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericOptionList * generic_option_list_;
        GenericOptionElem * generic_option_elem_;
};

class AlterGenericOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterGenericOptionList * alter_generic_option_list_;
};

class AlterGenericOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterGenericOptionList * alter_generic_option_list_;
        AlterGenericOptionElem * alter_generic_option_elem_;
};

class AlterGenericOptionElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericOptionName * generic_option_name_;
        GenericOptionElem * generic_option_elem_;
};

class GenericOptionElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericOptionName * generic_option_name_;
        GenericOptionArg * generic_option_arg_;
};

class GenericOptionName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
};

class GenericOptionArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class Createforeignserverstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptForeignServerVersion * opt_foreign_server_version_;
        OptType * opt_type_;
        Name * name_1_;
        Name * name_2_;
        CreateGenericOptions * create_generic_options_;
};

class OptType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class ForeignServerVersion:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class OptForeignServerVersion:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ForeignServerVersion * foreign_server_version_;
};

class Alterforeignserverstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        ForeignServerVersion * foreign_server_version_;
        AlterGenericOptions * alter_generic_options_;
};

class Createforeigntablestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Optinherit * optinherit_;
        CreateGenericOptions * create_generic_options_;
        QualifiedName * qualified_name_1_;
        QualifiedName * qualified_name_2_;
        Opttypedtableelementlist * opttypedtableelementlist_;
        Opttableelementlist * opttableelementlist_;
        Partitionboundspec * partitionboundspec_;
};

class Importforeignschemastmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_1_;
        Name * name_2_;
        Name * name_3_;
        ImportQualification * import_qualification_;
        CreateGenericOptions * create_generic_options_;
};

class ImportQualificationType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ImportQualification:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
        ImportQualificationType * import_qualification_type_;
};

class Createusermappingstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AuthIdent * auth_ident_;
        Name * name_;
        CreateGenericOptions * create_generic_options_;
};

class AuthIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
};

class Dropusermappingstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AuthIdent * auth_ident_;
        Name * name_;
};

class Alterusermappingstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        AuthIdent * auth_ident_;
        AlterGenericOptions * alter_generic_options_;
};

class Createpolicystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Rowsecuritydefaulttorole * rowsecuritydefaulttorole_;
        Rowsecurityoptionalwithcheck * rowsecurityoptionalwithcheck_;
        Rowsecuritydefaultpermissive * rowsecuritydefaultpermissive_;
        Rowsecurityoptionalexpr * rowsecurityoptionalexpr_;
        Rowsecuritydefaultforcmd * rowsecuritydefaultforcmd_;
        QualifiedName * qualified_name_;
};

class Alterpolicystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rowsecurityoptionaltorole * rowsecurityoptionaltorole_;
        Name * name_;
        Rowsecurityoptionalwithcheck * rowsecurityoptionalwithcheck_;
        Rowsecurityoptionalexpr * rowsecurityoptionalexpr_;
        QualifiedName * qualified_name_;
};

class Rowsecurityoptionalexpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class Rowsecurityoptionalwithcheck:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class Rowsecuritydefaulttorole:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
};

class Rowsecurityoptionaltorole:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
};

class Rowsecuritydefaultpermissive:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class Rowsecuritydefaultforcmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RowSecurityCmd * row_security_cmd_;
};

class RowSecurityCmd:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createamstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AmType * am_type_;
        HandlerName * handler_name_;
        Name * name_;
};

class AmType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createtrigstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FunctionOrProcedure * function_or_procedure_;
        Triggerwhen * triggerwhen_;
        Name * name_;
        Triggerfuncargs * triggerfuncargs_;
        Triggerreferencing * triggerreferencing_;
        Constraintattributespec * constraintattributespec_;
        Triggerforspec * triggerforspec_;
        Triggerevents * triggerevents_;
        OptOrReplace * opt_or_replace_;
        FuncName * func_name_;
        Optconstrfromtable * optconstrfromtable_;
        Triggeractiontime * triggeractiontime_;
        QualifiedName * qualified_name_;
};

class Triggeractiontime:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Triggerevents:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Triggerevents * triggerevents_;
        Triggeroneevent * triggeroneevent_;
};

class Triggeroneevent:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnlist * columnlist_;
};

class Triggerreferencing:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Triggertransitions * triggertransitions_;
};

class Triggertransitions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Triggertransitions * triggertransitions_;
        Triggertransition * triggertransition_;
};

class Triggertransition:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAs * opt_as_;
        Transitionoldornew * transitionoldornew_;
        Transitionrowortable * transitionrowortable_;
        Transitionrelname * transitionrelname_;
};

class Transitionoldornew:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Transitionrowortable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Transitionrelname:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class Triggerforspec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Triggerforopteach * triggerforopteach_;
        Triggerforyype * triggerforyype_;
};

class Triggerforopteach:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Triggerforyype:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Triggerwhen:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class FunctionOrProcedure:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Triggerfuncargs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Triggerfuncarg * triggerfuncarg_;
        Triggerfuncargs * triggerfuncargs_;
};

class Triggerfuncarg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        Sconst * sconst_;
        Fconst * fconst_;
        Iconst * iconst_;
};

class Optconstrfromtable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
};

class Constraintattributespec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Constraintattributeelem * constraintattributeelem_;
        Constraintattributespec * constraintattributespec_;
};

class Constraintattributeelem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createeventtrigstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FunctionOrProcedure * function_or_procedure_;
        Name * name_;
        Collabel * collabel_;
        EventTriggerWhenList * event_trigger_when_list_;
        FuncName * func_name_;
};

class EventTriggerWhenList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        EventTriggerWhenList * event_trigger_when_list_;
        EventTriggerWhenItem * event_trigger_when_item_;
};

class EventTriggerWhenItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        EventTriggerValueList * event_trigger_value_list_;
        Colid * colid_;
};

class EventTriggerValueList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        EventTriggerValueList * event_trigger_value_list_;
        Sconst * sconst_;
};

class Altereventtrigstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        EnableTrigger * enable_trigger_;
        Name * name_;
};

class EnableTrigger:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createassertionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        AExpr * a_expr_;
        Constraintattributespec * constraintattributespec_;
};

class Definestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_1_;
        AnyName * any_name_2_;
        OldAggrDefinition * old_aggr_definition_;
        FuncName * func_name_;
        OptOrReplace * opt_or_replace_;
        OptEnumValList * opt_enum_val_list_;
        AggrArgs * aggr_args_;
        Opttablefuncelementlist * opttablefuncelementlist_;
        AnyOperator * any_operator_;
        Definition * definition_;
};

class Definition:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DefList * def_list_;
};

class DefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DefElem * def_elem_;
        DefList * def_list_;
};

class DefElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        DefArg * def_arg_;
};

class DefArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Numericonly * numericonly_;
        FuncType * func_type_;
        ReservedKeyword * reserved_keyword_;
        QualAllOp * qual_all_op_;
};

class OldAggrDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OldAggrList * old_aggr_list_;
};

class OldAggrList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OldAggrElem * old_aggr_elem_;
        OldAggrList * old_aggr_list_;
};

class OldAggrElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DefArg * def_arg_;
        Ident * ident_;
};

class OptEnumValList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        EnumValList * enum_val_list_;
};

class EnumValList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        EnumValList * enum_val_list_;
};

class Alterenumstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIfNotExists * opt_if_not_exists_;
        Sconst * sconst_1_;
        Sconst * sconst_2_;
        AnyName * any_name_;
};

class OptIfNotExists:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createopclassstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        OptDefault * opt_default_;
        Typename * typename_;
        OpclassItemList * opclass_item_list_;
        OptOpfamily * opt_opfamily_;
};

class OpclassItemList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OpclassItem * opclass_item_;
        OpclassItemList * opclass_item_list_;
};

class OpclassItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OpclassPurpose * opclass_purpose_;
        FunctionWithArgtypes * function_with_argtypes_;
        Typename * typename_;
        OptRecheck * opt_recheck_;
        OperatorWithArgtypes * operator_with_argtypes_;
        TypeList * type_list_;
        AnyOperator * any_operator_;
        Iconst * iconst_;
};

class OptDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptOpfamily:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class OpclassPurpose:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class OptRecheck:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createopfamilystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
};

class Alteropfamilystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        OpclassDropList * opclass_drop_list_;
        OpclassItemList * opclass_item_list_;
};

class OpclassDropList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OpclassDrop * opclass_drop_;
        OpclassDropList * opclass_drop_list_;
};

class OpclassDrop:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TypeList * type_list_;
        Iconst * iconst_;
};

class Dropopclassstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        OptDropBehavior * opt_drop_behavior_;
};

class Dropopfamilystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        OptDropBehavior * opt_drop_behavior_;
};

class Dropownedstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
        OptDropBehavior * opt_drop_behavior_;
};

class Reassignownedstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        RoleList * role_list_;
};

class Dropstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        ObjectTypeNameOnAnyName * object_type_name_on_any_name_;
        OptDropBehavior * opt_drop_behavior_;
        TypeNameList * type_name_list_;
        DropTypeName * drop_type_name_;
        AnyNameList * any_name_list_;
        ObjectTypeAnyName * object_type_any_name_;
        NameList * name_list_;
};

class ObjectTypeAnyName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ObjectTypeName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DropTypeName * drop_type_name_;
};

class DropTypeName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptProcedural * opt_procedural_;
};

class ObjectTypeNameOnAnyName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class AnyNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        AnyNameList * any_name_list_;
};

class AnyName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Attrs * attrs_;
        Colid * colid_;
};

class Attrs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Attrs * attrs_;
        AttrName * attr_name_;
};

class TypeNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Typename * typename_;
        TypeNameList * type_name_list_;
};

class Truncatestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
        OptRestartSeqs * opt_restart_seqs_;
        OptDropBehavior * opt_drop_behavior_;
        OptTable * opt_table_;
};

class OptRestartSeqs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Commentstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        ObjectTypeNameOnAnyName * object_type_name_on_any_name_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        CommentText * comment_text_;
        FunctionWithArgtypes * function_with_argtypes_;
        ObjectTypeAnyName * object_type_any_name_;
        Typename * typename_1_;
        Typename * typename_2_;
        Numericonly * numericonly_;
        OperatorWithArgtypes * operator_with_argtypes_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
        ObjectTypeName * object_type_name_;
};

class CommentText:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class Seclabelstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        FunctionWithArgtypes * function_with_argtypes_;
        ObjectTypeAnyName * object_type_any_name_;
        Typename * typename_;
        Numericonly * numericonly_;
        OptProvider * opt_provider_;
        SecurityLabel * security_label_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
        ObjectTypeName * object_type_name_;
};

class OptProvider:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class SecurityLabel:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class Fetchstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FetchArgs * fetch_args_;
};

class FetchArgs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FromIn * from_in_;
        CursorName * cursor_name_;
        Signediconst * signediconst_;
        OptFromIn * opt_from_in_;
};

class FromIn:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFromIn:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FromIn * from_in_;
};

class Grantstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GranteeList * grantee_list_;
        PrivilegeTarget * privilege_target_;
        OptGrantGrantOption * opt_grant_grant_option_;
        OptGrantedBy * opt_granted_by_;
        Privileges * privileges_;
};

class Revokestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptDropBehavior * opt_drop_behavior_;
        GranteeList * grantee_list_;
        PrivilegeTarget * privilege_target_;
        OptGrantedBy * opt_granted_by_;
        Privileges * privileges_;
};

class Privileges:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PrivilegeList * privilege_list_;
        Columnlist * columnlist_;
};

class PrivilegeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PrivilegeList * privilege_list_;
        Privilege * privilege_;
};

class Privilege:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptColumnList * opt_column_list_;
        Colid * colid_;
};

class PrivilegeTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ProcedureWithArgtypesList * procedure_with_argtypes_list_;
        AnyNameList * any_name_list_;
        FunctionWithArgtypesList * function_with_argtypes_list_;
        NameList * name_list_;
        NumericonlyList * numericonly_list_;
        QualifiedNameList * qualified_name_list_;
};

class GranteeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Grantee * grantee_;
        GranteeList * grantee_list_;
};

class Grantee:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
};

class OptGrantGrantOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Grantrolestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptGrantedBy * opt_granted_by_;
        RoleList * role_list_;
        PrivilegeList * privilege_list_;
        OptGrantAdminOption * opt_grant_admin_option_;
};

class Revokerolestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptGrantedBy * opt_granted_by_;
        RoleList * role_list_;
        PrivilegeList * privilege_list_;
        OptDropBehavior * opt_drop_behavior_;
};

class OptGrantAdminOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptGrantedBy:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
};

class Alterdefaultprivilegesstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Defacloptionlist * defacloptionlist_;
        Defaclaction * defaclaction_;
};

class Defacloptionlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Defacloptionlist * defacloptionlist_;
        Defacloption * defacloption_;
};

class Defacloption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
        RoleList * role_list_;
};

class Defaclaction:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptDropBehavior * opt_drop_behavior_;
        GranteeList * grantee_list_;
        DefaclPrivilegeTarget * defacl_privilege_target_;
        OptGrantGrantOption * opt_grant_grant_option_;
        Privileges * privileges_;
};

class DefaclPrivilegeTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Indexstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IndexParams * index_params_;
        Name * name_;
        AccessMethodClause * access_method_clause_;
        OptReloptions * opt_reloptions_;
        Opttablespace * opttablespace_;
        WhereClause * where_clause_;
        OptConcurrently * opt_concurrently_;
        OptIndexName * opt_index_name_;
        OptInclude * opt_include_;
        OptUnique * opt_unique_;
        RelationExpr * relation_expr_;
};

class OptUnique:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptConcurrently:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptIndexName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class AccessMethodClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class IndexParams:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IndexParams * index_params_;
        IndexElem * index_elem_;
};

class IndexElemOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        OptClass * opt_class_;
        OptAscDesc * opt_asc_desc_;
        Reloptions * reloptions_;
        OptNullsOrder * opt_nulls_order_;
        OptCollate * opt_collate_;
};

class IndexElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        FuncExprWindowless * func_expr_windowless_;
        AExpr * a_expr_;
        IndexElemOptions * index_elem_options_;
};

class OptInclude:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IndexIncludingParams * index_including_params_;
};

class IndexIncludingParams:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IndexIncludingParams * index_including_params_;
        IndexElem * index_elem_;
};

class OptCollate:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class OptClass:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class OptAscDesc:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptNullsOrder:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createfunctionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgsWithDefaults * func_args_with_defaults_;
        FuncReturn * func_return_;
        OptRoutineBody * opt_routine_body_;
        FuncName * func_name_;
        OptOrReplace * opt_or_replace_;
        OptCreatefuncOptList * opt_createfunc_opt_list_;
        TableFuncColumnList * table_func_column_list_;
};

class OptOrReplace:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class FuncArgs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgsList * func_args_list_;
};

class FuncArgsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArg * func_arg_;
        FuncArgsList * func_args_list_;
};

class FunctionWithArgtypesList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FunctionWithArgtypes * function_with_argtypes_;
        FunctionWithArgtypesList * function_with_argtypes_list_;
};

class ProcedureWithArgtypesList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ProcedureWithArgtypes * procedure_with_argtypes_;
        ProcedureWithArgtypesList * procedure_with_argtypes_list_;
};

class FunctionWithArgtypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncName * func_name_;
        FuncArgs * func_args_;
        FunctionWithArgtypesCommon * function_with_argtypes_common_;
};

class FunctionWithArgtypesCommon:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Indirection * indirection_;
        TypeFuncNameKeyword * type_func_name_keyword_;
        Colid * colid_;
};

class ProcedureWithArgtypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncName * func_name_;
        FuncArgs * func_args_;
        FunctionWithArgtypesCommon * function_with_argtypes_common_;
};

class FuncArgsWithDefaults:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgsWithDefaultsList * func_args_with_defaults_list_;
};

class FuncArgsWithDefaultsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgsWithDefaultsList * func_args_with_defaults_list_;
        FuncArgWithDefault * func_arg_with_default_;
};

class FuncArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ParamName * param_name_;
        FuncType * func_type_;
        ArgClass * arg_class_;
};

class ArgClass:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ParamName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TypeFunctionName * type_function_name_;
};

class FuncReturn:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncType * func_type_;
};

class FuncType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Attrs * attrs_;
        TypeFunctionName * type_function_name_;
        Typename * typename_;
};

class FuncArgWithDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArg * func_arg_;
        AExpr * a_expr_;
};

class AggrArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArg * func_arg_;
};

class AggrArgs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AggrArgsList * aggr_args_list_1_;
        AggrArgsList * aggr_args_list_2_;
};

class AggrArgsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AggrArg * aggr_arg_;
        AggrArgsList * aggr_args_list_;
};

class AggregateWithArgtypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncName * func_name_;
        AggrArgs * aggr_args_;
};

class AggregateWithArgtypesList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AggregateWithArgtypesList * aggregate_with_argtypes_list_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
};

class OptCreatefuncOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatefuncOptList * createfunc_opt_list_;
};

class CreatefuncOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatefuncOptList * createfunc_opt_list_;
        CreatefuncOptItem * createfunc_opt_item_;
};

class CommonFuncOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Functionsetresetclause * functionsetresetclause_;
        AnyName * any_name_;
        Colid * colid_;
        Numericonly * numericonly_;
};

class CreatefuncOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransformTypeList * transform_type_list_;
        FuncAs * func_as_;
        NonreservedwordOrSconst * nonreservedword_or_sconst_;
        CommonFuncOptItem * common_func_opt_item_;
};

class FuncAs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_1_;
        Sconst * sconst_2_;
};

class Returnstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class OptRoutineBody:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Returnstmt * returnstmt_;
        RoutineBodyStmtList * routine_body_stmt_list_;
};

class RoutineBodyStmtList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RoutineBodyStmt * routine_body_stmt_;
        RoutineBodyStmtList * routine_body_stmt_list_;
};

class RoutineBodyStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Returnstmt * returnstmt_;
        Stmt * stmt_;
};

class TransformTypeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransformTypeList * transform_type_list_;
        Typename * typename_;
};

class OptDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Definition * definition_;
};

class TableFuncColumn:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ParamName * param_name_;
        FuncType * func_type_;
};

class TableFuncColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TableFuncColumnList * table_func_column_list_;
        TableFuncColumn * table_func_column_;
};

class Alterfunctionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptRestrict * opt_restrict_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
        FunctionWithArgtypes * function_with_argtypes_;
        AlterfuncOptList * alterfunc_opt_list_;
};

class AlterfuncOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AlterfuncOptList * alterfunc_opt_list_;
        CommonFuncOptItem * common_func_opt_item_;
};

class OptRestrict:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Removefuncstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptDropBehavior * opt_drop_behavior_;
        FunctionWithArgtypesList * function_with_argtypes_list_;
        ProcedureWithArgtypesList * procedure_with_argtypes_list_;
};

class Removeaggrstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AggregateWithArgtypesList * aggregate_with_argtypes_list_;
        OptDropBehavior * opt_drop_behavior_;
};

class Removeoperstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptDropBehavior * opt_drop_behavior_;
        OperatorWithArgtypesList * operator_with_argtypes_list_;
};

class OperArgtypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Typename * typename_1_;
        Typename * typename_2_;
};

class AnyOperator:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
        Colid * colid_;
        AllOp * all_op_;
};

class OperatorWithArgtypesList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OperatorWithArgtypes * operator_with_argtypes_;
        OperatorWithArgtypesList * operator_with_argtypes_list_;
};

class OperatorWithArgtypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
        OperArgtypes * oper_argtypes_;
};

class Dostmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DostmtOptList * dostmt_opt_list_;
};

class DostmtOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DostmtOptList * dostmt_opt_list_;
        DostmtOptItem * dostmt_opt_item_;
};

class DostmtOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        NonreservedwordOrSconst * nonreservedword_or_sconst_;
};

class Createcaststmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CastContext * cast_context_;
        FunctionWithArgtypes * function_with_argtypes_;
        Typename * typename_1_;
        Typename * typename_2_;
};

class CastContext:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Dropcaststmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIfExists * opt_if_exists_;
        OptDropBehavior * opt_drop_behavior_;
        Typename * typename_1_;
        Typename * typename_2_;
};

class OptIfExists:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createtransformstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptOrReplace * opt_or_replace_;
        Typename * typename_;
        Name * name_;
        TransformElementList * transform_element_list_;
};

class TransformElementList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FunctionWithArgtypes * function_with_argtypes_1_;
        FunctionWithArgtypes * function_with_argtypes_2_;
};

class Droptransformstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        OptDropBehavior * opt_drop_behavior_;
        Typename * typename_;
        OptIfExists * opt_if_exists_;
};

class Reindexstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReindexTargetType * reindex_target_type_;
        Name * name_;
        OptConcurrently * opt_concurrently_;
        UtilityOptionList * utility_option_list_;
        ReindexTargetMultitable * reindex_target_multitable_;
        QualifiedName * qualified_name_;
};

class ReindexTargetType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ReindexTargetMultitable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Altertblspcstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Reloptions * reloptions_;
};

class Renamestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_1_;
        Name * name_2_;
        OptDropBehavior * opt_drop_behavior_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        OptProcedural * opt_procedural_;
        FunctionWithArgtypes * function_with_argtypes_;
        QualifiedName * qualified_name_;
        OptColumn * opt_column_;
        Roleid * roleid_1_;
        Roleid * roleid_2_;
        RelationExpr * relation_expr_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
};

class OptColumn:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptSetData:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Alterobjectdependsstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_1_;
        Name * name_2_;
        FunctionWithArgtypes * function_with_argtypes_;
        QualifiedName * qualified_name_;
        OptNo * opt_no_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
};

class OptNo:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Alterobjectschemastmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_1_;
        Name * name_2_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        FunctionWithArgtypes * function_with_argtypes_;
        QualifiedName * qualified_name_;
        OperatorWithArgtypes * operator_with_argtypes_;
        RelationExpr * relation_expr_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
};

class Alteroperatorstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OperatorWithArgtypes * operator_with_argtypes_;
        OperatorDefList * operator_def_list_;
};

class OperatorDefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OperatorDefElem * operator_def_elem_;
        OperatorDefList * operator_def_list_;
};

class OperatorDefElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        OperatorDefArg * operator_def_arg_;
};

class OperatorDefArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Numericonly * numericonly_;
        FuncType * func_type_;
        ReservedKeyword * reserved_keyword_;
        QualAllOp * qual_all_op_;
};

class Altertypestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        OperatorDefList * operator_def_list_;
};

class Alterownerstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Name * name_;
        AggregateWithArgtypes * aggregate_with_argtypes_;
        OptProcedural * opt_procedural_;
        Rolespec * rolespec_;
        FunctionWithArgtypes * function_with_argtypes_;
        Numericonly * numericonly_;
        OperatorWithArgtypes * operator_with_argtypes_;
        ProcedureWithArgtypes * procedure_with_argtypes_;
};

class Createpublicationstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptPublicationForTables * opt_publication_for_tables_;
        Name * name_;
        OptDefinition * opt_definition_;
};

class OptPublicationForTables:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PublicationForTables * publication_for_tables_;
};

class PublicationForTables:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
};

class Alterpublicationstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
        Name * name_;
        Definition * definition_;
};

class Createsubscriptionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
        Sconst * sconst_;
        Name * name_;
        OptDefinition * opt_definition_;
};

class Altersubscriptionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Name * name_;
        OptDefinition * opt_definition_;
        NameList * name_list_;
        Definition * definition_;
};

class Dropsubscriptionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        OptDropBehavior * opt_drop_behavior_;
};

class Rulestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Ruleactionlist * ruleactionlist_;
        WhereClause * where_clause_;
        OptInstead * opt_instead_;
        Event * event_;
        OptOrReplace * opt_or_replace_;
        QualifiedName * qualified_name_;
};

class Ruleactionlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ruleactionstmt * ruleactionstmt_;
        Ruleactionmulti * ruleactionmulti_;
};

class Ruleactionmulti:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ruleactionstmtorempty * ruleactionstmtorempty_;
        Ruleactionmulti * ruleactionmulti_;
};

class Ruleactionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Insertstmt * insertstmt_;
        Notifystmt * notifystmt_;
        Deletestmt * deletestmt_;
        Selectstmt * selectstmt_;
        Updatestmt * updatestmt_;
};

class Ruleactionstmtorempty:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ruleactionstmt * ruleactionstmt_;
};

class Event:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptInstead:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Notifystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        NotifyPayload * notify_payload_;
};

class NotifyPayload:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class Listenstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class Unlistenstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class Transactionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Colid * colid_;
        OptTransactionChain * opt_transaction_chain_;
        OptTransaction * opt_transaction_;
        TransactionModeListOrEmpty * transaction_mode_list_or_empty_;
};

class Transactionstmtlegacy:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransactionModeListOrEmpty * transaction_mode_list_or_empty_;
        OptTransactionChain * opt_transaction_chain_;
        OptTransaction * opt_transaction_;
};

class OptTransaction:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class TransactionModeItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IsoLevel * iso_level_;
};

class TransactionModeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransactionModeList * transaction_mode_list_;
        TransactionModeItem * transaction_mode_item_;
};

class TransactionModeListOrEmpty:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TransactionModeList * transaction_mode_list_;
};

class OptTransactionChain:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Viewstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnlist * columnlist_;
        OptReloptions * opt_reloptions_;
        QualifiedName * qualified_name_;
        OptColumnList * opt_column_list_;
        Selectstmt * selectstmt_;
        Opttemp * opttemp_;
        OptCheckOption * opt_check_option_;
};

class OptCheckOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Loadstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FileName * file_name_;
};

class Createdbstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatedbOptList * createdb_opt_list_;
        Name * name_;
        OptWith * opt_with_;
};

class CreatedbOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatedbOptItems * createdb_opt_items_;
};

class CreatedbOptItems:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatedbOptItems * createdb_opt_items_;
        CreatedbOptItem * createdb_opt_item_;
};

class CreatedbOptItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptBooleanOrString * opt_boolean_or_string_;
        Signediconst * signediconst_;
        CreatedbOptName * createdb_opt_name_;
        OptEqual * opt_equal_;
};

class CreatedbOptName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptEqual:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Alterdatabasestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CreatedbOptList * createdb_opt_list_;
        Name * name_1_;
        Name * name_2_;
};

class Alterdatabasesetstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Setresetclause * setresetclause_;
};

class Dropdbstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptWith * opt_with_;
        Name * name_;
        DropOptionList * drop_option_list_;
};

class DropOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DropOptionList * drop_option_list_;
        DropOption * drop_option_;
};

class DropOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Altercollationstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
};

class Altersystemstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GenericReset * generic_reset_;
        GenericSet * generic_set_;
};

class Createdomainstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAs * opt_as_;
        AnyName * any_name_;
        Colquallist * colquallist_;
        Typename * typename_;
};

class Alterdomainstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        AlterColumnDefault * alter_column_default_;
        Name * name_;
        OptDropBehavior * opt_drop_behavior_;
        Tableconstraint * tableconstraint_;
};

class OptAs:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Altertsdictionarystmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        Definition * definition_;
};

class Altertsconfigurationstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyWith * any_with_;
        AnyName * any_name_1_;
        AnyName * any_name_2_;
        AnyName * any_name_3_;
        NameList * name_list_;
        AnyNameList * any_name_list_;
};

class AnyWith:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Createconversionstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_1_;
        Sconst * sconst_2_;
        AnyName * any_name_1_;
        AnyName * any_name_2_;
        OptDefault * opt_default_;
};

class Clusterstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        ClusterIndexSpecification * cluster_index_specification_;
        UtilityOptionList * utility_option_list_;
        OptVerbose * opt_verbose_;
        QualifiedName * qualified_name_;
};

class ClusterIndexSpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Vacuumstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptFull * opt_full_;
        OptFreeze * opt_freeze_;
        OptAnalyze * opt_analyze_;
        OptVacuumRelationList * opt_vacuum_relation_list_;
        UtilityOptionList * utility_option_list_;
        OptVerbose * opt_verbose_;
};

class Analyzestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnalyzeKeyword * analyze_keyword_;
        OptVerbose * opt_verbose_;
        OptVacuumRelationList * opt_vacuum_relation_list_;
        UtilityOptionList * utility_option_list_;
};

class UtilityOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        UtilityOptionElem * utility_option_elem_;
        UtilityOptionList * utility_option_list_;
};

class AnalyzeKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class UtilityOptionElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        UtilityOptionName * utility_option_name_;
        UtilityOptionArg * utility_option_arg_;
};

class UtilityOptionName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnalyzeKeyword * analyze_keyword_;
        Nonreservedword * nonreservedword_;
};

class UtilityOptionArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Numericonly * numericonly_;
        OptBooleanOrString * opt_boolean_or_string_;
};

class OptAnalyze:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnalyzeKeyword * analyze_keyword_;
};

class OptVerbose:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFull:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFreeze:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
};

class VacuumRelation:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptNameList * opt_name_list_;
        QualifiedName * qualified_name_;
};

class VacuumRelationList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VacuumRelationList * vacuum_relation_list_;
        VacuumRelation * vacuum_relation_;
};

class OptVacuumRelationList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        VacuumRelationList * vacuum_relation_list_;
};

class Explainstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnalyzeKeyword * analyze_keyword_;
        OptVerbose * opt_verbose_;
        Explainablestmt * explainablestmt_;
        UtilityOptionList * utility_option_list_;
};

class Explainablestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Declarecursorstmt * declarecursorstmt_;
        Createasstmt * createasstmt_;
        Insertstmt * insertstmt_;
        Creatematviewstmt * creatematviewstmt_;
        Updatestmt * updatestmt_;
        Deletestmt * deletestmt_;
        Selectstmt * selectstmt_;
        Executestmt * executestmt_;
        Refreshmatviewstmt * refreshmatviewstmt_;
};

class Preparestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        PrepTypeClause * prep_type_clause_;
        Name * name_;
        Preparablestmt * preparablestmt_;
};

class PrepTypeClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TypeList * type_list_;
};

class Preparablestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Updatestmt * updatestmt_;
        Deletestmt * deletestmt_;
        Selectstmt * selectstmt_;
        Insertstmt * insertstmt_;
};

class Executestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        ExecuteParamClause * execute_param_clause_;
        OptWithData * opt_with_data_;
        CreateAsTarget * create_as_target_;
        Opttemp * opttemp_;
};

class ExecuteParamClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class Deallocatestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class Insertstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReturningClause * returning_clause_;
        InsertRest * insert_rest_;
        InsertTarget * insert_target_;
        OptOnConflict * opt_on_conflict_;
        OptWithClause * opt_with_clause_;
};

class InsertTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        Colid * colid_;
};

class InsertRest:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        InsertColumnList * insert_column_list_;
        OverrideKind * override_kind_;
        Selectstmt * selectstmt_;
};

class OverrideKind:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class InsertColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        InsertColumnList * insert_column_list_;
        InsertColumnItem * insert_column_item_;
};

class InsertColumnItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIndirection * opt_indirection_;
        Colid * colid_;
};

class OptOnConflict:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WhereClause * where_clause_;
        OptConfExpr * opt_conf_expr_;
        SetClauseList * set_clause_list_;
};

class OptConfExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WhereClause * where_clause_;
        IndexParams * index_params_;
        Name * name_;
};

class ReturningClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TargetList * target_list_;
};

class Deletestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReturningClause * returning_clause_;
        WhereOrCurrentClause * where_or_current_clause_;
        RelationExprOptAlias * relation_expr_opt_alias_;
        UsingClause * using_clause_;
        OptWithClause * opt_with_clause_;
};

class UsingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FromList * from_list_;
};

class Lockstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
        OptNowait * opt_nowait_;
        OptLock * opt_lock_;
        OptTable * opt_table_;
};

class OptLock:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        LockType * lock_type_;
};

class LockType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptNowait:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptNowaitOrSkip:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Updatestmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ReturningClause * returning_clause_;
        SetClauseList * set_clause_list_;
        WhereOrCurrentClause * where_or_current_clause_;
        RelationExprOptAlias * relation_expr_opt_alias_;
        FromClause * from_clause_;
        OptWithClause * opt_with_clause_;
};

class SetClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetClause * set_clause_;
        SetClauseList * set_clause_list_;
};

class SetClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetTarget * set_target_;
        SetTargetList * set_target_list_;
        AExpr * a_expr_;
};

class SetTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIndirection * opt_indirection_;
        Colid * colid_;
};

class SetTargetList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SetTarget * set_target_;
        SetTargetList * set_target_list_;
};

class Declarecursorstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptHold * opt_hold_;
        CursorOptions * cursor_options_;
        CursorName * cursor_name_;
        Selectstmt * selectstmt_;
};

class CursorName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
};

class CursorOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CursorOptions * cursor_options_;
};

class OptHold:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Selectstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectWithParens * select_with_parens_;
        SelectNoParens * select_no_parens_;
};

class SelectWithParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectWithParens * select_with_parens_;
        SelectNoParens * select_no_parens_;
};

class SelectNoParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptForLockingClause * opt_for_locking_clause_;
        WithClause * with_clause_;
        SortClause * sort_clause_;
        OptSortClause * opt_sort_clause_;
        SelectClause * select_clause_;
        OptSelectLimit * opt_select_limit_;
        SimpleSelect * simple_select_;
        ForLockingClause * for_locking_clause_;
        SelectLimit * select_limit_;
};

class SelectClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectWithParens * select_with_parens_;
        SimpleSelect * simple_select_;
};

class SimpleSelect:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAllClause * opt_all_clause_;
        TargetList * target_list_;
        SelectClause * select_clause_1_;
        SelectClause * select_clause_2_;
        OptTargetList * opt_target_list_;
        SetQuantifier * set_quantifier_;
        ValuesClause * values_clause_;
        WhereClause * where_clause_;
        WindowClause * window_clause_;
        DistinctClause * distinct_clause_;
        GroupClause * group_clause_;
        FromClause * from_clause_;
        HavingClause * having_clause_;
        RelationExpr * relation_expr_;
        IntoClause * into_clause_;
};

class WithClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CteList * cte_list_;
};

class CteList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CommonTableExpr * common_table_expr_;
        CteList * cte_list_;
};

class CommonTableExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Name * name_;
        Preparablestmt * preparablestmt_;
        OptSearchClause * opt_search_clause_;
        OptCycleClause * opt_cycle_clause_;
        OptMaterialized * opt_materialized_;
        OptNameList * opt_name_list_;
};

class OptMaterialized:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptSearchClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
        Columnlist * columnlist_;
};

class OptCycleClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Columnlist * columnlist_;
        Colid * colid_1_;
        Colid * colid_2_;
        Aexprconst * aexprconst_1_;
        Aexprconst * aexprconst_2_;
};

class OptWithClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WithClause * with_clause_;
};

class IntoClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Opttemptablename * opttemptablename_;
};

class Opttemptablename:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        OptTable * opt_table_;
};

class OptTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class SetQuantifier:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class DistinctClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class OptAllClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDistinctClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        DistinctClause * distinct_clause_;
        OptAllClause * opt_all_clause_;
};

class OptSortClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SortClause * sort_clause_;
};

class SortClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SortbyList * sortby_list_;
};

class SortbyList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SortbyList * sortby_list_;
        Sortby * sortby_;
};

class Sortby:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAscDesc * opt_asc_desc_;
        OptNullsOrder * opt_nulls_order_;
        QualAllOp * qual_all_op_;
        AExpr * a_expr_;
};

class SelectLimit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OffsetClause * offset_clause_;
        LimitClause * limit_clause_;
};

class OptSelectLimit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectLimit * select_limit_;
};

class LimitClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectFetchFirstValue * select_fetch_first_value_;
        SelectLimitValue * select_limit_value_;
        RowOrRows * row_or_rows_;
        FirstOrNext * first_or_next_;
        SelectOffsetValue * select_offset_value_;
};

class OffsetClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectFetchFirstValue * select_fetch_first_value_;
        RowOrRows * row_or_rows_;
        SelectOffsetValue * select_offset_value_;
};

class SelectLimitValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class SelectOffsetValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class SelectFetchFirstValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IOrFConst * i_or_f_const_;
        CExpr * c_expr_;
};

class IOrFConst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Fconst * fconst_;
        Iconst * iconst_;
};

class RowOrRows:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class FirstOrNext:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class GroupClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GroupByList * group_by_list_;
        SetQuantifier * set_quantifier_;
};

class GroupByList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GroupByList * group_by_list_;
        GroupByItem * group_by_item_;
};

class GroupByItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CubeClause * cube_clause_;
        RollupClause * rollup_clause_;
        AExpr * a_expr_;
        EmptyGroupingSet * empty_grouping_set_;
        GroupingSetsClause * grouping_sets_clause_;
};

class EmptyGroupingSet:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class RollupClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class CubeClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class GroupingSetsClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        GroupByList * group_by_list_;
};

class HavingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class ForLockingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ForLockingItems * for_locking_items_;
};

class OptForLockingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ForLockingClause * for_locking_clause_;
};

class ForLockingItems:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ForLockingItem * for_locking_item_;
        ForLockingItems * for_locking_items_;
};

class ForLockingItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        LockedRelsList * locked_rels_list_;
        ForLockingStrength * for_locking_strength_;
        OptNowaitOrSkip * opt_nowait_or_skip_;
};

class ForLockingStrength:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class LockedRelsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedNameList * qualified_name_list_;
};

class ValuesClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ValuesClause * values_clause_;
        ExprList * expr_list_;
};

class FromClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FromList * from_list_;
};

class FromList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FromList * from_list_;
        TableRef * table_ref_;
};

class TableRef:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AliasClause * alias_clause_;
        OptAliasClause * opt_alias_clause_;
        Xmltable * xmltable_;
        FuncAliasClause * func_alias_clause_;
        SelectWithParens * select_with_parens_;
        TablesampleClause * tablesample_clause_;
        FuncTable * func_table_;
        JoinedTable * joined_table_;
        RelationExpr * relation_expr_;
};

class JoinedTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TableRef * table_ref_1_;
        TableRef * table_ref_2_;
        JoinType * join_type_;
        JoinQual * join_qual_;
        JoinedTable * joined_table_;
};

class AliasClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
        Colid * colid_;
};

class OptAliasClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AliasClause * alias_clause_;
};

class OptAliasClauseForJoinUsing:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class FuncAliasClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AliasClause * alias_clause_;
        Tablefuncelementlist * tablefuncelementlist_;
        Colid * colid_;
};

class JoinType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptOuter * opt_outer_;
};

class OptOuter:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class JoinQual:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptAliasClauseForJoinUsing * opt_alias_clause_for_join_using_;
        NameList * name_list_;
        AExpr * a_expr_;
};

class RelationExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
};

class RelationExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExprList * relation_expr_list_;
        RelationExpr * relation_expr_;
};

class RelationExprOptAlias:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RelationExpr * relation_expr_;
        Colid * colid_;
};

class TablesampleClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncName * func_name_;
        OptRepeatableClause * opt_repeatable_clause_;
        ExprList * expr_list_;
};

class OptRepeatableClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class FuncTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RowsfromList * rowsfrom_list_;
        OptOrdinality * opt_ordinality_;
        FuncExprWindowless * func_expr_windowless_;
};

class RowsfromItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncExprWindowless * func_expr_windowless_;
        OptColDefList * opt_col_def_list_;
};

class RowsfromList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        RowsfromList * rowsfrom_list_;
        RowsfromItem * rowsfrom_item_;
};

class OptColDefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tablefuncelementlist * tablefuncelementlist_;
};

class OptOrdinality:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class WhereClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class WhereOrCurrentClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CursorName * cursor_name_;
        AExpr * a_expr_;
};

class Opttablefuncelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tablefuncelementlist * tablefuncelementlist_;
};

class Tablefuncelementlist:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Tablefuncelementlist * tablefuncelementlist_;
        Tablefuncelement * tablefuncelement_;
};

class Tablefuncelement:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptCollateClause * opt_collate_clause_;
        Colid * colid_;
        Typename * typename_;
};

class Xmltable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmlNamespaceList * xml_namespace_list_;
        CExpr * c_expr_;
        XmlexistsArgument * xmlexists_argument_;
        XmltableColumnList * xmltable_column_list_;
};

class XmltableColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmltableColumnEl * xmltable_column_el_;
        XmltableColumnList * xmltable_column_list_;
};

class XmltableColumnEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmltableColumnOptionList * xmltable_column_option_list_;
        Colid * colid_;
        Typename * typename_;
};

class XmltableColumnOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmltableColumnOptionEl * xmltable_column_option_el_;
        XmltableColumnOptionList * xmltable_column_option_list_;
};

class XmltableColumnOptionEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        BExpr * b_expr_;
        Ident * ident_;
};

class XmlNamespaceList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmlNamespaceList * xml_namespace_list_;
        XmlNamespaceEl * xml_namespace_el_;
};

class XmlNamespaceEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        BExpr * b_expr_;
};

class Typename:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Simpletypename * simpletypename_;
        Iconst * iconst_;
        OptArrayBounds * opt_array_bounds_;
};

class OptArrayBounds:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
        OptArrayBounds * opt_array_bounds_;
};

class Simpletypename:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Constinterval * constinterval_;
        Generictype * generictype_;
        Numeric * numeric_;
        OptInterval * opt_interval_;
        Constdatetime * constdatetime_;
        Character * character_;
        Bit * bit_;
        Iconst * iconst_;
};

class Consttypename:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Constdatetime * constdatetime_;
        Numeric * numeric_;
        Constbit * constbit_;
        Constcharacter * constcharacter_;
};

class Generictype:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Attrs * attrs_;
        TypeFunctionName * type_function_name_;
        OptTypeModifiers * opt_type_modifiers_;
};

class OptTypeModifiers:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class Numeric:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptTypeModifiers * opt_type_modifiers_;
        OptFloat * opt_float_;
};

class OptFloat:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
};

class Bit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Bitwithoutlength * bitwithoutlength_;
        Bitwithlength * bitwithlength_;
};

class Constbit:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Bitwithoutlength * bitwithoutlength_;
        Bitwithlength * bitwithlength_;
};

class Bitwithlength:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
        OptVarying * opt_varying_;
};

class Bitwithoutlength:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptVarying * opt_varying_;
};

class Character:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Characterwithlength * characterwithlength_;
        Characterwithoutlength * characterwithoutlength_;
};

class Constcharacter:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Characterwithlength * characterwithlength_;
        Characterwithoutlength * characterwithoutlength_;
};

class Characterwithlength:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
        Character2 * character2_;
};

class Characterwithoutlength:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Character2 * character2_;
};

class Character2:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptVarying * opt_varying_;
};

class OptVarying:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Constdatetime:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptTimezone * opt_timezone_;
        Iconst * iconst_;
};

class Constinterval:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptTimezone:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptInterval:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        IntervalSecond * interval_second_;
};

class IntervalSecond:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
};

class AExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyName * any_name_;
        BExpr * b_expr_;
        CExpr * c_expr_;
        SelectWithParens * select_with_parens_;
        AExpr * a_expr_1_;
        AExpr * a_expr_2_;
        AExpr * a_expr_3_;
        Typename * typename_;
        Row * row_1_;
        Row * row_2_;
        OptAsymmetric * opt_asymmetric_;
        UnicodeNormalForm * unicode_normal_form_;
        QualOp * qual_op_;
        SubqueryOp * subquery_op_;
        InExpr * in_expr_;
        SubType * sub_type_;
};

class BExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualOp * qual_op_;
        CExpr * c_expr_;
        BExpr * b_expr_1_;
        BExpr * b_expr_2_;
        Typename * typename_;
};

class CExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIndirection * opt_indirection_;
        Columnref * columnref_;
        Param * param_;
        SelectWithParens * select_with_parens_;
        AExpr * a_expr_;
        Aexprconst * aexprconst_;
        ArrayExpr * array_expr_;
        ExplicitRow * explicit_row_;
        FuncExpr * func_expr_;
        ImplicitRow * implicit_row_;
        CaseExpr * case_expr_;
        Indirection * indirection_;
        ExprList * expr_list_;
};

class FuncApplication:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgList * func_arg_list_;
        FuncArgExpr * func_arg_expr_;
        OptSortClause * opt_sort_clause_;
        FuncName * func_name_;
};

class FuncExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncExprCommonSubexpr * func_expr_common_subexpr_;
        FilterClause * filter_clause_;
        OverClause * over_clause_;
        WithinGroupClause * within_group_clause_;
        FuncApplication * func_application_;
};

class FuncExprWindowless:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncExprCommonSubexpr * func_expr_common_subexpr_;
        FuncApplication * func_application_;
};

class FuncExprCommonSubexpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Simpletypename * simpletypename_;
        OptXmlRootStandalone * opt_xml_root_standalone_;
        Collabel * collabel_;
        CExpr * c_expr_;
        XmlWhitespaceOption * xml_whitespace_option_;
        PositionList * position_list_;
        Iconst * iconst_;
        TrimList * trim_list_;
        XmlAttributeList * xml_attribute_list_;
        XmlAttributes * xml_attributes_;
        DocumentOrContent * document_or_content_;
        SubstrList * substr_list_;
        ExtractList * extract_list_;
        UnicodeNormalForm * unicode_normal_form_;
        XmlRootVersion * xml_root_version_;
        ExprList * expr_list_;
        XmlexistsArgument * xmlexists_argument_;
        OverlayList * overlay_list_;
        AExpr * a_expr_1_;
        AExpr * a_expr_2_;
        Typename * typename_;
        FuncArgListOpt * func_arg_list_opt_;
};

class XmlRootVersion:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class OptXmlRootStandalone:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class XmlAttributes:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmlAttributeList * xml_attribute_list_;
};

class XmlAttributeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmlAttributeEl * xml_attribute_el_;
        XmlAttributeList * xml_attribute_list_;
};

class XmlAttributeEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        AExpr * a_expr_;
};

class DocumentOrContent:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class XmlWhitespaceOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class XmlexistsArgument:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        XmlPassingMech * xml_passing_mech_1_;
        XmlPassingMech * xml_passing_mech_2_;
        CExpr * c_expr_;
};

class XmlPassingMech:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class WithinGroupClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SortClause * sort_clause_;
};

class FilterClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class WindowClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WindowDefinitionList * window_definition_list_;
};

class WindowDefinitionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WindowDefinitionList * window_definition_list_;
        WindowDefinition * window_definition_;
};

class WindowDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WindowSpecification * window_specification_;
        Colid * colid_;
};

class OverClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WindowSpecification * window_specification_;
        Colid * colid_;
};

class WindowSpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptExistingWindowName * opt_existing_window_name_;
        OptPartitionClause * opt_partition_clause_;
        OptSortClause * opt_sort_clause_;
        OptFrameClause * opt_frame_clause_;
};

class OptExistingWindowName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class OptPartitionClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class OptFrameClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FrameExtent * frame_extent_;
        OptWindowExclusionClause * opt_window_exclusion_clause_;
};

class FrameExtent:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FrameBound * frame_bound_1_;
        FrameBound * frame_bound_2_;
};

class FrameBound:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class OptWindowExclusionClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Row:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
        ExprList * expr_list_;
};

class ExplicitRow:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class ImplicitRow:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
        ExprList * expr_list_;
};

class SubType:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class AllOp:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Mathop * mathop_;
};

class Mathop:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class QualOp:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
};

class QualAllOp:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
        AllOp * all_op_;
};

class SubqueryOp:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AnyOperator * any_operator_;
        AllOp * all_op_;
};

class ExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
        ExprList * expr_list_;
};

class FuncArgList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgList * func_arg_list_;
        FuncArgExpr * func_arg_expr_;
};

class FuncArgExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ParamName * param_name_;
        AExpr * a_expr_;
};

class FuncArgListOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        FuncArgList * func_arg_list_;
};

class TypeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TypeList * type_list_;
        Typename * typename_;
};

class ArrayExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ArrayExprList * array_expr_list_;
        ExprList * expr_list_;
};

class ArrayExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        ArrayExpr * array_expr_;
        ArrayExprList * array_expr_list_;
};

class ExtractList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
        ExtractArg * extract_arg_;
};

class ExtractArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
        Ident * ident_;
};

class UnicodeNormalForm:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OverlayList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_1_;
        AExpr * a_expr_2_;
        AExpr * a_expr_3_;
        AExpr * a_expr_4_;
};

class PositionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        BExpr * b_expr_1_;
        BExpr * b_expr_2_;
};

class SubstrList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_1_;
        AExpr * a_expr_2_;
        AExpr * a_expr_3_;
};

class TrimList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
        ExprList * expr_list_;
};

class InExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        SelectWithParens * select_with_parens_;
        ExprList * expr_list_;
};

class CaseExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        CaseArg * case_arg_;
        CaseDefault * case_default_;
        WhenClauseList * when_clause_list_;
};

class WhenClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        WhenClause * when_clause_;
        WhenClauseList * when_clause_list_;
};

class WhenClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_1_;
        AExpr * a_expr_2_;
};

class CaseDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class CaseArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class Columnref:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Indirection * indirection_;
        Colid * colid_;
};

class IndirectionEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AttrName * attr_name_;
        AExpr * a_expr_;
        OptSliceBound * opt_slice_bound_1_;
        OptSliceBound * opt_slice_bound_2_;
};

class OptSliceBound:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        AExpr * a_expr_;
};

class Indirection:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Indirection * indirection_;
        IndirectionEl * indirection_el_;
};

class OptIndirection:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIndirection * opt_indirection_;
        IndirectionEl * indirection_el_;
};

class OptAsymmetric:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class OptTargetList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TargetList * target_list_;
};

class TargetList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TargetList * target_list_;
        TargetEl * target_el_;
};

class TargetEl:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
        Barecollabel * barecollabel_;
        AExpr * a_expr_;
};

class QualifiedNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        QualifiedName * qualified_name_;
        QualifiedNameList * qualified_name_list_;
};

class QualifiedName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Indirection * indirection_;
        Colid * colid_;
};

class NameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
        Name * name_;
};

class Name:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Colid * colid_;
};

class AttrName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Collabel * collabel_;
};

class FileName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Sconst * sconst_;
};

class FuncName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Indirection * indirection_;
        TypeFunctionName * type_function_name_;
        Colid * colid_;
};

class Aexprconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Constinterval * constinterval_;
        Consttypename * consttypename_;
        FuncArgList * func_arg_list_;
        Fconst * fconst_;
        Sconst * sconst_;
        OptInterval * opt_interval_;
        OptSortClause * opt_sort_clause_;
        FuncName * func_name_;
        Iconst * iconst_;
};

class Param:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        int int_val_;
};

class Ident:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class Fconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        float float_val_;
};

class Iconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        int int_val_;
};

class Sconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class Signediconst:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Iconst * iconst_;
};

class Roleid:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
};

class Rolespec:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Nonreservedword * nonreservedword_;
};

class RoleList:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Rolespec * rolespec_;
        RoleList * role_list_;
};

class PlpgsqlExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptForLockingClause * opt_for_locking_clause_;
        OptTargetList * opt_target_list_;
        WhereClause * where_clause_;
        WindowClause * window_clause_;
        OptSortClause * opt_sort_clause_;
        OptSelectLimit * opt_select_limit_;
        GroupClause * group_clause_;
        FromClause * from_clause_;
        HavingClause * having_clause_;
        OptDistinctClause * opt_distinct_clause_;
};

class Plassignstmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        OptIndirection * opt_indirection_;
        PlassignTarget * plassign_target_;
        PlpgsqlExpr * plpgsql_expr_;
        PlassignEquals * plassign_equals_;
};

class PlassignTarget:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Param * param_;
        Colid * colid_;
};

class PlassignEquals:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Colid:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        UnreservedKeyword * unreserved_keyword_;
        ColNameKeyword * col_name_keyword_;
};

class TypeFunctionName:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        UnreservedKeyword * unreserved_keyword_;
        TypeFuncNameKeyword * type_func_name_keyword_;
        Ident * ident_;
};

class Nonreservedword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        UnreservedKeyword * unreserved_keyword_;
        TypeFuncNameKeyword * type_func_name_keyword_;
        ColNameKeyword * col_name_keyword_;
};

class Collabel:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        TypeFuncNameKeyword * type_func_name_keyword_;
        Ident * ident_;
        ReservedKeyword * reserved_keyword_;
        UnreservedKeyword * unreserved_keyword_;
        ColNameKeyword * col_name_keyword_;
};

class Barecollabel:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        BareLabelKeyword * bare_label_keyword_;
        Ident * ident_;
};

class UnreservedKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ColNameKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class TypeFuncNameKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class ReservedKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class BareLabelKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

};

class Intnum:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        int int_val_;
};

class DecimalVal:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        float float_val_;
};

class NameOb:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class DataValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class TimestampValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class SystemVariable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class UserVariable:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class HexStringValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class BoolValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class StringValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class Identifier:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class Floatval:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        float float_val_;
};

class Intval:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        int int_val_;
};

class String:public Node {
    public:
        virtual void deep_delete();
        virtual IR_ptr translate(vector<IR_ptr> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

#endif
