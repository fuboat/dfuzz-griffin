#ifndef __AST_H__
#define __AST_H__
#include <vector>
#include <string>
#include "define.h"
#include <iostream>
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



class IR{
public:
    IR(IRTYPE type,  IROperator * op, IR * left=NULL, IR* right=NULL):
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

    IR(IRTYPE type, IROperator * op, IR * left, IR* right, double f_val, string str_val, string name, unsigned int mutated_times, int scope, DATAFLAG flag):
        type_(type), op_(op), left_(left), right_(right), operand_num_((!!right)+(!!left)), name_(name), str_val_(str_val),
        float_val_(f_val), mutated_times_(mutated_times), data_type__(kDataWhatever), scope_(scope), data_flag_(flag){

        }

    IR(const IR* ir, IR* left, IR* right){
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
    IR* left_;
    IR* right_;
    int operand_num_;
    unsigned int mutated_times_ = 0;

    string to_string();
    string to_string_core();
};

class Node{
public:
    void set_sub_type(unsigned int i){case_idx_ = i;}
    NODETYPE type_;
    DATATYPE data_type__;
    DATAFLAG data_flag_;
    int scope_;
    unsigned int case_idx_;
    virtual IR* translate(vector<IR*> &v_ir_collector);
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
IR * deep_copy(const IR * root);

void deep_delete(IR * root);


#define DECLARE_CLASS(v) \
    class v ; 
ALLCLASS(DECLARE_CLASS);
#undef DECLARE_CLASS

class SqlStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StartEntry * start_entry_;
};

class StartEntry:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableSubquery * table_subquery_;
        Expr * expr_;
        SqlStatement * sql_statement_;
        BitExpr * bit_expr_;
        PartitionClause * partition_clause_;
        IdentSys * ident_sys_;
};

class SqlStatement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEndOfInput * opt_end_of_input_;
        SqlStatement * sql_statement_;
        SimpleStatementOrBegin * simple_statement_or_begin_;
};

class OptEndOfInput:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SimpleStatementOrBegin:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleStatement * simple_statement_;
        BeginStmt * begin_stmt_;
};

class SimpleStatement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterInstanceStmt * alter_instance_stmt_;
        DropUndoTablespaceStmt * drop_undo_tablespace_stmt_;
        DropServerStmt * drop_server_stmt_;
        Slave * slave_;
        Release * release_;
        Grant * grant_;
        OptimizeTableStmt * optimize_table_stmt_;
        ShutdownStmt * shutdown_stmt_;
        Set * set_;
        AnalyzeTableStmt * analyze_table_stmt_;
        Deallocate * deallocate_;
        DropProcedureStmt * drop_procedure_stmt_;
        DropViewStmt * drop_view_stmt_;
        Xa * xa_;
        Execute * execute_;
        UseType * use_type_;
        Lock * lock_;
        Purge * purge_;
        HandlerStmt * handler_stmt_;
        Prepare * prepare_;
        CreateIndexStmt * create_index_stmt_;
        AlterServerStmt * alter_server_stmt_;
        DropFunctionStmt * drop_function_stmt_;
        InsertStmt * insert_stmt_;
        AlterFunctionStmt * alter_function_stmt_;
        UpdateStmt * update_stmt_;
        DescribeStmt * describe_stmt_;
        DropSrsStmt * drop_srs_stmt_;
        Unlock * unlock_;
        Revoke * revoke_;
        AlterLogfileStmt * alter_logfile_stmt_;
        TruncateStmt * truncate_stmt_;
        DropResourceGroupStmt * drop_resource_group_stmt_;
        CheckTableStmt * check_table_stmt_;
        CreateResourceGroupStmt * create_resource_group_stmt_;
        DropTableStmt * drop_table_stmt_;
        AlterUserStmt * alter_user_stmt_;
        Checksum * checksum_;
        CloneStmt * clone_stmt_;
        DropTablespaceStmt * drop_tablespace_stmt_;
        ExplainStmt * explain_stmt_;
        DropIndexStmt * drop_index_stmt_;
        AlterUndoTablespaceStmt * alter_undo_tablespace_stmt_;
        AlterTableStmt * alter_table_stmt_;
        GetDiagnostics * get_diagnostics_;
        Savepoint * savepoint_;
        DeleteStmt * delete_stmt_;
        ResignalStmt * resignal_stmt_;
        CallStmt * call_stmt_;
        ImportStmt * import_stmt_;
        SetRoleStmt * set_role_stmt_;
        AlterTablespaceStmt * alter_tablespace_stmt_;
        AlterViewStmt * alter_view_stmt_;
        Install * install_;
        DropLogfileStmt * drop_logfile_stmt_;
        BinlogBase64Event * binlog_base64_event_;
        DropEventStmt * drop_event_stmt_;
        Rollback * rollback_;
        Flush * flush_;
        RepairTableStmt * repair_table_stmt_;
        AlterResourceGroupStmt * alter_resource_group_stmt_;
        DropRoleStmt * drop_role_stmt_;
        CreateTableStmt * create_table_stmt_;
        RestartServerStmt * restart_server_stmt_;
        AlterEventStmt * alter_event_stmt_;
        SelectStmt * select_stmt_;
        Show * show_;
        Commit * commit_;
        Rename * rename_;
        Help * help_;
        DropDatabaseStmt * drop_database_stmt_;
        CreateRoleStmt * create_role_stmt_;
        Start * start_;
        DropUserStmt * drop_user_stmt_;
        PreloadStmt * preload_stmt_;
        ReplaceStmt * replace_stmt_;
        AlterProcedureStmt * alter_procedure_stmt_;
        SignalStmt * signal_stmt_;
        DropTriggerStmt * drop_trigger_stmt_;
        Change * change_;
        SetResourceGroupStmt * set_resource_group_stmt_;
        Reset * reset_;
        KeycacheStmt * keycache_stmt_;
        Kill * kill_;
        DoStmt * do_stmt_;
        GroupReplication * group_replication_;
        Uninstall * uninstall_;
        CreateSrsStmt * create_srs_stmt_;
        Create * create_;
        AlterDatabaseStmt * alter_database_stmt_;
        LoadStmt * load_stmt_;
};

class Deallocate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DeallocateOrDrop * deallocate_or_drop_;
        Ident * ident_;
};

class DeallocateOrDrop:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Prepare:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PrepareSrc * prepare_src_;
        Ident * ident_;
};

class PrepareSrc:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        TextStringSys * text_string_sys_;
};

class Execute:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExecuteUsing * execute_using_;
        Ident * ident_;
};

class ExecuteUsing:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExecuteVarList * execute_var_list_;
};

class ExecuteVarList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExecuteVarList * execute_var_list_;
        ExecuteVarIdent * execute_var_ident_;
};

class ExecuteVarIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class Help:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class Change:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MasterDefs * master_defs_;
        FilterDefs * filter_defs_;
        OptChannel * opt_channel_;
};

class FilterDefs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterDefs * filter_defs_;
        FilterDef * filter_def_;
};

class FilterDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptFilterTableList * opt_filter_table_list_;
        OptFilterDbPairList * opt_filter_db_pair_list_;
        OptFilterStringList * opt_filter_string_list_;
        OptFilterDbList * opt_filter_db_list_;
};

class OptFilterDbList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterDbList * filter_db_list_;
};

class FilterDbList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterDbIdent * filter_db_ident_;
        FilterDbList * filter_db_list_;
};

class FilterDbIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptFilterDbPairList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterDbPairList * filter_db_pair_list_;
};

class FilterDbPairList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterDbIdent * filter_db_ident_1_;
        FilterDbIdent * filter_db_ident_2_;
        FilterDbPairList * filter_db_pair_list_;
};

class OptFilterTableList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterTableList * filter_table_list_;
};

class FilterTableList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterTableIdent * filter_table_ident_;
        FilterTableList * filter_table_list_;
};

class FilterTableIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Schema * schema_;
        Ident * ident_;
};

class OptFilterStringList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterStringList * filter_string_list_;
};

class FilterStringList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterString * filter_string_;
        FilterStringList * filter_string_list_;
};

class FilterString:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FilterWildDbTableString * filter_wild_db_table_string_;
};

class MasterDefs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MasterDefs * master_defs_;
        MasterDef * master_def_;
};

class MasterDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MasterFileDef * master_file_def_;
        TextStringSys * text_string_sys_;
        TextStringSysNonewline * text_string_sys_nonewline_;
        PrivilegeCheckDef * privilege_check_def_;
        NumLiteral * num_literal_;
        IgnoreServerIdList * ignore_server_id_list_;
        UlongNum * ulong_num_;
};

class IgnoreServerIdList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IgnoreServerId * ignore_server_id_;
        IgnoreServerIdList * ignore_server_id_list_;
};

class IgnoreServerId:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlongNum * ulong_num_;
};

class PrivilegeCheckDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UserIdentOrText * user_ident_or_text_;
};

class MasterFileDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysNonewline * text_string_sys_nonewline_;
        UlongNum * ulong_num_;
        UlonglongNum * ulonglong_num_;
};

class OptChannel:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysNonewline * text_string_sys_nonewline_;
};

class CreateTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableElementList * table_element_list_;
        OptTemporary * opt_temporary_;
        OptCreateTableOptionsEtc * opt_create_table_options_etc_;
        TableIdent * table_ident_1_;
        TableIdent * table_ident_2_;
        OptIfNotExists * opt_if_not_exists_;
};

class CreateRoleStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIfNotExists * opt_if_not_exists_;
        RoleList * role_list_;
};

class CreateResourceGroupStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ResourceGroupTypes * resource_group_types_;
        OptResourceGroupVcpuList * opt_resource_group_vcpu_list_;
        OptEqual * opt_equal_;
        OptResourceGroupPriority * opt_resource_group_priority_;
        OptResourceGroupEnableDisable * opt_resource_group_enable_disable_;
        Ident * ident_;
};

class Create:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTsDatafileName * opt_ts_datafile_name_;
        IdentOrText * ident_or_text_1_;
        IdentOrText * ident_or_text_2_;
        RequireClause * require_clause_;
        OptTablespaceOptions * opt_tablespace_options_;
        TsDatafile * ts_datafile_;
        CreateUserList * create_user_list_;
        OptUndoTablespaceOptions * opt_undo_tablespace_options_;
        ConnectOptions * connect_options_;
        LgUndofile * lg_undofile_;
        ServerOptionsList * server_options_list_;
        ViewOrTriggerOrSpOrEvent * view_or_trigger_or_sp_or_event_;
        OptIfNotExists * opt_if_not_exists_;
        OptLogfileGroupName * opt_logfile_group_name_;
        OptLogfileGroupOptions * opt_logfile_group_options_;
        OptCreateDatabaseOptions * opt_create_database_options_;
        OptAccountLockPasswordExpireOptions * opt_account_lock_password_expire_options_;
        Ident * ident_;
        DefaultRoleClause * default_role_clause_;
};

class CreateSrsStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIfNotExists * opt_if_not_exists_;
        RealUlonglongNum * real_ulonglong_num_;
        SrsAttributes * srs_attributes_;
};

class SrsAttributes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysNonewline * text_string_sys_nonewline_;
        RealUlonglongNum * real_ulonglong_num_;
        SrsAttributes * srs_attributes_;
};

class DefaultRoleClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
};

class CreateIndexStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptFulltextIndexOptions * opt_fulltext_index_options_;
        OptUnique * opt_unique_;
        OptIndexTypeClause * opt_index_type_clause_;
        OptSpatialIndexOptions * opt_spatial_index_options_;
        KeyListWithExpression * key_list_with_expression_;
        OptIndexLockAndAlgorithm * opt_index_lock_and_algorithm_;
        OptIndexOptions * opt_index_options_;
        TableIdent * table_ident_;
        Ident * ident_;
};

class ServerOptionsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ServerOption * server_option_;
        ServerOptionsList * server_options_list_;
};

class ServerOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlongNum * ulong_num_;
        TextStringSys * text_string_sys_;
};

class EventTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEvOnCompletion * opt_ev_on_completion_;
        OptEvStatus * opt_ev_status_;
        SpName * sp_name_;
        EvScheduleTime * ev_schedule_time_;
        EvSqlStmt * ev_sql_stmt_;
        OptIfNotExists * opt_if_not_exists_;
        OptEvComment * opt_ev_comment_;
};

class EvScheduleTime:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EvStarts * ev_starts_;
        Interval * interval_;
        Expr * expr_;
        EvEnds * ev_ends_;
};

class OptEvStatus:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class EvStarts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class EvEnds:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptEvOnCompletion:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EvOnCompletion * ev_on_completion_;
};

class EvOnCompletion:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptEvComment:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class EvSqlStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EvSqlStmtInner * ev_sql_stmt_inner_;
};

class EvSqlStmtInner:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmtReturn * sp_proc_stmt_return_;
        SpProcStmtIf * sp_proc_stmt_if_;
        SpProcStmtOpen * sp_proc_stmt_open_;
        SpUnlabeledBlock * sp_unlabeled_block_;
        CaseStmtSpecification * case_stmt_specification_;
        SpLabeledBlock * sp_labeled_block_;
        SpProcStmtLeave * sp_proc_stmt_leave_;
        SpProcStmtStatement * sp_proc_stmt_statement_;
        SpProcStmtUnlabeled * sp_proc_stmt_unlabeled_;
        SpProcStmtIterate * sp_proc_stmt_iterate_;
        SpLabeledControl * sp_labeled_control_;
        SpProcStmtClose * sp_proc_stmt_close_;
        SpProcStmtFetch * sp_proc_stmt_fetch_;
};

class SpName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_1_;
        Ident * ident_2_;
};

class SpAChistics:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpAChistics * sp_a_chistics_;
        SpChistic * sp_chistic_;
};

class SpCChistics:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpCChistics * sp_c_chistics_;
        SpCChistic * sp_c_chistic_;
};

class SpChistic:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpSuid * sp_suid_;
        TextStringSys * text_string_sys_;
};

class SpCChistic:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
        SpChistic * sp_chistic_;
};

class SpSuid:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class CallStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpName * sp_name_;
        OptParenExprList * opt_paren_expr_list_;
};

class OptParenExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExprList * opt_expr_list_;
};

class SpFdparamList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpFdparams * sp_fdparams_;
};

class SpFdparams:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpFdparam * sp_fdparam_;
        SpFdparams * sp_fdparams_;
};

class SpFdparam:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptCollate * opt_collate_;
        Ident * ident_;
        Type * type_;
};

class SpPdparamList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpPdparams * sp_pdparams_;
};

class SpPdparams:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpPdparams * sp_pdparams_;
        SpPdparam * sp_pdparam_;
};

class SpPdparam:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpOptInout * sp_opt_inout_;
        OptCollate * opt_collate_;
        Ident * ident_;
        Type * type_;
};

class SpOptInout:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SpProcStmts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts * sp_proc_stmts_;
        SpProcStmt * sp_proc_stmt_;
};

class SpProcStmts1:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        SpProcStmt * sp_proc_stmt_;
};

class SpDecls:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpDecls * sp_decls_;
        SpDecl * sp_decl_;
};

class SpDecl:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpOptDefault * sp_opt_default_;
        SpDeclIdents * sp_decl_idents_;
        SpHandlerType * sp_handler_type_;
        SelectStmt * select_stmt_;
        Type * type_;
        SpCond * sp_cond_;
        SpHcondList * sp_hcond_list_;
        OptCollate * opt_collate_;
        Ident * ident_;
        SpProcStmt * sp_proc_stmt_;
};

class SpHandlerType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SpHcondList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpHcondElement * sp_hcond_element_;
        SpHcondList * sp_hcond_list_;
};

class SpHcondElement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpHcond * sp_hcond_;
};

class SpCond:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Sqlstate * sqlstate_;
        UlongNum * ulong_num_;
};

class Sqlstate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptValue * opt_value_;
        TextStringLiteral * text_string_literal_;
};

class OptValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SpHcond:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
        Ident * ident_;
        SpCond * sp_cond_;
};

class SignalStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SignalValue * signal_value_;
        OptSetSignalInformation * opt_set_signal_information_;
};

class SignalValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Sqlstate * sqlstate_;
        Ident * ident_;
};

class OptSignalValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SignalValue * signal_value_;
};

class OptSetSignalInformation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SignalInformationItemList * signal_information_item_list_;
};

class SignalInformationItemList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SignalInformationItemList * signal_information_item_list_;
        SignalAllowedExpr * signal_allowed_expr_;
        SignalConditionInformationItemName * signal_condition_information_item_name_;
};

class SignalAllowedExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Variable * variable_;
        Literal * literal_;
        SimpleIdent * simple_ident_;
};

class SignalConditionInformationItemName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ResignalStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptSignalValue * opt_signal_value_;
        OptSetSignalInformation * opt_set_signal_information_;
};

class GetDiagnostics:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WhichArea * which_area_;
        DiagnosticsInformation * diagnostics_information_;
};

class WhichArea:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class DiagnosticsInformation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StatementInformation * statement_information_;
        ConditionNumber * condition_number_;
        ConditionInformation * condition_information_;
};

class StatementInformation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StatementInformation * statement_information_;
        StatementInformationItem * statement_information_item_;
};

class StatementInformationItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleTargetSpecification * simple_target_specification_;
        StatementInformationItemName * statement_information_item_name_;
};

class SimpleTargetSpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        Ident * ident_;
};

class StatementInformationItemName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ConditionNumber:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SignalAllowedExpr * signal_allowed_expr_;
};

class ConditionInformation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ConditionInformationItem * condition_information_item_;
        ConditionInformation * condition_information_;
};

class ConditionInformationItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ConditionInformationItemName * condition_information_item_name_;
        SimpleTargetSpecification * simple_target_specification_;
};

class ConditionInformationItemName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SpDeclIdents:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpDeclIdents * sp_decl_idents_;
        Ident * ident_;
};

class SpOptDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class SpProcStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmtReturn * sp_proc_stmt_return_;
        SpProcStmtIf * sp_proc_stmt_if_;
        SpProcStmtOpen * sp_proc_stmt_open_;
        SpUnlabeledBlock * sp_unlabeled_block_;
        CaseStmtSpecification * case_stmt_specification_;
        SpLabeledBlock * sp_labeled_block_;
        SpProcStmtLeave * sp_proc_stmt_leave_;
        SpProcStmtStatement * sp_proc_stmt_statement_;
        SpProcStmtUnlabeled * sp_proc_stmt_unlabeled_;
        SpProcStmtIterate * sp_proc_stmt_iterate_;
        SpLabeledControl * sp_labeled_control_;
        SpProcStmtClose * sp_proc_stmt_close_;
        SpProcStmtFetch * sp_proc_stmt_fetch_;
};

class SpProcStmtIf:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpIf * sp_if_;
};

class SpProcStmtStatement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleStatement * simple_statement_;
};

class SpProcStmtReturn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class SpProcStmtUnlabeled:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpUnlabeledControl * sp_unlabeled_control_;
};

class SpProcStmtLeave:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LabelIdent * label_ident_;
};

class SpProcStmtIterate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LabelIdent * label_ident_;
};

class SpProcStmtOpen:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class SpProcStmtFetch:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpFetchList * sp_fetch_list_;
        SpOptFetchNoise * sp_opt_fetch_noise_;
        Ident * ident_;
};

class SpProcStmtClose:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class SpOptFetchNoise:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SpFetchList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpFetchList * sp_fetch_list_;
        Ident * ident_;
};

class SpIf:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        SpElseifs * sp_elseifs_;
        Expr * expr_;
};

class SpElseifs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        SpIf * sp_if_;
};

class CaseStmtSpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SearchedCaseStmt * searched_case_stmt_;
        SimpleCaseStmt * simple_case_stmt_;
};

class SimpleCaseStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ElseClauseOpt * else_clause_opt_;
        Expr * expr_;
        SimpleWhenClauseList * simple_when_clause_list_;
};

class SearchedCaseStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ElseClauseOpt * else_clause_opt_;
        SearchedWhenClauseList * searched_when_clause_list_;
};

class SimpleWhenClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleWhenClause * simple_when_clause_;
        SimpleWhenClauseList * simple_when_clause_list_;
};

class SearchedWhenClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SearchedWhenClauseList * searched_when_clause_list_;
        SearchedWhenClause * searched_when_clause_;
};

class SimpleWhenClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        Expr * expr_;
};

class SearchedWhenClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        Expr * expr_;
};

class ElseClauseOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
};

class SpLabeledControl:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpOptLabel * sp_opt_label_;
        LabelIdent * label_ident_;
        SpUnlabeledControl * sp_unlabeled_control_;
};

class SpOptLabel:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LabelIdent * label_ident_;
};

class SpLabeledBlock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpBlockContent * sp_block_content_;
        SpOptLabel * sp_opt_label_;
        LabelIdent * label_ident_;
};

class SpUnlabeledBlock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpBlockContent * sp_block_content_;
};

class SpBlockContent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts * sp_proc_stmts_;
        SpDecls * sp_decls_;
};

class SpUnlabeledControl:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpProcStmts1 * sp_proc_stmts1_;
        Expr * expr_;
};

class TrgActionTime:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TrgEvent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptTsDatafileName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsDatafile * ts_datafile_;
};

class OptLogfileGroupName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptTablespaceOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TablespaceOptionList * tablespace_option_list_;
};

class TablespaceOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        TablespaceOptionList * tablespace_option_list_;
        TablespaceOption * tablespace_option_;
};

class TablespaceOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionInitialSize * ts_option_initial_size_;
        TsOptionAutoextendSize * ts_option_autoextend_size_;
        TsOptionEncryption * ts_option_encryption_;
        TsOptionMaxSize * ts_option_max_size_;
        TsOptionNodegroup * ts_option_nodegroup_;
        TsOptionEngine * ts_option_engine_;
        TsOptionComment * ts_option_comment_;
        TsOptionFileBlockSize * ts_option_file_block_size_;
        TsOptionWait * ts_option_wait_;
        TsOptionExtentSize * ts_option_extent_size_;
};

class OptAlterTablespaceOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterTablespaceOptionList * alter_tablespace_option_list_;
};

class AlterTablespaceOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterTablespaceOption * alter_tablespace_option_;
        OptComma * opt_comma_;
        AlterTablespaceOptionList * alter_tablespace_option_list_;
};

class AlterTablespaceOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionInitialSize * ts_option_initial_size_;
        TsOptionAutoextendSize * ts_option_autoextend_size_;
        TsOptionEncryption * ts_option_encryption_;
        TsOptionMaxSize * ts_option_max_size_;
        TsOptionEngine * ts_option_engine_;
        TsOptionWait * ts_option_wait_;
};

class OptUndoTablespaceOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UndoTablespaceOptionList * undo_tablespace_option_list_;
};

class UndoTablespaceOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        UndoTablespaceOption * undo_tablespace_option_;
        UndoTablespaceOptionList * undo_tablespace_option_list_;
};

class UndoTablespaceOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionEngine * ts_option_engine_;
};

class OptLogfileGroupOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LogfileGroupOptionList * logfile_group_option_list_;
};

class LogfileGroupOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        LogfileGroupOption * logfile_group_option_;
        LogfileGroupOptionList * logfile_group_option_list_;
};

class LogfileGroupOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionInitialSize * ts_option_initial_size_;
        TsOptionNodegroup * ts_option_nodegroup_;
        TsOptionEngine * ts_option_engine_;
        TsOptionRedoBufferSize * ts_option_redo_buffer_size_;
        TsOptionComment * ts_option_comment_;
        TsOptionWait * ts_option_wait_;
        TsOptionUndoBufferSize * ts_option_undo_buffer_size_;
};

class OptAlterLogfileGroupOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterLogfileGroupOptionList * alter_logfile_group_option_list_;
};

class AlterLogfileGroupOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterLogfileGroupOptionList * alter_logfile_group_option_list_;
        AlterLogfileGroupOption * alter_logfile_group_option_;
        OptComma * opt_comma_;
};

class AlterLogfileGroupOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionInitialSize * ts_option_initial_size_;
        TsOptionWait * ts_option_wait_;
        TsOptionEngine * ts_option_engine_;
};

class TsDatafile:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class UndoTablespaceState:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class LgUndofile:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class TsOptionInitialSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionAutoextendSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionMaxSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionExtentSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionUndoBufferSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionRedoBufferSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionNodegroup:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        RealUlongNum * real_ulong_num_;
};

class TsOptionComment:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        TextStringSys * text_string_sys_;
};

class TsOptionEngine:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptStorage * opt_storage_;
        IdentOrText * ident_or_text_;
        OptEqual * opt_equal_;
};

class TsOptionFileBlockSize:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SizeNumber * size_number_;
        OptEqual * opt_equal_;
};

class TsOptionWait:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TsOptionEncryption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        TextStringSys * text_string_sys_;
};

class SizeNumber:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlonglongNum * real_ulonglong_num_;
        IdentSys * ident_sys_;
};

class OptCreateTableOptionsEtc:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateTableOptions * create_table_options_;
        OptCreatePartitioningEtc * opt_create_partitioning_etc_;
};

class OptCreatePartitioningEtc:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartitionClause * partition_clause_;
        OptDuplicateAsQe * opt_duplicate_as_qe_;
};

class OptDuplicateAsQe:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AsCreateQueryExpression * as_create_query_expression_;
        Duplicate * duplicate_;
};

class AsCreateQueryExpression:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpressionOrParens * query_expression_or_parens_;
};

class PartitionClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptPartDefs * opt_part_defs_;
        PartTypeDef * part_type_def_;
        OptSubPart * opt_sub_part_;
        OptNumParts * opt_num_parts_;
};

class PartTypeDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptNameList * opt_name_list_;
        BitExpr * bit_expr_;
        NameList * name_list_;
        OptLinear * opt_linear_;
        OptKeyAlgo * opt_key_algo_;
};

class OptLinear:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptKeyAlgo:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
};

class OptNumParts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
};

class OptSubPart:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptNumSubparts * opt_num_subparts_;
        BitExpr * bit_expr_;
        NameList * name_list_;
        OptLinear * opt_linear_;
        OptKeyAlgo * opt_key_algo_;
};

class OptNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
};

class NameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        NameList * name_list_;
        Ident * ident_;
};

class OptNumSubparts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
};

class OptPartDefs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartDefList * part_def_list_;
};

class PartDefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartDefinition * part_definition_;
        PartDefList * part_def_list_;
};

class PartDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptSubPartition * opt_sub_partition_;
        Ident * ident_;
        OptPartOptions * opt_part_options_;
        OptPartValues * opt_part_values_;
};

class OptPartValues:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValuesIn * part_values_in_;
        PartFuncMax * part_func_max_;
};

class PartFuncMax:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValueItemListParen * part_value_item_list_paren_;
};

class PartValuesIn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValueList * part_value_list_;
        PartValueItemListParen * part_value_item_list_paren_;
};

class PartValueList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValueList * part_value_list_;
        PartValueItemListParen * part_value_item_list_paren_;
};

class PartValueItemListParen:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValueItemList * part_value_item_list_;
};

class PartValueItemList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartValueItem * part_value_item_;
        PartValueItemList * part_value_item_list_;
};

class PartValueItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        BitExpr * bit_expr_;
};

class OptSubPartition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SubPartList * sub_part_list_;
};

class SubPartList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SubPartDefinition * sub_part_definition_;
        SubPartList * sub_part_list_;
};

class SubPartDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        OptPartOptions * opt_part_options_;
};

class OptPartOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartOptionList * part_option_list_;
};

class PartOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartOption * part_option_;
        PartOptionList * part_option_list_;
};

class PartOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        RealUlongNum * real_ulong_num_;
        OptStorage * opt_storage_;
        RealUlonglongNum * real_ulonglong_num_;
        TextStringSys * text_string_sys_;
        OptEqual * opt_equal_;
        Ident * ident_;
};

class OptCreateDatabaseOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateDatabaseOptions * create_database_options_;
};

class CreateDatabaseOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateDatabaseOptions * create_database_options_;
        CreateDatabaseOption * create_database_option_;
};

class CreateDatabaseOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DefaultCollation * default_collation_;
        DefaultEncryption * default_encryption_;
        DefaultCharset * default_charset_;
};

class OptIfNotExists:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
};

class CreateTableOptionsSpaceSeparated:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateTableOptionsSpaceSeparated * create_table_options_space_separated_;
        CreateTableOption * create_table_option_;
};

class CreateTableOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        CreateTableOptions * create_table_options_;
        CreateTableOption * create_table_option_;
};

class OptComma:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class CreateTableOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        MergeInsertTypes * merge_insert_types_;
        RowTypes * row_types_;
        OptTableList * opt_table_list_;
        DefaultCharset * default_charset_;
        TextStringSys * text_string_sys_;
        TernaryOption * ternary_option_;
        UlonglongNum * ulonglong_num_;
        OptEqual * opt_equal_;
        UlongNum * ulong_num_;
        DefaultCollation * default_collation_;
        Ident * ident_;
};

class TernaryOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlongNum * ulong_num_;
};

class DefaultCharset:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDefault * opt_default_;
        OptEqual * opt_equal_;
        CharsetName * charset_name_;
        CharacterSet * character_set_;
};

class DefaultCollation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CollationName * collation_name_;
        OptDefault * opt_default_;
        OptEqual * opt_equal_;
};

class DefaultEncryption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDefault * opt_default_;
        OptEqual * opt_equal_;
        TextStringSys * text_string_sys_;
};

class RowTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class MergeInsertTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class UdfType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TableElementList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableElementList * table_element_list_;
        TableElement * table_element_;
};

class TableElement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableConstraintDef * table_constraint_def_;
        ColumnDef * column_def_;
};

class ColumnDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        OptReferences * opt_references_;
        FieldDef * field_def_;
};

class OptReferences:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        References * references_;
};

class TableConstraintDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptFulltextIndexOptions * opt_fulltext_index_options_;
        OptConstraintName * opt_constraint_name_;
        OptSpatialIndexOptions * opt_spatial_index_options_;
        OptIndexNameAndType * opt_index_name_and_type_;
        OptIdent * opt_ident_;
        KeyListWithExpression * key_list_with_expression_;
        KeyOrIndex * key_or_index_;
        OptIndexOptions * opt_index_options_;
        ConstraintKeyType * constraint_key_type_;
        CheckConstraint * check_constraint_;
        OptKeyOrIndex * opt_key_or_index_;
        References * references_;
        OptConstraintEnforcement * opt_constraint_enforcement_;
        KeyList * key_list_;
};

class CheckConstraint:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptConstraintName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIdent * opt_ident_;
};

class OptNot:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptConstraintEnforcement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ConstraintEnforcement * constraint_enforcement_;
};

class ConstraintEnforcement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptNot * opt_not_;
};

class FieldDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptStoredAttribute * opt_stored_attribute_;
        Expr * expr_;
        OptGeneratedAlways * opt_generated_always_;
        OptColumnAttributeList * opt_column_attribute_list_;
        Type * type_;
        OptCollate * opt_collate_;
};

class OptGeneratedAlways:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptStoredAttribute:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Type:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptBinMod * opt_bin_mod_;
        Nchar * nchar_;
        SpatialType * spatial_type_;
        Nvarchar * nvarchar_;
        OptPrecision * opt_precision_;
        RealType * real_type_;
        FieldOptions * field_options_;
        TypeDatetimePrecision * type_datetime_precision_;
        FloatOptions * float_options_;
        FieldLength * field_length_;
        IntType * int_type_;
        NumericType * numeric_type_;
        StringList * string_list_;
        Varchar * varchar_;
        OptCharsetWithOptBinary * opt_charset_with_opt_binary_;
        OptFieldLength * opt_field_length_;
};

class SpatialType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Nchar:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Varchar:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Nvarchar:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IntType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RealType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptPrecisionX * opt_precision_x_;
};

class OptPrecisionX:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class NumericType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class StandardFloatOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldLength * field_length_;
};

class FloatOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldLength * field_length_;
        Precision * precision_;
};

class Precision:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_1_;
        Intnum * intnum_2_;
};

class TypeDatetimePrecision:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
};

class FuncDatetimePrecision:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
};

class FieldOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldOptList * field_opt_list_;
};

class FieldOptList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldOptList * field_opt_list_;
        FieldOption * field_option_;
};

class FieldOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class FieldLength:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecimalVal * decimal_val_;
        Intnum * intnum_;
};

class OptFieldLength:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldLength * field_length_;
};

class OptPrecision:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Precision * precision_;
};

class OptColumnAttributeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ColumnAttributeList * column_attribute_list_;
};

class ColumnAttributeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ColumnAttribute * column_attribute_;
        ColumnAttributeList * column_attribute_list_;
};

class ColumnAttribute:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CollationName * collation_name_;
        Not * not_;
        StorageMedia * storage_media_;
        Expr * expr_;
        OptConstraintName * opt_constraint_name_;
        ColumnFormat * column_format_;
        OptPrimary * opt_primary_;
        RealUlonglongNum * real_ulonglong_num_;
        ConstraintEnforcement * constraint_enforcement_;
        TextStringSys * text_string_sys_;
        CheckConstraint * check_constraint_;
        NowOrSignedLiteral * now_or_signed_literal_;
        Now * now_;
};

class ColumnFormat:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class StorageMedia:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Now:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FuncDatetimePrecision * func_datetime_precision_;
};

class NowOrSignedLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Now * now_;
        SignedLiteral * signed_literal_;
};

class CharacterSet:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class CharsetName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class OptLoadDataCharset:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CharsetName * charset_name_;
        CharacterSet * character_set_;
};

class OldOrNewCharsetName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class OldOrNewCharsetNameOrDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OldOrNewCharsetName * old_or_new_charset_name_;
};

class CollationName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class OptCollate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CollationName * collation_name_;
};

class OptDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Ascii:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Unicode:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptCharsetWithOptBinary:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptBinMod * opt_bin_mod_;
        CharacterSet * character_set_;
        Unicode * unicode_;
        Ascii * ascii_;
        CharsetName * charset_name_;
};

class OptBinMod:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class WsNumCodepoints:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
};

class OptPrimary:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class References:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdent * table_ident_;
        OptOnUpdateDelete * opt_on_update_delete_;
        OptRefList * opt_ref_list_;
        OptMatchClause * opt_match_clause_;
};

class OptRefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ReferenceList * reference_list_;
};

class ReferenceList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ReferenceList * reference_list_;
        Ident * ident_;
};

class OptMatchClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptOnUpdateDelete:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DeleteOption * delete_option_1_;
        DeleteOption * delete_option_2_;
};

class DeleteOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ConstraintKeyType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptKeyOrIndex * opt_key_or_index_;
};

class KeyOrIndex:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptKeyOrIndex:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyOrIndex * key_or_index_;
};

class KeysOrIndex:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptUnique:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFulltextIndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FulltextIndexOptions * fulltext_index_options_;
};

class FulltextIndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FulltextIndexOptions * fulltext_index_options_;
        FulltextIndexOption * fulltext_index_option_;
};

class FulltextIndexOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CommonIndexOption * common_index_option_;
        IdentSys * ident_sys_;
};

class OptSpatialIndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpatialIndexOptions * spatial_index_options_;
};

class SpatialIndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpatialIndexOption * spatial_index_option_;
        SpatialIndexOptions * spatial_index_options_;
};

class SpatialIndexOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CommonIndexOption * common_index_option_;
};

class OptIndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexOptions * index_options_;
};

class IndexOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexOption * index_option_;
        IndexOptions * index_options_;
};

class IndexOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CommonIndexOption * common_index_option_;
        IndexTypeClause * index_type_clause_;
};

class CommonIndexOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlongNum * ulong_num_;
        OptEqual * opt_equal_;
        Visibility * visibility_;
        TextStringSys * text_string_sys_;
};

class OptIndexNameAndType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIdent * opt_ident_;
        IndexType * index_type_;
        Ident * ident_;
};

class OptIndexTypeClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexTypeClause * index_type_clause_;
};

class IndexTypeClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexType * index_type_;
};

class Visibility:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IndexType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class KeyList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyPart * key_part_;
        KeyList * key_list_;
};

class KeyPart:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOrderingDirection * opt_ordering_direction_;
        Intnum * intnum_;
        Ident * ident_;
};

class KeyListWithExpression:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyListWithExpression * key_list_with_expression_;
        KeyPartWithExpression * key_part_with_expression_;
};

class KeyPartWithExpression:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOrderingDirection * opt_ordering_direction_;
        KeyPart * key_part_;
        Expr * expr_;
};

class OptIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptComponent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class StringList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringList * string_list_;
        TextString * text_string_;
};

class AlterTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAlterTableActions * opt_alter_table_actions_;
        TableIdent * table_ident_;
        StandaloneAlterTableAction * standalone_alter_table_action_;
};

class AlterDatabaseStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateDatabaseOptions * create_database_options_;
        IdentOrEmpty * ident_or_empty_;
};

class AlterProcedureStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpAChistics * sp_a_chistics_;
        SpName * sp_name_;
};

class AlterFunctionStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpAChistics * sp_a_chistics_;
        SpName * sp_name_;
};

class AlterViewStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ViewAlgorithm * view_algorithm_;
        DefinerOpt * definer_opt_;
        ViewTail * view_tail_;
};

class AlterEventStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEvStatus * opt_ev_status_;
        OptEvRenameTo * opt_ev_rename_to_;
        OptEvSqlStmt * opt_ev_sql_stmt_;
        DefinerOpt * definer_opt_;
        SpName * sp_name_;
        OptEvComment * opt_ev_comment_;
        EvAlterOnScheduleCompletion * ev_alter_on_schedule_completion_;
};

class AlterLogfileStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LgUndofile * lg_undofile_;
        Ident * ident_;
        OptAlterLogfileGroupOptions * opt_alter_logfile_group_options_;
};

class AlterTablespaceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsDatafile * ts_datafile_;
        OptAlterTablespaceOptions * opt_alter_tablespace_options_;
        AlterTablespaceOptionList * alter_tablespace_option_list_;
        Ident * ident_1_;
        Ident * ident_2_;
};

class AlterUndoTablespaceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UndoTablespaceState * undo_tablespace_state_;
        OptUndoTablespaceOptions * opt_undo_tablespace_options_;
        Ident * ident_;
};

class AlterServerStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        ServerOptionsList * server_options_list_;
};

class AlterUserStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
        OptRetainCurrentPassword * opt_retain_current_password_;
        RequireClause * require_clause_;
        AlterUserList * alter_user_list_;
        OptReplacePassword * opt_replace_password_;
        ConnectOptions * connect_options_;
        StringValue * string_value_;
        AlterUserCommand * alter_user_command_;
        OptAccountLockPasswordExpireOptions * opt_account_lock_password_expire_options_;
        UserFunc * user_func_;
        User * user_;
};

class OptReplacePassword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringPassword * text_string_password_;
};

class AlterResourceGroupStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptResourceGroupVcpuList * opt_resource_group_vcpu_list_;
        OptResourceGroupPriority * opt_resource_group_priority_;
        OptResourceGroupEnableDisable * opt_resource_group_enable_disable_;
        OptForce * opt_force_;
        Ident * ident_;
};

class AlterUserCommand:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
};

class OptAccountLockPasswordExpireOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAccountLockPasswordExpireOptionList * opt_account_lock_password_expire_option_list_;
};

class OptAccountLockPasswordExpireOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAccountLockPasswordExpireOption * opt_account_lock_password_expire_option_;
        OptAccountLockPasswordExpireOptionList * opt_account_lock_password_expire_option_list_;
};

class OptAccountLockPasswordExpireOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
};

class ConnectOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ConnectOptionList * connect_option_list_;
};

class ConnectOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ConnectOptionList * connect_option_list_;
        ConnectOption * connect_option_;
};

class ConnectOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlongNum * ulong_num_;
};

class UserFunc:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class EvAlterOnScheduleCompletion:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EvOnCompletion * ev_on_completion_;
        EvScheduleTime * ev_schedule_time_;
};

class OptEvRenameTo:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpName * sp_name_;
};

class OptEvSqlStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EvSqlStmt * ev_sql_stmt_;
};

class IdentOrEmpty:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptAlterTableActions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterTablePartitionOptions * alter_table_partition_options_;
        OptAlterCommandList * opt_alter_command_list_;
};

class StandaloneAlterTableAction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterCommandsModifierList * alter_commands_modifier_list_;
        StandaloneAlterCommands * standalone_alter_commands_;
};

class AlterTablePartitionOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PartitionClause * partition_clause_;
};

class OptAlterCommandList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterCommandsModifierList * alter_commands_modifier_list_;
        AlterList * alter_list_;
};

class StandaloneAlterCommands:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
        OptMiCheckTypes * opt_mi_check_types_;
        OptNoWriteToBinlog * opt_no_write_to_binlog_;
        IdentStringList * ident_string_list_;
        PartDefList * part_def_list_;
        OptWithValidation * opt_with_validation_;
        TableIdent * table_ident_;
        OptMiRepairTypes * opt_mi_repair_types_;
        Ident * ident_;
        AllOrAltPartNameList * all_or_alt_part_name_list_;
};

class OptWithValidation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WithValidation * with_validation_;
};

class WithValidation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class AllOrAltPartNameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentStringList * ident_string_list_;
};

class AlterList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterListItem * alter_list_item_;
        CreateTableOptionsSpaceSeparated * create_table_options_space_separated_;
        AlterCommandsModifier * alter_commands_modifier_;
        AlterList * alter_list_;
};

class AlterCommandsModifierList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterCommandsModifierList * alter_commands_modifier_list_;
        AlterCommandsModifier * alter_commands_modifier_;
};

class AlterListItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
        ConstraintEnforcement * constraint_enforcement_;
        AlterOrderList * alter_order_list_;
        TableIdent * table_ident_;
        OptTo * opt_to_;
        Visibility * visibility_;
        Ident * ident_1_;
        Ident * ident_2_;
        FieldDef * field_def_;
        OptReferences * opt_references_;
        SignedLiteral * signed_literal_;
        OptRestrict * opt_restrict_;
        CharacterSet * character_set_;
        KeyOrIndex * key_or_index_;
        OptCollate * opt_collate_;
        TableElementList * table_element_list_;
        CharsetName * charset_name_;
        TableConstraintDef * table_constraint_def_;
        OptPlace * opt_place_;
        OptColumn * opt_column_;
};

class AlterCommandsModifier:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterLockOption * alter_lock_option_;
        WithValidation * with_validation_;
        AlterAlgorithmOption * alter_algorithm_option_;
};

class OptIndexLockAndAlgorithm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterLockOption * alter_lock_option_;
        AlterAlgorithmOption * alter_algorithm_option_;
};

class AlterAlgorithmOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        AlterAlgorithmOptionValue * alter_algorithm_option_value_;
};

class AlterAlgorithmOptionValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class AlterLockOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterLockOptionValue * alter_lock_option_value_;
        OptEqual * opt_equal_;
};

class AlterLockOptionValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptColumn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptIgnore:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptRestrict:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptPlace:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class OptTo:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class GroupReplication:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Slave:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StartSlaveOpts * start_slave_opts_;
        SlaveStart * slave_start_;
        OptChannel * opt_channel_;
        OptSlaveThreadOptionList * opt_slave_thread_option_list_;
};

class SlaveStart:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptSlaveThreadOptionList * opt_slave_thread_option_list_;
};

class StartSlaveOpts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlaveConnectionOpts * slave_connection_opts_;
        SlaveUntil * slave_until_;
        OptChannel * opt_channel_;
};

class Start:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptStartTransactionOptionList * opt_start_transaction_option_list_;
};

class OptStartTransactionOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StartTransactionOptionList * start_transaction_option_list_;
};

class StartTransactionOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StartTransactionOptionList * start_transaction_option_list_;
        StartTransactionOption * start_transaction_option_;
};

class StartTransactionOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SlaveConnectionOpts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlavePluginDirOpt * slave_plugin_dir_opt_;
        SlaveUserNameOpt * slave_user_name_opt_;
        SlaveUserPassOpt * slave_user_pass_opt_;
        SlavePluginAuthOpt * slave_plugin_auth_opt_;
};

class SlaveUserNameOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class SlaveUserPassOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class SlavePluginAuthOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class SlavePluginDirOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class OptSlaveThreadOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlaveThreadOptionList * slave_thread_option_list_;
};

class SlaveThreadOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlaveThreadOptionList * slave_thread_option_list_;
        SlaveThreadOption * slave_thread_option_;
};

class SlaveThreadOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SlaveUntil:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlaveUntilOpts * slave_until_opts_;
};

class SlaveUntilOpts:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
        SlaveUntilOpts * slave_until_opts_;
        MasterFileDef * master_file_def_;
};

class Checksum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        TableList * table_list_;
        OptChecksumType * opt_checksum_type_;
};

class OptChecksumType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RepairTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        TableList * table_list_;
        OptMiRepairTypes * opt_mi_repair_types_;
        OptNoWriteToBinlog * opt_no_write_to_binlog_;
};

class OptMiRepairTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MiRepairTypes * mi_repair_types_;
};

class MiRepairTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MiRepairTypes * mi_repair_types_;
        MiRepairType * mi_repair_type_;
};

class MiRepairType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class AnalyzeTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        OptHistogram * opt_histogram_;
        TableList * table_list_;
        OptNoWriteToBinlog * opt_no_write_to_binlog_;
};

class OptNumBuckets:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
};

class OptHistogram:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptNumBuckets * opt_num_buckets_;
        IdentStringList * ident_string_list_;
};

class BinlogBase64Event:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class CheckTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        TableList * table_list_;
        OptMiCheckTypes * opt_mi_check_types_;
};

class OptMiCheckTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MiCheckTypes * mi_check_types_;
};

class MiCheckTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        MiCheckType * mi_check_type_;
        MiCheckTypes * mi_check_types_;
};

class MiCheckType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptimizeTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        TableList * table_list_;
        OptNoWriteToBinlog * opt_no_write_to_binlog_;
};

class OptNoWriteToBinlog:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Rename:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        RenameList * rename_list_;
        TableToTableList * table_to_table_list_;
};

class RenameList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RenameList * rename_list_;
        User * user_1_;
        User * user_2_;
};

class TableToTableList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableToTableList * table_to_table_list_;
        TableToTable * table_to_table_;
};

class TableToTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdent * table_ident_1_;
        TableIdent * table_ident_2_;
};

class KeycacheStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AdmPartition * adm_partition_;
        TableIdent * table_ident_;
        OptCacheKeyList * opt_cache_key_list_;
        KeyCacheName * key_cache_name_;
        KeycacheList * keycache_list_;
};

class KeycacheList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AssignToKeycache * assign_to_keycache_;
        KeycacheList * keycache_list_;
};

class AssignToKeycache:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdent * table_ident_;
        OptCacheKeyList * opt_cache_key_list_;
};

class KeyCacheName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class PreloadStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AdmPartition * adm_partition_;
        PreloadList * preload_list_;
        TableIdent * table_ident_;
        OptCacheKeyList * opt_cache_key_list_;
        OptIgnoreLeaves * opt_ignore_leaves_;
};

class PreloadList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PreloadKeys * preload_keys_;
        PreloadList * preload_list_;
};

class PreloadKeys:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdent * table_ident_;
        OptCacheKeyList * opt_cache_key_list_;
        OptIgnoreLeaves * opt_ignore_leaves_;
};

class AdmPartition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AllOrAltPartNameList * all_or_alt_part_name_list_;
};

class OptCacheKeyList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyOrIndex * key_or_index_;
        OptKeyUsageList * opt_key_usage_list_;
};

class OptIgnoreLeaves:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SelectStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectStmtWithInto * select_stmt_with_into_;
        QueryExpression * query_expression_;
        QueryExpressionParens * query_expression_parens_;
};

class SelectStmtWithInto:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectStmtWithInto * select_stmt_with_into_;
        IntoClause * into_clause_;
        QueryExpression * query_expression_;
};

class QueryExpression:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpressionParens * query_expression_parens_;
        QueryExpressionBody * query_expression_body_;
        WithClause * with_clause_;
        LimitClause * limit_clause_;
        OptOrderClause * opt_order_clause_;
        OptLimitClause * opt_limit_clause_;
        OrderClause * order_clause_;
        OptLockingClauseList * opt_locking_clause_list_;
};

class QueryExpressionBody:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UnionOption * union_option_;
        QueryPrimary * query_primary_;
        QueryExpressionParens * query_expression_parens_1_;
        QueryExpressionParens * query_expression_parens_2_;
        QueryExpressionBody * query_expression_body_;
};

class QueryExpressionParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpression * query_expression_;
        QueryExpressionParens * query_expression_parens_;
};

class QueryPrimary:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QuerySpecification * query_specification_;
};

class QuerySpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptFromClause * opt_from_clause_;
        OptWindowClause * opt_window_clause_;
        OptWhereClause * opt_where_clause_;
        IntoClause * into_clause_;
        OptHavingClause * opt_having_clause_;
        OptGroupClause * opt_group_clause_;
        SelectItemList * select_item_list_;
        SelectOptions * select_options_;
};

class OptFromClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FromClause * from_clause_;
};

class FromClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FromTables * from_tables_;
};

class FromTables:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableReferenceList * table_reference_list_;
};

class TableReferenceList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableReferenceList * table_reference_list_;
        TableReference * table_reference_;
};

class SelectOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectOptionList * select_option_list_;
};

class SelectOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectOption * select_option_;
        SelectOptionList * select_option_list_;
};

class SelectOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QuerySpecOption * query_spec_option_;
};

class OptLockingClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LockingClauseList * locking_clause_list_;
};

class LockingClauseList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LockingClause * locking_clause_;
        LockingClauseList * locking_clause_list_;
};

class LockingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableLockingList * table_locking_list_;
        OptLockedRowAction * opt_locked_row_action_;
        LockStrength * lock_strength_;
};

class LockStrength:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TableLockingList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableAliasRefList * table_alias_ref_list_;
};

class OptLockedRowAction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LockedRowAction * locked_row_action_;
};

class LockedRowAction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SelectItemList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectItem * select_item_;
        SelectItemList * select_item_list_;
};

class SelectItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableWild * table_wild_;
        SelectAlias * select_alias_;
        Expr * expr_;
};

class SelectAlias:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringValidated * text_string_validated_;
        Ident * ident_;
};

class OptionalBraces:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Expr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
        Expr * expr_1_;
        Expr * expr_2_;
        BoolPri * bool_pri_;
        Or * or_;
        And * and_;
};

class BoolPri:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
        TableSubquery * table_subquery_;
        AllOrAny * all_or_any_;
        CompOp * comp_op_;
        BoolPri * bool_pri_;
        Predicate * predicate_;
};

class Predicate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Not * not_;
        TableSubquery * table_subquery_;
        Expr * expr_;
        SimpleExpr * simple_expr_1_;
        SimpleExpr * simple_expr_2_;
        BitExpr * bit_expr_1_;
        BitExpr * bit_expr_2_;
        Predicate * predicate_;
        ExprList * expr_list_;
        OptOf * opt_of_;
};

class OptOf:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class BitExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleExpr * simple_expr_;
        Interval * interval_;
        BitExpr * bit_expr_1_;
        BitExpr * bit_expr_2_;
        Expr * expr_;
};

class Or:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class And:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Not:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Not2:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class CompOp:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class AllOrAny:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SimpleExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableSubquery * table_subquery_;
        IdentListArg * ident_list_arg_;
        Expr * expr_1_;
        Expr * expr_2_;
        Literal * literal_;
        ParamMarker * param_marker_;
        OptExpr * opt_expr_;
        OptArrayCast * opt_array_cast_;
        SetFunctionSpecification * set_function_specification_;
        Not2 * not2_;
        FulltextOptions * fulltext_options_;
        WindowFuncCall * window_func_call_;
        ExprList * expr_list_;
        TextStringLiteral * text_string_literal_;
        FunctionCallGeneric * function_call_generic_;
        Interval * interval_;
        IdentOrText * ident_or_text_;
        FunctionCallConflict * function_call_conflict_;
        BitExpr * bit_expr_;
        FunctionCallNonkeyword * function_call_nonkeyword_;
        CastType * cast_type_;
        SimpleIdent * simple_ident_;
        CharsetName * charset_name_;
        OptElse * opt_else_;
        Variable * variable_;
        SimpleExpr * simple_expr_1_;
        SimpleExpr * simple_expr_2_;
        SimpleIdentNospvar * simple_ident_nospvar_;
        FunctionCallKeyword * function_call_keyword_;
        WhenList * when_list_;
        RowSubquery * row_subquery_;
};

class OptArrayCast:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class FunctionCallKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptionalBraces * optional_braces_;
        Expr * expr_1_;
        Expr * expr_2_;
        Expr * expr_3_;
        Expr * expr_4_;
        CharsetName * charset_name_;
        ExprList * expr_list_;
};

class FunctionCallNonkeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Interval * interval_;
        DateTimeType * date_time_type_;
        Expr * expr_1_;
        Expr * expr_2_;
        Expr * expr_3_;
        OptionalBraces * optional_braces_;
        FuncDatetimePrecision * func_datetime_precision_;
        BitExpr * bit_expr_;
        IntervalTimeStamp * interval_time_stamp_;
        Now * now_;
};

class FunctionCallConflict:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WsNumCodepoints * ws_num_codepoints_;
        Expr * expr_1_;
        Expr * expr_2_;
        Expr * expr_3_;
        GeometryFunction * geometry_function_;
        UlongNum * ulong_num_1_;
        UlongNum * ulong_num_2_;
        UlongNum * ulong_num_3_;
        ExprList * expr_list_;
};

class GeometryFunction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExprList * opt_expr_list_;
        Expr * expr_1_;
        Expr * expr_2_;
        ExprList * expr_list_;
};

class FunctionCallGeneric:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExprList * opt_expr_list_;
        IdentSys * ident_sys_;
        Ident * ident_1_;
        Ident * ident_2_;
        OptUdfExprList * opt_udf_expr_list_;
};

class FulltextOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptNaturalLanguageMode * opt_natural_language_mode_;
        OptQueryExpansion * opt_query_expansion_;
};

class OptNaturalLanguageMode:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptQueryExpansion:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptUdfExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UdfExprList * udf_expr_list_;
};

class UdfExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UdfExprList * udf_expr_list_;
        UdfExpr * udf_expr_;
};

class UdfExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectAlias * select_alias_;
        Expr * expr_;
};

class SetFunctionSpecification:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SumExpr * sum_expr_;
        GroupingOperation * grouping_operation_;
};

class SumExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptGorderClause * opt_gorder_clause_;
        InSumExpr * in_sum_expr_1_;
        InSumExpr * in_sum_expr_2_;
        OptWindowingClause * opt_windowing_clause_;
        OptGconcatSeparator * opt_gconcat_separator_;
        ExprList * expr_list_;
        OptAll * opt_all_;
        OptDistinct * opt_distinct_;
};

class WindowFuncCall:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
        SimpleExpr * simple_expr_;
        OptNullTreatment * opt_null_treatment_;
        OptFromFirstLast * opt_from_first_last_;
        OptLeadLagInfo * opt_lead_lag_info_;
        WindowingClause * windowing_clause_;
};

class OptLeadLagInfo:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptLlDefault * opt_ll_default_;
        NumLiteral * num_literal_;
        ParamMarker * param_marker_;
};

class OptLlDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptNullTreatment:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFromFirstLast:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptWindowingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowingClause * windowing_clause_;
};

class WindowingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowNameOrSpec * window_name_or_spec_;
};

class WindowNameOrSpec:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowName * window_name_;
        WindowSpec * window_spec_;
};

class WindowName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class WindowSpec:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowSpecDetails * window_spec_details_;
};

class WindowSpecDetails:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptPartitionClause * opt_partition_clause_;
        OptExistingWindowName * opt_existing_window_name_;
        OptWindowFrameClause * opt_window_frame_clause_;
        OptWindowOrderByClause * opt_window_order_by_clause_;
};

class OptExistingWindowName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowName * window_name_;
};

class OptPartitionClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        GroupList * group_list_;
};

class OptWindowOrderByClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderList * order_list_;
};

class OptWindowFrameClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptWindowFrameExclusion * opt_window_frame_exclusion_;
        WindowFrameUnits * window_frame_units_;
        WindowFrameExtent * window_frame_extent_;
};

class WindowFrameExtent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowFrameStart * window_frame_start_;
        WindowFrameBetween * window_frame_between_;
};

class WindowFrameStart:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Interval * interval_;
        NumLiteral * num_literal_;
        Expr * expr_;
        ParamMarker * param_marker_;
};

class WindowFrameBetween:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowFrameBound * window_frame_bound_1_;
        WindowFrameBound * window_frame_bound_2_;
};

class WindowFrameBound:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Interval * interval_;
        Expr * expr_;
        ParamMarker * param_marker_;
        NumLiteral * num_literal_;
        WindowFrameStart * window_frame_start_;
};

class OptWindowFrameExclusion:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class WindowFrameUnits:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class GroupingOperation:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class Variable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        VariableAux * variable_aux_;
};

class VariableAux:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptVarIdentType * opt_var_ident_type_;
        OptComponent * opt_component_;
        IdentOrText * ident_or_text_;
        Expr * expr_;
};

class OptDistinct:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptGconcatSeparator:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_;
};

class OptGorderClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        GorderList * gorder_list_;
};

class GorderList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderExpr * order_expr_;
        GorderList * gorder_list_;
};

class InSumExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAll * opt_all_;
        Expr * expr_;
};

class CastType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Nchar * nchar_;
        Intnum * intnum_;
        StandardFloatOptions * standard_float_options_;
        RealType * real_type_;
        TypeDatetimePrecision * type_datetime_precision_;
        FloatOptions * float_options_;
        OptCharsetWithOptBinary * opt_charset_with_opt_binary_;
        OptFieldLength * opt_field_length_;
};

class OptExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExprList * expr_list_;
};

class ExprList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
        ExprList * expr_list_;
};

class IdentListArg:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentList * ident_list_;
};

class IdentList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentList * ident_list_;
        SimpleIdent * simple_ident_;
};

class OptExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptElse:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class WhenList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WhenList * when_list_;
        Expr * expr_1_;
        Expr * expr_2_;
};

class TableReference:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableFactor * table_factor_;
        JoinedTable * joined_table_;
};

class EscTableReference:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableFactor * table_factor_;
        JoinedTable * joined_table_;
};

class JoinedTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OuterJoinType * outer_join_type_;
        Expr * expr_;
        TableFactor * table_factor_;
        TableReference * table_reference_1_;
        TableReference * table_reference_2_;
        UsingList * using_list_;
        InnerJoinType * inner_join_type_;
        NaturalJoinType * natural_join_type_;
};

class NaturalJoinType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOuter * opt_outer_;
        OptInner * opt_inner_;
};

class InnerJoinType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OuterJoinType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOuter * opt_outer_;
};

class OptInner:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptOuter:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptUsePartition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UsePartition * use_partition_;
};

class UsePartition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UsingList * using_list_;
};

class TableFactor:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        JoinedTableParens * joined_table_parens_;
        TableReferenceListParens * table_reference_list_parens_;
        DerivedTable * derived_table_;
        SingleTableParens * single_table_parens_;
        SingleTable * single_table_;
        TableFunction * table_function_;
};

class TableReferenceListParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableReferenceListParens * table_reference_list_parens_;
        TableReferenceList * table_reference_list_;
        TableReference * table_reference_;
};

class SingleTableParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SingleTable * single_table_;
        SingleTableParens * single_table_parens_;
};

class SingleTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTableAlias * opt_table_alias_;
        OptKeyDefinition * opt_key_definition_;
        TableIdent * table_ident_;
        OptUsePartition * opt_use_partition_;
};

class JoinedTableParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        JoinedTableParens * joined_table_parens_;
        JoinedTable * joined_table_;
};

class DerivedTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDerivedColumnList * opt_derived_column_list_;
        OptTableAlias * opt_table_alias_;
        TableSubquery * table_subquery_;
};

class TableFunction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTableAlias * opt_table_alias_;
        ColumnsClause * columns_clause_;
        Expr * expr_;
        TextStringSys * text_string_sys_;
};

class ColumnsClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ColumnsList * columns_list_;
};

class ColumnsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ColumnsList * columns_list_;
        JtColumn * jt_column_;
};

class JtColumn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        JtColumnType * jt_column_type_;
        OptOnEmptyOrError * opt_on_empty_or_error_;
        Type * type_;
        TextStringSys * text_string_sys_;
        OptCollate * opt_collate_;
        ColumnsClause * columns_clause_;
        Ident * ident_;
};

class JtColumnType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptOnEmptyOrError:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOnEmpty * opt_on_empty_;
        OptOnError * opt_on_error_;
};

class OptOnEmpty:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        JtOnResponse * jt_on_response_;
};

class OptOnError:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        JtOnResponse * jt_on_response_;
};

class JtOnResponse:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class IndexHintClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IndexHintType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IndexHintDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptKeyUsageList * opt_key_usage_list_;
        IndexHintClause * index_hint_clause_;
        KeyOrIndex * key_or_index_;
        KeyUsageList * key_usage_list_;
        IndexHintType * index_hint_type_;
};

class IndexHintsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexHintDefinition * index_hint_definition_;
        IndexHintsList * index_hints_list_;
};

class OptIndexHintsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IndexHintsList * index_hints_list_;
};

class OptKeyDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIndexHintsList * opt_index_hints_list_;
};

class OptKeyUsageList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyUsageList * key_usage_list_;
};

class KeyUsageElement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class KeyUsageList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KeyUsageElement * key_usage_element_;
        KeyUsageList * key_usage_list_;
};

class UsingList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentStringList * ident_string_list_;
};

class IdentStringList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentStringList * ident_string_list_;
        Ident * ident_;
};

class Interval:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IntervalTimeStamp * interval_time_stamp_;
};

class IntervalTimeStamp:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class DateTimeType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptAs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptTableAlias:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAs * opt_as_;
        Ident * ident_;
};

class OptAll:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptWhereClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WhereClause * where_clause_;
};

class WhereClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptHavingClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class WithClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WithList * with_list_;
};

class WithList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CommonTableExpr * common_table_expr_;
        WithList * with_list_;
};

class CommonTableExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDerivedColumnList * opt_derived_column_list_;
        TableSubquery * table_subquery_;
        Ident * ident_;
};

class OptDerivedColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleIdentList * simple_ident_list_;
};

class SimpleIdentList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleIdentList * simple_ident_list_;
        Ident * ident_;
};

class OptWindowClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowDefinitionList * window_definition_list_;
};

class WindowDefinitionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowDefinitionList * window_definition_list_;
        WindowDefinition * window_definition_;
};

class WindowDefinition:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WindowName * window_name_;
        WindowSpec * window_spec_;
};

class OptGroupClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        GroupList * group_list_;
        OlapOpt * olap_opt_;
};

class GroupList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        GroupList * group_list_;
        GroupingExpr * grouping_expr_;
};

class OlapOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class AlterOrderList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterOrderList * alter_order_list_;
        AlterOrderItem * alter_order_item_;
};

class AlterOrderItem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOrderingDirection * opt_ordering_direction_;
        SimpleIdentNospvar * simple_ident_nospvar_;
};

class OptOrderClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderClause * order_clause_;
};

class OrderClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderList * order_list_;
};

class OrderList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderExpr * order_expr_;
        OrderList * order_list_;
};

class OptOrderingDirection:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OrderingDirection * ordering_direction_;
};

class OrderingDirection:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptLimitClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LimitClause * limit_clause_;
};

class LimitClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LimitOptions * limit_options_;
};

class LimitOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LimitOption * limit_option_1_;
        LimitOption * limit_option_2_;
};

class LimitOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
        Ident * ident_;
        ParamMarker * param_marker_;
};

class OptSimpleLimit:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LimitOption * limit_option_;
};

class UlongNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecimalVal * decimal_val_;
        HexStringValue * hex_string_value_;
        Intnum * intnum_;
};

class RealUlongNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecNumError * dec_num_error_;
        HexStringValue * hex_string_value_;
        Intnum * intnum_;
};

class UlonglongNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecimalVal * decimal_val_;
        Intnum * intnum_;
};

class RealUlonglongNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecNumError * dec_num_error_;
        HexStringValue * hex_string_value_;
        Intnum * intnum_;
};

class DecNumError:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecNum * dec_num_;
};

class DecNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecimalVal * decimal_val_;
};

class SelectVarList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectVarList * select_var_list_;
        SelectVarIdent * select_var_ident_;
};

class SelectVarIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class IntoClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IntoDestination * into_destination_;
};

class IntoDestination:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptFieldTerm * opt_field_term_;
        SelectVarList * select_var_list_;
        TextStringFilesystem * text_string_filesystem_;
        OptLineTerm * opt_line_term_;
        OptLoadDataCharset * opt_load_data_charset_;
};

class DoStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SelectItemList * select_item_list_;
        EmptySelectOptions * empty_select_options_;
};

class EmptySelectOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class DropTableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptRestrict * opt_restrict_;
        IfExists * if_exists_;
        OptTemporary * opt_temporary_;
        TableList * table_list_;
        TableOrTables * table_or_tables_;
};

class DropIndexStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptIndexLockAndAlgorithm * opt_index_lock_and_algorithm_;
        TableIdent * table_ident_;
        Ident * ident_;
};

class DropDatabaseStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        Ident * ident_;
};

class DropFunctionStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        Ident * ident_1_;
        Ident * ident_2_;
};

class DropResourceGroupStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptForce * opt_force_;
        Ident * ident_;
};

class DropProcedureStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        SpName * sp_name_;
};

class DropUserStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        UserList * user_list_;
};

class DropViewStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        OptRestrict * opt_restrict_;
        TableList * table_list_;
};

class DropEventStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        SpName * sp_name_;
};

class DropTriggerStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        SpName * sp_name_;
};

class DropTablespaceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        OptDropTsOptions * opt_drop_ts_options_;
};

class DropUndoTablespaceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptUndoTablespaceOptions * opt_undo_tablespace_options_;
        Ident * ident_;
};

class DropLogfileStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        OptDropTsOptions * opt_drop_ts_options_;
};

class DropServerStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        IdentOrText * ident_or_text_;
};

class DropSrsStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        RealUlonglongNum * real_ulonglong_num_;
};

class DropRoleStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        RoleList * role_list_;
};

class TableList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdent * table_ident_;
        TableList * table_list_;
};

class TableAliasRefList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableIdentOptWild * table_ident_opt_wild_;
        TableAliasRefList * table_alias_ref_list_;
};

class IfExists:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptTemporary:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDropTsOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DropTsOptionList * drop_ts_option_list_;
};

class DropTsOptionList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        DropTsOption * drop_ts_option_;
        DropTsOptionList * drop_ts_option_list_;
};

class DropTsOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TsOptionWait * ts_option_wait_;
        TsOptionEngine * ts_option_engine_;
};

class InsertStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        InsertQueryExpression * insert_query_expression_;
        OptInsertUpdateList * opt_insert_update_list_;
        OptUsePartition * opt_use_partition_;
        UpdateList * update_list_;
        OptIgnore * opt_ignore_;
        OptInto * opt_into_;
        TableIdent * table_ident_;
        InsertFromConstructor * insert_from_constructor_;
        InsertLockOption * insert_lock_option_;
};

class ReplaceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        InsertQueryExpression * insert_query_expression_;
        UpdateList * update_list_;
        OptUsePartition * opt_use_partition_;
        ReplaceLockOption * replace_lock_option_;
        OptInto * opt_into_;
        TableIdent * table_ident_;
        InsertFromConstructor * insert_from_constructor_;
};

class InsertLockOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ReplaceLockOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptLowPriority * opt_low_priority_;
};

class OptInto:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class InsertFromConstructor:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        InsertValues * insert_values_;
        Fields * fields_;
};

class InsertQueryExpression:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpressionOrParens * query_expression_or_parens_;
        Fields * fields_;
};

class Fields:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Fields * fields_;
        InsertIdent * insert_ident_;
};

class InsertValues:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ValueOrValues * value_or_values_;
        ValuesList * values_list_;
};

class QueryExpressionOrParens:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpression * query_expression_;
        QueryExpressionParens * query_expression_parens_;
};

class ValueOrValues:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ValuesList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ValuesList * values_list_;
        RowValue * row_value_;
};

class Equal:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptEqual:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Equal * equal_;
};

class RowValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptValues * opt_values_;
};

class OptValues:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Values * values_;
};

class Values:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ExprOrDefault * expr_or_default_;
        Values * values_;
};

class ExprOrDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class OptInsertUpdateList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UpdateList * update_list_;
};

class UpdateStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UpdateList * update_list_;
        OptWhereClause * opt_where_clause_;
        TableReferenceList * table_reference_list_;
        OptIgnore * opt_ignore_;
        OptOrderClause * opt_order_clause_;
        OptWithClause * opt_with_clause_;
        OptLowPriority * opt_low_priority_;
        OptSimpleLimit * opt_simple_limit_;
};

class OptWithClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WithClause * with_clause_;
};

class UpdateList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UpdateList * update_list_;
        UpdateElem * update_elem_;
};

class UpdateElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Equal * equal_;
        SimpleIdentNospvar * simple_ident_nospvar_;
        ExprOrDefault * expr_or_default_;
};

class OptLowPriority:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class DeleteStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTableAlias * opt_table_alias_;
        OptUsePartition * opt_use_partition_;
        OptWhereClause * opt_where_clause_;
        TableReferenceList * table_reference_list_;
        OptDeleteOptions * opt_delete_options_;
        TableIdent * table_ident_;
        OptOrderClause * opt_order_clause_;
        TableAliasRefList * table_alias_ref_list_;
        OptWithClause * opt_with_clause_;
        OptSimpleLimit * opt_simple_limit_;
};

class OptWild:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDeleteOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDeleteOptions * opt_delete_options_;
        OptDeleteOption * opt_delete_option_;
};

class OptDeleteOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TruncateStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTable * opt_table_;
        TableIdent * table_ident_;
};

class OptTable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptProfileDefs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ProfileDefs * profile_defs_;
};

class ProfileDefs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ProfileDef * profile_def_;
        ProfileDefs * profile_defs_;
};

class ProfileDef:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptProfileArgs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Show:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ShowParam * show_param_;
};

class ShowParam:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        BinlogIn * binlog_in_;
        ShowEngineParam * show_engine_param_;
        OptExtended * opt_extended_;
        OptFull * opt_full_;
        TableIdent * table_ident_;
        SpName * sp_name_;
        OptShowCmdType * opt_show_cmd_type_;
        OptVarType * opt_var_type_;
        Ident * ident_;
        User * user_;
        IdentOrText * ident_or_text_;
        CharacterSet * character_set_;
        OptDb * opt_db_;
        OptProfileDefs * opt_profile_defs_;
        KeysOrIndex * keys_or_index_;
        OptStorage * opt_storage_;
        OptWhereClause * opt_where_clause_;
        FromOrIn * from_or_in_;
        OptWildOrWhere * opt_wild_or_where_;
        UserList * user_list_;
        OptChannel * opt_channel_;
        OptLimitClause * opt_limit_clause_;
        OptIfNotExists * opt_if_not_exists_;
        OptProfileArgs * opt_profile_args_;
        MasterOrBinary * master_or_binary_;
        BinlogFrom * binlog_from_;
};

class ShowEngineParam:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class MasterOrBinary:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptStorage:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDb:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FromOrIn * from_or_in_;
        Ident * ident_;
};

class OptFull:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptExtended:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptShowCmdType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class FromOrIn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class BinlogIn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class BinlogFrom:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UlonglongNum * ulonglong_num_;
};

class OptWildOrWhere:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        WhereClause * where_clause_;
        TextStringLiteral * text_string_literal_;
};

class DescribeStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDescribeColumn * opt_describe_column_;
        DescribeCommand * describe_command_;
        TableIdent * table_ident_;
};

class ExplainStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExplainFormatType * opt_explain_format_type_;
        DescribeCommand * describe_command_;
        ExplainableStmt * explainable_stmt_;
};

class ExplainableStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlongNum * real_ulong_num_;
        SelectStmt * select_stmt_;
        DeleteStmt * delete_stmt_;
        InsertStmt * insert_stmt_;
        UpdateStmt * update_stmt_;
        ReplaceStmt * replace_stmt_;
};

class DescribeCommand:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptExplainFormatType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
};

class OptDescribeColumn:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_;
        Ident * ident_;
};

class Flush:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FlushOptions * flush_options_;
        OptNoWriteToBinlog * opt_no_write_to_binlog_;
};

class FlushOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        OptTableList * opt_table_list_;
        FlushOptionsList * flush_options_list_;
        OptFlushLock * opt_flush_lock_;
};

class OptFlushLock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class FlushOptionsList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FlushOptionsList * flush_options_list_;
        FlushOption * flush_option_;
};

class FlushOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptChannel * opt_channel_;
};

class OptTableList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableList * table_list_;
};

class Reset:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ResetOptions * reset_options_;
        OptIfExistsIdent * opt_if_exists_ident_;
};

class ResetOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ResetOptions * reset_options_;
        ResetOption * reset_option_;
};

class OptIfExistsIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IfExists * if_exists_;
        Ident * ident_;
};

class ResetOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SlaveResetOptions * slave_reset_options_;
        MasterResetOptions * master_reset_options_;
        OptChannel * opt_channel_;
};

class SlaveResetOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class MasterResetOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RealUlonglongNum * real_ulonglong_num_;
};

class Purge:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PurgeOptions * purge_options_;
};

class PurgeOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        PurgeOption * purge_option_;
        MasterOrBinary * master_or_binary_;
};

class PurgeOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
        TextStringSys * text_string_sys_;
};

class Kill:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        KillOption * kill_option_;
        Expr * expr_;
};

class KillOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class UseType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class LoadStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DataOrXml * data_or_xml_;
        OptFieldTerm * opt_field_term_;
        OptLocal * opt_local_;
        OptUsePartition * opt_use_partition_;
        OptLoadDataSetSpec * opt_load_data_set_spec_;
        OptXmlRowsIdentifiedBy * opt_xml_rows_identified_by_;
        TextStringFilesystem * text_string_filesystem_;
        OptLineTerm * opt_line_term_;
        LoadDataLock * load_data_lock_;
        TableIdent * table_ident_;
        OptDuplicate * opt_duplicate_;
        OptIgnoreLines * opt_ignore_lines_;
        OptFieldOrVarSpec * opt_field_or_var_spec_;
        OptLoadDataCharset * opt_load_data_charset_;
};

class DataOrXml:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptLocal:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class LoadDataLock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDuplicate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Duplicate * duplicate_;
};

class Duplicate:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFieldTerm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldTermList * field_term_list_;
};

class FieldTermList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldTerm * field_term_;
        FieldTermList * field_term_list_;
};

class FieldTerm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_;
};

class OptLineTerm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LineTermList * line_term_list_;
};

class LineTermList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LineTermList * line_term_list_;
        LineTerm * line_term_;
};

class LineTerm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_;
};

class OptXmlRowsIdentifiedBy:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_;
};

class OptIgnoreLines:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LinesOrRows * lines_or_rows_;
        Intnum * intnum_;
};

class LinesOrRows:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptFieldOrVarSpec:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldsOrVars * fields_or_vars_;
};

class FieldsOrVars:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        FieldOrVar * field_or_var_;
        FieldsOrVars * fields_or_vars_;
};

class FieldOrVar:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        SimpleIdentNospvar * simple_ident_nospvar_;
};

class OptLoadDataSetSpec:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LoadDataSetList * load_data_set_list_;
};

class LoadDataSetList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LoadDataSetElem * load_data_set_elem_;
        LoadDataSetList * load_data_set_list_;
};

class LoadDataSetElem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Equal * equal_;
        SimpleIdentNospvar * simple_ident_nospvar_;
        ExprOrDefault * expr_or_default_;
};

class TextLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
        TextLiteral * text_literal_;
        TextStringLiteral * text_string_literal_;
};

class TextString:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        HexStringValue * hex_string_value_;
        TextStringLiteral * text_string_literal_;
};

class ParamMarker:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SignedLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Literal * literal_;
        NumLiteral * num_literal_;
};

class Literal:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextLiteral * text_literal_;
        HexStringValue * hex_string_value_;
        NumLiteral * num_literal_;
        TemporalLiteral * temporal_literal_;
};

class NumLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        DecimalVal * decimal_val_;
        Intnum * intnum_;
};

class TemporalLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class InsertIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableWild * table_wild_;
        SimpleIdentNospvar * simple_ident_nospvar_;
};

class TableWild:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_1_;
        Ident * ident_2_;
};

class OrderExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOrderingDirection * opt_ordering_direction_;
        Expr * expr_;
};

class GroupingExpr:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class SimpleIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleIdentQ * simple_ident_q_;
        Ident * ident_;
};

class SimpleIdentNospvar:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SimpleIdentQ * simple_ident_q_;
        Ident * ident_;
};

class SimpleIdentQ:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_1_;
        Ident * ident_2_;
        Ident * ident_3_;
};

class TableIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_1_;
        Ident * ident_2_;
};

class TableIdentOptWild:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_1_;
        Ident * ident_2_;
        OptWild * opt_wild_;
};

class IdentSys:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class TextStringSysNonewline:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSys * text_string_sys_;
};

class FilterWildDbTableString:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysNonewline * text_string_sys_nonewline_;
};

class TextStringSys:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class TextStringLiteral:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class TextStringFilesystem:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class TextStringPassword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class TextStringHash:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        HexStringValue * hex_string_value_;
        TextStringSys * text_string_sys_;
};

class TextStringValidated:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class Ident:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentSys * ident_sys_;
        IdentKeyword * ident_keyword_;
};

class RoleIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleKeyword * role_keyword_;
        IdentSys * ident_sys_;
};

class LabelIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LabelKeyword * label_keyword_;
        IdentSys * ident_sys_;
};

class LvalueIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LvalueKeyword * lvalue_keyword_;
        IdentSys * ident_sys_;
};

class IdentOrText:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        TextStringSys * text_string_sys_;
};

class RoleIdentOrText:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleIdent * role_ident_;
        TextStringSys * text_string_sys_;
};

class UserIdentOrText:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_1_;
        IdentOrText * ident_or_text_2_;
};

class User:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptionalBraces * optional_braces_;
        UserIdentOrText * user_ident_or_text_;
};

class Role:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        RoleIdentOrText * role_ident_or_text_;
};

class Schema:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class IdentKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentKeywordsAmbiguous3Roles * ident_keywords_ambiguous_3_roles_;
        IdentKeywordsAmbiguous1RolesAndLabels * ident_keywords_ambiguous_1_roles_and_labels_;
        IdentKeywordsUnambiguous * ident_keywords_unambiguous_;
        IdentKeywordsAmbiguous2Labels * ident_keywords_ambiguous_2_labels_;
        IdentKeywordsAmbiguous4SystemVariables * ident_keywords_ambiguous_4_system_variables_;
};

class IdentKeywordsAmbiguous1RolesAndLabels:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IdentKeywordsAmbiguous2Labels:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class LabelKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentKeywordsUnambiguous * ident_keywords_unambiguous_;
        IdentKeywordsAmbiguous3Roles * ident_keywords_ambiguous_3_roles_;
        IdentKeywordsAmbiguous4SystemVariables * ident_keywords_ambiguous_4_system_variables_;
};

class IdentKeywordsAmbiguous3Roles:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IdentKeywordsUnambiguous:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RoleKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentKeywordsUnambiguous * ident_keywords_unambiguous_;
        IdentKeywordsAmbiguous2Labels * ident_keywords_ambiguous_2_labels_;
        IdentKeywordsAmbiguous4SystemVariables * ident_keywords_ambiguous_4_system_variables_;
};

class LvalueKeyword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentKeywordsUnambiguous * ident_keywords_unambiguous_;
        IdentKeywordsAmbiguous2Labels * ident_keywords_ambiguous_2_labels_;
        IdentKeywordsAmbiguous1RolesAndLabels * ident_keywords_ambiguous_1_roles_and_labels_;
        IdentKeywordsAmbiguous3Roles * ident_keywords_ambiguous_3_roles_;
};

class IdentKeywordsAmbiguous4SystemVariables:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Set:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StartOptionValueList * start_option_value_list_;
};

class StartOptionValueList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TransactionCharacteristics * transaction_characteristics_;
        OptionValueListContinued * option_value_list_continued_;
        Equal * equal_;
        OptionValueNoOptionType * option_value_no_option_type_;
        TextStringPassword * text_string_password_;
        OptReplacePassword * opt_replace_password_;
        StartOptionValueListFollowingOptionType * start_option_value_list_following_option_type_;
        OptionType * option_type_;
        OptRetainCurrentPassword * opt_retain_current_password_;
        User * user_;
};

class SetRoleStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExceptRoleList * opt_except_role_list_;
        RoleList * role_list_1_;
        RoleList * role_list_2_;
};

class OptExceptRoleList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
};

class SetResourceGroupStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ThreadIdListOptions * thread_id_list_options_;
        Ident * ident_;
};

class ThreadIdList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptComma * opt_comma_;
        RealUlongNum * real_ulong_num_;
        ThreadIdList * thread_id_list_;
};

class ThreadIdListOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ThreadIdList * thread_id_list_;
};

class StartOptionValueListFollowingOptionType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TransactionCharacteristics * transaction_characteristics_;
        OptionValueListContinued * option_value_list_continued_;
        OptionValueFollowingOptionType * option_value_following_option_type_;
};

class OptionValueListContinued:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptionValueList * option_value_list_;
};

class OptionValueList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptionValue * option_value_;
        OptionValueList * option_value_list_;
};

class OptionValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptionValueNoOptionType * option_value_no_option_type_;
        OptionValueFollowingOptionType * option_value_following_option_type_;
        OptionType * option_type_;
};

class OptionType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptVarType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptVarIdentType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptSetVarIdentType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptionValueFollowingOptionType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Equal * equal_;
        SetExprOrDefault * set_expr_or_default_;
        InternalVariableName * internal_variable_name_;
};

class OptionValueNoOptionType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        Equal * equal_;
        Expr * expr_;
        CharacterSet * character_set_;
        InternalVariableName * internal_variable_name_;
        OldOrNewCharsetNameOrDefault * old_or_new_charset_name_or_default_;
        OptCollate * opt_collate_;
        SetExprOrDefault * set_expr_or_default_;
        OptSetVarIdentType * opt_set_var_ident_type_;
        CharsetName * charset_name_;
};

class InternalVariableName:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        LvalueIdent * lvalue_ident_;
        Ident * ident_;
};

class TransactionCharacteristics:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IsolationLevel * isolation_level_;
        OptTransactionAccessMode * opt_transaction_access_mode_;
        OptIsolationLevel * opt_isolation_level_;
        TransactionAccessMode * transaction_access_mode_;
};

class TransactionAccessMode:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TransactionAccessModeTypes * transaction_access_mode_types_;
};

class OptTransactionAccessMode:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TransactionAccessMode * transaction_access_mode_;
};

class IsolationLevel:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IsolationTypes * isolation_types_;
};

class OptIsolationLevel:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IsolationLevel * isolation_level_;
};

class TransactionAccessModeTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class IsolationTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class SetExprOrDefault:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Expr * expr_;
};

class Lock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
        TableLockList * table_lock_list_;
};

class TableOrTables:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TableLockList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableLockList * table_lock_list_;
        TableLock * table_lock_;
};

class TableLock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTableAlias * opt_table_alias_;
        TableIdent * table_ident_;
        LockOption * lock_option_;
};

class LockOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Unlock:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TableOrTables * table_or_tables_;
};

class ShutdownStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RestartServerStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class AlterInstanceStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterInstanceAction * alter_instance_action_;
};

class AlterInstanceAction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        Ident * ident_;
};

class HandlerStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptTableAlias * opt_table_alias_;
        HandlerScanFunction * handler_scan_function_;
        Values * values_;
        OptWhereClause * opt_where_clause_;
        HandlerRkeyFunction * handler_rkey_function_;
        TableIdent * table_ident_;
        OptLimitClause * opt_limit_clause_;
        HandlerRkeyMode * handler_rkey_mode_;
        Ident * ident_1_;
        Ident * ident_2_;
};

class HandlerScanFunction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class HandlerRkeyFunction:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class HandlerRkeyMode:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Revoke:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptAclType * opt_acl_type_;
        OptPrivileges * opt_privileges_;
        UserList * user_list_;
        RoleOrPrivilegeList * role_or_privilege_list_;
        GrantIdent * grant_ident_;
        User * user_;
};

class Grant:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptWithAdminOption * opt_with_admin_option_;
        OptAclType * opt_acl_type_;
        OptPrivileges * opt_privileges_;
        UserList * user_list_;
        RoleOrPrivilegeList * role_or_privilege_list_;
        OptGrantOption * opt_grant_option_;
        OptGrantAs * opt_grant_as_;
        GrantOptions * grant_options_;
        GrantIdent * grant_ident_;
        User * user_;
};

class OptAclType:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptPrivileges:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RoleOrPrivilegeList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleOrPrivilegeList * role_or_privilege_list_;
        RoleOrPrivilege * role_or_privilege_;
};

class RoleOrPrivilege:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        OptColumnList * opt_column_list_;
        RoleIdentOrText * role_ident_or_text_;
};

class OptWithAdminOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptAnd:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RequireList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RequireList * require_list_;
        OptAnd * opt_and_;
        RequireListElement * require_list_element_;
};

class RequireListElement:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        StringValue * string_value_;
};

class GrantIdent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Schema * schema_;
        Ident * ident_;
};

class UserList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        User * user_;
        UserList * user_list_;
};

class RoleList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RoleList * role_list_;
        Role * role_;
};

class OptRetainCurrentPassword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptDiscardOldPassword:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class CreateUser:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringHash * text_string_hash_;
        IdentOrText * ident_or_text_;
        TextStringPassword * text_string_password_;
        User * user_;
};

class AlterUser:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        TextStringPassword * text_string_password_1_;
        TextStringPassword * text_string_password_2_;
        OptDiscardOldPassword * opt_discard_old_password_;
        TextStringHash * text_string_hash_;
        StringValue * string_value_;
        OptRetainCurrentPassword * opt_retain_current_password_;
        User * user_;
};

class CreateUserList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        CreateUser * create_user_;
        CreateUserList * create_user_list_;
};

class AlterUserList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        AlterUser * alter_user_;
        AlterUserList * alter_user_list_;
};

class OptColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ColumnList * column_list_;
};

class ColumnList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
        ColumnList * column_list_;
};

class RequireClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        RequireList * require_list_;
};

class GrantOptions:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptGrantOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptWithRoles:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptExceptRoleList * opt_except_role_list_;
        RoleList * role_list_;
};

class OptGrantAs:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        User * user_;
        OptWithRoles * opt_with_roles_;
};

class BeginStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptWork * opt_work_;
};

class OptWork:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptChain:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptRelease:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptSavepoint:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Commit:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptWork * opt_work_;
        OptRelease * opt_release_;
        OptChain * opt_chain_;
};

class Rollback:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptWork * opt_work_;
        OptRelease * opt_release_;
        OptSavepoint * opt_savepoint_;
        Ident * ident_;
        OptChain * opt_chain_;
};

class Savepoint:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class Release:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Ident * ident_;
};

class UnionOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class RowSubquery:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Subquery * subquery_;
};

class TableSubquery:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Subquery * subquery_;
};

class Subquery:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpressionParens * query_expression_parens_;
};

class QuerySpecOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class InitLexCreateInfo:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ViewOrTriggerOrSpOrEvent:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ViewReplaceOrAlgorithm * view_replace_or_algorithm_;
        Definer * definer_;
        NoDefinerTail * no_definer_tail_;
        ViewTail * view_tail_;
        NoDefiner * no_definer_;
        InitLexCreateInfo * init_lex_create_info_;
        DefinerOpt * definer_opt_;
        DefinerTail * definer_tail_;
};

class DefinerTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EventTail * event_tail_;
        SpTail * sp_tail_;
        ViewTail * view_tail_;
        TriggerTail * trigger_tail_;
        SfTail * sf_tail_;
};

class NoDefinerTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        EventTail * event_tail_;
        SpTail * sp_tail_;
        UdfTail * udf_tail_;
        ViewTail * view_tail_;
        TriggerTail * trigger_tail_;
        SfTail * sf_tail_;
};

class DefinerOpt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        NoDefiner * no_definer_;
        Definer * definer_;
};

class NoDefiner:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Definer:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        User * user_;
};

class ViewReplaceOrAlgorithm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        ViewAlgorithm * view_algorithm_;
        ViewReplace * view_replace_;
};

class ViewReplace:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ViewAlgorithm:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ViewSuid:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ViewTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptDerivedColumnList * opt_derived_column_list_;
        ViewSuid * view_suid_;
        ViewSelect * view_select_;
        TableIdent * table_ident_;
};

class ViewSelect:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        QueryExpressionOrParens * query_expression_or_parens_;
        ViewCheckOption * view_check_option_;
};

class ViewCheckOption:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TriggerActionOrder:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class TriggerFollowsPrecedesClause:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        IdentOrText * ident_or_text_;
        TriggerActionOrder * trigger_action_order_;
};

class TriggerTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TrgEvent * trg_event_;
        TriggerFollowsPrecedesClause * trigger_follows_precedes_clause_;
        TableIdent * table_ident_;
        TrgActionTime * trg_action_time_;
        SpName * sp_name_;
        SpProcStmt * sp_proc_stmt_;
};

class UdfTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        UdfType * udf_type_;
        Ident * ident_;
        TextStringSys * text_string_sys_;
};

class SfTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpFdparamList * sp_fdparam_list_;
        SpCChistics * sp_c_chistics_;
        Type * type_;
        OptCollate * opt_collate_;
        SpName * sp_name_;
        SpProcStmt * sp_proc_stmt_;
};

class SpTail:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        SpName * sp_name_;
        SpCChistics * sp_c_chistics_;
        SpProcStmt * sp_proc_stmt_;
        SpPdparamList * sp_pdparam_list_;
};

class Xa:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptOnePhase * opt_one_phase_;
        OptSuspend * opt_suspend_;
        BeginOrStart * begin_or_start_;
        Xid * xid_;
        OptJoinOrResume * opt_join_or_resume_;
        OptConvertXid * opt_convert_xid_;
};

class OptConvertXid:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Xid:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextString * text_string_1_;
        TextString * text_string_2_;
        UlongNum * ulong_num_;
};

class BeginOrStart:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptJoinOrResume:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptOnePhase:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptSuspend:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Install:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysList * text_string_sys_list_;
        Ident * ident_;
        TextStringSys * text_string_sys_;
};

class Uninstall:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysList * text_string_sys_list_;
        Ident * ident_;
};

class TextStringSysList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysList * text_string_sys_list_;
        TextStringSys * text_string_sys_;
};

class ImportStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringSysList * text_string_sys_list_;
};

class CloneStmt:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        TextStringFilesystem * text_string_filesystem_;
        TextStringSys * text_string_sys_;
        OptEqual * opt_equal_;
        UlongNum * ulong_num_;
        User * user_;
        OptDatadirSsl * opt_datadir_ssl_;
};

class OptDatadirSsl:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        OptSsl * opt_ssl_;
        TextStringFilesystem * text_string_filesystem_;
};

class OptSsl:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class ResourceGroupTypes:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptResourceGroupVcpuList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        VcpuRangeSpecList * vcpu_range_spec_list_;
        OptEqual * opt_equal_;
};

class VcpuRangeSpecList:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        VcpuNumOrRange * vcpu_num_or_range_;
        OptComma * opt_comma_;
        VcpuRangeSpecList * vcpu_range_spec_list_;
};

class VcpuNumOrRange:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
};

class SignedNum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        Intnum * intnum_;
};

class OptResourceGroupPriority:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        OptEqual * opt_equal_;
        SignedNum * signed_num_;
};

class OptResourceGroupEnableDisable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class OptForce:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

};

class Intnum:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        int int_val_;
};

class DecimalVal:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        float float_val_;
};

class NameOb:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class DataValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class TimestampValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class SystemVariable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class UserVariable:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class HexStringValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class BoolValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class StringValue:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

class Identifier:public Node {
    public:
        virtual void deep_delete();
        virtual IR* translate(vector<IR*> &v_ir_collector);
        virtual int generate(int depth);

        string string_val_;
};

#endif
