/* A Bison parser, made by GNU Bison 3.5.1.  */

/* Bison implementation for Yacc-like parsers in C

   Copyright (C) 1984, 1989-1990, 2000-2015, 2018-2020 Free Software Foundation,
   Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.

   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */

/* C LALR(1) parser skeleton written by Richard Stallman, by
   simplifying the original so-called "semantic" parser.  */

/* All symbols defined below should begin with yy or YY, to avoid
   infringing on user name space.  This should be done even for local
   variables, as they might otherwise be expanded by user macros.
   There are some unavoidable exceptions within include files to
   define necessary library symbols; they are noted "INFRINGES ON
   USER NAME SPACE" below.  */

/* Undocumented macros, especially those whose name start with YY_,
   are private implementation details.  Do not rely on them.  */

/* Identify Bison output.  */
#define YYBISON 1

/* Bison version.  */
#define YYBISON_VERSION "3.5.1"

/* Skeleton name.  */
#define YYSKELETON_NAME "yacc.c"

/* Pure parsers.  */
#define YYPURE 2

/* Push parsers.  */
#define YYPUSH 0

/* Pull parsers.  */
#define YYPULL 1

/* Substitute the type names.  */
#define YYSTYPE         FF_STYPE
#define YYLTYPE         FF_LTYPE
/* Substitute the variable and function names.  */
#define yyparse         ff_parse
#define yylex           ff_lex
#define yyerror         ff_error
#define yydebug         ff_debug
#define yynerrs         ff_nerrs

/* First part of user prologue.  */
#line 1 "bison_parser.y"

/**
 * bison_parser.y
 * defines bison_parser.h
 * outputs bison_parser.c
 *
 * Grammar File Spec: http://dinosaur.compilertools.net/bison/bison_6.html
 *
 */
/*********************************
 ** Section 1: C Declarations
 *********************************/

#include "bison_parser.h"
#include "flex_lexer.h"

#include <stdio.h>
#include <string.h>


int yyerror(YYLTYPE* llocp, Program * result, yyscan_t scanner, const char *msg) {
    return 0;
}


#line 103 "bison_parser.cpp"

# ifndef YY_CAST
#  ifdef __cplusplus
#   define YY_CAST(Type, Val) static_cast<Type> (Val)
#   define YY_REINTERPRET_CAST(Type, Val) reinterpret_cast<Type> (Val)
#  else
#   define YY_CAST(Type, Val) ((Type) (Val))
#   define YY_REINTERPRET_CAST(Type, Val) ((Type) (Val))
#  endif
# endif
# ifndef YY_NULLPTR
#  if defined __cplusplus
#   if 201103L <= __cplusplus
#    define YY_NULLPTR nullptr
#   else
#    define YY_NULLPTR 0
#   endif
#  else
#   define YY_NULLPTR ((void*)0)
#  endif
# endif

/* Enabling verbose error messages.  */
#ifdef YYERROR_VERBOSE
# undef YYERROR_VERBOSE
# define YYERROR_VERBOSE 1
#else
# define YYERROR_VERBOSE 1
#endif

/* Use api.header.include to #include this header
   instead of duplicating it here.  */
#ifndef YY_FF_BISON_PARSER_H_INCLUDED
# define YY_FF_BISON_PARSER_H_INCLUDED
/* Debug traces.  */
#ifndef FF_DEBUG
# if defined YYDEBUG
#if YYDEBUG
#   define FF_DEBUG 1
#  else
#   define FF_DEBUG 0
#  endif
# else /* ! defined YYDEBUG */
#  define FF_DEBUG 0
# endif /* ! defined YYDEBUG */
#endif  /* ! defined FF_DEBUG */
#if FF_DEBUG
extern int ff_debug;
#endif
/* "%code requires" blocks.  */
#line 32 "bison_parser.y"

// %code requires block


#include "../include/ast.h"
#include "../include/define.h"
//#include "../include/utils.h"
#include "parser_typedef.h"


// Auto update column and line number
#define YY_USER_ACTION \
        yylloc->first_line = yylloc->last_line; \
        yylloc->first_column = yylloc->last_column; \
        for(int i = 0; yytext[i] != '\0'; i++) { \
            yylloc->total_column++; \
            yylloc->string_length++; \
                if(yytext[i] == '\n') { \
                        yylloc->last_line++; \
                        yylloc->last_column = 0; \
                } \
                else { \
                        yylloc->last_column++; \
                } \
        }

#line 181 "bison_parser.cpp"

/* Token type.  */
#ifndef FF_TOKENTYPE
# define FF_TOKENTYPE
  enum ff_tokentype
  {
    SQL_STRING = 258,
    SQL_IDENTIFIER = 259,
    SQL_FLOATVAL = 260,
    SQL_INTVAL = 261,
    SQL_DEALLOCATE = 262,
    SQL_PARAMETERS = 263,
    SQL_INTERSECT = 264,
    SQL_TEMPORARY = 265,
    SQL_TIMESTAMP = 266,
    SQL_DISTINCT = 267,
    SQL_NVARCHAR = 268,
    SQL_RESTRICT = 269,
    SQL_TRUNCATE = 270,
    SQL_ANALYZE = 271,
    SQL_BETWEEN = 272,
    SQL_CASCADE = 273,
    SQL_COLUMNS = 274,
    SQL_CONTROL = 275,
    SQL_DEFAULT = 276,
    SQL_EXECUTE = 277,
    SQL_EXPLAIN = 278,
    SQL_INTEGER = 279,
    SQL_NATURAL = 280,
    SQL_PREPARE = 281,
    SQL_PRIMARY = 282,
    SQL_SCHEMAS = 283,
    SQL_SPATIAL = 284,
    SQL_VARCHAR = 285,
    SQL_VIRTUAL = 286,
    SQL_DESCRIBE = 287,
    SQL_BEFORE = 288,
    SQL_COLUMN = 289,
    SQL_CREATE = 290,
    SQL_DELETE = 291,
    SQL_DIRECT = 292,
    SQL_DOUBLE = 293,
    SQL_ESCAPE = 294,
    SQL_EXCEPT = 295,
    SQL_EXISTS = 296,
    SQL_EXTRACT = 297,
    SQL_GLOBAL = 298,
    SQL_HAVING = 299,
    SQL_IMPORT = 300,
    SQL_INSERT = 301,
    SQL_ISNULL = 302,
    SQL_OFFSET = 303,
    SQL_RENAME = 304,
    SQL_SCHEMA = 305,
    SQL_SELECT = 306,
    SQL_SORTED = 307,
    SQL_TABLES = 308,
    SQL_UNIQUE = 309,
    SQL_UNLOAD = 310,
    SQL_UPDATE = 311,
    SQL_VALUES = 312,
    SQL_AFTER = 313,
    SQL_ALTER = 314,
    SQL_CROSS = 315,
    SQL_DELTA = 316,
    SQL_FLOAT = 317,
    SQL_GROUP = 318,
    SQL_INDEX = 319,
    SQL_INNER = 320,
    SQL_LIMIT = 321,
    SQL_LOCAL = 322,
    SQL_MERGE = 323,
    SQL_MINUS = 324,
    SQL_ORDER = 325,
    SQL_OUTER = 326,
    SQL_RIGHT = 327,
    SQL_TABLE = 328,
    SQL_UNION = 329,
    SQL_USING = 330,
    SQL_WHERE = 331,
    SQL_CALL = 332,
    SQL_CASE = 333,
    SQL_CHAR = 334,
    SQL_DATE = 335,
    SQL_DESC = 336,
    SQL_DROP = 337,
    SQL_ELSE = 338,
    SQL_FILE = 339,
    SQL_FROM = 340,
    SQL_FULL = 341,
    SQL_HASH = 342,
    SQL_HINT = 343,
    SQL_INTO = 344,
    SQL_JOIN = 345,
    SQL_LEFT = 346,
    SQL_LIKE = 347,
    SQL_LOAD = 348,
    SQL_LONG = 349,
    SQL_NULL = 350,
    SQL_PLAN = 351,
    SQL_SHOW = 352,
    SQL_TEXT = 353,
    SQL_THEN = 354,
    SQL_TIME = 355,
    SQL_VIEW = 356,
    SQL_WHEN = 357,
    SQL_WITH = 358,
    SQL_ADD = 359,
    SQL_ALL = 360,
    SQL_AND = 361,
    SQL_ASC = 362,
    SQL_CSV = 363,
    SQL_END = 364,
    SQL_FOR = 365,
    SQL_INT = 366,
    SQL_KEY = 367,
    SQL_NOT = 368,
    SQL_OFF = 369,
    SQL_SET = 370,
    SQL_TBL = 371,
    SQL_TOP = 372,
    SQL_AS = 373,
    SQL_BY = 374,
    SQL_IF = 375,
    SQL_IN = 376,
    SQL_IS = 377,
    SQL_OF = 378,
    SQL_ON = 379,
    SQL_OR = 380,
    SQL_TO = 381,
    SQL_ARRAY = 382,
    SQL_CONCAT = 383,
    SQL_ILIKE = 384,
    SQL_SECOND = 385,
    SQL_MINUTE = 386,
    SQL_HOUR = 387,
    SQL_DAY = 388,
    SQL_MONTH = 389,
    SQL_YEAR = 390,
    SQL_TRUE = 391,
    SQL_FALSE = 392,
    SQL_DATETIME = 393,
    SQL_CONSTRAINT = 394,
    SQL_FOREIGN = 395,
    SQL_REFERENCES = 396,
    SQL_DEFERRABLE = 397,
    SQL_INITIALLY = 398,
    SQL_IMMEDIATE = 399,
    SQL_WITHOUT = 400,
    SQL_ROWID = 401,
    SQL_REAL = 402,
    SQL_SPEXPRESSION = 403,
    SQL_PRAGMA = 404,
    SQL_REINDEX = 405,
    SQL_GENERATED = 406,
    SQL_ALWAYS = 407,
    SQL_CHECK = 408,
    SQL_CONFLICT = 409,
    SQL_IGNORE = 410,
    SQL_REPLACE = 411,
    SQL_ROLLBACK = 412,
    SQL_ABORT = 413,
    SQL_FAIL = 414,
    SQL_AUTOINCR = 415,
    SQL_BEGIN = 416,
    SQL_TRIGGER = 417,
    SQL_TEMP = 418,
    SQL_INSTEAD = 419,
    SQL_EACH = 420,
    SQL_ROW = 421,
    SQL_OVER = 422,
    SQL_FILTER = 423,
    SQL_PARTITION = 424,
    SQL_CURRENT = 425,
    SQL_EXCLUDE = 426,
    SQL_FOLLOWING = 427,
    SQL_GROUPS = 428,
    SQL_NO = 429,
    SQL_OTHERS = 430,
    SQL_PRECEDING = 431,
    SQL_RANGE = 432,
    SQL_ROWS = 433,
    SQL_TIES = 434,
    SQL_UNBOUNDED = 435,
    SQL_WINDOW = 436,
    SQL_ATTACH = 437,
    SQL_DETACH = 438,
    SQL_DATABASE = 439,
    SQL_INDEXED = 440,
    SQL_CAST = 441,
    SQL_SAVEPOINT = 442,
    SQL_RELEASE = 443,
    SQL_VACUUM = 444,
    SQL_TRANSACTION = 445,
    SQL_DEFFERED = 446,
    SQL_EXCLUSIVE = 447,
    SQL_IMEDIATE = 448,
    SQL_COMMIT = 449,
    SQL_GLOB = 450,
    SQL_MATCH = 451,
    SQL_REGEX = 452,
    SQL_NOTHING = 453,
    SQL_NULLS = 454,
    SQL_LAST = 455,
    SQL_FIRST = 456,
    SQL_DO = 457,
    SQL_COLLATE = 458,
    SQL_EQUALS = 459,
    SQL_NOTEQUALS = 460,
    SQL_LESS = 461,
    SQL_GREATER = 462,
    SQL_LESSEQ = 463,
    SQL_GREATEREQ = 464,
    SQL_NOTNULL = 465,
    SQL_UMINUS = 466
  };
#endif

/* Value type.  */
#if ! defined FF_STYPE && ! defined FF_STYPE_IS_DECLARED
#line 95 "bison_parser.y"
union HSQL_STYPE
{
#line 95 "bison_parser.y"

    double fval;
    int64_t ival;
    char* sval;
    uintmax_t uval;
    bool bval;

    Program* program_t;
    StatementList* statement_list_t;
    Statement* statement_t;
    PreparableStatement* preparable_statement_t;
    OptionalHints* optional_hints_t;
    HintList* hint_list_t;
    Hint* hint_t;
    PrepareStatement* prepare_statement_t;
    PrepareTargetQuery* prepare_target_query_t;
    ExecuteStatement* execute_statement_t;
    ImportStatement* import_statement_t;
    ImportFileType* import_file_type_t;
    FilePath* file_path_t;
    TableRefCommaList* table_ref_commalist_t;
    ShowStatement* show_statement_t;
    CreateStatement* create_statement_t;
    OptNotExists* opt_not_exists_t;
    ColumnDefCommaList* column_def_comma_list_t;
    ColumnDef* column_def_t;
    ColumnType* column_type_t;
    //OptColumnNullable* opt_column_nullable_t;
    DropStatement* drop_statement_t;
    OptExists* opt_exists_t;
    DeleteStatement* delete_statement_t;
    InsertStatement* insert_statement_t;
    OptColumnList* opt_column_list_t;
    UpdateStatement* update_statement_t;
    UpdateClauseCommalist* update_clause_commalist_t;
    UpdateClause* update_clause_t;
    SelectStatement* select_statement_t;
    SelectWithParen* select_with_paren_t;
    SelectParenOrClause* select_paren_or_clause_t;
    SelectNoParen* select_no_paren_t;
    SetOperator* set_operator_t;
    SetType* set_type_t;
    OptAll* opt_all_t;
    IdentCommaList* ident_commalist_t;
    SelectClause* select_clause_t;
    OptDistinct* opt_distinct_t;
    SelectList* select_list_t;
    OptFromClause* opt_from_clause_t;
    FromClause* from_clause_t;
    OptWhere* opt_where_t;
    OptGroup* opt_group_t;
    OptHaving* opt_having_t;
    OptOrder* opt_order_t;
    OrderList* order_list_t;
    OrderDesc* order_desc_t;
    OptOrderType* opt_order_type_t;
    OptTop* opt_top_t;
    OptLimit* opt_limit_t;
    ExprList* expr_list_t;
    OptLiteralList* opt_literal_list_t;
    LiteralList* literal_list_t;
    ExprAlias* expr_alias_t;
    Expr* expr_t;
    Operand* operand_t;
    ScalarExpr* scalar_expr_t;
    UnaryExpr* unary_expr_t;
    BinaryExpr* binary_expr_t;
    LogicExpr* logic_expr_t;
    InExpr* in_expr_t;
    CompExpr * comp_expr_t;
    CaseExpr* case_expr_t;
    CaseClause* case_clause_t;
    CaseList* case_list_t;
    ExistsExpr* exists_expr_t;
    FunctionExpr* function_expr_t;
    ExtractExpr* extract_expr_t;
    DatetimeField* datetime_field_t;
    ArrayExpr* array_expr_t;
    ArrayIndex* array_index_t;
    BetweenExpr* between_expr_t;
    ColumnName* column_name_t;
    Literal* literal_t;
    StringLiteral* string_literal_t;
    BoolLiteral* bool_literal_t;
    NumLiteral* num_literal_t;
    IntLiteral* int_literal_t;
    NullLiteral* null_literal_t;
    ParamExpr* param_expr_t;
    TableRef* table_ref_t;
    TableRefAtomic* table_ref_atomic_t;
    NonjoinTableRefAtomic* nonjoin_table_ref_atomic_t;
    TableRefName* table_ref_name_t;
    TableRefNameNoAlias* table_ref_name_no_alias_t;
    TableName* table_name_t;
    TableAlias* table_alias_t;
    OptTableAlias* opt_table_alias_t;
    Alias* alias_t;
    OptAlias* opt_alias_t;
    OptWithClause* opt_with_clause_t;
    WithClause* with_clause_t;
    WithDescriptionList* with_description_list_t;
    WithDescription* with_description_t;
    JoinClause* join_clause_t;
    OptJoinType* opt_join_type_t;
    JoinCondition* join_condition_t;
    OptSemicolon* opt_semicolon_t;
    Identifier* identifier_t;
    Cmd * cmd_t;
    CmdAttach * cmd_attach_t;
    CmdDetach * cmd_detach_t;
    CmdReindex * cmd_reindex_t;
    CmdAnalyze * cmd_analyze_t;
    CmdPragma * cmd_pragma_t;
    PragmaKey * pragma_key_t;
    PragmaValue * pragma_value_t;
    PragmaName * pragma_name_t;
    SchemaName * schema_name_t;
    OptColumnArglist*	opt_column_arglist_t;
	ColumnArglist*	column_arglist_t;
	ColumnArg*	column_arg_t;
	OptOnConflict*	opt_on_conflict_t;
	ResolveType*	resolve_type_t;
	OptAutoinc*	opt_autoinc_t;
	OptUnique*	opt_unique_t;
	IndexName*	index_name_t;
	TriggerDeclare*	trigger_declare_t;
	OptTmp*	opt_tmp_t;
	TriggerName*	trigger_name_t;
	OptTriggerTime*	opt_trigger_time_t;
	TriggerEvent*	trigger_event_t;
	OptOfColumnList*	opt_of_column_list_t;
	OptForEach*	opt_for_each_t;
	OptWhen*	opt_when_t;
	TriggerCmdList*	trigger_cmd_list_t;
	TriggerCmd*	trigger_cmd_t;
	ModuleName*	module_name_t;
	OptOverClause*	opt_over_clause_t;
	OptFilterClause*	opt_filter_clause_t;
	WindowClause*	window_clause_t;
	WindowDefnList*	window_defn_list_t;
	WindowDefn*	window_defn_t;
	Window*	window_t;
	OptBaseWindowName*	opt_base_window_name_t;
	OptFrame*	opt_frame_t;
	RangeOrRows*	range_or_rows_t;
	FrameBoundS*	frame_bound_s_t;
	FrameBoundE*	frame_bound_e_t;
	FrameBound*	frame_bound_t;
	OptFrameExclude*	opt_frame_exclude_t;
	FrameExclude*	frame_exclude_t;
    InsertType * insert_type_t;
    SuperList * super_list_t;
    JoinKw* join_kw_t;

    TablePrefix * table_prefix_t;
    JoinOp * join_op_t;
    OptIndex * opt_index_t;
    OptOn * opt_on_t;
    OptUsing * opt_using_t;

    CastExpr * cast_expr_t;
    AlterStatement * alter_statement_t;
    OptColumn * opt_column_t;
    CmdRelease * cmd_release_t;
    SavepointName * savepoint_name_t;
    VacuumStatement * vacuum_statement_t;
    OptSchemaName * opt_schema_name_t;
    RollbackStatement * rollback_statement_t;
    OptTransaction * opt_transaction_t;
    OptToSavepoint * opt_to_savepoint_t;
    BeginStatement * begin_statement_t;
    CommitStatement * commit_statement_t;
    UpsertClause * upsert_clause_t;
    IndexedColumnList * indexed_column_list_t;
    IndexedColumn * indexed_column_t;
    OptCollate * opt_collate_t;
    AssignList * assign_list_t;
    OptNull * opt_null_t;
    AssignClause * assign_clause_t;
    ColumnNameList * column_name_list_t;
    CollationName * collation_name_t;
    OptUpsertClause * opt_upsert_clause_t;

    std::vector<char*>* str_vec;
    std::vector<TableRef*>* table_vec;
    std::vector<ColumnDef*>* column_vec;
    std::vector<UpdateClause*>* update_vec;
    std::vector<Expr*>* expr_vec;
    std::vector<OrderDesc*>* order_vec;
    std::vector<WithDescription*>* with_description_vec;

#line 597 "bison_parser.cpp"

};
#line 95 "bison_parser.y"
typedef union HSQL_STYPE FF_STYPE;
# define FF_STYPE_IS_TRIVIAL 1
# define FF_STYPE_IS_DECLARED 1
#endif

/* Location type.  */
#if ! defined FF_LTYPE && ! defined FF_LTYPE_IS_DECLARED
typedef struct FF_LTYPE FF_LTYPE;
struct FF_LTYPE
{
  int first_line;
  int first_column;
  int last_line;
  int last_column;
};
# define FF_LTYPE_IS_DECLARED 1
# define FF_LTYPE_IS_TRIVIAL 1
#endif



int ff_parse (Program * result, yyscan_t scanner);

#endif /* !YY_FF_BISON_PARSER_H_INCLUDED  */



#ifdef short
# undef short
#endif

/* On compilers that do not define __PTRDIFF_MAX__ etc., make sure
   <limits.h> and (if available) <stdint.h> are included
   so that the code can choose integer types of a good width.  */

#ifndef __PTRDIFF_MAX__
# include <limits.h> /* INFRINGES ON USER NAME SPACE */
# if defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stdint.h> /* INFRINGES ON USER NAME SPACE */
#  define YY_STDINT_H
# endif
#endif

/* Narrow types that promote to a signed type and that can represent a
   signed or unsigned integer of at least N bits.  In tables they can
   save space and decrease cache pressure.  Promoting to a signed type
   helps avoid bugs in integer arithmetic.  */

#ifdef __INT_LEAST8_MAX__
typedef __INT_LEAST8_TYPE__ yytype_int8;
#elif defined YY_STDINT_H
typedef int_least8_t yytype_int8;
#else
typedef signed char yytype_int8;
#endif

#ifdef __INT_LEAST16_MAX__
typedef __INT_LEAST16_TYPE__ yytype_int16;
#elif defined YY_STDINT_H
typedef int_least16_t yytype_int16;
#else
typedef short yytype_int16;
#endif

#if defined __UINT_LEAST8_MAX__ && __UINT_LEAST8_MAX__ <= __INT_MAX__
typedef __UINT_LEAST8_TYPE__ yytype_uint8;
#elif (!defined __UINT_LEAST8_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST8_MAX <= INT_MAX)
typedef uint_least8_t yytype_uint8;
#elif !defined __UINT_LEAST8_MAX__ && UCHAR_MAX <= INT_MAX
typedef unsigned char yytype_uint8;
#else
typedef short yytype_uint8;
#endif

#if defined __UINT_LEAST16_MAX__ && __UINT_LEAST16_MAX__ <= __INT_MAX__
typedef __UINT_LEAST16_TYPE__ yytype_uint16;
#elif (!defined __UINT_LEAST16_MAX__ && defined YY_STDINT_H \
       && UINT_LEAST16_MAX <= INT_MAX)
typedef uint_least16_t yytype_uint16;
#elif !defined __UINT_LEAST16_MAX__ && USHRT_MAX <= INT_MAX
typedef unsigned short yytype_uint16;
#else
typedef int yytype_uint16;
#endif

#ifndef YYPTRDIFF_T
# if defined __PTRDIFF_TYPE__ && defined __PTRDIFF_MAX__
#  define YYPTRDIFF_T __PTRDIFF_TYPE__
#  define YYPTRDIFF_MAXIMUM __PTRDIFF_MAX__
# elif defined PTRDIFF_MAX
#  ifndef ptrdiff_t
#   include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  endif
#  define YYPTRDIFF_T ptrdiff_t
#  define YYPTRDIFF_MAXIMUM PTRDIFF_MAX
# else
#  define YYPTRDIFF_T long
#  define YYPTRDIFF_MAXIMUM LONG_MAX
# endif
#endif

#ifndef YYSIZE_T
# ifdef __SIZE_TYPE__
#  define YYSIZE_T __SIZE_TYPE__
# elif defined size_t
#  define YYSIZE_T size_t
# elif defined __STDC_VERSION__ && 199901 <= __STDC_VERSION__
#  include <stddef.h> /* INFRINGES ON USER NAME SPACE */
#  define YYSIZE_T size_t
# else
#  define YYSIZE_T unsigned
# endif
#endif

#define YYSIZE_MAXIMUM                                  \
  YY_CAST (YYPTRDIFF_T,                                 \
           (YYPTRDIFF_MAXIMUM < YY_CAST (YYSIZE_T, -1)  \
            ? YYPTRDIFF_MAXIMUM                         \
            : YY_CAST (YYSIZE_T, -1)))

#define YYSIZEOF(X) YY_CAST (YYPTRDIFF_T, sizeof (X))

/* Stored state numbers (used for stacks). */
typedef yytype_int16 yy_state_t;

/* State numbers in computations.  */
typedef int yy_state_fast_t;

#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> /* INFRINGES ON USER NAME SPACE */
#   define YY_(Msgid) dgettext ("bison-runtime", Msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(Msgid) Msgid
# endif
#endif

#ifndef YY_ATTRIBUTE_PURE
# if defined __GNUC__ && 2 < __GNUC__ + (96 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_PURE __attribute__ ((__pure__))
# else
#  define YY_ATTRIBUTE_PURE
# endif
#endif

#ifndef YY_ATTRIBUTE_UNUSED
# if defined __GNUC__ && 2 < __GNUC__ + (7 <= __GNUC_MINOR__)
#  define YY_ATTRIBUTE_UNUSED __attribute__ ((__unused__))
# else
#  define YY_ATTRIBUTE_UNUSED
# endif
#endif

/* Suppress unused-variable warnings by "using" E.  */
#if ! defined lint || defined __GNUC__
# define YYUSE(E) ((void) (E))
#else
# define YYUSE(E) /* empty */
#endif

#if defined __GNUC__ && ! defined __ICC && 407 <= __GNUC__ * 100 + __GNUC_MINOR__
/* Suppress an incorrect diagnostic about yylval being uninitialized.  */
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN                            \
    _Pragma ("GCC diagnostic push")                                     \
    _Pragma ("GCC diagnostic ignored \"-Wuninitialized\"")              \
    _Pragma ("GCC diagnostic ignored \"-Wmaybe-uninitialized\"")
# define YY_IGNORE_MAYBE_UNINITIALIZED_END      \
    _Pragma ("GCC diagnostic pop")
#else
# define YY_INITIAL_VALUE(Value) Value
#endif
#ifndef YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
# define YY_IGNORE_MAYBE_UNINITIALIZED_END
#endif
#ifndef YY_INITIAL_VALUE
# define YY_INITIAL_VALUE(Value) /* Nothing. */
#endif

#if defined __cplusplus && defined __GNUC__ && ! defined __ICC && 6 <= __GNUC__
# define YY_IGNORE_USELESS_CAST_BEGIN                          \
    _Pragma ("GCC diagnostic push")                            \
    _Pragma ("GCC diagnostic ignored \"-Wuseless-cast\"")
# define YY_IGNORE_USELESS_CAST_END            \
    _Pragma ("GCC diagnostic pop")
#endif
#ifndef YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_BEGIN
# define YY_IGNORE_USELESS_CAST_END
#endif


#define YY_ASSERT(E) ((void) (0 && (E)))

#if ! defined yyoverflow || YYERROR_VERBOSE

/* The parser invokes alloca or malloc; define the necessary symbols.  */

# ifdef YYSTACK_USE_ALLOCA
#  if YYSTACK_USE_ALLOCA
#   ifdef __GNUC__
#    define YYSTACK_ALLOC __builtin_alloca
#   elif defined __BUILTIN_VA_ARG_INCR
#    include <alloca.h> /* INFRINGES ON USER NAME SPACE */
#   elif defined _AIX
#    define YYSTACK_ALLOC __alloca
#   elif defined _MSC_VER
#    include <malloc.h> /* INFRINGES ON USER NAME SPACE */
#    define alloca _alloca
#   else
#    define YYSTACK_ALLOC alloca
#    if ! defined _ALLOCA_H && ! defined EXIT_SUCCESS
#     include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
      /* Use EXIT_SUCCESS as a witness for stdlib.h.  */
#     ifndef EXIT_SUCCESS
#      define EXIT_SUCCESS 0
#     endif
#    endif
#   endif
#  endif
# endif

# ifdef YYSTACK_ALLOC
   /* Pacify GCC's 'empty if-body' warning.  */
#  define YYSTACK_FREE(Ptr) do { /* empty */; } while (0)
#  ifndef YYSTACK_ALLOC_MAXIMUM
    /* The OS might guarantee only one guard page at the bottom of the stack,
       and a page size can be as small as 4096 bytes.  So we cannot safely
       invoke alloca (N) if N exceeds 4096.  Use a slightly smaller number
       to allow for a few compiler-allocated temporary stack slots.  */
#   define YYSTACK_ALLOC_MAXIMUM 4032 /* reasonable circa 2006 */
#  endif
# else
#  define YYSTACK_ALLOC YYMALLOC
#  define YYSTACK_FREE YYFREE
#  ifndef YYSTACK_ALLOC_MAXIMUM
#   define YYSTACK_ALLOC_MAXIMUM YYSIZE_MAXIMUM
#  endif
#  if (defined __cplusplus && ! defined EXIT_SUCCESS \
       && ! ((defined YYMALLOC || defined malloc) \
             && (defined YYFREE || defined free)))
#   include <stdlib.h> /* INFRINGES ON USER NAME SPACE */
#   ifndef EXIT_SUCCESS
#    define EXIT_SUCCESS 0
#   endif
#  endif
#  ifndef YYMALLOC
#   define YYMALLOC malloc
#   if ! defined malloc && ! defined EXIT_SUCCESS
void *malloc (YYSIZE_T); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
#  ifndef YYFREE
#   define YYFREE free
#   if ! defined free && ! defined EXIT_SUCCESS
void free (void *); /* INFRINGES ON USER NAME SPACE */
#   endif
#  endif
# endif
#endif /* ! defined yyoverflow || YYERROR_VERBOSE */


#if (! defined yyoverflow \
     && (! defined __cplusplus \
         || (defined FF_LTYPE_IS_TRIVIAL && FF_LTYPE_IS_TRIVIAL \
             && defined FF_STYPE_IS_TRIVIAL && FF_STYPE_IS_TRIVIAL)))

/* A type that is properly aligned for any stack member.  */
union yyalloc
{
  yy_state_t yyss_alloc;
  YYSTYPE yyvs_alloc;
  YYLTYPE yyls_alloc;
};

/* The size of the maximum gap between one aligned stack and the next.  */
# define YYSTACK_GAP_MAXIMUM (YYSIZEOF (union yyalloc) - 1)

/* The size of an array large to enough to hold all stacks, each with
   N elements.  */
# define YYSTACK_BYTES(N) \
     ((N) * (YYSIZEOF (yy_state_t) + YYSIZEOF (YYSTYPE) \
             + YYSIZEOF (YYLTYPE)) \
      + 2 * YYSTACK_GAP_MAXIMUM)

# define YYCOPY_NEEDED 1

/* Relocate STACK from its old location to the new one.  The
   local variables YYSIZE and YYSTACKSIZE give the old and new number of
   elements in the stack, and YYPTR gives the new location of the
   stack.  Advance YYPTR to a properly aligned location for the next
   stack.  */
# define YYSTACK_RELOCATE(Stack_alloc, Stack)                           \
    do                                                                  \
      {                                                                 \
        YYPTRDIFF_T yynewbytes;                                         \
        YYCOPY (&yyptr->Stack_alloc, Stack, yysize);                    \
        Stack = &yyptr->Stack_alloc;                                    \
        yynewbytes = yystacksize * YYSIZEOF (*Stack) + YYSTACK_GAP_MAXIMUM; \
        yyptr += yynewbytes / YYSIZEOF (*yyptr);                        \
      }                                                                 \
    while (0)

#endif

#if defined YYCOPY_NEEDED && YYCOPY_NEEDED
/* Copy COUNT objects from SRC to DST.  The source and destination do
   not overlap.  */
# ifndef YYCOPY
#  if defined __GNUC__ && 1 < __GNUC__
#   define YYCOPY(Dst, Src, Count) \
      __builtin_memcpy (Dst, Src, YY_CAST (YYSIZE_T, (Count)) * sizeof (*(Src)))
#  else
#   define YYCOPY(Dst, Src, Count)              \
      do                                        \
        {                                       \
          YYPTRDIFF_T yyi;                      \
          for (yyi = 0; yyi < (Count); yyi++)   \
            (Dst)[yyi] = (Src)[yyi];            \
        }                                       \
      while (0)
#  endif
# endif
#endif /* !YYCOPY_NEEDED */

/* YYFINAL -- State number of the termination state.  */
#define YYFINAL  190
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   4470

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  229
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  174
/* YYNRULES -- Number of rules.  */
#define YYNRULES  616
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  1180

#define YYUNDEFTOK  2
#define YYMAXUTOK   466


/* YYTRANSLATE(TOKEN-NUM) -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex, with out-of-bounds checking.  */
#define YYTRANSLATE(YYX)                                                \
  (0 <= (YYX) && (YYX) <= YYMAXUTOK ? yytranslate[YYX] : YYUNDEFTOK)

/* YYTRANSLATE[TOKEN-NUM] -- Symbol number corresponding to TOKEN-NUM
   as returned by yylex.  */
static const yytype_uint8 yytranslate[] =
{
       0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,   218,     2,     2,
     223,   224,   216,   214,   227,   215,   225,   217,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,   226,
     207,   204,   208,   228,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,   221,     2,   222,   219,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,    21,    22,    23,    24,
      25,    26,    27,    28,    29,    30,    31,    32,    33,    34,
      35,    36,    37,    38,    39,    40,    41,    42,    43,    44,
      45,    46,    47,    48,    49,    50,    51,    52,    53,    54,
      55,    56,    57,    58,    59,    60,    61,    62,    63,    64,
      65,    66,    67,    68,    69,    70,    71,    72,    73,    74,
      75,    76,    77,    78,    79,    80,    81,    82,    83,    84,
      85,    86,    87,    88,    89,    90,    91,    92,    93,    94,
      95,    96,    97,    98,    99,   100,   101,   102,   103,   104,
     105,   106,   107,   108,   109,   110,   111,   112,   113,   114,
     115,   116,   117,   118,   119,   120,   121,   122,   123,   124,
     125,   126,   127,   128,   129,   130,   131,   132,   133,   134,
     135,   136,   137,   138,   139,   140,   141,   142,   143,   144,
     145,   146,   147,   148,   149,   150,   151,   152,   153,   154,
     155,   156,   157,   158,   159,   160,   161,   162,   163,   164,
     165,   166,   167,   168,   169,   170,   171,   172,   173,   174,
     175,   176,   177,   178,   179,   180,   181,   182,   183,   184,
     185,   186,   187,   188,   189,   190,   191,   192,   193,   194,
     195,   196,   197,   198,   199,   200,   201,   202,   203,   205,
     206,   209,   210,   211,   212,   213,   220
};

#if FF_DEBUG
  /* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,   576,   576,   577,   586,   587,   591,   598,   599,   605,
     615,   621,   634,   635,   636,   637,   638,   639,   640,   641,
     642,   643,   644,   649,   650,   655,   667,   668,   676,   677,
     682,   688,   697,   698,   699,   703,   704,   705,   709,   710,
     716,   725,   726,   731,   739,   740,   741,   745,   746,   747,
     748,   749,   750,   751,   755,   756,   762,   763,   769,   770,
     771,   772,   773,   774,   775,   776,   777,   778,   779,   783,
     784,   792,   793,   798,   806,   811,   816,   824,   825,   831,
     839,   840,   845,   852,   853,   858,   863,   868,   876,   877,
     882,   891,   892,   893,   896,   897,   901,   907,   913,   925,
     926,   930,   937,   938,   947,   948,   953,   962,   963,   968,
     976,   977,   981,   985,   992,   993,  1001,  1002,  1006,  1013,
    1014,  1026,  1027,  1032,  1037,  1038,  1042,  1046,  1047,  1053,
    1067,  1068,  1077,  1077,  1086,  1087,  1093,  1107,  1108,  1117,
    1118,  1122,  1123,  1137,  1138,  1142,  1148,  1163,  1164,  1170,
    1178,  1188,  1189,  1194,  1208,  1209,  1217,  1225,  1233,  1248,
    1262,  1270,  1279,  1288,  1289,  1293,  1294,  1298,  1302,  1303,
    1307,  1308,  1312,  1313,  1317,  1318,  1322,  1323,  1324,  1325,
    1326,  1329,  1330,  1333,  1334,  1337,  1338,  1341,  1342,  1343,
    1347,  1348,  1349,  1353,  1354,  1368,  1369,  1370,  1374,  1375,
    1379,  1380,  1381,  1382,  1383,  1387,  1388,  1389,  1390,  1394,
    1395,  1396,  1400,  1401,  1402,  1406,  1407,  1408,  1412,  1413,
    1414,  1418,  1419,  1420,  1421,  1422,  1426,  1427,  1432,  1433,
    1434,  1438,  1439,  1443,  1450,  1451,  1458,  1467,  1468,  1469,
    1473,  1474,  1478,  1482,  1486,  1493,  1494,  1495,  1496,  1503,
    1504,  1505,  1506,  1507,  1508,  1509,  1513,  1514,  1515,  1519,
    1520,  1521,  1522,  1523,  1524,  1528,  1529,  1530,  1535,  1536,
    1537,  1538,  1539,  1540,  1541,  1542,  1543,  1547,  1550,  1553,
    1554,  1557,  1567,  1568,  1576,  1584,  1590,  1598,  1607,  1608,
    1609,  1618,  1619,  1629,  1630,  1645,  1646,  1661,  1681,  1682,
    1685,  1692,  1693,  1694,  1695,  1699,  1700,  1701,  1711,  1712,
    1718,  1727,  1728,  1732,  1738,  1739,  1753,  1754,  1760,  1766,
    1780,  1781,  1782,  1786,  1787,  1788,  1792,  1793,  1800,  1812,
    1813,  1821,  1822,  1823,  1824,  1828,  1829,  1830,  1834,  1835,
    1846,  1860,  1861,  1865,  1866,  1867,  1871,  1872,  1876,  1877,
    1885,  1895,  1896,  1897,  1901,  1902,  1909,  1917,  1921,  1922,
    1923,  1924,  1928,  1929,  1930,  1934,  1935,  1936,  1940,  1941,
    1942,  1943,  1947,  1948,  1949,  1953,  1954,  1955,  1956,  1957,
    1962,  1963,  1964,  1968,  1969,  1976,  1977,  1978,  1982,  1983,
    1988,  1989,  1990,  1991,  1992,  1996,  1997,  2003,  2007,  2008,
    2009,  2012,  2013,  2014,  2018,  2019,  2020,  2024,  2025,  2029,
    2030,  2031,  2032,  2037,  2038,  2043,  2050,  2051,  2052,  2053,
    2054,  2055,  2056,  2063,  2064,  2068,  2074,  2075,  2080,  2086,
    2087,  2091,  2098,  2099,  2107,  2108,  2109,  2110,  2111,  2112,
    2113,  2117,  2118,  2119,  2120,  2121,  2122,  2123,  2124,  2125,
    2126,  2127,  2131,  2132,  2140,  2141,  2142,  2146,  2147,  2153,
    2159,  2165,  2171,  2180,  2181,  2182,  2183,  2184,  2185,  2186,
    2187,  2188,  2189,  2190,  2191,  2192,  2193,  2194,  2198,  2199,
    2200,  2204,  2205,  2206,  2207,  2208,  2214,  2215,  2216,  2217,
    2218,  2222,  2223,  2224,  2228,  2229,  2230,  2234,  2235,  2236,
    2237,  2238,  2239,  2240,  2241,  2245,  2246,  2254,  2267,  2268,
    2269,  2275,  2279,  2280,  2281,  2286,  2287,  2296,  2297,  2298,
    2299,  2300,  2301,  2302,  2306,  2307,  2311,  2312,  2316,  2317,
    2321,  2322,  2323,  2324,  2325,  2329,  2330,  2331,  2332,  2333,
    2334,  2338,  2339,  2343,  2344,  2345,  2349,  2350,  2351,  2355,
    2356,  2360,  2361,  2365,  2366,  2378,  2379,  2390,  2401,  2410,
    2422,  2423,  2429,  2435,  2436,  2437,  2438,  2439,  2440,  2446,
    2458,  2459,  2460,  2461,  2465,  2466,  2467,  2471,  2472,  2473,
    2478,  2479,  2486,  2487,  2488,  2499,  2500,  2505,  2506,  2507,
    2515,  2516,  2517,  2521,  2522,  2526,  2527,  2531,  2538,  2539,
    2553,  2554,  2555,  2556,  2557,  2558,  2559,  2560,  2561,  2562,
    2563,  2579,  2580,  2581,  2586,  2587,  2588
};
#endif

#if FF_DEBUG || YYERROR_VERBOSE || 1
/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "$end", "error", "$undefined", "STRING", "IDENTIFIER", "FLOATVAL",
  "INTVAL", "DEALLOCATE", "PARAMETERS", "INTERSECT", "TEMPORARY",
  "TIMESTAMP", "DISTINCT", "NVARCHAR", "RESTRICT", "TRUNCATE", "ANALYZE",
  "BETWEEN", "CASCADE", "COLUMNS", "CONTROL", "DEFAULT", "EXECUTE",
  "EXPLAIN", "INTEGER", "NATURAL", "PREPARE", "PRIMARY", "SCHEMAS",
  "SPATIAL", "VARCHAR", "VIRTUAL", "DESCRIBE", "BEFORE", "COLUMN",
  "CREATE", "DELETE", "DIRECT", "DOUBLE", "ESCAPE", "EXCEPT", "EXISTS",
  "EXTRACT", "GLOBAL", "HAVING", "IMPORT", "INSERT", "ISNULL", "OFFSET",
  "RENAME", "SCHEMA", "SELECT", "SORTED", "TABLES", "UNIQUE", "UNLOAD",
  "UPDATE", "VALUES", "AFTER", "ALTER", "CROSS", "DELTA", "FLOAT", "GROUP",
  "INDEX", "INNER", "LIMIT", "LOCAL", "MERGE", "MINUS", "ORDER", "OUTER",
  "RIGHT", "TABLE", "UNION", "USING", "WHERE", "CALL", "CASE", "CHAR",
  "DATE", "DESC", "DROP", "ELSE", "FILE", "FROM", "FULL", "HASH", "HINT",
  "INTO", "JOIN", "LEFT", "LIKE", "LOAD", "LONG", "NULL", "PLAN", "SHOW",
  "TEXT", "THEN", "TIME", "VIEW", "WHEN", "WITH", "ADD", "ALL", "AND",
  "ASC", "CSV", "END", "FOR", "INT", "KEY", "NOT", "OFF", "SET", "TBL",
  "TOP", "AS", "BY", "IF", "IN", "IS", "OF", "ON", "OR", "TO", "ARRAY",
  "CONCAT", "ILIKE", "SECOND", "MINUTE", "HOUR", "DAY", "MONTH", "YEAR",
  "TRUE", "FALSE", "DATETIME", "CONSTRAINT", "FOREIGN", "REFERENCES",
  "DEFERRABLE", "INITIALLY", "IMMEDIATE", "WITHOUT", "ROWID", "REAL",
  "SPEXPRESSION", "PRAGMA", "REINDEX", "GENERATED", "ALWAYS", "CHECK",
  "CONFLICT", "IGNORE", "REPLACE", "ROLLBACK", "ABORT", "FAIL", "AUTOINCR",
  "BEGIN", "TRIGGER", "TEMP", "INSTEAD", "EACH", "ROW", "OVER", "FILTER",
  "PARTITION", "CURRENT", "EXCLUDE", "FOLLOWING", "GROUPS", "NO", "OTHERS",
  "PRECEDING", "RANGE", "ROWS", "TIES", "UNBOUNDED", "WINDOW", "ATTACH",
  "DETACH", "DATABASE", "INDEXED", "CAST", "SAVEPOINT", "RELEASE",
  "VACUUM", "TRANSACTION", "DEFFERED", "EXCLUSIVE", "IMEDIATE", "COMMIT",
  "GLOB", "MATCH", "REGEX", "NOTHING", "NULLS", "LAST", "FIRST", "DO",
  "COLLATE", "'='", "EQUALS", "NOTEQUALS", "'<'", "'>'", "LESS", "GREATER",
  "LESSEQ", "GREATEREQ", "NOTNULL", "'+'", "'-'", "'*'", "'/'", "'%'",
  "'^'", "UMINUS", "'['", "']'", "'('", "')'", "'.'", "';'", "','", "'?'",
  "$accept", "input", "statement_list", "statement", "cmd", "cmd_release",
  "savepoint_name", "cmd_pragma", "cmd_reindex", "cmd_analyze",
  "cmd_attach", "cmd_detach", "pragma_key", "pragma_value", "schema_name",
  "pragma_name", "preparable_statement", "rollback_statement",
  "opt_transaction", "opt_to_savepoint", "vacuum_statement",
  "opt_schema_name", "begin_statement", "commit_statement",
  "opt_upsert_clause", "upsert_clause", "indexed_column_list",
  "indexed_column", "opt_collate", "assign_list", "opt_null",
  "assign_clause", "column_name_list", "collation_name", "opt_hints",
  "hint_list", "hint", "prepare_statement", "prepare_target_query",
  "execute_statement", "import_statement", "import_file_type", "file_path",
  "show_statement", "alter_statement", "opt_column", "create_statement",
  "index_constraint_commalist_or_not", "index_constraint_commalist",
  "index_constraint", "opt_without_rowid",
  "table_constraint_commalist_or_empty", "table_constraint_commalist",
  "table_constraint_with_name_or_not", "table_constraint",
  "ident_with_order_or_not_commalist", "ident_with_order_or_not",
  "opt_foreign_key_constraint", "opt_unique", "index_name",
  "trigger_declare", "opt_tmp", "trigger_name", "opt_trigger_time",
  "trigger_event", "opt_of_column_list", "opt_for_each", "opt_when",
  "trigger_cmd_list", "trigger_cmd", "module_name", "opt_not_exists",
  "column_def_commalist", "column_def", "opt_column_arglist",
  "column_arglist", "column_arg", "opt_on_conflict", "resolve_type",
  "opt_autoinc", "column_type", "drop_statement", "opt_exists",
  "delete_statement", "truncate_statement", "insert_statement",
  "super_list", "insert_type", "opt_column_list", "update_statement",
  "update_clause_commalist", "update_clause", "select_statement",
  "select_with_paren", "select_paren_or_clause", "select_no_paren",
  "set_operator", "set_type", "opt_all", "select_clause", "window_clause",
  "windowdefn_list", "windowdefn", "window", "opt_base_window_name",
  "opt_frame", "range_or_rows", "frame_bound_s", "frame_bound_e",
  "frame_bound", "opt_frame_exclude", "frame_exclude", "opt_distinct",
  "select_list", "opt_from_clause", "from_clause", "opt_where",
  "opt_group", "opt_having", "opt_order", "order_list", "order_desc",
  "opt_order_type", "opt_top", "opt_limit", "expr_list",
  "opt_literal_list", "literal_list", "expr_alias", "expr", "operand",
  "cast_expr", "scalar_expr", "unary_expr", "binary_expr", "logic_expr",
  "in_expr", "case_expr", "case_list", "exists_expr", "comp_expr",
  "function_expr", "opt_over_clause", "opt_filter_clause", "extract_expr",
  "datetime_field", "array_expr", "array_index", "between_expr",
  "column_name", "literal", "string_literal", "bool_literal",
  "num_literal", "int_literal", "null_literal", "param_expr", "table_ref",
  "table_prefix", "join_op", "opt_index", "opt_on", "opt_using",
  "table_ref_name_no_alias", "table_name", "alias", "opt_alias",
  "opt_with_clause", "with_clause", "with_description_list",
  "with_description", "join_kw", "opt_semicolon", "ident_commalist", YY_NULLPTR
};
#endif

# ifdef YYPRINT
/* YYTOKNUM[NUM] -- (External) token number corresponding to the
   (internal) symbol number NUM (which must be that of a token).  */
static const yytype_int16 yytoknum[] =
{
       0,   256,   257,   258,   259,   260,   261,   262,   263,   264,
     265,   266,   267,   268,   269,   270,   271,   272,   273,   274,
     275,   276,   277,   278,   279,   280,   281,   282,   283,   284,
     285,   286,   287,   288,   289,   290,   291,   292,   293,   294,
     295,   296,   297,   298,   299,   300,   301,   302,   303,   304,
     305,   306,   307,   308,   309,   310,   311,   312,   313,   314,
     315,   316,   317,   318,   319,   320,   321,   322,   323,   324,
     325,   326,   327,   328,   329,   330,   331,   332,   333,   334,
     335,   336,   337,   338,   339,   340,   341,   342,   343,   344,
     345,   346,   347,   348,   349,   350,   351,   352,   353,   354,
     355,   356,   357,   358,   359,   360,   361,   362,   363,   364,
     365,   366,   367,   368,   369,   370,   371,   372,   373,   374,
     375,   376,   377,   378,   379,   380,   381,   382,   383,   384,
     385,   386,   387,   388,   389,   390,   391,   392,   393,   394,
     395,   396,   397,   398,   399,   400,   401,   402,   403,   404,
     405,   406,   407,   408,   409,   410,   411,   412,   413,   414,
     415,   416,   417,   418,   419,   420,   421,   422,   423,   424,
     425,   426,   427,   428,   429,   430,   431,   432,   433,   434,
     435,   436,   437,   438,   439,   440,   441,   442,   443,   444,
     445,   446,   447,   448,   449,   450,   451,   452,   453,   454,
     455,   456,   457,   458,    61,   459,   460,    60,    62,   461,
     462,   463,   464,   465,    43,    45,    42,    47,    37,    94,
     466,    91,    93,    40,    41,    46,    59,    44,    63
};
# endif

#define YYPACT_NINF (-954)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-614)

#define yytable_value_is_error(Yyn) \
  ((Yyn) == YYTABLE_NINF)

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int16 yypact[] =
{
    4068,  4068,   114,   775,    92,   109,   147,   775,  1313,    75,
     368,   344,   928,   434,   735,   115,  1003,   149,  1028,   123,
    -954,    81,   287,  1295,    79,   520,   117,   149,   540,    77,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,   191,  -954,
    -954,  -954,  -954,   191,  -954,  -954,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,   427,  -954,  -954,   195,   488,  -954,   130,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,   442,  -954,
    -954,  -954,  -954,   191,  -954,  -954,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,   427,  -954,  -954,   195,   488,   556,   775,
     331,  -954,  -954,   377,   522,  -954,   564,   549,  -954,   455,
     455,  -954,   622,   551,   560,   775,   102,   731,   928,   619,
    -954,   775,   628,   628,   628,   775,  -954,  1003,   636,   513,
    -954,    81,  -954,  -954,  1028,   567,   -78,   580,  -954,  -954,
     696,   149,   149,   149,  -954,  3072,  -954,   552,  -954,  -954,
     610,   623,  2827,  -954,  3467,   632,  -954,  -954,  3072,   656,
    2324,  -954,  2843,  -954,   343,  4139,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  1057,  -954,
    1057,  -954,  1195,  -954,  1195,  -954,   117,  -954,   802,  -954,
    -954,   141,  3949,  -954,   191,   824,  -954,  -954,   775,   195,
    1715,   195,  1099,  -954,  2049,   928,  -954,  -954,   965,   815,
     844,  -954,  -954,   560,   455,   455,   831,   775,   775,   455,
    2018,   455,   796,   102,  -954,   895,   731,  -954,  -954,  -954,
    -954,  -954,  -954,  -954,  -954,  1263,   107,   628,   952,   775,
     775,  1281,  -954,   513,  -954,    63,  1301,  -954,  -954,   580,
    -954,  1577,  1577,  1302,   593,  -954,  -954,  -954,  -954,  1052,
    4139,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,
    -954,  -954,  -954,  2597,   154,   134,  1802,  2827,  3072,   940,
    1098,  2324,   777,  2324,  4211,  3148,   725,  3072,  1240,  2843,
     816,   613,  3072,  1057,  3072,  2324,  -954,  2324,   638,   822,
     559,  2324,  2324,  2324,  2324,  2324,  2324,  2324,  2324,  2324,
    2324,  2324,  2324,  2324,  2324,  2324,  2324,  2324,  2324,   967,
    -954,  -954,  -954,  -954,  -954,  -954,   918,  -954,  -954,  4138,
    -954,  -954,   829,    59,  -954,  -954,  3885,  1715,   967,  2908,
     823,   846,  1210,  -954,  -954,  -954,   234,   430,  2049,   956,
     234,   854,   964,  -954,   815,   859,   868,  -954,   844,  -954,
    -954,   775,  -954,  1070,   291,    45,  1329,  2018,  1516,   883,
    -954,  -954,  -954,  -954,  1380,  3719,  2954,  -954,  -954,   918,
    -954,  1263,   912,   181,  -954,   699,   790,  -954,  -954,  -954,
    -954,  1281,   567,   902,  -954,    63,  -954,  1301,  -954,  1577,
    -954,  -954,  -954,  -954,  -954,  -954,  -954,   913,  1302,  -954,
    -954,  1195,  -954,  2908,  -954,  1568,  3148,  -954,  -954,   134,
     923,  1802,  -954,  -954,  -954,  -954,  -954,  -954,  1064,  1074,
    1016,   440,  1248,  3072,  3072,  -954,  4211,   134,  1072,  3148,
     789,  -954,  2291,  1057,  1260,  -954,  -954,  -954,  -954,  1048,
    4179,  4249,  2324,   981,  3005,  -954,  1122,  1000,  4249,  4249,
    4249,  4249,  4249,  4249,  4249,  3993,  3993,  3993,  3993,  1240,
    1240,   531,   531,   531,   375,   967,  1001,   918,  -954,  -954,
    -954,  1398,   172,  1402,  1106,  -954,  -954,  3170,  -954,  -954,
    -954,   604,   234,  -954,   438,  -954,   430,  -954,  -954,  -954,
    3213,  1002,   854,  3072,  3021,  -954,  1263,  -954,   868,  -954,
    -954,  1025,  -954,  1164,  -954,  1132,   177,   683,  1139,  1329,
    1086,  1148,  1599,   883,  -954,  -954,  -954,  -954,  2084,  -954,
    1089,  -954,  1380,  -954,  1296,  -954,  -954,  1052,  3746,  1227,
    1114,  -954,  3072,  1406,  -954,  1063,  -954,   775,   444,   768,
    -954,  1380,  -954,  -954,  -954,  -954,  -954,  -954,  -954,  -954,
    1568,  1133,  1796,   -57,  -954,  -954,  3072,  3072,  3072,  -954,
     932,  1247,  1121,  1137,  -954,  2311,  -954,  3275,  1170,  1356,
    -954,  -954,  -954,  3939,  2324,  4249,  3005,  3005,  1145,  1199,
    -954,  -954,  -954,  -954,  -954,  1398,  1147,  1201,  -954,  -954,
    1402,  -954,  1256,    72,   680,  3170,  2711,  1137,  -954,  -954,
    -954,  3648,   697,  -954,  3213,  2146,  -954,  3324,   854,  -954,
    1052,  1326,   861,   181,  1025,  -954,  1470,  1291,   177,  -954,
    -954,   683,  2038,  2038,  1162,  -954,   177,  -954,  1387,   775,
    -954,  -954,  1296,  -954,  -954,  1270,   998,   775,  1052,  1406,
    -954,  -954,  -954,   444,  1176,  1269,   768,  -954,  -954,  -954,
    1333,  1796,    20,  -954,  1568,   847,  1052,  1143,  -954,  3072,
    -954,  3275,  -954,  -954,  -954,  -954,  2038,  -954,  1193,  -954,
    -954,  1194,  -954,  -954,  -954,  -954,  1207,  1215,  1216,  4211,
    1222,  1262,  -954,  -954,  1221,  -954,  1183,  -954,  1497,  1235,
    -954,  1460,    72,  1183,   547,   680,  1312,  -954,  -954,  -954,
    1137,  2711,    86,  3765,  -954,  -954,  1245,  -954,  3324,  1317,
    1504,  3326,  -954,  2077,  -954,  -954,  1135,  -954,  3072,  3072,
    -954,  -954,  1470,  -954,  1250,   918,  -954,  -954,  1251,  -954,
    3630,  3630,  1678,  1261,  -954,  -954,  1268,  -954,  -954,   998,
    -954,  -954,   496,  1360,  -954,  -954,  -954,   444,  -954,  3072,
    -954,  -954,  1097,  1796,  -954,  -954,  1052,  -954,  -954,  1493,
    1494,  1498,  1513,  -954,  -954,  -954,  1183,  1282,  1497,  -954,
    -954,  1266,  1288,  1307,  -954,  -954,  -954,   250,  -954,  -954,
      86,  2545,   132,  1487,  -954,  1504,  -954,  -954,  3326,  -954,
    -954,  1135,   817,  -954,  1052,  1052,  -954,   683,  -954,   768,
    3630,  1009,  1424,  3505,  3505,  1443,  1342,  1536,  1395,  1343,
    -954,  3639,  -954,  -954,  1437,  1348,  1550,  1444,  1352,  1357,
    -954,  -954,  -954,  1434,  1402,  -954,   496,  1402,  -954,   775,
    -954,   996,  1097,  -954,  1372,   904,  -954,  1373,  1375,  1378,
    1383,   868,  -954,  -954,  -954,  1183,   -14,  3342,  2628,   132,
     770,  -954,  -954,  -954,  -954,  1533,  1538,  -954,  1539,  -954,
    -954,  2036,    87,  1981,  1487,  1495,  3836,  -954,  -954,  -954,
    -954,  -954,  1297,  -954,  3639,  -954,  3072,  -954,  2880,  3483,
    1463,  -954,  -954,  3505,  3072,   780,  1500,  3072,   780,  1616,
    -954,  1399,  1617,   880,  1400,  3072,  1151,  1481,  -954,  1403,
    -954,  1235,   764,  -954,  -954,  1085,  -954,  1510,   723,  -954,
    -954,  -954,  -954,  1298,  1517,  -954,  3342,  1310,  -954,  1062,
    -954,  2036,  -954,  -954,  -954,  1623,    98,  -954,  1547,    87,
    1417,  1442,  3148,  1379,  -954,  3148,    32,  1541,  -954,  -954,
    1019,  1422,  3483,  -954,   731,  -954,  1027,  -954,  1429,  1047,
    -954,   780,  1402,   421,  1324,  -954,  -954,  1402,  1068,  1423,
    -954,  -954,   879,  1433,   764,  1496,    97,  3148,   723,  -954,
    -954,  -954,  -954,  2680,  -954,   459,  1435,  -954,  1062,   504,
    3439,   585,  -954,  1573,  -954,  -954,  2223,  2223,  1331,  1379,
    1479,  1546,  2433,  1760,  -954,  1541,  1558,  1451,  -954,  -954,
    -954,  3584,  -954,  -954,  3072,  -954,  -954,  1346,  -954,  -954,
    1617,  1362,  -954,  -954,   939,  1453,  -954,   585,   796,  -954,
    1519,    97,  3072,  -954,   781,  -954,  2680,  2702,  2702,  1521,
    1515,    38,  -954,  1257,   459,   641,  -954,   386,  -954,  1501,
    3439,  -954,  -954,  -954,  2433,  2433,  2223,  -954,  -954,   444,
    2433,  3072,  2501,  3829,  3072,  -954,  1451,  -954,  1476,  1590,
    3584,  -954,  -954,  1069,  -954,  -954,  1559,  -954,   939,  -954,
    -954,  -954,  -954,  1052,   723,  -954,  -954,  1257,  1598,  -954,
    -954,    38,   678,  -954,  -954,  -954,  1480,  -954,   386,  -954,
     497,  -954,  3072,   444,    39,  -954,  2501,  2501,  2433,  -954,
    -954,  1052,  2501,  1483,  -954,  -954,  1052,  1097,  1590,  -954,
    -954,  -954,   775,  -954,  -954,  2762,  -954,   678,  -954,  1544,
    1537,  -954,  -954,   497,  -954,  1052,  -954,  1600,  -954,  -954,
    -954,  2501,  -954,  1402,  1499,  -954,  1575,  2762,  1552,    38,
    -954,  -954,  -954,  -954,  -954,   459,  -954,  1368,  -954,  1579,
    -954,  -954,  -954,  -954,  -954,   641,  -954,  1581,  -954,  -954
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_int16 yydefact[] =
{
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   302,     0,     0,     0,     0,     0,     0,     0,     0,
     303,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       5,    11,    18,    13,    14,    15,    16,    17,     0,    19,
      20,    21,    22,     0,    67,    60,    10,    68,    61,    66,
      63,    64,    62,     0,    65,    59,     0,   591,     2,     0,
       5,    11,    18,    13,    14,    15,    16,    17,     0,    19,
      20,    21,    22,     0,    67,    60,    10,    68,    61,    66,
      63,    64,    62,     0,    65,    59,     0,   591,     0,     0,
     583,   294,    37,   135,     0,   146,     0,     0,   188,     0,
       0,   196,     0,     0,     0,     0,     0,     0,     0,     0,
     581,     0,     0,     0,     0,     0,   144,     0,     0,   594,
     596,     0,    72,    90,     0,    57,    29,     0,    45,    34,
      76,     0,     0,     0,    84,     0,   542,   531,   547,   550,
       0,     0,     0,   552,     0,     0,   544,   545,     0,     0,
       0,   533,     0,   554,     0,   435,   440,   444,   445,   446,
     437,   439,   447,   438,   464,   448,   449,   450,   443,   436,
     455,   456,   536,   537,   538,   548,   539,   540,     0,    55,
       0,    42,     0,    27,     0,    25,     0,    81,    79,    89,
       1,     0,     0,     3,     0,     0,     9,     8,     0,     0,
       0,     0,     0,   318,     0,     0,   285,   582,     0,     0,
       0,   187,   193,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   140,     0,     0,   260,   261,   262,
     263,   264,   304,   580,   581,     0,     0,     0,     0,     0,
       0,     0,   145,   595,   596,     0,     0,    71,    44,     0,
      45,     0,     0,     0,     0,    70,    85,    87,    86,   434,
     435,   440,   444,   445,   446,   437,   439,   447,   438,   464,
     448,   449,   450,   443,   436,   455,   456,   536,   537,   538,
     548,   539,   540,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   459,     0,     0,     0,   458,     0,
       0,     0,     0,     0,     0,     0,   460,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
      54,    43,    26,    24,    54,    80,     0,   612,   611,     0,
       6,   121,     0,     0,   320,   326,     0,     0,     0,     0,
       0,     0,     0,   333,   334,   332,     0,     0,     0,     0,
       0,     0,     0,   584,     0,     0,   427,   430,     0,   133,
     131,     0,   228,     0,     0,     0,     0,     0,     0,     0,
     225,   224,   223,   222,     0,     0,     0,   292,   139,     0,
     259,     0,     0,     0,   312,     0,     0,   288,   289,   283,
     284,     0,   199,     0,   287,     0,   599,     0,   597,     0,
      50,    53,    52,    51,    30,    49,    48,     0,     0,    57,
      46,     0,    74,     0,   381,     0,     0,   532,   534,     0,
       0,     0,   518,   519,   520,   521,   522,   523,     0,   491,
       0,     0,     0,     0,     0,   489,   441,     0,     0,     0,
       0,   424,     0,     0,     0,   451,   442,   479,    39,   480,
       0,   471,     0,     0,     0,   461,     0,   474,   473,   475,
     476,   477,   498,   499,   500,   501,   502,   503,   504,   466,
     465,   468,   467,   469,   470,     0,     0,     0,    78,   142,
       7,     0,     0,     0,     0,   413,   414,     0,   322,   321,
     329,     0,     0,   324,     0,   325,     0,   336,   330,   401,
       0,     0,     0,     0,     0,   327,     0,   426,   427,   430,
     136,     0,   132,     0,   229,     0,     0,     0,     0,     0,
     191,     0,     0,     0,   225,   224,   223,   222,     0,   162,
       0,   219,     0,   199,     0,   390,   393,   391,   536,     0,
     311,   312,     0,     0,   309,     0,   152,     0,     0,     0,
     198,     0,   598,    47,    49,    48,    31,    56,    75,   380,
       0,     0,     0,     0,   495,   517,     0,     0,     0,   487,
       0,     0,     0,   423,   424,     0,   525,     0,     0,     0,
     588,   433,    40,     0,     0,   472,     0,     0,     0,     0,
     462,   549,   527,   141,   142,     0,   128,     0,   125,   305,
       0,   615,     0,     0,     0,     0,     0,   384,   320,   323,
     325,     0,     0,   335,     0,     0,   405,     0,     0,   416,
     418,   420,   417,     0,     0,   431,     0,     0,     0,   157,
     591,     0,     0,     0,   171,   232,     0,   190,     0,     0,
     221,   220,     0,   201,   202,     0,     0,     0,   315,     0,
     313,   151,   148,     0,   531,     0,     0,   150,   286,   512,
       0,     0,     0,   506,     0,     0,   492,     0,   490,     0,
     496,     0,   425,   585,   587,   586,     0,   270,     0,   273,
     272,     0,   275,   271,   279,   269,     0,   274,     0,   529,
       0,     0,   484,   482,   124,   125,     0,   122,     0,   614,
     306,     0,     0,     0,     0,     0,     0,   297,    92,   383,
     384,     0,     0,     0,   386,   319,   404,   405,     0,     0,
       0,     0,   402,     0,   411,   410,     0,   328,     0,     0,
     310,   535,     0,   227,   160,     0,   316,   591,   231,   232,
       0,     0,     0,     0,   158,   192,     0,   200,   203,     0,
     206,   207,     0,     0,   138,   314,   530,     0,   234,     0,
     508,   510,     0,     0,   516,   488,   493,   432,   268,     0,
       0,     0,     0,   453,   485,   483,     0,     0,     0,   126,
     616,   298,     0,     0,   296,    91,    92,     0,   385,   386,
       0,     0,     0,     0,   104,     0,   120,   105,     0,   406,
     409,     0,     0,   408,   421,   419,   226,     0,   155,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     235,     0,   242,   236,     0,     0,     0,     0,     0,   170,
     172,   174,   233,   169,     0,   205,     0,     0,   208,     0,
     149,     0,     0,   352,     0,     0,   507,     0,     0,     0,
       0,   429,   129,   127,   299,     0,     0,     0,     0,     0,
       0,   610,   609,   601,   607,   605,   608,   565,   603,   564,
     561,     0,     0,     0,     0,     0,     0,   119,   407,   110,
     112,   111,     0,   237,     0,   242,     0,   255,     0,     0,
       0,   249,   246,     0,     0,     0,     0,     0,     0,     0,
     241,     0,     0,     0,     0,     0,     0,     0,   156,   164,
     209,   210,     0,   513,   348,     0,   509,     0,     0,   276,
     277,   280,   278,     0,     0,    95,     0,     0,   100,     0,
     563,     0,   604,   606,   602,     0,     0,   566,     0,     0,
       0,     0,     0,     0,   395,     0,     0,     0,   340,   161,
       0,   448,     0,   256,     0,   247,     0,   243,     0,     0,
     245,     0,     0,     0,     0,   181,   175,     0,     0,   448,
     173,   168,     0,     0,     0,     0,     0,     0,     0,   361,
     359,   360,   350,     0,   300,     0,    99,   100,     0,     0,
       0,     0,   600,     0,   568,   567,     0,     0,     0,     0,
       0,     0,     0,     0,   341,     0,     0,   342,   344,   254,
     253,     0,   257,   251,     0,   252,   244,     0,   184,   180,
       0,     0,   177,   178,     0,   163,   165,     0,     0,   212,
       0,     0,     0,   194,     0,   354,     0,     0,     0,     0,
       0,     0,   363,     0,     0,     0,   108,     0,   117,     0,
       0,   101,   103,   569,     0,     0,     0,   570,   572,     0,
       0,     0,     0,     0,     0,   396,   343,   344,     0,     0,
       0,   266,   248,     0,   176,   182,     0,   541,     0,   167,
     159,   213,   215,   216,     0,   362,   363,     0,     0,   371,
     364,     0,     0,   355,   370,   369,   107,   108,     0,   117,
       0,    96,     0,     0,     0,   102,     0,     0,     0,   571,
     574,   575,     0,     0,   556,   398,   399,     0,     0,   345,
     265,   250,     0,   166,   349,     0,   372,     0,   378,     0,
       0,   379,   373,     0,   109,   115,   118,     0,    97,   558,
     559,     0,   577,     0,     0,   346,   186,     0,     0,     0,
     366,   375,   377,   376,   114,     0,   557,     0,   347,     0,
     179,   365,   366,   367,   356,     0,   578,     0,    98,   185
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -954,  1725,  1727,    11,    15,    19,  -108,    29,    33,    34,
      35,    40,  1606,  -158,   458,  -114,    42,    43,  1716,  -954,
      47,  1545,    51,    54,   498,  1018,   798,  -836,  -459,  -953,
     931,  -385,  -531,   942,   449,  1146,  -556,    58,  1382,    60,
      64,  1525,  -383,    65,    66,  -369,    67,  -954,  -954,   664,
    -954,  -954,  -954,   837,   841,  -954,   728,  -954,  1663,  1233,
    1670,  1672,  -219,  1125,  1022,   945,   794,   747,  1421,  -197,
    1059,  1010,  -613,  -544,  -286,   979,   298,   -40,  -225,   722,
     548,    71,    -7,    50,    74,    53,  1094,     1,  -276,    57,
    -344,  -312,    85,   265,  -101,   -24,   294,   -61,  1303,  -185,
     851,   797,  -266,  -844,   959,  -856,   826,   233,   658,  -439,
    -685,   679,   166,  1204,  1102,  1104,  -364,   936,   754,  -349,
    1205,  -611,  -554,  1486,   165,  -250,  1471,  -353,  -143,   -23,
       9,   -51,   138,   279,   280,   469,   516,   311,   -33,   527,
     340,    70,  -323,  -396,   374,  1407,   479,   499,   541,  -130,
     -66,     2,   -97,  -104,   -98,   -72,   -65,  -682,  -729,   969,
     832,   258,   296,   380,     0,  1258,  -571,    25,    55,  1728,
     -92,    46,  1659,  -592
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
      -1,    28,    29,    30,    31,    32,   185,    33,    34,    35,
      36,    37,   126,   414,   330,   128,    38,    39,   123,   255,
      40,   188,    41,    42,   717,   718,   937,   938,  1001,  1055,
     813,  1056,  1057,   807,   196,   607,   608,    43,   370,    44,
      45,   225,   488,    46,    47,   558,    48,   983,  1035,  1036,
     918,   753,   839,   840,   841,   974,   975,  1170,   102,   531,
     103,   104,   560,   656,   763,   848,   986,  1043,   378,   540,
     744,   217,   644,   645,   830,   831,   832,   901,   232,  1082,
     698,    49,   239,   380,    51,   381,   714,    53,   494,   382,
     393,   394,   383,   202,   504,   345,   360,   357,   508,   204,
     958,  1017,  1018,   854,   855,   992,   993,  1051,  1159,  1052,
    1103,  1142,   426,   616,   723,   724,   387,   886,  1075,   361,
     625,   626,   736,   349,   515,   583,   365,   366,   451,   452,
     155,   156,   157,   158,   159,   160,   161,   162,   439,   163,
     164,   165,   673,   572,   166,   438,   167,   168,   169,   170,
     171,   172,   173,   174,   175,   176,   177,   868,   802,   880,
    1012,  1072,  1124,   109,   110,   590,   591,    56,    57,   119,
     120,   881,   193,   612
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
     154,   390,    83,    91,    92,   275,   549,    95,   924,   509,
     250,   518,    60,   727,   346,   667,    61,   684,   709,   129,
      62,   545,   404,   379,   771,   244,    86,   559,   748,   554,
      63,   279,   203,   956,    64,    65,    66,   280,   278,  1101,
     801,    67,   934,    68,    69,   450,   492,   550,    70,   705,
      50,    80,    71,    52,    82,    72,    87,    54,    84,    73,
     492,    74,   203,   281,   405,    75,    76,    77,    78,   276,
     282,   869,    79,   712,   332,    81,   333,  -613,   191,   551,
     178,   -73,   121,   179,   261,    55,    85,   800,   949,   207,
    -562,  -562,   -36,    89,   417,  1147,    90,   749,  1041,   528,
     997,  1106,  1003,   223,   603,   222,   240,   241,   234,   290,
    -307,   236,   259,    93,   346,   242,  -307,   -82,   186,   289,
     809,   179,   768,   -33,    89,   296,   251,    90,   300,   301,
      -4,   191,  1045,    89,   115,   429,    90,   277,   200,   420,
      88,  -613,   191,   367,   260,   252,   422,   416,   416,   -73,
     121,    94,   789,   294,   408,   622,   395,   275,   427,   298,
     105,   275,   628,  -307,  1061,   544,   732,   674,   116,   275,
     587,   505,   633,   492,   669,   505,   573,   351,   638,   810,
     533,  -394,   385,   279,   935,   200,   661,   279,  1004,   280,
     278,  -123,   194,   280,   278,   279,   199,   888,   343,  1042,
     951,   280,   278,   340,   892,   270,   -82,   -73,   842,  1102,
     224,   396,  1175,   957,   599,   281,   609,   374,   375,   281,
     869,   276,   282,  -307,  1115,   276,   282,   281,  -592,  -307,
     397,   486,   863,   276,   282,   502,   261,  1148,  1134,   399,
     400,   660,    50,   772,   346,    52,   200,   617,   261,    54,
     496,   563,   919,   415,   415,   921,   442,   386,  -217,   511,
     279,   430,  -374,   180,   259,   440,   280,   278,   493,   740,
     804,   122,   509,   262,   454,   842,   259,    55,   773,   457,
      16,   459,   493,  1154,  -394,   200,   201,   -73,   121,   277,
    -307,   501,   281,   277,   195,   713,   260,   501,   519,   282,
     446,   277,   294,   192,   567,   565,   584,   -73,   260,  -562,
    -562,   280,   953,   568,   460,   562,   461,   620,   -36,   275,
     467,   468,   469,   470,   471,   472,   473,   474,   475,   476,
     477,   478,   479,   480,   481,   482,   483,   484,   489,   122,
      83,   650,   668,   -82,   962,   279,   701,   765,   770,   -33,
     490,   280,   278,   787,    61,   882,   192,   270,    62,   803,
     792,   270,   818,   547,    86,   720,   277,   337,    63,   270,
     428,   523,    64,    65,    66,   -73,   525,   281,    83,    67,
    1027,    68,    69,   276,   282,  1031,    70,   601,   548,    80,
      71,   489,    82,    72,    87,   493,    84,    73,   261,    74,
    -592,   619,    86,    75,    76,    77,    78,  -394,   553,   526,
      79,   564,   346,    81,   263,   264,  1136,  -123,   201,  1028,
     580,   581,   733,   582,    85,   262,   585,   534,   665,   262,
     535,   506,    87,   861,   536,  1064,  1065,   262,  -403,   621,
     598,   441,   -58,   194,   682,   663,   267,  1062,   664,   302,
     856,   277,   866,   106,   584,   635,   215,   201,   260,  -230,
    1054,   303,   537,   664,   344,   833,   350,   275,   304,   107,
     614,   595,   584,   867,  1174,   269,   127,   122,   131,   132,
     133,  -337,   181,  1089,   187,   275,  -403,   627,   233,   604,
     630,   632,   197,   279,   275,  1118,   356,   846,  1143,   280,
     278,   664,   734,   311,  -403,   385,   928,   111,   359,   271,
     406,   279,   933,   -73,   527,   497,   198,   280,   278,   270,
     279,   182,   197,  1108,   183,   281,   280,   278,   735,   658,
     279,   276,   282,   766,   893,   507,   280,   278,   777,    83,
     190,  -403,   288,   281,   205,   195,   261,   -93,   715,   276,
     282,   275,   281,   675,   676,   677,   208,   662,   276,   282,
     206,  1167,   281,    86,   261,    96,   263,   264,   741,   282,
     263,   264,   700,   261,   585,   216,   928,   279,   263,   264,
     386,   640,   249,   280,   278,   362,   733,   262,   534,   569,
    1112,   535,   585,    87,   182,   536,   329,   183,   267,   277,
     209,   728,   267,   699,   265,   506,   260,   210,  1096,   281,
     267,   639,  1108,  1113,   272,   276,   282,   277,    98,   847,
    -211,   503,   214,   537,   260,   503,   277,   269,  -189,   237,
     261,   269,  -290,   260,   273,  1059,   277,   850,   331,   269,
     367,  -394,   385,   341,   334,  -183,   500,   367,  -183,   756,
     -93,   266,   500,  -337,   465,  -331,   776,   764,   585,   311,
     151,   271,   268,    86,  -403,   271,   734,   270,   -58,  1107,
     344,   716,   466,   271,  1090,   151,   274,   629,   275,  1137,
     -93,   715,   279,   277,   641,   270,   219,   642,   280,   278,
     260,  1111,   735,   747,   270,  1094,  1160,  -422,   512,   403,
     555,   640,  1008,  -153,   279,  1013,  -394,   184,   627,   507,
     280,   278,   220,   151,   281,   814,   815,   386,  1172,   302,
     519,   282,   221,   746,   988,  1144,  -197,   101,   263,   264,
     462,   754,   226,   556,   235,   262,   281,  1044,   304,  1022,
     246,  1138,   276,   282,  -394,   513,   851,   489,   238,  1077,
     328,   270,   329,   262,   245,   897,   265,   261,  1164,   463,
     267,   458,   262,   514,   346,   984,   272,   618,   265,   666,
     272,   870,   642,   -93,   793,   283,    89,   284,   272,    90,
     421,   908,   621,   -93,   902,   728,   273,   725,   277,   269,
     273,   555,   -55,   737,  -153,   871,  -394,   385,   273,   367,
    -422,   821,   883,   266,   716,   253,   275,   822,   112,  -412,
     277,  1178,  -412,  1129,   268,   266,   364,   260,   136,   262,
     138,   139,   254,   271,   556,   557,   268,  -331,   274,   643,
     872,   302,   279,   285,   823,   873,   113,   456,   280,   278,
     274,   874,   875,   453,   939,   368,   286,   369,  1139,   922,
     304,   359,  1140,   295,  -422,   512,   876,  1141,   950,   963,
     877,   878,  1155,   965,   281,  1058,  -214,  -394,  1110,   883,
     276,   282,   386,   960,   985,   824,   263,   264,   270,   297,
    1034,   966,   136,   790,   969,   261,   227,   228,   229,   230,
     231,   336,   978,   825,   263,   264,   989,   114,   826,  -394,
     990,   991,   513,   263,   264,   621,   -93,   834,   267,   739,
     143,   592,   342,   998,   643,  -153,   941,   275,   265,   487,
     514,   136,  1021,  -422,  1109,  -214,   267,   948,   272,   108,
     275,   828,    90,   829,   835,   267,  -153,   269,   277,  1119,
    1034,   441,   136,   279,   373,   260,   262,  -357,   273,   280,
     278,   146,   147,   302,  -403,   269,   279,  -422,  -403,  -403,
     263,   264,   280,   278,   269,   266,   961,   302,   485,   363,
    1053,   271,   304,   139,   359,   281,   268,   939,  -422,   389,
    1058,   276,   282,  1146,  1037,   979,   304,   948,   281,   271,
     274,  1002,   267,   398,   276,   282,   261,   879,   271,   759,
     447,  1083,  -403,   621,   117,  -403,   270,   118,   587,   261,
     634,   586,   136,  1109,   138,   139,   587,   890,   891,  1093,
     837,   269,  -394,  1053,  1097,  1053,   634,   275,   136,   124,
     138,   139,   125,   838,   760,  1058,  1087,   998,   302,  -428,
     455,   678,   288,   153,   761,   464,   302,   498,  1121,   277,
    -403,  1126,   491,   279,   762,   271,   260,   304,   178,   280,
     278,   179,   277,   729,   555,   304,   265,  -153,  -403,   260,
     499,   774,   359,   927,   262,   510,   272,  -403,  -422,   516,
    -422,  -403,  -403,   520,   265,   281,   621,   263,   264,  1145,
    1037,   276,   282,   265,   272,   521,   273,   556,   852,  -317,
     352,   853,   302,   272,   143,  -403,   261,   429,   353,   541,
     218,   524,  1053,   266,   273,   577,   552,   270,   895,   267,
     143,   304,   302,   273,   268,   302,  -403,   561,  -403,   910,
     270,   266,  1156,   302,  1097,  -113,   811,   566,   274,   354,
     266,   304,   268,  -106,   304,   146,   147,   574,   269,   576,
     265,   268,   304,   302,   302,   359,   274,   200,   302,   277,
     272,   146,   147,   613,   462,   274,   260,  -353,   302,  -106,
    -589,   588,   304,   355,   302,   302,   444,   304,   834,  -589,
     273,   443,   271,  -113,   786,   262,   136,   304,   138,   139,
     750,   751,   910,   304,   304,  -589,   182,   266,   262,   183,
     444,  -113,  -317,   967,   596,   835,   970,   445,   268,  -153,
    -589,   352,   794,   795,  -589,   263,   264,   600,  -589,   353,
     923,   329,   274,   602,   371,   372,  -403,   270,  -403,   376,
    -589,   384,   896,  -589,   778,  -589,  -589,   153,  -113,   636,
    -589,  -589,  -589,  1019,  -589,  -589,  -589,   267,   637,   302,
     354,  1023,   775,   153,   927,  -589,  -589,   646,  -351,  -113,
    -589,  -589,  -351,  -351,   391,   730,  -353,   392,   304,  1026,
    -353,  1025,   649,  -589,  -353,  -353,   269,   265,   143,  -153,
    1095,  1098,   401,  -589,   355,   402,  -106,   272,   589,  -106,
     836,   837,  1032,  1131,  -589,   262,   135,   652,   136,   137,
     138,   139,   407,   418,   838,   118,   419,   273,  -113,  -351,
     271,   648,  -113,  -113,    96,   651,   657,  -106,   729,   146,
     147,  -353,  1116,  1117,   266,  -317,   263,   264,  1120,   653,
     529,   578,  -204,   530,   812,   268,   140,   141,  -113,   263,
     264,   553,  -204,  -589,    97,   680,   679,  -589,  -589,   274,
     444,  -589,  -204,   302,   654,  -589,   670,   579,   267,  -113,
     685,  -113,  -113,   302,   587,  -106,   302,    98,   311,   702,
     706,   267,   304,   142,   738,   745,  1151,  -189,   593,  -573,
    1009,   542,   304,  -106,   543,   304,    99,   269,  -573,   752,
     143,   755,  -589,   758,  -589,   767,  -589,  -589,  -106,   605,
     269,   284,   606,   610,  -573,   265,   611,   659,   144,   769,
     392,   153,  1149,  1150,   100,   272,   779,   780,  1152,  -573,
    -106,   271,   145,   703,  -106,   707,   587,  -573,   708,  1104,
     781,   146,   147,  1105,   271,   273,   263,   264,   782,  -573,
     783,  -106,  -573,   870,  -573,  -573,   784,  1166,   708,  -573,
    -573,  -573,   266,  -573,  -573,  -573,   325,   326,   327,   328,
     655,   329,   711,   268,   790,  -573,   797,   871,   267,  -573,
    -573,   742,   731,   817,   743,  -197,   101,   274,   819,   148,
     710,   149,  -573,   711,   849,   843,   785,  -397,   884,   587,
    -106,   844,  1010,   793,  -106,  -106,  -397,   269,   788,   857,
     858,   606,   872,  -573,   859,   805,   862,   873,   806,   521,
     150,   151,   864,   874,   875,   521,   265,   538,   152,   860,
     730,   959,   994,   153,   819,   521,   272,  -397,   876,   265,
     865,   271,   877,   878,   999,  -397,   898,  1000,   903,   272,
     905,  -106,  1015,  -106,  -106,  1016,   273,   906,  1029,   911,
     885,  1030,     9,  -397,   913,  1066,   914,  -397,   587,   273,
    -573,  -397,    11,   266,  1011,   904,   907,  -592,  -514,   570,
    1084,   912,    12,   711,   268,   915,   266,  -514,   409,   917,
     136,   410,   138,   139,   916,  -514,  1086,   268,   274,   711,
    -397,  1128,  1176,  -514,  1016,   711,   926,   929,   411,   930,
     538,   274,   931,  -573,   942,  -573,  -573,   932,  -514,   943,
     944,  -397,  -514,   412,   955,  -514,  -514,   964,   968,    16,
     971,   973,   972,   977,   945,   539,   265,   981,  -514,   987,
     982,  -514,   995,  -514,  -514,     9,   272,  1005,  -514,  -514,
    -514,  1006,  -514,  -514,  -514,    11,  1020,  1033,   871,  -514,
    -218,  -514,  1024,  -514,  -514,    12,   273,  1038,  -514,  -514,
    -514,  1040,  1000,  1063,  1068,  1069,  1007,  -514,  -397,   879,
    -514,  -514,    20,   266,  -514,  -514,  1078,  -514,  1079,   666,
    1088,  -514,   642,   872,   268,  1091,  -514,  1099,   873,  -514,
    -514,  1100,  -514,  -514,   874,   875,  -514,  -514,   274,  1127,
    1132,   413,    16,  1114,  1135,   834,  1153,  1110,  -218,   876,
    1162,  -397,  1163,  -397,   878,  1165,   347,  1169,  -415,  -415,
    -415,  -415,  1177,  1168,  1173,  1179,    58,  -415,    59,  -514,
     248,   335,   835,   796,   996,  -514,   571,   130,   134,  -592,
    -514,  -514,   889,   189,  -514,  -514,  -514,   887,   388,  -514,
     522,   704,  1133,   980,   976,    20,  -415,  -415,  1085,   211,
    -400,  1073,   647,  -514,  -514,  -514,   212,  -514,   213,  -400,
    -514,  -514,  -514,  -514,  -514,  -514,  -514,   757,  1039,  -514,
    -514,   845,  -514,  -514,  -514,  -514,  -514,  -514,  1092,  -514,
    -514,   920,  -514,  -415,  -514,  -514,  -511,   671,   532,   894,
    -400,   816,  1130,   431,  1074,  -511,   791,  1014,  -400,   623,
    -415,   925,  1076,  -511,  1046,  1171,  1161,   836,   837,   719,
     954,  -511,  -218,   798,   643,   799,  -400,  1125,  -415,   726,
    -400,   838,   348,   495,  -400,   517,  -511,   247,   575,   940,
    -511,  1067,  -415,  -511,  -511,   243,   683,   256,   257,   258,
     338,  -415,  -415,     0,     0,     0,  -511,     0,     0,  -511,
       0,  -511,  -511,  -400,     0,     0,  -511,  -511,  -511,     0,
    -511,  -511,  -511,     0,     0,     0,     0,  -511,     0,  -511,
       0,  -511,  -511,     0,  -400,     0,  -511,  -511,  -511,     0,
       0,     0,     0,     0,     0,  -511,     0,     0,  -511,  -511,
       0,  -415,  -511,  -511,     0,  -511,     0,     0,     0,  -511,
       0,     0,     0,     0,  -511,     0,     0,  -511,  -511,     0,
    -511,  -511,     0,     0,  -511,  -511,     0,     0,     0,     0,
    -415,  -415,   432,   433,   434,   435,   436,   437,  -415,     0,
       0,  -400,     0,  -415,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,  -511,     0,     0,
       0,     0,     0,   672,     0,     0,     0,     0,  -511,  -511,
       0,     0,  -511,  -511,  -511,     0,     0,  -511,     0,     0,
       0,  -589,   588,     0,  -400,     0,  -400,   587,     0,     0,
    -589,  -511,  -511,  -511,     0,  -511,     0,     0,  -511,  -511,
    -511,  -511,  -511,  -511,  -511,     0,  -589,  -511,  -511,     0,
    -511,  -511,  -511,  -511,  -511,  -511,     0,  -511,  -511,   377,
    -511,  -589,  -511,  -511,     0,     0,     0,     0,     0,  -589,
       0,     0,     0,     0,     0,     0,     0,   945,  -281,   686,
     946,  -589,     0,     0,  -589,     0,  -589,  -589,     0,  -403,
     358,  -589,  -589,  -589,     9,  -589,  -589,  -589,   353,  -281,
       0,   871,   687,     0,    11,  -281,     0,  -589,   688,  -592,
       0,  -589,  -589,     0,    12,     0,   689,  -412,   733,     0,
       0,     0,     0,     0,  -589,   538,     0,     0,     0,   354,
       0,     0,  -281,     0,  -589,     0,   872,  -403,  -412,   589,
     690,   873,     0,     0,  -412,  -589,     0,   874,   875,     0,
       0,     0,     0,     0,     0,  -403,     0,   691,   692,   359,
       9,    16,   876,   355,     0,  -412,   947,   878,     0,     0,
      11,  -412,   693,  -281,     0,  -592,   694,     0,     0,     0,
      12,  -281,     0,  -412,     0,     0,  -106,   729,     0,   695,
       0,  -281,  -403,     0,     0,     0,  -281,     0,   734,     0,
       0,     0,  -589,     0,     0,     0,  -589,     0,     0,     0,
       0,     0,  -412,  -403,    20,     0,   696,  -281,     0,     0,
    -412,     0,     0,     0,   735,   697,     0,    16,     0,  -281,
    -412,  -281,     0,     0,  -106,  -412,     0,     0,     0,     0,
       0,  -412,     0,     0,   952,  -589,     0,  -589,  -589,     0,
       0,     0,  -106,     0,     0,     0,  -412,     0,     0,     0,
       0,     0,     0,  -589,   588,     0,     0,     0,  -412,     0,
    -412,     0,  -589,     0,     0,     0,     0,  -412,     0,     0,
      20,  -592,     0,     0,     0,     0,     0,     0,  -589,  -106,
    -412,     0,     0,     0,  -412,  -412,     0,     0,     0,     0,
       0,     0,  -281,  -589,  -281,  -281,     0,     0,     0,     0,
    -106,  -589,     0,  -403,     0,  -403,  -412,     0,     0,     0,
    -412,     0,     0,  -589,     0,     0,  -589,     0,  -589,  -589,
       0,  -589,   588,  -589,  -589,  -589,     0,  -589,  -589,  -589,
    -589,  -412,     0,  -412,  -412,     0,     0,  -592,     0,  -589,
       0,  -434,   588,  -589,  -589,     0,     0,     0,     0,  -106,
    -434,     0,     0,  -106,  -106,   291,  -589,   136,   137,   138,
     139,  -589,     0,     0,     0,  -589,     0,     0,     0,  -589,
       0,   589,     0,     0,     0,     0,     0,  -589,     0,   730,
       0,  -434,     0,     0,  -589,  -434,     0,  -589,     0,  -434,
       0,  -589,     0,     0,     0,  -589,   141,  -589,     0,     0,
    -106,     0,  -106,   731,  -434,     0,  -589,  -434,     0,     0,
       0,  -434,     0,     0,     0,  -434,     0,  -434,     0,     0,
       0,     0,     0,     0,  -589,     0,  -434,   302,     0,     0,
       0,     0,   142,     0,  -589,     0,     0,     0,     0,   589,
       0,     0,     0,     0,  -434,  -589,   304,   302,     0,   143,
       0,     0,     0,     0,     0,     0,     0,     0,     0,   589,
       0,     0,     0,  -576,  1070,  -434,   304,   293,     0,     0,
       0,     0,  -576,     0,     0,     0,     0,  -589,     0,  -589,
    -589,   145,     0,     0,     0,     0,     0,     0,  -576,     0,
     146,   147,     0,     0,  -589,     0,     0,     0,  -589,  -589,
       0,     0,  -589,  -576,     0,     0,     0,     0,     0,     0,
       0,  -576,     0,     0,  -434,     0,     0,     0,  -434,  -434,
       0,     0,  -434,  -576,     0,     0,  -576,     0,  -576,  -576,
       0,  -579,  1122,  -576,  -576,  -576,     0,  -576,  -576,  -576,
    -579,     0,     0,  -589,     0,  -589,     0,  -589,  -589,  -576,
       0,     0,     0,  -576,  -576,     0,  -579,     0,     0,     0,
       0,     0,     0,  -434,     0,  -434,  -576,  -434,  -434,   150,
     151,  -579,     0,     0,     0,  -389,   870,   152,     0,  -579,
       0,     0,   153,     0,  -389,     0,     0,  1071,     0,     0,
       0,  -579,     0,     0,  -579,     0,  -579,  -579,     0,     0,
     871,  -579,  -579,  -579,     0,  -579,  1123,  -579,     0,     0,
       0,     0,     0,     0,     0,  -389,     0,  -579,     0,     0,
       0,  -579,  -579,  -389,     0,     0,     0,     0,   423,     0,
    -382,  -382,  -382,  -382,  -579,   872,     0,     0,  -389,   424,
     873,  -389,     0,     0,  -576,  -389,   874,   875,     0,  -389,
       0,  -389,     0,     0,     0,  -579,     0,     0,  -555,   870,
       0,   876,     0,     0,     0,   877,   878,  -555,  -382,  -382,
       0,     0,     0,     0,     0,     0,     0,     0,  -389,     0,
       0,     0,     0,   871,     0,     0,     0,  -576,     0,  -576,
    -576,     0,     0,     0,     0,     0,     0,     0,  -555,  -389,
       0,     0,     0,     0,     0,  -382,  -555,     0,     0,     0,
       0,  1047,  -579,   136,   137,   138,   139,     0,   872,     0,
       0,  -555,  -382,   873,  -555,     0,     0,  1048,  -555,   874,
     875,     0,  -555,  1047,  -555,   136,   137,   138,   139,     0,
    -382,  -387,   721,     0,   876,     0,     0,     0,   877,   878,
    -387,   140,   141,     0,  -382,  -579,  -389,  -579,  -579,     0,
       0,  -555,     0,  -382,  -382,     0,     0,     0,     0,     0,
       0,     0,     0,   140,   141,     0,     0,     0,     0,     0,
       0,  -387,  -555,     0,     0,     0,     0,     0,   142,  -387,
       0,     0,     0,  1157,     0,   136,   137,   138,   139,  -389,
       0,  -389,   879,     0,  -387,   143,     0,  -387,     0,     0,
     142,  -387,     0,  -382,     0,  -387,     0,  -387,     0,     0,
       0,     0,     0,   144,     0,     0,   722,   143,     0,     0,
       0,     0,     0,   140,   141,     0,     0,   145,     0,  -555,
       0,     0,  -382,  -382,  -387,   144,   146,   147,     0,     0,
    -382,   425,     0,     0,     0,  -382,     0,     0,   287,   145,
     136,   137,   138,   139,     0,  -387,     0,     0,   146,   147,
     142,     0,     0,     0,   299,     0,   136,   137,   138,   139,
    1049,     0,  -555,     0,  -555,   879,     0,   143,     0,     0,
    1050,     0,     0,     0,     0,     0,   149,     0,   140,   141,
       0,     0,  1049,     0,     0,   144,     0,     0,     0,     0,
    -412,   733,  1050,     0,   140,   141,     0,     0,   149,   145,
       0,     0,  -387,     0,   200,   150,   151,     0,   146,   147,
       0,  -412,     0,   152,     0,   142,     0,  -412,   153,   423,
       0,  -382,  -382,  -382,  -382,     0,     0,   150,   151,     0,
     424,   142,   143,     0,     0,   152,     0,     0,     0,   288,
     153,     0,  1049,     0,  -412,  -387,     0,  -387,   143,     0,
     144,     0,  1158,     0,     0,     0,     0,     0,   149,  -382,
    -382,     0,     0,     0,   145,   135,   144,   136,   137,   138,
     139,   734,     0,   146,   147,     0,     0,     0,     0,     0,
     145,     0,     0,     0,     0,  -412,     0,   150,   151,   146,
     147,     0,     0,  -412,     0,   152,  -382,   735,     0,     0,
     153,     0,     0,  -412,     0,   140,   141,     0,  -412,     0,
       0,     0,     0,  -382,  -412,     0,   597,     0,   136,   137,
     138,   139,     0,   149,     0,     0,     0,     0,     0,  -412,
       0,  -382,   135,     0,   136,   137,   138,   139,     0,   149,
       0,  -412,   142,  -412,     0,  -382,     0,     0,     0,     0,
    -412,     0,   150,   151,  -382,  -382,   140,   141,     0,   143,
     152,     0,     0,     0,     0,   153,   200,     0,   150,   151,
       0,     0,   140,   141,     0,     0,   152,   144,     0,     0,
       0,   153,     0,   135,     0,   136,   137,   138,   139,     0,
       0,   145,     0,   142,     0,     0,     0,     0,     0,     0,
     146,   147,     0,     0,  -382,     0,     0,     0,     0,   142,
     143,     0,   546,     0,  -412,     0,  -412,  -412,     0,     0,
       0,     0,     0,   140,   141,     0,   143,     0,   144,     0,
       0,     0,     0,  -382,  -382,     0,   631,     0,     0,     0,
       0,  -382,   145,     0,   144,     0,  -382,     0,     0,     0,
     149,   146,   147,     0,     0,     0,     0,     0,   145,   449,
     142,   136,   137,   138,   139,     0,     0,   146,   147,     0,
       0,     0,     0,     0,     0,     0,     0,   143,     0,   150,
     151,   615,     0,   136,   137,   138,   139,   152,     0,     0,
       0,     0,   153,     0,     0,   144,     0,     0,     0,   140,
     141,   149,     0,     0,     0,     0,     0,     0,     0,   145,
       0,     0,     0,     0,     0,     0,     0,   149,   146,   147,
       0,   140,   141,     0,   624,     0,   136,   137,   138,   139,
     150,   151,     0,     0,     0,     0,   142,     0,   152,     0,
       0,     0,     0,   153,     0,     0,   150,   151,     0,     0,
       0,     0,     0,   143,   152,     0,     0,     0,   142,   153,
       0,     0,     0,     0,   140,   141,     0,     0,   149,     0,
       0,   144,     0,     0,     0,   143,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   145,   681,     0,   136,   137,
     138,   139,     0,   144,   146,   147,     0,   150,   151,     0,
       0,   142,     0,     0,     0,   152,     0,   145,     0,     0,
     153,     0,     0,     0,     0,     0,   146,   147,   143,     0,
       0,     0,     0,     0,     0,     0,   140,   141,     0,     0,
       0,     0,     0,     0,  -412,   733,   144,   808,     0,   136,
     137,   138,   139,     0,   149,     0,     0,     0,     0,     0,
     145,     0,     0,   936,     0,   136,   137,   138,   139,   146,
     147,     0,     0,   142,     0,     0,   149,     0,     0,     0,
       0,     0,     0,   150,   151,     0,     0,   140,   141,     0,
     143,   152,  -412,     0,     0,     0,   153,     0,     0,     0,
       0,     0,     0,   140,   141,   150,   151,     0,   144,     0,
    -412,     0,     0,   152,     0,     0,     0,     0,   153,   149,
       0,     0,   145,     0,   142,   734,     0,     0,     0,     0,
       0,   146,   147,     0,     0,     0,     0,     0,     0,     0,
     142,   143,     0,     0,     0,     0,     0,  -412,   150,   151,
     302,   735,     0,     0,     0,     0,   152,   143,     0,   144,
    1060,   153,   136,   137,   138,   139,     0,     0,  -412,   304,
       0,     0,     0,   145,     0,   144,     0,     0,     0,     0,
       0,   149,   146,   147,     0,     0,     0,     0,   291,   145,
     136,   137,   138,   139,     0,     0,     0,     0,   146,   147,
     140,   141,     0,  -258,   899,     0,     0,     0,     0,     0,
     150,   151,     0,     0,     0,     0,     0,  -412,   152,     0,
       0,  -412,  -412,   153,  -258,  -258,   899,     0,   292,   141,
    -258,     0,   149,     0,     0,     0,     0,   142,     0,     0,
       0,     0,     0,  -412,     0,     0,  -258,  -412,   149,     0,
       0,     0,  -258,     0,   143,     0,     0,  -258,     0,     0,
       0,   150,   151,     0,     0,   142,     0,     0,  -412,   152,
    -412,  -412,   144,     0,   153,     0,     0,   150,   151,  -258,
       0,     0,   143,     0,     0,   152,   145,     0,     0,     0,
     153,     0,     0,     0,     0,   146,   147,     0,  -258,     0,
     293,     0,     0,     0,  -267,  1080,  -258,     0,     0,     0,
       0,     0,     0,     0,   145,     0,  -258,     0,     0,     0,
    -258,  -258,     0,   146,   147,  -267,     0,   900,  -258,     0,
       0,  -267,     0,     0,     0,     0,     0,     0,  -258,     0,
       0,     0,  -258,  -258,     0,   149,     0,     0,     0,   900,
    -239,   820,     0,     0,  -258,     0,  -258,     0,  -267,  -238,
     908,     0,     0,  -258,  -258,     0,     0,     0,  -403,   621,
       0,   821,     0,     0,   150,   151,  -258,   822,  -258,     0,
     821,     0,   152,     0,     0,     0,   822,   153,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,  -267,
       0,     0,   150,   151,   823,     0,     0,  -267,     0,     0,
     152,     0,     0,   823,     0,   153,  -403,  -267,     0,     0,
       0,     0,  -267,     0,     0,     0,     0,  -258,     0,  -258,
    -258,     0,     0,     0,  -403,     0,     0,     0,   359,  -394,
     385,     0,     0,  -267,     0,   824,     0,     0,  -394,  -258,
       0,  -258,  -258,  -239,   824,  -267,     0,  -267,     0,     0,
       0,     0,  -238,   825,  1081,     0,  -392,  -392,   826,     0,
       0,  -403,   825,     0,     0,  -392,     0,   826,     0,  -394,
       0,     0,     0,     0,     0,  -394,   385,  -394,     0,   827,
       0,     0,  -403,     0,  -394,     0,     0,     0,   909,     0,
       0,   828,  -394,   829,     0,  -394,  -392,     0,     0,  -394,
     828,     0,   829,  -394,  -392,   386,     0,     0,     0,     0,
       0,     0,     0,     0,     0,  -394,     0,     0,  -267,  -392,
    -267,  -267,  -392,  -394,     0,     0,  -392,     0,     0,     0,
    -392,  -403,  -394,     0,     0,  -403,  -403,     0,  -394,  -400,
    1073,  -394,     0,     0,     0,  -394,  -339,   956,  -400,  -394,
       0,   386,     0,  -394,     0,  -339,     0,     0,     0,  -392,
       0,     0,     0,     0,  -239,     0,  -239,  -239,     0,     0,
       0,     0,     0,  -238,     0,  -238,  -238,     0,  -394,  -400,
    -392,     0,  -403,  1074,  -403,     0,  -339,  -400,     0,     0,
       0,     0,     0,     0,  -339,  -338,   358,     0,     0,  -394,
       0,     0,     0,     0,   353,  -400,     0,     0,     0,  -400,
    -394,     0,  -339,  -400,     0,     0,  -339,     0,     0,     0,
    -339,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,  -394,     0,     0,     0,   354,     0,  -392,     0,     0,
       0,     0,  -400,  -338,     0,     0,     0,     0,     0,  -339,
     686,     0,     0,  -394,     0,  -394,  -394,     0,  -392,  -612,
     339,  -338,     0,  -400,     0,   359,     2,     0,     0,   355,
    -339,     0,     0,   687,     3,     4,     0,     0,     0,   688,
    -392,     5,  -392,     0,     0,     6,     0,   689,     0,     0,
       0,     7,     0,     0,     8,     9,     0,     0,  -338,  -394,
       0,  -394,     0,     0,    10,    11,     0,     0,     0,     0,
    -592,   690,     0,     0,     0,    12,     0,     0,    13,  -338,
    -400,     0,     0,     0,     0,     0,     0,   957,   691,   692,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,    14,     0,   693,     0,     0,     0,   694,     0,     0,
     306,     0,     0,     0,     0,     0,    15,     0,     0,     0,
     695,     0,    16,  -400,     0,  -400,     0,     0,    17,     0,
    -339,     0,  -339,     0,     0,     0,     0,     0,     0,     1,
       0,     0,     0,     0,     0,     2,     0,   696,     0,     0,
       0,     0,     0,     3,     4,     0,   697,     0,     0,     0,
       5,     0,     0,     0,     6,     0,     0,     0,    18,    19,
       7,     0,     0,     8,     9,    20,    21,     0,     0,  -338,
      22,  -338,     0,    10,    11,   310,     0,     0,     0,  -592,
       0,   311,     0,     0,    12,     0,     0,    13,     0,     0,
       0,    23,    24,     0,     0,     0,     0,    25,    26,   339,
       0,     0,     0,    27,     0,     2,     0,     0,     0,     0,
      14,     0,     0,     3,     4,     0,   305,     0,     0,     0,
       5,     0,     0,  -281,     6,    15,     0,     0,     0,     0,
       7,    16,  -592,     8,     9,     0,     0,    17,     0,     0,
       0,     0,     0,    10,    11,     0,   306,     0,     0,  -592,
       0,     0,     0,     0,    12,     0,     0,    13,     0,     0,
    -614,  -614,     0,     0,  -614,  -614,     0,   323,   324,   325,
     326,   327,   328,     0,   329,     0,     0,    18,    19,     0,
      14,     0,     0,     0,    20,    21,   306,     0,     0,    22,
       0,   307,     0,     0,     0,    15,     0,     0,     0,     0,
       0,    16,     0,     0,     0,     0,     0,    17,     0,     0,
      23,    24,   308,     0,     0,     0,    25,    26,   306,     0,
     309,   310,    27,     0,     0,     0,     0,   311,   312,     0,
       0,   307,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   594,     0,    18,    19,     0,
       0,  -592,   448,     0,    20,    21,   306,     0,     0,    22,
       0,   310,     0,   307,     0,     0,     0,   311,   312,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
      23,    24,     0,     0,   448,     0,    25,    26,     0,     0,
       0,     0,    27,   310,   313,   314,   315,     0,     0,   311,
     312,  -614,     0,   316,   317,   318,   319,   320,     0,     0,
     321,   322,     0,   323,   324,   325,   326,   327,   328,     0,
     329,  -592,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   310,     0,     0,   313,   314,   315,   311,  -614,     0,
       0,     0,     0,   316,   317,   318,   319,   320,     0,     0,
     321,   322,     0,   323,   324,   325,   326,   327,   328,     0,
     329,     0,     0,     0,     0,     0,   313,   314,   315,     0,
       0,     0,     0,     0,     0,   316,   317,   318,   319,   320,
       0,     0,   321,   322,     0,   323,   324,   325,   326,   327,
     328,     0,   329,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,  -614,  -614,  -614,     0,     0,     0,
       0,     0,     0,  -614,  -614,  -614,   319,   320,     0,     0,
     321,   322,     0,   323,   324,   325,   326,   327,   328,     0,
     329
};

static const yytype_int16 yycheck[] =
{
      23,   226,     1,     3,     4,   135,   389,     7,   852,   358,
     124,   364,     1,   624,   199,   559,     1,   588,   610,    19,
       1,   385,   241,   220,     4,   117,     1,   396,   641,   393,
       1,   135,    56,     1,     1,     1,     1,   135,   135,     1,
     722,     1,    56,     1,     1,   295,     1,   391,     1,   605,
       0,     1,     1,     0,     1,     1,     1,     0,     1,     1,
       1,     1,    86,   135,     1,     1,     1,     1,     1,   135,
     135,   800,     1,     1,   182,     1,   184,     0,     1,   391,
       1,     0,     1,     4,   135,     0,     1,     1,     1,    89,
       4,     4,     0,     1,   252,    56,     4,   641,     1,   375,
     936,  1054,     4,     1,   487,   105,   113,   114,   108,   142,
      51,   111,   135,     4,   299,   115,    57,     0,     1,   142,
     731,     4,   666,     0,     1,   148,   204,     4,   152,   152,
       0,     1,   988,     1,    19,     1,     4,   135,    51,   253,
      26,     0,     1,   209,   135,   223,   254,   251,   252,     0,
       1,     4,   708,   144,   246,   504,    49,   287,     4,   150,
      85,   291,   511,   118,  1000,   384,   625,   224,    53,   299,
     227,   356,   516,     1,   570,   360,   426,   201,     1,   733,
     377,     0,     1,   287,   198,    51,   555,   291,    90,   287,
     287,     0,     1,   291,   291,   299,     1,   808,   198,   102,
     882,   299,   299,   192,   817,   135,    89,   126,   752,   171,
     108,   104,  1165,   181,   464,   287,   492,   217,   218,   291,
     949,   287,   287,    51,  1060,   291,   291,   299,    51,    57,
     237,   329,   788,   299,   299,     1,   287,   198,  1094,   239,
     240,   553,   192,   223,   429,   192,    51,   497,   299,   192,
     348,   409,   844,   251,   252,   847,   289,    76,   161,   360,
     364,   285,   224,   184,   287,   288,   364,   364,   223,   633,
     729,   190,   621,   135,   297,   819,   299,   192,   674,   302,
     103,   304,   223,  1127,   103,    51,   223,     0,     1,   287,
     118,   352,   364,   291,   103,   223,   287,   358,   364,   364,
     291,   299,   293,   226,   418,   409,   449,   226,   299,   223,
     223,   409,   883,   421,   305,   407,   307,   502,   226,   449,
     311,   312,   313,   314,   315,   316,   317,   318,   319,   320,
     321,   322,   323,   324,   325,   326,   327,   328,   336,   190,
     339,   538,   561,   226,   898,   449,   596,   659,   671,   226,
     339,   449,   449,   706,   339,   223,   226,   287,   339,   723,
     713,   291,   745,   386,   339,   615,   364,   226,   339,   299,
     216,   371,   339,   339,   339,   226,    85,   449,   377,   339,
     972,   339,   339,   449,   449,   977,   339,   485,   386,   339,
     339,   389,   339,   339,   339,   223,   339,   339,   449,   339,
     223,   502,   377,   339,   339,   339,   339,   226,   227,   118,
     339,   409,   597,   339,   135,   135,  1101,   226,   223,   973,
     443,   444,     1,   447,   339,   287,   449,   377,   558,   291,
     377,     1,   377,   786,   377,  1006,  1007,   299,     0,     1,
     464,     1,     0,     1,   587,     1,   135,  1001,     4,   106,
     773,   449,   202,    85,   597,   521,     1,   223,   449,     4,
       1,   118,   377,     4,   199,   751,   201,   597,   125,   125,
     494,   462,   615,   223,  1159,   135,    18,   190,   191,   192,
     193,    51,    24,  1037,    26,   615,    48,   510,   108,   487,
     513,   514,    43,   597,   624,  1066,   202,     1,     1,   597,
     597,     4,    81,   128,    66,     1,   855,    73,    70,   135,
     245,   615,   865,   226,   223,   349,    89,   615,   615,   449,
     624,     1,    73,  1054,     4,   597,   624,   624,   107,   552,
     634,   597,   597,   663,   820,   105,   634,   634,   681,   538,
       0,   103,   102,   615,    56,   103,   597,     0,     1,   615,
     615,   681,   624,   576,   577,   578,   225,   557,   624,   624,
       4,  1153,   634,   538,   615,     1,   287,   287,   634,   634,
     291,   291,   596,   624,   597,   120,   925,   681,   299,   299,
      76,   526,   124,   681,   681,   205,     1,   449,   538,   423,
     204,   538,   615,   538,     1,   538,   221,     4,   287,   597,
     223,   624,   291,   594,   135,     1,   597,    85,  1047,   681,
     299,   526,  1143,   227,   135,   681,   681,   615,    54,   123,
     124,   356,    73,   538,   615,   360,   624,   287,    64,     1,
     681,   291,     4,   624,   135,   999,   634,   767,   180,   299,
     706,     0,     1,   194,   186,   224,   352,   713,   227,   649,
     103,   135,   358,   223,    95,    51,   679,   657,   681,   128,
     216,   287,   135,   638,   226,   291,    81,   597,   226,  1054,
     405,   124,   113,   299,  1038,   216,   135,   512,   808,     1,
       0,     1,   786,   681,     1,   615,    64,     4,   786,   786,
     681,  1055,   107,   638,   624,  1044,  1135,     0,     1,   241,
       1,   646,   952,     4,   808,   955,   202,   187,   731,   105,
     808,   808,   161,   216,   786,   738,   739,    76,  1157,   106,
     786,   786,   162,   638,     1,  1110,   162,   163,   449,   449,
      92,   646,     1,    34,   115,   597,   808,   987,   125,   964,
     227,    63,   808,   808,   103,    48,   769,   745,   120,  1015,
     219,   681,   221,   615,   118,   821,   287,   808,  1143,   121,
     449,   303,   624,    66,   949,     1,   287,   502,   299,     1,
     291,     1,     4,   226,   227,   223,     1,   225,   299,     4,
     187,     1,     1,   103,   824,   808,   287,   622,   786,   449,
     291,     1,   225,   628,     4,    25,     0,     1,   299,   865,
     103,    21,   802,   287,   124,   225,   936,    27,    73,   224,
     808,  1175,   227,  1079,   287,   299,     1,   808,     3,   681,
       5,     6,   126,   449,    34,   126,   299,   223,   287,   146,
      60,   106,   936,   223,    54,    65,   101,   224,   936,   936,
     299,    71,    72,   118,   867,     1,   223,     3,   170,   849,
     125,    70,   174,   221,     0,     1,    86,   179,   882,   899,
      90,    91,  1128,   903,   936,   995,   102,   226,   227,   869,
     936,   936,    76,   896,   110,    95,   597,   597,   808,   223,
       1,   904,     3,     4,   907,   936,   155,   156,   157,   158,
     159,    89,   915,   113,   615,   615,   173,   162,   118,   103,
     177,   178,    48,   624,   624,     1,   226,    27,   597,    48,
      95,   453,    88,   936,   146,   216,   870,  1047,   449,     1,
      66,     3,   962,   226,  1054,   161,   615,   881,   449,     1,
    1060,   151,     4,   153,    54,   624,   146,   597,   936,  1069,
       1,     1,     3,  1047,   113,   936,   808,   224,   449,  1047,
    1047,   136,   137,   106,   173,   615,  1060,   103,   177,   178,
     681,   681,  1060,  1060,   624,   449,   896,   106,     1,     4,
     993,   597,   125,     6,    70,  1047,   449,  1000,   124,    84,
    1110,  1047,  1047,  1113,   982,   915,   125,   941,  1060,   615,
     449,   945,   681,    41,  1060,  1060,  1047,   227,   624,     1,
     223,  1024,     0,     1,     1,   224,   936,     4,   227,  1060,
       1,   222,     3,  1143,     5,     6,   227,   200,   201,  1042,
     140,   681,   226,  1046,  1047,  1048,     1,  1157,     3,     1,
       5,     6,     4,   153,    36,  1165,  1034,  1060,   106,   224,
     224,   109,   102,   228,    46,   223,   106,   224,  1071,  1047,
      48,  1074,   223,  1157,    56,   681,  1047,   125,     1,  1157,
    1157,     4,  1060,     1,     1,   125,   597,     4,    66,  1060,
     224,   224,    70,   169,   936,   119,   597,   173,   224,   115,
     226,   177,   178,   224,   615,  1157,     1,   808,   808,  1112,
    1088,  1157,  1157,   624,   615,   227,   597,    34,     1,     0,
       1,     4,   106,   624,    95,   103,  1157,     1,     9,   226,
     100,    41,  1135,   597,   615,    99,   204,  1047,   820,   808,
      95,   125,   106,   624,   597,   106,   124,   225,   224,   831,
    1060,   615,  1132,   106,  1157,     0,     1,   224,   597,    40,
     624,   125,   615,    81,   125,   136,   137,   224,   808,    85,
     681,   624,   125,   106,   106,    70,   615,    51,   106,  1157,
     681,   136,   137,    57,    92,   624,  1157,    70,   106,   107,
       0,     1,   125,    74,   106,   106,   102,   125,    27,     9,
     681,    83,   808,    48,     1,  1047,     3,   125,     5,     6,
     642,   643,   894,   125,   125,    25,     1,   681,  1060,     4,
     102,    66,   103,   905,   223,    54,   908,   109,   681,   146,
      40,     1,   714,   715,    44,   936,   936,    95,    48,     9,
     224,   221,   681,   222,   214,   215,   224,  1157,   226,   219,
      60,   221,   223,    63,   686,    65,    66,   228,   103,    75,
      70,    71,    72,   224,    74,    75,    76,   936,   116,   106,
      40,   224,   109,   228,   169,    85,    86,   118,   173,   124,
      90,    91,   177,   178,     1,   203,   169,     4,   125,   971,
     173,   224,   124,   103,   177,   178,   936,   808,    95,   216,
    1047,  1048,     1,   113,    74,     4,   224,   808,   118,   227,
     139,   140,   224,   224,   124,  1157,     1,     1,     3,     4,
       5,     6,     1,     1,   153,     4,     4,   808,   173,   224,
     936,   225,   177,   178,     1,   226,    89,     0,     1,   136,
     137,   224,  1064,  1065,   808,   226,  1047,  1047,  1070,    33,
       1,    83,    36,     4,   199,   808,    41,    42,   203,  1060,
    1060,   227,    46,   173,    31,   224,    99,   177,   178,   808,
     102,   181,    56,   106,    58,   185,   223,   109,  1047,   224,
       4,   226,   227,   106,   227,    48,   106,    54,   128,   224,
     223,  1060,   125,    78,    48,    84,  1118,    64,   118,     0,
       1,     1,   125,    66,     4,   125,    73,  1047,     9,   227,
      95,     4,   222,   123,   224,   126,   226,   227,    81,     1,
    1060,   225,     4,     1,    25,   936,     4,     1,   113,    76,
       4,   228,  1116,  1117,   101,   936,   223,   223,  1122,    40,
     103,  1047,   127,   224,   107,   224,   227,    48,   227,   172,
     223,   136,   137,   176,  1060,   936,  1157,  1157,   223,    60,
     224,   124,    63,     1,    65,    66,   224,  1151,   227,    70,
      71,    72,   936,    74,    75,    76,   216,   217,   218,   219,
     164,   221,   227,   936,     4,    86,   154,    25,  1157,    90,
      91,     1,   227,   223,     4,   162,   163,   936,   227,   184,
     224,   186,   103,   227,   124,   224,   224,     0,     1,   227,
     173,   223,   113,   227,   177,   178,     9,  1157,     1,     6,
       6,     4,    60,   124,     6,     1,   224,    65,     4,   227,
     215,   216,   224,    71,    72,   227,  1047,     1,   223,     6,
     203,   224,   224,   228,   227,   227,  1047,    40,    86,  1060,
     223,  1157,    90,    91,   224,    48,   112,   227,    95,  1060,
       4,   224,     1,   226,   227,     4,  1047,   152,   224,   112,
      63,   227,    36,    66,     4,   224,   112,    70,   227,  1060,
     181,    74,    46,  1047,   185,   223,   223,    51,     0,     1,
     224,   223,    56,   227,  1047,   223,  1060,     9,     1,   145,
       3,     4,     5,     6,   227,    17,   224,  1060,  1047,   227,
     103,     1,   224,    25,     4,   227,   224,   224,    21,   224,
       1,  1060,   224,   224,    71,   226,   227,   224,    40,    71,
      71,   124,    44,    36,   119,    47,    48,   154,   118,   103,
       4,     4,   223,   223,     1,   109,  1157,   146,    60,   119,
     227,    63,   115,    65,    66,    36,  1157,    90,    70,    71,
      72,   224,    74,    75,    76,    46,   224,   224,    25,    81,
      51,    83,   223,    85,    86,    56,  1157,   224,    90,    91,
      92,   165,   227,    90,   185,   119,   224,    99,   181,   227,
     102,   103,   156,  1157,   106,   107,   118,   109,   227,     1,
     227,   113,     4,    60,  1157,   166,   118,   166,    65,   121,
     122,   176,   124,   125,    71,    72,   128,   129,  1157,   223,
     141,   124,   103,   202,   106,    27,   223,   227,   109,    86,
     166,   224,   175,   226,    91,   115,     1,   142,     3,     4,
       5,     6,   143,   224,   172,   144,     1,    12,     1,   161,
     124,   186,    54,   715,   936,   167,   168,    21,    22,   223,
     172,   173,   811,    27,   176,   177,   178,   805,   223,   181,
     368,   605,  1088,   916,   913,   156,    41,    42,  1030,    96,
       0,     1,   529,   195,   196,   197,    96,   199,    96,     9,
     202,   203,   204,   205,   206,   207,   208,   652,   984,   211,
     212,   759,   214,   215,   216,   217,   218,   219,  1041,   221,
     222,   846,   224,    78,   226,   227,     0,     1,   377,   820,
      40,   742,  1080,     1,    44,     9,   712,   956,    48,   506,
      95,   852,  1015,    17,   988,  1157,  1137,   139,   140,   615,
     884,    25,   223,   721,   146,   721,    66,  1073,   113,   624,
      70,   153,   117,   347,    74,   364,    40,   121,   431,   870,
      44,  1009,   127,    47,    48,   117,   588,   131,   132,   133,
     191,   136,   137,    -1,    -1,    -1,    60,    -1,    -1,    63,
      -1,    65,    66,   103,    -1,    -1,    70,    71,    72,    -1,
      74,    75,    76,    -1,    -1,    -1,    -1,    81,    -1,    83,
      -1,    85,    86,    -1,   124,    -1,    90,    91,    92,    -1,
      -1,    -1,    -1,    -1,    -1,    99,    -1,    -1,   102,   103,
      -1,   186,   106,   107,    -1,   109,    -1,    -1,    -1,   113,
      -1,    -1,    -1,    -1,   118,    -1,    -1,   121,   122,    -1,
     124,   125,    -1,    -1,   128,   129,    -1,    -1,    -1,    -1,
     215,   216,   130,   131,   132,   133,   134,   135,   223,    -1,
      -1,   181,    -1,   228,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   161,    -1,    -1,
      -1,    -1,    -1,   167,    -1,    -1,    -1,    -1,   172,   173,
      -1,    -1,   176,   177,   178,    -1,    -1,   181,    -1,    -1,
      -1,     0,     1,    -1,   224,    -1,   226,   227,    -1,    -1,
       9,   195,   196,   197,    -1,   199,    -1,    -1,   202,   203,
     204,   205,   206,   207,   208,    -1,    25,   211,   212,    -1,
     214,   215,   216,   217,   218,   219,    -1,   221,   222,     1,
     224,    40,   226,   227,    -1,    -1,    -1,    -1,    -1,    48,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,     1,     0,     1,
       4,    60,    -1,    -1,    63,    -1,    65,    66,    -1,     0,
       1,    70,    71,    72,    36,    74,    75,    76,     9,    21,
      -1,    25,    24,    -1,    46,    27,    -1,    86,    30,    51,
      -1,    90,    91,    -1,    56,    -1,    38,     0,     1,    -1,
      -1,    -1,    -1,    -1,   103,     1,    -1,    -1,    -1,    40,
      -1,    -1,    54,    -1,   113,    -1,    60,    48,    21,   118,
      62,    65,    -1,    -1,    27,   124,    -1,    71,    72,    -1,
      -1,    -1,    -1,    -1,    -1,    66,    -1,    79,    80,    70,
      36,   103,    86,    74,    -1,    48,    90,    91,    -1,    -1,
      46,    54,    94,    95,    -1,    51,    98,    -1,    -1,    -1,
      56,   103,    -1,    66,    -1,    -1,     0,     1,    -1,   111,
      -1,   113,   103,    -1,    -1,    -1,   118,    -1,    81,    -1,
      -1,    -1,   181,    -1,    -1,    -1,   185,    -1,    -1,    -1,
      -1,    -1,    95,   124,   156,    -1,   138,   139,    -1,    -1,
     103,    -1,    -1,    -1,   107,   147,    -1,   103,    -1,   151,
     113,   153,    -1,    -1,    48,   118,    -1,    -1,    -1,    -1,
      -1,   124,    -1,    -1,   223,   224,    -1,   226,   227,    -1,
      -1,    -1,    66,    -1,    -1,    -1,   139,    -1,    -1,    -1,
      -1,    -1,    -1,     0,     1,    -1,    -1,    -1,   151,    -1,
     153,    -1,     9,    -1,    -1,    -1,    -1,   160,    -1,    -1,
     156,   223,    -1,    -1,    -1,    -1,    -1,    -1,    25,   103,
     173,    -1,    -1,    -1,   177,   178,    -1,    -1,    -1,    -1,
      -1,    -1,   224,    40,   226,   227,    -1,    -1,    -1,    -1,
     124,    48,    -1,   224,    -1,   226,   199,    -1,    -1,    -1,
     203,    -1,    -1,    60,    -1,    -1,    63,    -1,    65,    66,
      -1,     0,     1,    70,    71,    72,    -1,    74,    75,    76,
       9,   224,    -1,   226,   227,    -1,    -1,   223,    -1,    86,
      -1,     0,     1,    90,    91,    -1,    -1,    -1,    -1,   173,
       9,    -1,    -1,   177,   178,     1,   103,     3,     4,     5,
       6,    40,    -1,    -1,    -1,    44,    -1,    -1,    -1,    48,
      -1,   118,    -1,    -1,    -1,    -1,    -1,   124,    -1,   203,
      -1,    40,    -1,    -1,    63,    44,    -1,    66,    -1,    48,
      -1,    70,    -1,    -1,    -1,    74,    42,    76,    -1,    -1,
     224,    -1,   226,   227,    63,    -1,    85,    66,    -1,    -1,
      -1,    70,    -1,    -1,    -1,    74,    -1,    76,    -1,    -1,
      -1,    -1,    -1,    -1,   103,    -1,    85,   106,    -1,    -1,
      -1,    -1,    78,    -1,   181,    -1,    -1,    -1,    -1,   118,
      -1,    -1,    -1,    -1,   103,   124,   125,   106,    -1,    95,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   118,
      -1,    -1,    -1,     0,     1,   124,   125,   113,    -1,    -1,
      -1,    -1,     9,    -1,    -1,    -1,    -1,   224,    -1,   226,
     227,   127,    -1,    -1,    -1,    -1,    -1,    -1,    25,    -1,
     136,   137,    -1,    -1,   173,    -1,    -1,    -1,   177,   178,
      -1,    -1,   181,    40,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    48,    -1,    -1,   173,    -1,    -1,    -1,   177,   178,
      -1,    -1,   181,    60,    -1,    -1,    63,    -1,    65,    66,
      -1,     0,     1,    70,    71,    72,    -1,    74,    75,    76,
       9,    -1,    -1,   222,    -1,   224,    -1,   226,   227,    86,
      -1,    -1,    -1,    90,    91,    -1,    25,    -1,    -1,    -1,
      -1,    -1,    -1,   222,    -1,   224,   103,   226,   227,   215,
     216,    40,    -1,    -1,    -1,     0,     1,   223,    -1,    48,
      -1,    -1,   228,    -1,     9,    -1,    -1,   124,    -1,    -1,
      -1,    60,    -1,    -1,    63,    -1,    65,    66,    -1,    -1,
      25,    70,    71,    72,    -1,    74,    75,    76,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    40,    -1,    86,    -1,    -1,
      -1,    90,    91,    48,    -1,    -1,    -1,    -1,     1,    -1,
       3,     4,     5,     6,   103,    60,    -1,    -1,    63,    12,
      65,    66,    -1,    -1,   181,    70,    71,    72,    -1,    74,
      -1,    76,    -1,    -1,    -1,   124,    -1,    -1,     0,     1,
      -1,    86,    -1,    -1,    -1,    90,    91,     9,    41,    42,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   103,    -1,
      -1,    -1,    -1,    25,    -1,    -1,    -1,   224,    -1,   226,
     227,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    40,   124,
      -1,    -1,    -1,    -1,    -1,    78,    48,    -1,    -1,    -1,
      -1,     1,   181,     3,     4,     5,     6,    -1,    60,    -1,
      -1,    63,    95,    65,    66,    -1,    -1,    17,    70,    71,
      72,    -1,    74,     1,    76,     3,     4,     5,     6,    -1,
     113,     0,     1,    -1,    86,    -1,    -1,    -1,    90,    91,
       9,    41,    42,    -1,   127,   224,   181,   226,   227,    -1,
      -1,   103,    -1,   136,   137,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    41,    42,    -1,    -1,    -1,    -1,    -1,
      -1,    40,   124,    -1,    -1,    -1,    -1,    -1,    78,    48,
      -1,    -1,    -1,     1,    -1,     3,     4,     5,     6,   224,
      -1,   226,   227,    -1,    63,    95,    -1,    66,    -1,    -1,
      78,    70,    -1,   186,    -1,    74,    -1,    76,    -1,    -1,
      -1,    -1,    -1,   113,    -1,    -1,    85,    95,    -1,    -1,
      -1,    -1,    -1,    41,    42,    -1,    -1,   127,    -1,   181,
      -1,    -1,   215,   216,   103,   113,   136,   137,    -1,    -1,
     223,   224,    -1,    -1,    -1,   228,    -1,    -1,     1,   127,
       3,     4,     5,     6,    -1,   124,    -1,    -1,   136,   137,
      78,    -1,    -1,    -1,     1,    -1,     3,     4,     5,     6,
     170,    -1,   224,    -1,   226,   227,    -1,    95,    -1,    -1,
     180,    -1,    -1,    -1,    -1,    -1,   186,    -1,    41,    42,
      -1,    -1,   170,    -1,    -1,   113,    -1,    -1,    -1,    -1,
       0,     1,   180,    -1,    41,    42,    -1,    -1,   186,   127,
      -1,    -1,   181,    -1,    51,   215,   216,    -1,   136,   137,
      -1,    21,    -1,   223,    -1,    78,    -1,    27,   228,     1,
      -1,     3,     4,     5,     6,    -1,    -1,   215,   216,    -1,
      12,    78,    95,    -1,    -1,   223,    -1,    -1,    -1,   102,
     228,    -1,   170,    -1,    54,   224,    -1,   226,    95,    -1,
     113,    -1,   180,    -1,    -1,    -1,    -1,    -1,   186,    41,
      42,    -1,    -1,    -1,   127,     1,   113,     3,     4,     5,
       6,    81,    -1,   136,   137,    -1,    -1,    -1,    -1,    -1,
     127,    -1,    -1,    -1,    -1,    95,    -1,   215,   216,   136,
     137,    -1,    -1,   103,    -1,   223,    78,   107,    -1,    -1,
     228,    -1,    -1,   113,    -1,    41,    42,    -1,   118,    -1,
      -1,    -1,    -1,    95,   124,    -1,     1,    -1,     3,     4,
       5,     6,    -1,   186,    -1,    -1,    -1,    -1,    -1,   139,
      -1,   113,     1,    -1,     3,     4,     5,     6,    -1,   186,
      -1,   151,    78,   153,    -1,   127,    -1,    -1,    -1,    -1,
     160,    -1,   215,   216,   136,   137,    41,    42,    -1,    95,
     223,    -1,    -1,    -1,    -1,   228,    51,    -1,   215,   216,
      -1,    -1,    41,    42,    -1,    -1,   223,   113,    -1,    -1,
      -1,   228,    -1,     1,    -1,     3,     4,     5,     6,    -1,
      -1,   127,    -1,    78,    -1,    -1,    -1,    -1,    -1,    -1,
     136,   137,    -1,    -1,   186,    -1,    -1,    -1,    -1,    78,
      95,    -1,   148,    -1,   224,    -1,   226,   227,    -1,    -1,
      -1,    -1,    -1,    41,    42,    -1,    95,    -1,   113,    -1,
      -1,    -1,    -1,   215,   216,    -1,   105,    -1,    -1,    -1,
      -1,   223,   127,    -1,   113,    -1,   228,    -1,    -1,    -1,
     186,   136,   137,    -1,    -1,    -1,    -1,    -1,   127,     1,
      78,     3,     4,     5,     6,    -1,    -1,   136,   137,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    95,    -1,   215,
     216,     1,    -1,     3,     4,     5,     6,   223,    -1,    -1,
      -1,    -1,   228,    -1,    -1,   113,    -1,    -1,    -1,    41,
      42,   186,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   127,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   186,   136,   137,
      -1,    41,    42,    -1,     1,    -1,     3,     4,     5,     6,
     215,   216,    -1,    -1,    -1,    -1,    78,    -1,   223,    -1,
      -1,    -1,    -1,   228,    -1,    -1,   215,   216,    -1,    -1,
      -1,    -1,    -1,    95,   223,    -1,    -1,    -1,    78,   228,
      -1,    -1,    -1,    -1,    41,    42,    -1,    -1,   186,    -1,
      -1,   113,    -1,    -1,    -1,    95,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   127,     1,    -1,     3,     4,
       5,     6,    -1,   113,   136,   137,    -1,   215,   216,    -1,
      -1,    78,    -1,    -1,    -1,   223,    -1,   127,    -1,    -1,
     228,    -1,    -1,    -1,    -1,    -1,   136,   137,    95,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    41,    42,    -1,    -1,
      -1,    -1,    -1,    -1,     0,     1,   113,     1,    -1,     3,
       4,     5,     6,    -1,   186,    -1,    -1,    -1,    -1,    -1,
     127,    -1,    -1,     1,    -1,     3,     4,     5,     6,   136,
     137,    -1,    -1,    78,    -1,    -1,   186,    -1,    -1,    -1,
      -1,    -1,    -1,   215,   216,    -1,    -1,    41,    42,    -1,
      95,   223,    48,    -1,    -1,    -1,   228,    -1,    -1,    -1,
      -1,    -1,    -1,    41,    42,   215,   216,    -1,   113,    -1,
      66,    -1,    -1,   223,    -1,    -1,    -1,    -1,   228,   186,
      -1,    -1,   127,    -1,    78,    81,    -1,    -1,    -1,    -1,
      -1,   136,   137,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      78,    95,    -1,    -1,    -1,    -1,    -1,   103,   215,   216,
     106,   107,    -1,    -1,    -1,    -1,   223,    95,    -1,   113,
       1,   228,     3,     4,     5,     6,    -1,    -1,   124,   125,
      -1,    -1,    -1,   127,    -1,   113,    -1,    -1,    -1,    -1,
      -1,   186,   136,   137,    -1,    -1,    -1,    -1,     1,   127,
       3,     4,     5,     6,    -1,    -1,    -1,    -1,   136,   137,
      41,    42,    -1,     0,     1,    -1,    -1,    -1,    -1,    -1,
     215,   216,    -1,    -1,    -1,    -1,    -1,   173,   223,    -1,
      -1,   177,   178,   228,    21,     0,     1,    -1,    41,    42,
      27,    -1,   186,    -1,    -1,    -1,    -1,    78,    -1,    -1,
      -1,    -1,    -1,   199,    -1,    -1,    21,   203,   186,    -1,
      -1,    -1,    27,    -1,    95,    -1,    -1,    54,    -1,    -1,
      -1,   215,   216,    -1,    -1,    78,    -1,    -1,   224,   223,
     226,   227,   113,    -1,   228,    -1,    -1,   215,   216,    54,
      -1,    -1,    95,    -1,    -1,   223,   127,    -1,    -1,    -1,
     228,    -1,    -1,    -1,    -1,   136,   137,    -1,    95,    -1,
     113,    -1,    -1,    -1,     0,     1,   103,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   127,    -1,   113,    -1,    -1,    -1,
      95,   118,    -1,   136,   137,    21,    -1,   124,   103,    -1,
      -1,    27,    -1,    -1,    -1,    -1,    -1,    -1,   113,    -1,
      -1,    -1,   139,   118,    -1,   186,    -1,    -1,    -1,   124,
       0,     1,    -1,    -1,   151,    -1,   153,    -1,    54,     0,
       1,    -1,    -1,   160,   139,    -1,    -1,    -1,     0,     1,
      -1,    21,    -1,    -1,   215,   216,   151,    27,   153,    -1,
      21,    -1,   223,    -1,    -1,    -1,    27,   228,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    95,
      -1,    -1,   215,   216,    54,    -1,    -1,   103,    -1,    -1,
     223,    -1,    -1,    54,    -1,   228,    48,   113,    -1,    -1,
      -1,    -1,   118,    -1,    -1,    -1,    -1,   224,    -1,   226,
     227,    -1,    -1,    -1,    66,    -1,    -1,    -1,    70,     0,
       1,    -1,    -1,   139,    -1,    95,    -1,    -1,     9,   224,
      -1,   226,   227,   103,    95,   151,    -1,   153,    -1,    -1,
      -1,    -1,   103,   113,   160,    -1,     0,     1,   118,    -1,
      -1,   103,   113,    -1,    -1,     9,    -1,   118,    -1,    40,
      -1,    -1,    -1,    -1,    -1,     0,     1,    48,    -1,   139,
      -1,    -1,   124,    -1,     9,    -1,    -1,    -1,   139,    -1,
      -1,   151,    63,   153,    -1,    66,    40,    -1,    -1,    70,
     151,    -1,   153,    74,    48,    76,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    40,    -1,    -1,   224,    63,
     226,   227,    66,    48,    -1,    -1,    70,    -1,    -1,    -1,
      74,   173,   103,    -1,    -1,   177,   178,    -1,    63,     0,
       1,    66,    -1,    -1,    -1,    70,     0,     1,     9,    74,
      -1,    76,    -1,   124,    -1,     9,    -1,    -1,    -1,   103,
      -1,    -1,    -1,    -1,   224,    -1,   226,   227,    -1,    -1,
      -1,    -1,    -1,   224,    -1,   226,   227,    -1,   103,    40,
     124,    -1,   224,    44,   226,    -1,    40,    48,    -1,    -1,
      -1,    -1,    -1,    -1,    48,     0,     1,    -1,    -1,   124,
      -1,    -1,    -1,    -1,     9,    66,    -1,    -1,    -1,    70,
     181,    -1,    66,    74,    -1,    -1,    70,    -1,    -1,    -1,
      74,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   202,    -1,    -1,    -1,    40,    -1,   181,    -1,    -1,
      -1,    -1,   103,    48,    -1,    -1,    -1,    -1,    -1,   103,
       1,    -1,    -1,   224,    -1,   226,   181,    -1,   202,     0,
       1,    66,    -1,   124,    -1,    70,     7,    -1,    -1,    74,
     124,    -1,    -1,    24,    15,    16,    -1,    -1,    -1,    30,
     224,    22,   226,    -1,    -1,    26,    -1,    38,    -1,    -1,
      -1,    32,    -1,    -1,    35,    36,    -1,    -1,   103,   224,
      -1,   226,    -1,    -1,    45,    46,    -1,    -1,    -1,    -1,
      51,    62,    -1,    -1,    -1,    56,    -1,    -1,    59,   124,
     181,    -1,    -1,    -1,    -1,    -1,    -1,   181,    79,    80,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    82,    -1,    94,    -1,    -1,    -1,    98,    -1,    -1,
      47,    -1,    -1,    -1,    -1,    -1,    97,    -1,    -1,    -1,
     111,    -1,   103,   224,    -1,   226,    -1,    -1,   109,    -1,
     224,    -1,   226,    -1,    -1,    -1,    -1,    -1,    -1,     1,
      -1,    -1,    -1,    -1,    -1,     7,    -1,   138,    -1,    -1,
      -1,    -1,    -1,    15,    16,    -1,   147,    -1,    -1,    -1,
      22,    -1,    -1,    -1,    26,    -1,    -1,    -1,   149,   150,
      32,    -1,    -1,    35,    36,   156,   157,    -1,    -1,   224,
     161,   226,    -1,    45,    46,   122,    -1,    -1,    -1,    51,
      -1,   128,    -1,    -1,    56,    -1,    -1,    59,    -1,    -1,
      -1,   182,   183,    -1,    -1,    -1,    -1,   188,   189,     1,
      -1,    -1,    -1,   194,    -1,     7,    -1,    -1,    -1,    -1,
      82,    -1,    -1,    15,    16,    -1,    17,    -1,    -1,    -1,
      22,    -1,    -1,   224,    26,    97,    -1,    -1,    -1,    -1,
      32,   103,   223,    35,    36,    -1,    -1,   109,    -1,    -1,
      -1,    -1,    -1,    45,    46,    -1,    47,    -1,    -1,    51,
      -1,    -1,    -1,    -1,    56,    -1,    -1,    59,    -1,    -1,
     207,   208,    -1,    -1,   211,   212,    -1,   214,   215,   216,
     217,   218,   219,    -1,   221,    -1,    -1,   149,   150,    -1,
      82,    -1,    -1,    -1,   156,   157,    47,    -1,    -1,   161,
      -1,    92,    -1,    -1,    -1,    97,    -1,    -1,    -1,    -1,
      -1,   103,    -1,    -1,    -1,    -1,    -1,   109,    -1,    -1,
     182,   183,   113,    -1,    -1,    -1,   188,   189,    47,    -1,
     121,   122,   194,    -1,    -1,    -1,    -1,   128,   129,    -1,
      -1,    92,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   106,    -1,   149,   150,    -1,
      -1,   223,   113,    -1,   156,   157,    47,    -1,    -1,   161,
      -1,   122,    -1,    92,    -1,    -1,    -1,   128,   129,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     182,   183,    -1,    -1,   113,    -1,   188,   189,    -1,    -1,
      -1,    -1,   194,   122,   195,   196,   197,    -1,    -1,   128,
     129,    92,    -1,   204,   205,   206,   207,   208,    -1,    -1,
     211,   212,    -1,   214,   215,   216,   217,   218,   219,    -1,
     221,   223,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   122,    -1,    -1,   195,   196,   197,   128,   129,    -1,
      -1,    -1,    -1,   204,   205,   206,   207,   208,    -1,    -1,
     211,   212,    -1,   214,   215,   216,   217,   218,   219,    -1,
     221,    -1,    -1,    -1,    -1,    -1,   195,   196,   197,    -1,
      -1,    -1,    -1,    -1,    -1,   204,   205,   206,   207,   208,
      -1,    -1,   211,   212,    -1,   214,   215,   216,   217,   218,
     219,    -1,   221,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   195,   196,   197,    -1,    -1,    -1,
      -1,    -1,    -1,   204,   205,   206,   207,   208,    -1,    -1,
     211,   212,    -1,   214,   215,   216,   217,   218,   219,    -1,
     221
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     1,     7,    15,    16,    22,    26,    32,    35,    36,
      45,    46,    56,    59,    82,    97,   103,   109,   149,   150,
     156,   157,   161,   182,   183,   188,   189,   194,   230,   231,
     232,   233,   234,   236,   237,   238,   239,   240,   245,   246,
     249,   251,   252,   266,   268,   269,   272,   273,   275,   310,
     312,   313,   314,   316,   318,   321,   396,   397,   230,   231,
     232,   233,   234,   236,   237,   238,   239,   240,   245,   246,
     249,   251,   252,   266,   268,   269,   272,   273,   275,   310,
     312,   313,   314,   316,   318,   321,   396,   397,    26,     1,
       4,   393,   393,     4,     4,   393,     1,    31,    54,    73,
     101,   163,   287,   289,   290,    85,    85,   125,     1,   392,
     393,    73,    73,   101,   162,    19,    53,     1,     4,   398,
     399,     1,   190,   247,     1,     4,   241,   243,   244,   393,
     247,   191,   192,   193,   247,     1,     3,     4,     5,     6,
      41,    42,    78,    95,   113,   127,   136,   137,   184,   186,
     215,   216,   223,   228,   358,   359,   360,   361,   362,   363,
     364,   365,   366,   368,   369,   370,   373,   375,   376,   377,
     378,   379,   380,   381,   382,   383,   384,   385,     1,     4,
     184,   243,     1,     4,   187,   235,     1,   243,   250,   247,
       0,     1,   226,   401,     1,   103,   263,   263,    89,     1,
      51,   223,   322,   324,   328,    56,     4,   393,   225,   223,
      85,   287,   289,   290,    73,     1,   120,   300,   300,    64,
     161,   162,   393,     1,   108,   270,     1,   155,   156,   157,
     158,   159,   307,   392,   393,   115,   393,     1,   120,   311,
     311,   311,   393,   398,   399,   118,   227,   247,   241,   243,
     244,   204,   223,   225,   126,   248,   247,   247,   247,   358,
     359,   360,   361,   362,   363,   364,   365,   366,   368,   369,
     370,   373,   375,   376,   377,   378,   379,   380,   381,   382,
     383,   384,   385,   223,   225,   223,   223,     1,   102,   358,
     367,     1,    41,   113,   359,   221,   358,   223,   359,     1,
     324,   358,   106,   118,   125,    17,    47,    92,   113,   121,
     122,   128,   129,   195,   196,   197,   204,   205,   206,   207,
     208,   211,   212,   214,   215,   216,   217,   218,   219,   221,
     243,   243,   235,   235,   243,   250,    89,   226,   401,     1,
     232,   263,    88,   393,   322,   324,   328,     1,   117,   352,
     322,   324,     1,     9,    40,    74,   325,   326,     1,    70,
     325,   348,   392,     4,     1,   355,   356,   379,     1,     3,
     267,   300,   300,   113,   393,   393,   300,     1,   297,   298,
     312,   314,   318,   321,   300,     1,    76,   345,   270,    84,
     307,     1,     4,   319,   320,    49,   104,   311,    41,   393,
     393,     1,     4,   243,   291,     1,   322,     1,   399,     1,
       4,    21,    36,   124,   242,   380,   382,   242,     1,     4,
     244,   187,   235,     1,    12,   224,   341,     4,   216,     1,
     324,     1,   130,   131,   132,   133,   134,   135,   374,   367,
     358,     1,   367,    83,   102,   109,   359,   223,   113,     1,
     354,   357,   358,   118,   358,   224,   224,   358,   243,   358,
     359,   359,    92,   121,   223,    95,   113,   359,   359,   359,
     359,   359,   359,   359,   359,   359,   359,   359,   359,   359,
     359,   359,   359,   359,   359,     1,   383,     1,   271,   380,
     232,   223,     1,   223,   317,   352,   383,   341,   224,   224,
     325,   326,     1,   322,   323,   328,     1,   105,   327,   348,
     119,   323,     1,    48,    66,   353,   115,   355,   356,   379,
     224,   227,   267,   393,    41,    85,   118,   223,   317,     1,
       4,   288,   297,   298,   312,   314,   318,   321,     1,   109,
     298,   226,     1,     4,   291,   345,   148,   358,   380,   271,
     319,   320,   204,   227,   345,     1,    34,   126,   274,   274,
     291,   225,   399,   242,   380,   382,   224,   244,   235,   341,
       1,   168,   372,   354,   224,   374,    85,    99,    83,   109,
     358,   358,   324,   354,   357,   358,   222,   227,     1,   118,
     394,   395,   243,   118,   106,   359,   223,     1,   324,   354,
      95,   383,   222,   271,   380,     1,     4,   264,   265,   317,
       1,     4,   402,    57,   324,     1,   342,   354,   322,   323,
     328,     1,   348,   327,     1,   349,   350,   358,   348,   353,
     358,   105,   358,   319,     1,   379,    75,   116,     1,   321,
     397,     1,     4,   146,   301,   302,   118,   288,   225,   124,
     298,   226,     1,    33,    58,   164,   292,    89,   358,     1,
     320,   274,   393,     1,     4,   378,     1,   302,   291,   372,
     223,     1,   167,   371,   224,   358,   358,   358,   109,    99,
     224,     1,   357,   394,   395,     4,     1,    24,    30,    38,
      62,    79,    80,    94,    98,   111,   138,   147,   309,   359,
     324,   354,   224,   224,   264,   265,   223,   224,   227,   402,
     224,   227,     1,   223,   315,     1,   124,   253,   254,   342,
     354,     1,    85,   343,   344,   353,   349,   350,   358,     1,
     203,   227,   257,     1,    81,   107,   351,   353,    48,    48,
     345,   379,     1,     4,   299,    84,   321,   397,   301,   302,
     309,   309,   227,   280,   321,     4,   393,   292,   123,     1,
      36,    46,    56,   293,   393,   320,   378,   126,   302,    76,
     371,     4,   223,   372,   224,   109,   358,   357,   309,   223,
     223,   223,   223,   224,   224,   224,     1,   356,     1,   265,
       4,   315,   356,   227,   253,   253,   254,   154,   343,   344,
       1,   386,   387,   345,   257,     1,     4,   262,     1,   350,
     351,     1,   199,   259,   358,   358,   299,   223,   271,   227,
       1,    21,    27,    54,    95,   113,   118,   139,   151,   153,
     303,   304,   305,   303,    27,    54,   139,   140,   153,   281,
     282,   283,   302,   224,   223,   293,     1,   123,   294,   124,
     378,   358,     1,     4,   332,   333,   371,     6,     6,     6,
       6,   356,   224,   265,   224,   223,   202,   223,   386,   387,
       1,    25,    60,    65,    71,    72,    86,    90,    91,   227,
     388,   400,   223,   393,     1,    63,   346,   262,   350,   259,
     200,   201,   301,   303,   304,   305,   223,   379,   112,     1,
     124,   306,   306,    95,   223,     4,   152,   223,     1,   139,
     305,   112,   223,     4,   112,   223,   227,   145,   279,   402,
     294,   402,   393,   224,   332,   333,   224,   169,   348,   224,
     224,   224,   224,   356,    56,   198,     1,   255,   256,   358,
     388,   400,    71,    71,    71,     1,     4,    90,   400,     1,
     324,   386,   223,   395,   346,   119,     1,   181,   329,   224,
     358,   370,   351,   306,   154,   306,   358,   305,   118,   358,
     305,     4,   223,     4,   284,   285,   283,   223,   358,   370,
     282,   146,   227,   276,     1,   110,   295,   119,     1,   173,
     177,   178,   334,   335,   224,   115,   255,   256,   358,   224,
     227,   257,   400,     4,    90,    90,   224,   224,   354,     1,
     113,   185,   389,   354,   329,     1,     4,   330,   331,   224,
     224,   306,   307,   224,   223,   224,   305,   402,   351,   224,
     227,   402,   224,   224,     1,   277,   278,   380,   224,   295,
     165,     1,   102,   296,   354,   334,   335,     1,    17,   170,
     180,   336,   338,   358,     1,   258,   260,   261,   378,   345,
       1,   256,   351,    90,   395,   395,   224,   389,   185,   119,
       1,   124,   390,     1,    44,   347,   330,   331,   118,   227,
       1,   160,   308,   358,   224,   285,   224,   380,   227,   351,
     345,   166,   296,   358,   348,   336,   338,   358,   336,   166,
     176,     1,   171,   339,   172,   176,   258,   260,   261,   378,
     227,   345,   204,   227,   202,   256,   390,   390,   395,   378,
     390,   358,     1,    75,   391,   347,   358,   223,     1,   331,
     308,   224,   141,   278,   334,   106,   339,     1,    63,   170,
     174,   179,   340,     1,   260,   358,   378,    56,   198,   391,
     391,   390,   391,   223,   332,   331,   393,     1,   180,   337,
     338,   340,   166,   175,   260,   115,   391,   402,   224,   142,
     286,   337,   338,   172,   339,   258,   224,   143,   345,   144
};

  /* YYR1[YYN] -- Symbol number of symbol that rule YYN derives.  */
static const yytype_int16 yyr1[] =
{
       0,   229,   230,   230,   231,   231,   231,   232,   232,   232,
     232,   232,   233,   233,   233,   233,   233,   233,   233,   233,
     233,   233,   233,   234,   234,   234,   235,   235,   236,   236,
     236,   236,   237,   237,   237,   238,   238,   238,   239,   239,
     239,   240,   240,   240,   241,   241,   241,   242,   242,   242,
     242,   242,   242,   242,   243,   243,   244,   244,   245,   245,
     245,   245,   245,   245,   245,   245,   245,   245,   245,   246,
     246,   247,   247,   247,   248,   248,   248,   249,   249,   249,
     250,   250,   250,   251,   251,   251,   251,   251,   252,   252,
     252,   253,   253,   253,   254,   254,   254,   254,   254,   255,
     255,   255,   256,   256,   257,   257,   257,   258,   258,   258,
     259,   259,   259,   259,   260,   260,   261,   261,   261,   262,
     262,   263,   263,   263,   264,   264,   264,   265,   265,   265,
     266,   266,   267,   267,   268,   268,   268,   269,   269,   270,
     270,   271,   271,   272,   272,   272,   272,   273,   273,   273,
     273,   274,   274,   274,   275,   275,   275,   275,   275,   275,
     275,   275,   275,   276,   276,   277,   277,   278,   279,   279,
     280,   280,   281,   281,   282,   282,   283,   283,   283,   283,
     283,   284,   284,   285,   285,   286,   286,   287,   287,   287,
     288,   288,   288,   289,   289,   290,   290,   290,   291,   291,
     292,   292,   292,   292,   292,   293,   293,   293,   293,   294,
     294,   294,   295,   295,   295,   296,   296,   296,   297,   297,
     297,   298,   298,   298,   298,   298,   299,   299,   300,   300,
     300,   301,   301,   301,   302,   302,   302,   303,   303,   303,
     304,   304,   304,   304,   304,   305,   305,   305,   305,   305,
     305,   305,   305,   305,   305,   305,   306,   306,   306,   307,
     307,   307,   307,   307,   307,   308,   308,   308,   309,   309,
     309,   309,   309,   309,   309,   309,   309,   309,   309,   309,
     309,   309,   310,   310,   310,   310,   310,   310,   311,   311,
     311,   312,   312,   313,   313,   314,   314,   314,   315,   315,
     315,   316,   316,   316,   316,   317,   317,   317,   318,   318,
     318,   319,   319,   319,   320,   320,   321,   321,   321,   321,
     322,   322,   322,   323,   323,   323,   324,   324,   324,   325,
     325,   326,   326,   326,   326,   327,   327,   327,   328,   328,
     328,   329,   329,   330,   330,   330,   331,   331,   332,   332,
     332,   333,   333,   333,   334,   334,   334,   334,   335,   335,
     335,   335,   336,   336,   336,   337,   337,   337,   338,   338,
     338,   338,   339,   339,   339,   340,   340,   340,   340,   340,
     341,   341,   341,   342,   342,   343,   343,   343,   344,   344,
     345,   345,   345,   345,   345,   346,   346,   346,   347,   347,
     347,   348,   348,   348,   349,   349,   349,   350,   350,   351,
     351,   351,   351,   352,   352,   352,   353,   353,   353,   353,
     353,   353,   353,   354,   354,   354,   355,   355,   355,   356,
     356,   356,   357,   357,   358,   358,   358,   358,   358,   358,
     358,   359,   359,   359,   359,   359,   359,   359,   359,   359,
     359,   359,   360,   360,   361,   361,   361,   362,   362,   362,
     362,   362,   362,   363,   363,   363,   363,   363,   363,   363,
     363,   363,   363,   363,   363,   363,   363,   363,   364,   364,
     364,   365,   365,   365,   365,   365,   366,   366,   366,   366,
     366,   367,   367,   367,   368,   368,   368,   369,   369,   369,
     369,   369,   369,   369,   369,   370,   370,   370,   371,   371,
     371,   371,   372,   372,   372,   373,   373,   374,   374,   374,
     374,   374,   374,   374,   375,   375,   376,   376,   377,   377,
     378,   378,   378,   378,   378,   379,   379,   379,   379,   379,
     379,   380,   380,   381,   381,   381,   382,   382,   382,   383,
     383,   384,   384,   385,   385,   386,   386,   386,   386,   386,
     387,   387,   387,   388,   388,   388,   388,   388,   388,   388,
     389,   389,   389,   389,   390,   390,   390,   391,   391,   391,
     392,   392,   393,   393,   393,   394,   394,   395,   395,   395,
     396,   396,   396,   397,   397,   398,   398,   398,   399,   399,
     400,   400,   400,   400,   400,   400,   400,   400,   400,   400,
     400,   401,   401,   401,   402,   402,   402
};

  /* YYR2[YYN] -- Number of symbols on the right hand side of rule YYN.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     2,     2,     1,     3,     2,     2,     2,
       1,     1,     2,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     2,     3,     2,     2,     1,     2,     2,
       4,     5,     2,     1,     2,     2,     1,     2,     2,     4,
       5,     2,     2,     3,     2,     1,     3,     2,     1,     1,
       1,     1,     1,     1,     2,     1,     2,     1,     2,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     2,
       3,     2,     1,     0,     2,     3,     0,     2,     4,     2,
       2,     1,     0,     2,     2,     3,     3,     3,     2,     2,
       2,     2,     1,     0,     2,     4,     7,     8,    11,     2,
       1,     3,     2,     3,     2,     2,     0,     2,     1,     3,
       2,     2,     2,     0,     2,     3,     2,     1,     3,     2,
       1,     2,     5,     0,     2,     1,     3,     2,     1,     4,
       2,     4,     2,     1,     2,     2,     5,     2,     7,     2,
       1,     2,     1,     2,     2,     3,     2,     2,     6,     8,
       6,     2,     1,     0,     2,     8,     9,     6,     7,    12,
       7,    10,     5,     2,     0,     1,     3,     2,     2,     0,
       2,     0,     1,     3,     1,     3,     5,     4,     4,     8,
       4,     1,     3,     1,     2,     3,     0,     2,     1,     0,
       2,     1,     3,     2,    10,     2,     1,     0,     2,     1,
       2,     1,     1,     2,     0,     2,     1,     1,     2,     2,
       2,     0,     2,     3,     0,     2,     2,     0,     2,     2,
       3,     2,     1,     1,     1,     1,     2,     1,     2,     3,
       0,     2,     1,     3,     2,     3,     3,     2,     1,     0,
       2,     2,     1,     3,     4,     2,     2,     3,     5,     2,
       6,     4,     4,     4,     4,     2,     2,     3,     0,     2,
       1,     1,     1,     1,     1,     2,     1,     0,     2,     1,
       1,     1,     1,     1,     1,     1,     4,     4,     4,     1,
       4,     0,     2,     4,     4,     3,     6,     4,     2,     2,
       0,     2,     4,     2,     2,     2,     7,     6,     2,     3,
       5,     2,     1,     1,     3,     2,     3,     0,     2,     5,
       6,     2,     1,     3,     2,     3,     2,     2,     2,     6,
       2,     3,     3,     2,     1,     1,     2,     3,     5,     2,
       2,     2,     1,     1,     1,     2,     1,     0,     2,     7,
       8,     2,     2,     2,     1,     3,     2,     5,     2,     6,
       3,     2,     1,     0,     2,     3,     6,     0,     2,     1,
       1,     1,     2,     1,     2,     2,     1,     2,     2,     2,
       2,     2,     2,     2,     0,     2,     2,     2,     1,     1,
       2,     1,     0,     2,     1,     2,     1,     0,     2,     2,
       2,     2,     2,     2,     0,     2,     4,     0,     2,     2,
       0,     2,     4,     0,     2,     1,     3,     2,     3,     2,
       1,     1,     0,     2,     2,     0,     2,     2,     2,     4,
       2,     4,     0,     2,     1,     3,     2,     1,     0,     2,
       1,     3,     2,     2,     2,     1,     1,     1,     1,     1,
       1,     2,     3,     1,     1,     1,     1,     1,     1,     1,
       1,     3,     2,     6,     2,     1,     1,     2,     2,     2,
       2,     3,     4,     2,     1,     3,     3,     3,     3,     3,
       3,     3,     4,     3,     3,     3,     3,     3,     2,     3,
       3,     2,     5,     6,     5,     6,     2,     4,     6,     3,
       5,     2,     4,     5,     2,     4,     5,     2,     3,     3,
       3,     3,     3,     3,     3,     2,     5,     7,     2,     4,
       2,     0,     2,     5,     0,     2,     6,     2,     1,     1,
       1,     1,     1,     1,     2,     4,     2,     4,     2,     5,
       2,     1,     3,     1,     3,     2,     1,     1,     1,     1,
       1,     2,     1,     2,     1,     1,     2,     1,     1,     2,
       1,     2,     1,     2,     1,     2,     6,     8,     7,     7,
       2,     2,     0,     2,     1,     1,     2,     3,     3,     4,
       2,     3,     2,     0,     2,     2,     0,     2,     4,     0,
       2,     1,     2,     1,     3,     2,     2,     2,     1,     0,
       2,     1,     0,     2,     2,     2,     1,     3,     2,     3,
       2,     1,     2,     1,     2,     1,     2,     1,     1,     1,
       1,     2,     1,     0,     2,     1,     3
};


#define yyerrok         (yyerrstatus = 0)
#define yyclearin       (yychar = YYEMPTY)
#define YYEMPTY         (-2)
#define YYEOF           0

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab


#define YYRECOVERING()  (!!yyerrstatus)

#define YYBACKUP(Token, Value)                                    \
  do                                                              \
    if (yychar == YYEMPTY)                                        \
      {                                                           \
        yychar = (Token);                                         \
        yylval = (Value);                                         \
        YYPOPSTACK (yylen);                                       \
        yystate = *yyssp;                                         \
        goto yybackup;                                            \
      }                                                           \
    else                                                          \
      {                                                           \
        yyerror (&yylloc, result, scanner, YY_("syntax error: cannot back up")); \
        YYERROR;                                                  \
      }                                                           \
  while (0)

/* Error token number */
#define YYTERROR        1
#define YYERRCODE       256


/* YYLLOC_DEFAULT -- Set CURRENT to span from RHS[1] to RHS[N].
   If N is 0, then set CURRENT to the empty location which ends
   the previous symbol: RHS[0] (always defined).  */

#ifndef YYLLOC_DEFAULT
# define YYLLOC_DEFAULT(Current, Rhs, N)                                \
    do                                                                  \
      if (N)                                                            \
        {                                                               \
          (Current).first_line   = YYRHSLOC (Rhs, 1).first_line;        \
          (Current).first_column = YYRHSLOC (Rhs, 1).first_column;      \
          (Current).last_line    = YYRHSLOC (Rhs, N).last_line;         \
          (Current).last_column  = YYRHSLOC (Rhs, N).last_column;       \
        }                                                               \
      else                                                              \
        {                                                               \
          (Current).first_line   = (Current).last_line   =              \
            YYRHSLOC (Rhs, 0).last_line;                                \
          (Current).first_column = (Current).last_column =              \
            YYRHSLOC (Rhs, 0).last_column;                              \
        }                                                               \
    while (0)
#endif

#define YYRHSLOC(Rhs, K) ((Rhs)[K])


/* Enable debugging if requested.  */
#if FF_DEBUG

# ifndef YYFPRINTF
#  include <stdio.h> /* INFRINGES ON USER NAME SPACE */
#  define YYFPRINTF fprintf
# endif

# define YYDPRINTF(Args)                        \
do {                                            \
  if (yydebug)                                  \
    YYFPRINTF Args;                             \
} while (0)


/* YY_LOCATION_PRINT -- Print the location on the stream.
   This macro was not mandated originally: define only if we know
   we won't break user code: when these are the locations we know.  */

#ifndef YY_LOCATION_PRINT
# if defined FF_LTYPE_IS_TRIVIAL && FF_LTYPE_IS_TRIVIAL

/* Print *YYLOCP on YYO.  Private, do not rely on its existence. */

YY_ATTRIBUTE_UNUSED
static int
yy_location_print_ (FILE *yyo, YYLTYPE const * const yylocp)
{
  int res = 0;
  int end_col = 0 != yylocp->last_column ? yylocp->last_column - 1 : 0;
  if (0 <= yylocp->first_line)
    {
      res += YYFPRINTF (yyo, "%d", yylocp->first_line);
      if (0 <= yylocp->first_column)
        res += YYFPRINTF (yyo, ".%d", yylocp->first_column);
    }
  if (0 <= yylocp->last_line)
    {
      if (yylocp->first_line < yylocp->last_line)
        {
          res += YYFPRINTF (yyo, "-%d", yylocp->last_line);
          if (0 <= end_col)
            res += YYFPRINTF (yyo, ".%d", end_col);
        }
      else if (0 <= end_col && yylocp->first_column < end_col)
        res += YYFPRINTF (yyo, "-%d", end_col);
    }
  return res;
 }

#  define YY_LOCATION_PRINT(File, Loc)          \
  yy_location_print_ (File, &(Loc))

# else
#  define YY_LOCATION_PRINT(File, Loc) ((void) 0)
# endif
#endif


# define YY_SYMBOL_PRINT(Title, Type, Value, Location)                    \
do {                                                                      \
  if (yydebug)                                                            \
    {                                                                     \
      YYFPRINTF (stderr, "%s ", Title);                                   \
      yy_symbol_print (stderr,                                            \
                  Type, Value, Location, result, scanner); \
      YYFPRINTF (stderr, "\n");                                           \
    }                                                                     \
} while (0)


/*-----------------------------------.
| Print this symbol's value on YYO.  |
`-----------------------------------*/

static void
yy_symbol_value_print (FILE *yyo, int yytype, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, Program * result, yyscan_t scanner)
{
  FILE *yyoutput = yyo;
  YYUSE (yyoutput);
  YYUSE (yylocationp);
  YYUSE (result);
  YYUSE (scanner);
  if (!yyvaluep)
    return;
# ifdef YYPRINT
  if (yytype < YYNTOKENS)
    YYPRINT (yyo, yytoknum[yytype], *yyvaluep);
# endif
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  YYUSE (yytype);
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}


/*---------------------------.
| Print this symbol on YYO.  |
`---------------------------*/

static void
yy_symbol_print (FILE *yyo, int yytype, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, Program * result, yyscan_t scanner)
{
  YYFPRINTF (yyo, "%s %s (",
             yytype < YYNTOKENS ? "token" : "nterm", yytname[yytype]);

  YY_LOCATION_PRINT (yyo, *yylocationp);
  YYFPRINTF (yyo, ": ");
  yy_symbol_value_print (yyo, yytype, yyvaluep, yylocationp, result, scanner);
  YYFPRINTF (yyo, ")");
}

/*------------------------------------------------------------------.
| yy_stack_print -- Print the state stack from its BOTTOM up to its |
| TOP (included).                                                   |
`------------------------------------------------------------------*/

static void
yy_stack_print (yy_state_t *yybottom, yy_state_t *yytop)
{
  YYFPRINTF (stderr, "Stack now");
  for (; yybottom <= yytop; yybottom++)
    {
      int yybot = *yybottom;
      YYFPRINTF (stderr, " %d", yybot);
    }
  YYFPRINTF (stderr, "\n");
}

# define YY_STACK_PRINT(Bottom, Top)                            \
do {                                                            \
  if (yydebug)                                                  \
    yy_stack_print ((Bottom), (Top));                           \
} while (0)


/*------------------------------------------------.
| Report that the YYRULE is going to be reduced.  |
`------------------------------------------------*/

static void
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp, YYLTYPE *yylsp, int yyrule, Program * result, yyscan_t scanner)
{
  int yylno = yyrline[yyrule];
  int yynrhs = yyr2[yyrule];
  int yyi;
  YYFPRINTF (stderr, "Reducing stack by rule %d (line %d):\n",
             yyrule - 1, yylno);
  /* The symbols being reduced.  */
  for (yyi = 0; yyi < yynrhs; yyi++)
    {
      YYFPRINTF (stderr, "   $%d = ", yyi + 1);
      yy_symbol_print (stderr,
                       yystos[+yyssp[yyi + 1 - yynrhs]],
                       &yyvsp[(yyi + 1) - (yynrhs)]
                       , &(yylsp[(yyi + 1) - (yynrhs)])                       , result, scanner);
      YYFPRINTF (stderr, "\n");
    }
}

# define YY_REDUCE_PRINT(Rule)          \
do {                                    \
  if (yydebug)                          \
    yy_reduce_print (yyssp, yyvsp, yylsp, Rule, result, scanner); \
} while (0)

/* Nonzero means print parse trace.  It is left uninitialized so that
   multiple parsers can coexist.  */
int yydebug;
#else /* !FF_DEBUG */
# define YYDPRINTF(Args)
# define YY_SYMBOL_PRINT(Title, Type, Value, Location)
# define YY_STACK_PRINT(Bottom, Top)
# define YY_REDUCE_PRINT(Rule)
#endif /* !FF_DEBUG */


/* YYINITDEPTH -- initial size of the parser's stacks.  */
#ifndef YYINITDEPTH
# define YYINITDEPTH 200
#endif

/* YYMAXDEPTH -- maximum size the stacks can grow to (effective only
   if the built-in stack extension method is used).

   Do not make this value too large; the results are undefined if
   YYSTACK_ALLOC_MAXIMUM < YYSTACK_BYTES (YYMAXDEPTH)
   evaluated with infinite-precision integer arithmetic.  */

#ifndef YYMAXDEPTH
# define YYMAXDEPTH 10000
#endif


#if YYERROR_VERBOSE

# ifndef yystrlen
#  if defined __GLIBC__ && defined _STRING_H
#   define yystrlen(S) (YY_CAST (YYPTRDIFF_T, strlen (S)))
#  else
/* Return the length of YYSTR.  */
static YYPTRDIFF_T
yystrlen (const char *yystr)
{
  YYPTRDIFF_T yylen;
  for (yylen = 0; yystr[yylen]; yylen++)
    continue;
  return yylen;
}
#  endif
# endif

# ifndef yystpcpy
#  if defined __GLIBC__ && defined _STRING_H && defined _GNU_SOURCE
#   define yystpcpy stpcpy
#  else
/* Copy YYSRC to YYDEST, returning the address of the terminating '\0' in
   YYDEST.  */
static char *
yystpcpy (char *yydest, const char *yysrc)
{
  char *yyd = yydest;
  const char *yys = yysrc;

  while ((*yyd++ = *yys++) != '\0')
    continue;

  return yyd - 1;
}
#  endif
# endif

# ifndef yytnamerr
/* Copy to YYRES the contents of YYSTR after stripping away unnecessary
   quotes and backslashes, so that it's suitable for yyerror.  The
   heuristic is that double-quoting is unnecessary unless the string
   contains an apostrophe, a comma, or backslash (other than
   backslash-backslash).  YYSTR is taken from yytname.  If YYRES is
   null, do not copy; instead, return the length of what the result
   would have been.  */
static YYPTRDIFF_T
yytnamerr (char *yyres, const char *yystr)
{
  if (*yystr == '"')
    {
      YYPTRDIFF_T yyn = 0;
      char const *yyp = yystr;

      for (;;)
        switch (*++yyp)
          {
          case '\'':
          case ',':
            goto do_not_strip_quotes;

          case '\\':
            if (*++yyp != '\\')
              goto do_not_strip_quotes;
            else
              goto append;

          append:
          default:
            if (yyres)
              yyres[yyn] = *yyp;
            yyn++;
            break;

          case '"':
            if (yyres)
              yyres[yyn] = '\0';
            return yyn;
          }
    do_not_strip_quotes: ;
    }

  if (yyres)
    return yystpcpy (yyres, yystr) - yyres;
  else
    return yystrlen (yystr);
}
# endif

/* Copy into *YYMSG, which is of size *YYMSG_ALLOC, an error message
   about the unexpected token YYTOKEN for the state stack whose top is
   YYSSP.

   Return 0 if *YYMSG was successfully written.  Return 1 if *YYMSG is
   not large enough to hold the message.  In that case, also set
   *YYMSG_ALLOC to the required number of bytes.  Return 2 if the
   required number of bytes is too large to store.  */
static int
yysyntax_error (YYPTRDIFF_T *yymsg_alloc, char **yymsg,
                yy_state_t *yyssp, int yytoken)
{
  enum { YYERROR_VERBOSE_ARGS_MAXIMUM = 5 };
  /* Internationalized format string. */
  const char *yyformat = YY_NULLPTR;
  /* Arguments of yyformat: reported tokens (one for the "unexpected",
     one per "expected"). */
  char const *yyarg[YYERROR_VERBOSE_ARGS_MAXIMUM];
  /* Actual size of YYARG. */
  int yycount = 0;
  /* Cumulated lengths of YYARG.  */
  YYPTRDIFF_T yysize = 0;

  /* There are many possibilities here to consider:
     - If this state is a consistent state with a default action, then
       the only way this function was invoked is if the default action
       is an error action.  In that case, don't check for expected
       tokens because there are none.
     - The only way there can be no lookahead present (in yychar) is if
       this state is a consistent state with a default action.  Thus,
       detecting the absence of a lookahead is sufficient to determine
       that there is no unexpected or expected token to report.  In that
       case, just report a simple "syntax error".
     - Don't assume there isn't a lookahead just because this state is a
       consistent state with a default action.  There might have been a
       previous inconsistent state, consistent state with a non-default
       action, or user semantic action that manipulated yychar.
     - Of course, the expected token list depends on states to have
       correct lookahead information, and it depends on the parser not
       to perform extra reductions after fetching a lookahead from the
       scanner and before detecting a syntax error.  Thus, state merging
       (from LALR or IELR) and default reductions corrupt the expected
       token list.  However, the list is correct for canonical LR with
       one exception: it will still contain any token that will not be
       accepted due to an error action in a later state.
  */
  if (yytoken != YYEMPTY)
    {
      int yyn = yypact[+*yyssp];
      YYPTRDIFF_T yysize0 = yytnamerr (YY_NULLPTR, yytname[yytoken]);
      yysize = yysize0;
      yyarg[yycount++] = yytname[yytoken];
      if (!yypact_value_is_default (yyn))
        {
          /* Start YYX at -YYN if negative to avoid negative indexes in
             YYCHECK.  In other words, skip the first -YYN actions for
             this state because they are default actions.  */
          int yyxbegin = yyn < 0 ? -yyn : 0;
          /* Stay within bounds of both yycheck and yytname.  */
          int yychecklim = YYLAST - yyn + 1;
          int yyxend = yychecklim < YYNTOKENS ? yychecklim : YYNTOKENS;
          int yyx;

          for (yyx = yyxbegin; yyx < yyxend; ++yyx)
            if (yycheck[yyx + yyn] == yyx && yyx != YYTERROR
                && !yytable_value_is_error (yytable[yyx + yyn]))
              {
                if (yycount == YYERROR_VERBOSE_ARGS_MAXIMUM)
                  {
                    yycount = 1;
                    yysize = yysize0;
                    break;
                  }
                yyarg[yycount++] = yytname[yyx];
                {
                  YYPTRDIFF_T yysize1
                    = yysize + yytnamerr (YY_NULLPTR, yytname[yyx]);
                  if (yysize <= yysize1 && yysize1 <= YYSTACK_ALLOC_MAXIMUM)
                    yysize = yysize1;
                  else
                    return 2;
                }
              }
        }
    }

  switch (yycount)
    {
# define YYCASE_(N, S)                      \
      case N:                               \
        yyformat = S;                       \
      break
    default: /* Avoid compiler warnings. */
      YYCASE_(0, YY_("syntax error"));
      YYCASE_(1, YY_("syntax error, unexpected %s"));
      YYCASE_(2, YY_("syntax error, unexpected %s, expecting %s"));
      YYCASE_(3, YY_("syntax error, unexpected %s, expecting %s or %s"));
      YYCASE_(4, YY_("syntax error, unexpected %s, expecting %s or %s or %s"));
      YYCASE_(5, YY_("syntax error, unexpected %s, expecting %s or %s or %s or %s"));
# undef YYCASE_
    }

  {
    /* Don't count the "%s"s in the final size, but reserve room for
       the terminator.  */
    YYPTRDIFF_T yysize1 = yysize + (yystrlen (yyformat) - 2 * yycount) + 1;
    if (yysize <= yysize1 && yysize1 <= YYSTACK_ALLOC_MAXIMUM)
      yysize = yysize1;
    else
      return 2;
  }

  if (*yymsg_alloc < yysize)
    {
      *yymsg_alloc = 2 * yysize;
      if (! (yysize <= *yymsg_alloc
             && *yymsg_alloc <= YYSTACK_ALLOC_MAXIMUM))
        *yymsg_alloc = YYSTACK_ALLOC_MAXIMUM;
      return 1;
    }

  /* Avoid sprintf, as that infringes on the user's name space.
     Don't have undefined behavior even if the translation
     produced a string with the wrong number of "%s"s.  */
  {
    char *yyp = *yymsg;
    int yyi = 0;
    while ((*yyp = *yyformat) != '\0')
      if (*yyp == '%' && yyformat[1] == 's' && yyi < yycount)
        {
          yyp += yytnamerr (yyp, yyarg[yyi++]);
          yyformat += 2;
        }
      else
        {
          ++yyp;
          ++yyformat;
        }
  }
  return 0;
}
#endif /* YYERROR_VERBOSE */

/*-----------------------------------------------.
| Release the memory associated to this symbol.  |
`-----------------------------------------------*/

static void
yydestruct (const char *yymsg, int yytype, YYSTYPE *yyvaluep, YYLTYPE *yylocationp, Program * result, yyscan_t scanner)
{
  YYUSE (yyvaluep);
  YYUSE (yylocationp);
  YYUSE (result);
  YYUSE (scanner);
  if (!yymsg)
    yymsg = "Deleting";
  YY_SYMBOL_PRINT (yymsg, yytype, yyvaluep, yylocationp);

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  switch (yytype)
    {
    case 3: /* STRING  */
#line 500 "bison_parser.y"
            { free( (((*yyvaluep).sval)) ); }
#line 3169 "bison_parser.cpp"
        break;

    case 4: /* IDENTIFIER  */
#line 500 "bison_parser.y"
            { free( (((*yyvaluep).sval)) ); }
#line 3175 "bison_parser.cpp"
        break;

    case 5: /* FLOATVAL  */
#line 499 "bison_parser.y"
            { }
#line 3181 "bison_parser.cpp"
        break;

    case 6: /* INTVAL  */
#line 499 "bison_parser.y"
            { }
#line 3187 "bison_parser.cpp"
        break;

    case 230: /* input  */
#line 499 "bison_parser.y"
            { }
#line 3193 "bison_parser.cpp"
        break;

    case 231: /* statement_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).statement_list_t)!=NULL)((*yyvaluep).statement_list_t)->deep_delete(); }
#line 3199 "bison_parser.cpp"
        break;

    case 232: /* statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).statement_t)!=NULL)((*yyvaluep).statement_t)->deep_delete(); }
#line 3205 "bison_parser.cpp"
        break;

    case 233: /* cmd  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_t)!=NULL)((*yyvaluep).cmd_t)->deep_delete(); }
#line 3211 "bison_parser.cpp"
        break;

    case 234: /* cmd_release  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_release_t)!=NULL)((*yyvaluep).cmd_release_t)->deep_delete(); }
#line 3217 "bison_parser.cpp"
        break;

    case 235: /* savepoint_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).savepoint_name_t)!=NULL)((*yyvaluep).savepoint_name_t)->deep_delete(); }
#line 3223 "bison_parser.cpp"
        break;

    case 236: /* cmd_pragma  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_pragma_t)!=NULL)((*yyvaluep).cmd_pragma_t)->deep_delete(); }
#line 3229 "bison_parser.cpp"
        break;

    case 237: /* cmd_reindex  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_reindex_t)!=NULL)((*yyvaluep).cmd_reindex_t)->deep_delete(); }
#line 3235 "bison_parser.cpp"
        break;

    case 238: /* cmd_analyze  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_analyze_t)!=NULL)((*yyvaluep).cmd_analyze_t)->deep_delete(); }
#line 3241 "bison_parser.cpp"
        break;

    case 239: /* cmd_attach  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_attach_t)!=NULL)((*yyvaluep).cmd_attach_t)->deep_delete(); }
#line 3247 "bison_parser.cpp"
        break;

    case 240: /* cmd_detach  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_detach_t)!=NULL)((*yyvaluep).cmd_detach_t)->deep_delete(); }
#line 3253 "bison_parser.cpp"
        break;

    case 241: /* pragma_key  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_key_t)!=NULL)((*yyvaluep).pragma_key_t)->deep_delete(); }
#line 3259 "bison_parser.cpp"
        break;

    case 242: /* pragma_value  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_value_t)!=NULL)((*yyvaluep).pragma_value_t)->deep_delete(); }
#line 3265 "bison_parser.cpp"
        break;

    case 243: /* schema_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).schema_name_t)!=NULL)((*yyvaluep).schema_name_t)->deep_delete(); }
#line 3271 "bison_parser.cpp"
        break;

    case 244: /* pragma_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_name_t)!=NULL)((*yyvaluep).pragma_name_t)->deep_delete(); }
#line 3277 "bison_parser.cpp"
        break;

    case 245: /* preparable_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).preparable_statement_t)!=NULL)((*yyvaluep).preparable_statement_t)->deep_delete(); }
#line 3283 "bison_parser.cpp"
        break;

    case 246: /* rollback_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).rollback_statement_t)!=NULL)((*yyvaluep).rollback_statement_t)->deep_delete(); }
#line 3289 "bison_parser.cpp"
        break;

    case 247: /* opt_transaction  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_transaction_t)!=NULL)((*yyvaluep).opt_transaction_t)->deep_delete(); }
#line 3295 "bison_parser.cpp"
        break;

    case 248: /* opt_to_savepoint  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_to_savepoint_t)!=NULL)((*yyvaluep).opt_to_savepoint_t)->deep_delete(); }
#line 3301 "bison_parser.cpp"
        break;

    case 249: /* vacuum_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).vacuum_statement_t)!=NULL)((*yyvaluep).vacuum_statement_t)->deep_delete(); }
#line 3307 "bison_parser.cpp"
        break;

    case 250: /* opt_schema_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_schema_name_t)!=NULL)((*yyvaluep).opt_schema_name_t)->deep_delete(); }
#line 3313 "bison_parser.cpp"
        break;

    case 251: /* begin_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).begin_statement_t)!=NULL)((*yyvaluep).begin_statement_t)->deep_delete(); }
#line 3319 "bison_parser.cpp"
        break;

    case 252: /* commit_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).commit_statement_t)!=NULL)((*yyvaluep).commit_statement_t)->deep_delete(); }
#line 3325 "bison_parser.cpp"
        break;

    case 253: /* opt_upsert_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_upsert_clause_t)!=NULL)((*yyvaluep).opt_upsert_clause_t)->deep_delete(); }
#line 3331 "bison_parser.cpp"
        break;

    case 254: /* upsert_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).upsert_clause_t)!=NULL)((*yyvaluep).upsert_clause_t)->deep_delete(); }
#line 3337 "bison_parser.cpp"
        break;

    case 255: /* indexed_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).indexed_column_list_t)!=NULL)((*yyvaluep).indexed_column_list_t)->deep_delete(); }
#line 3343 "bison_parser.cpp"
        break;

    case 256: /* indexed_column  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).indexed_column_t)!=NULL)((*yyvaluep).indexed_column_t)->deep_delete(); }
#line 3349 "bison_parser.cpp"
        break;

    case 257: /* opt_collate  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_collate_t)!=NULL)((*yyvaluep).opt_collate_t)->deep_delete(); }
#line 3355 "bison_parser.cpp"
        break;

    case 258: /* assign_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).assign_list_t)!=NULL)((*yyvaluep).assign_list_t)->deep_delete(); }
#line 3361 "bison_parser.cpp"
        break;

    case 259: /* opt_null  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_null_t)!=NULL)((*yyvaluep).opt_null_t)->deep_delete(); }
#line 3367 "bison_parser.cpp"
        break;

    case 260: /* assign_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).assign_clause_t)!=NULL)((*yyvaluep).assign_clause_t)->deep_delete(); }
#line 3373 "bison_parser.cpp"
        break;

    case 261: /* column_name_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_name_list_t)!=NULL)((*yyvaluep).column_name_list_t)->deep_delete(); }
#line 3379 "bison_parser.cpp"
        break;

    case 262: /* collation_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).collation_name_t)!=NULL)((*yyvaluep).collation_name_t)->deep_delete(); }
#line 3385 "bison_parser.cpp"
        break;

    case 263: /* opt_hints  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).optional_hints_t)!=NULL)((*yyvaluep).optional_hints_t)->deep_delete(); }
#line 3391 "bison_parser.cpp"
        break;

    case 264: /* hint_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).hint_list_t)!=NULL)((*yyvaluep).hint_list_t)->deep_delete(); }
#line 3397 "bison_parser.cpp"
        break;

    case 265: /* hint  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).hint_t)!=NULL)((*yyvaluep).hint_t)->deep_delete(); }
#line 3403 "bison_parser.cpp"
        break;

    case 266: /* prepare_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).prepare_statement_t)!=NULL)((*yyvaluep).prepare_statement_t)->deep_delete(); }
#line 3409 "bison_parser.cpp"
        break;

    case 267: /* prepare_target_query  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).prepare_target_query_t)!=NULL)((*yyvaluep).prepare_target_query_t)->deep_delete(); }
#line 3415 "bison_parser.cpp"
        break;

    case 268: /* execute_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).execute_statement_t)!=NULL)((*yyvaluep).execute_statement_t)->deep_delete(); }
#line 3421 "bison_parser.cpp"
        break;

    case 269: /* import_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).import_statement_t)!=NULL)((*yyvaluep).import_statement_t)->deep_delete(); }
#line 3427 "bison_parser.cpp"
        break;

    case 270: /* import_file_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).import_file_type_t)!=NULL)((*yyvaluep).import_file_type_t)->deep_delete(); }
#line 3433 "bison_parser.cpp"
        break;

    case 271: /* file_path  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).file_path_t)!=NULL)((*yyvaluep).file_path_t)->deep_delete(); }
#line 3439 "bison_parser.cpp"
        break;

    case 272: /* show_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).show_statement_t)!=NULL)((*yyvaluep).show_statement_t)->deep_delete(); }
#line 3445 "bison_parser.cpp"
        break;

    case 273: /* alter_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).alter_statement_t)!=NULL)((*yyvaluep).alter_statement_t)->deep_delete(); }
#line 3451 "bison_parser.cpp"
        break;

    case 274: /* opt_column  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_t)!=NULL)((*yyvaluep).opt_column_t)->deep_delete(); }
#line 3457 "bison_parser.cpp"
        break;

    case 275: /* create_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).create_statement_t)!=NULL)((*yyvaluep).create_statement_t)->deep_delete(); }
#line 3463 "bison_parser.cpp"
        break;

    case 287: /* opt_unique  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_unique_t)!=NULL)((*yyvaluep).opt_unique_t)->deep_delete(); }
#line 3469 "bison_parser.cpp"
        break;

    case 288: /* index_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).index_name_t)!=NULL)((*yyvaluep).index_name_t)->deep_delete(); }
#line 3475 "bison_parser.cpp"
        break;

    case 289: /* trigger_declare  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_declare_t)!=NULL)((*yyvaluep).trigger_declare_t)->deep_delete(); }
#line 3481 "bison_parser.cpp"
        break;

    case 290: /* opt_tmp  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_tmp_t)!=NULL)((*yyvaluep).opt_tmp_t)->deep_delete(); }
#line 3487 "bison_parser.cpp"
        break;

    case 291: /* trigger_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_name_t)!=NULL)((*yyvaluep).trigger_name_t)->deep_delete(); }
#line 3493 "bison_parser.cpp"
        break;

    case 292: /* opt_trigger_time  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_trigger_time_t)!=NULL)((*yyvaluep).opt_trigger_time_t)->deep_delete(); }
#line 3499 "bison_parser.cpp"
        break;

    case 293: /* trigger_event  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_event_t)!=NULL)((*yyvaluep).trigger_event_t)->deep_delete(); }
#line 3505 "bison_parser.cpp"
        break;

    case 294: /* opt_of_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_of_column_list_t)!=NULL)((*yyvaluep).opt_of_column_list_t)->deep_delete(); }
#line 3511 "bison_parser.cpp"
        break;

    case 295: /* opt_for_each  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_for_each_t)!=NULL)((*yyvaluep).opt_for_each_t)->deep_delete(); }
#line 3517 "bison_parser.cpp"
        break;

    case 296: /* opt_when  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_when_t)!=NULL)((*yyvaluep).opt_when_t)->deep_delete(); }
#line 3523 "bison_parser.cpp"
        break;

    case 297: /* trigger_cmd_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_cmd_list_t)!=NULL)((*yyvaluep).trigger_cmd_list_t)->deep_delete(); }
#line 3529 "bison_parser.cpp"
        break;

    case 298: /* trigger_cmd  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_cmd_t)!=NULL)((*yyvaluep).trigger_cmd_t)->deep_delete(); }
#line 3535 "bison_parser.cpp"
        break;

    case 299: /* module_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).module_name_t)!=NULL)((*yyvaluep).module_name_t)->deep_delete(); }
#line 3541 "bison_parser.cpp"
        break;

    case 300: /* opt_not_exists  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_not_exists_t)!=NULL)((*yyvaluep).opt_not_exists_t)->deep_delete(); }
#line 3547 "bison_parser.cpp"
        break;

    case 301: /* column_def_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_def_comma_list_t)!=NULL)((*yyvaluep).column_def_comma_list_t)->deep_delete(); }
#line 3553 "bison_parser.cpp"
        break;

    case 302: /* column_def  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_def_t)!=NULL)((*yyvaluep).column_def_t)->deep_delete(); }
#line 3559 "bison_parser.cpp"
        break;

    case 303: /* opt_column_arglist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_arglist_t)!=NULL)((*yyvaluep).opt_column_arglist_t)->deep_delete(); }
#line 3565 "bison_parser.cpp"
        break;

    case 304: /* column_arglist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_arglist_t)!=NULL)((*yyvaluep).column_arglist_t)->deep_delete(); }
#line 3571 "bison_parser.cpp"
        break;

    case 305: /* column_arg  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_arg_t)!=NULL)((*yyvaluep).column_arg_t)->deep_delete(); }
#line 3577 "bison_parser.cpp"
        break;

    case 306: /* opt_on_conflict  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_on_conflict_t)!=NULL)((*yyvaluep).opt_on_conflict_t)->deep_delete(); }
#line 3583 "bison_parser.cpp"
        break;

    case 307: /* resolve_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).resolve_type_t)!=NULL)((*yyvaluep).resolve_type_t)->deep_delete(); }
#line 3589 "bison_parser.cpp"
        break;

    case 308: /* opt_autoinc  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_autoinc_t)!=NULL)((*yyvaluep).opt_autoinc_t)->deep_delete(); }
#line 3595 "bison_parser.cpp"
        break;

    case 309: /* column_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_type_t)!=NULL)((*yyvaluep).column_type_t)->deep_delete(); }
#line 3601 "bison_parser.cpp"
        break;

    case 310: /* drop_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).drop_statement_t)!=NULL)((*yyvaluep).drop_statement_t)->deep_delete(); }
#line 3607 "bison_parser.cpp"
        break;

    case 311: /* opt_exists  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_exists_t)!=NULL)((*yyvaluep).opt_exists_t)->deep_delete(); }
#line 3613 "bison_parser.cpp"
        break;

    case 312: /* delete_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); }
#line 3619 "bison_parser.cpp"
        break;

    case 313: /* truncate_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); }
#line 3625 "bison_parser.cpp"
        break;

    case 314: /* insert_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).insert_statement_t)!=NULL)((*yyvaluep).insert_statement_t)->deep_delete(); }
#line 3631 "bison_parser.cpp"
        break;

    case 315: /* super_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).super_list_t)!=NULL)((*yyvaluep).super_list_t)->deep_delete(); }
#line 3637 "bison_parser.cpp"
        break;

    case 316: /* insert_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).insert_type_t)!=NULL)((*yyvaluep).insert_type_t)->deep_delete(); }
#line 3643 "bison_parser.cpp"
        break;

    case 317: /* opt_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_list_t)!=NULL)((*yyvaluep).opt_column_list_t)->deep_delete(); }
#line 3649 "bison_parser.cpp"
        break;

    case 318: /* update_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_statement_t)!=NULL)((*yyvaluep).update_statement_t)->deep_delete(); }
#line 3655 "bison_parser.cpp"
        break;

    case 319: /* update_clause_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_clause_commalist_t)!=NULL)((*yyvaluep).update_clause_commalist_t)->deep_delete(); }
#line 3661 "bison_parser.cpp"
        break;

    case 320: /* update_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_clause_t)!=NULL)((*yyvaluep).update_clause_t)->deep_delete(); }
#line 3667 "bison_parser.cpp"
        break;

    case 321: /* select_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_statement_t)!=NULL)((*yyvaluep).select_statement_t)->deep_delete(); }
#line 3673 "bison_parser.cpp"
        break;

    case 322: /* select_with_paren  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_with_paren_t)!=NULL)((*yyvaluep).select_with_paren_t)->deep_delete(); }
#line 3679 "bison_parser.cpp"
        break;

    case 323: /* select_paren_or_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_paren_or_clause_t)!=NULL)((*yyvaluep).select_paren_or_clause_t)->deep_delete(); }
#line 3685 "bison_parser.cpp"
        break;

    case 324: /* select_no_paren  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_no_paren_t)!=NULL)((*yyvaluep).select_no_paren_t)->deep_delete(); }
#line 3691 "bison_parser.cpp"
        break;

    case 325: /* set_operator  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).set_operator_t)!=NULL)((*yyvaluep).set_operator_t)->deep_delete(); }
#line 3697 "bison_parser.cpp"
        break;

    case 326: /* set_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).set_type_t)!=NULL)((*yyvaluep).set_type_t)->deep_delete(); }
#line 3703 "bison_parser.cpp"
        break;

    case 327: /* opt_all  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_all_t)!=NULL)((*yyvaluep).opt_all_t)->deep_delete(); }
#line 3709 "bison_parser.cpp"
        break;

    case 328: /* select_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_clause_t)!=NULL)((*yyvaluep).select_clause_t)->deep_delete(); }
#line 3715 "bison_parser.cpp"
        break;

    case 329: /* window_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_clause_t)!=NULL)((*yyvaluep).window_clause_t)->deep_delete(); }
#line 3721 "bison_parser.cpp"
        break;

    case 330: /* windowdefn_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_defn_list_t)!=NULL)((*yyvaluep).window_defn_list_t)->deep_delete(); }
#line 3727 "bison_parser.cpp"
        break;

    case 331: /* windowdefn  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_defn_t)!=NULL)((*yyvaluep).window_defn_t)->deep_delete(); }
#line 3733 "bison_parser.cpp"
        break;

    case 332: /* window  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_t)!=NULL)((*yyvaluep).window_t)->deep_delete(); }
#line 3739 "bison_parser.cpp"
        break;

    case 333: /* opt_base_window_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_base_window_name_t)!=NULL)((*yyvaluep).opt_base_window_name_t)->deep_delete(); }
#line 3745 "bison_parser.cpp"
        break;

    case 334: /* opt_frame  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_frame_t)!=NULL)((*yyvaluep).opt_frame_t)->deep_delete(); }
#line 3751 "bison_parser.cpp"
        break;

    case 335: /* range_or_rows  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).range_or_rows_t)!=NULL)((*yyvaluep).range_or_rows_t)->deep_delete(); }
#line 3757 "bison_parser.cpp"
        break;

    case 336: /* frame_bound_s  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_s_t)!=NULL)((*yyvaluep).frame_bound_s_t)->deep_delete(); }
#line 3763 "bison_parser.cpp"
        break;

    case 337: /* frame_bound_e  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_e_t)!=NULL)((*yyvaluep).frame_bound_e_t)->deep_delete(); }
#line 3769 "bison_parser.cpp"
        break;

    case 338: /* frame_bound  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_t)!=NULL)((*yyvaluep).frame_bound_t)->deep_delete(); }
#line 3775 "bison_parser.cpp"
        break;

    case 339: /* opt_frame_exclude  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_frame_exclude_t)!=NULL)((*yyvaluep).opt_frame_exclude_t)->deep_delete(); }
#line 3781 "bison_parser.cpp"
        break;

    case 340: /* frame_exclude  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_exclude_t)!=NULL)((*yyvaluep).frame_exclude_t)->deep_delete(); }
#line 3787 "bison_parser.cpp"
        break;

    case 341: /* opt_distinct  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_distinct_t)!=NULL)((*yyvaluep).opt_distinct_t)->deep_delete(); }
#line 3793 "bison_parser.cpp"
        break;

    case 342: /* select_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_list_t)!=NULL)((*yyvaluep).select_list_t)->deep_delete(); }
#line 3799 "bison_parser.cpp"
        break;

    case 343: /* opt_from_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_from_clause_t)!=NULL)((*yyvaluep).opt_from_clause_t)->deep_delete(); }
#line 3805 "bison_parser.cpp"
        break;

    case 344: /* from_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).from_clause_t)!=NULL)((*yyvaluep).from_clause_t)->deep_delete(); }
#line 3811 "bison_parser.cpp"
        break;

    case 345: /* opt_where  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_where_t)!=NULL)((*yyvaluep).opt_where_t)->deep_delete(); }
#line 3817 "bison_parser.cpp"
        break;

    case 346: /* opt_group  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_group_t)!=NULL)((*yyvaluep).opt_group_t)->deep_delete(); }
#line 3823 "bison_parser.cpp"
        break;

    case 347: /* opt_having  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_having_t)!=NULL)((*yyvaluep).opt_having_t)->deep_delete(); }
#line 3829 "bison_parser.cpp"
        break;

    case 348: /* opt_order  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_order_t)!=NULL)((*yyvaluep).opt_order_t)->deep_delete(); }
#line 3835 "bison_parser.cpp"
        break;

    case 349: /* order_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).order_list_t)!=NULL)((*yyvaluep).order_list_t)->deep_delete(); }
#line 3841 "bison_parser.cpp"
        break;

    case 350: /* order_desc  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).order_desc_t)!=NULL)((*yyvaluep).order_desc_t)->deep_delete(); }
#line 3847 "bison_parser.cpp"
        break;

    case 351: /* opt_order_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_order_type_t)!=NULL)((*yyvaluep).opt_order_type_t)->deep_delete(); }
#line 3853 "bison_parser.cpp"
        break;

    case 352: /* opt_top  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_top_t)!=NULL)((*yyvaluep).opt_top_t)->deep_delete(); }
#line 3859 "bison_parser.cpp"
        break;

    case 353: /* opt_limit  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_limit_t)!=NULL)((*yyvaluep).opt_limit_t)->deep_delete(); }
#line 3865 "bison_parser.cpp"
        break;

    case 354: /* expr_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_list_t)!=NULL)((*yyvaluep).expr_list_t)->deep_delete(); }
#line 3871 "bison_parser.cpp"
        break;

    case 355: /* opt_literal_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_literal_list_t)!=NULL)((*yyvaluep).opt_literal_list_t)->deep_delete(); }
#line 3877 "bison_parser.cpp"
        break;

    case 356: /* literal_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).literal_list_t)!=NULL)((*yyvaluep).literal_list_t)->deep_delete(); }
#line 3883 "bison_parser.cpp"
        break;

    case 357: /* expr_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_alias_t)!=NULL)((*yyvaluep).expr_alias_t)->deep_delete(); }
#line 3889 "bison_parser.cpp"
        break;

    case 358: /* expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_t)!=NULL)((*yyvaluep).expr_t)->deep_delete(); }
#line 3895 "bison_parser.cpp"
        break;

    case 359: /* operand  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).operand_t)!=NULL)((*yyvaluep).operand_t)->deep_delete(); }
#line 3901 "bison_parser.cpp"
        break;

    case 360: /* cast_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cast_expr_t)!=NULL)((*yyvaluep).cast_expr_t)->deep_delete(); }
#line 3907 "bison_parser.cpp"
        break;

    case 361: /* scalar_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).scalar_expr_t)!=NULL)((*yyvaluep).scalar_expr_t)->deep_delete(); }
#line 3913 "bison_parser.cpp"
        break;

    case 362: /* unary_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).unary_expr_t)!=NULL)((*yyvaluep).unary_expr_t)->deep_delete(); }
#line 3919 "bison_parser.cpp"
        break;

    case 363: /* binary_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).binary_expr_t)!=NULL)((*yyvaluep).binary_expr_t)->deep_delete(); }
#line 3925 "bison_parser.cpp"
        break;

    case 364: /* logic_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).logic_expr_t)!=NULL)((*yyvaluep).logic_expr_t)->deep_delete(); }
#line 3931 "bison_parser.cpp"
        break;

    case 365: /* in_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).in_expr_t)!=NULL)((*yyvaluep).in_expr_t)->deep_delete(); }
#line 3937 "bison_parser.cpp"
        break;

    case 366: /* case_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).case_expr_t)!=NULL)((*yyvaluep).case_expr_t)->deep_delete(); }
#line 3943 "bison_parser.cpp"
        break;

    case 367: /* case_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).case_list_t)!=NULL)((*yyvaluep).case_list_t)->deep_delete(); }
#line 3949 "bison_parser.cpp"
        break;

    case 368: /* exists_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).exists_expr_t)!=NULL)((*yyvaluep).exists_expr_t)->deep_delete(); }
#line 3955 "bison_parser.cpp"
        break;

    case 369: /* comp_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).comp_expr_t)!=NULL)((*yyvaluep).comp_expr_t)->deep_delete(); }
#line 3961 "bison_parser.cpp"
        break;

    case 370: /* function_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).function_expr_t)!=NULL)((*yyvaluep).function_expr_t)->deep_delete(); }
#line 3967 "bison_parser.cpp"
        break;

    case 371: /* opt_over_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_over_clause_t)!=NULL)((*yyvaluep).opt_over_clause_t)->deep_delete(); }
#line 3973 "bison_parser.cpp"
        break;

    case 372: /* opt_filter_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_filter_clause_t)!=NULL)((*yyvaluep).opt_filter_clause_t)->deep_delete(); }
#line 3979 "bison_parser.cpp"
        break;

    case 373: /* extract_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).extract_expr_t)!=NULL)((*yyvaluep).extract_expr_t)->deep_delete(); }
#line 3985 "bison_parser.cpp"
        break;

    case 374: /* datetime_field  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).datetime_field_t)!=NULL)((*yyvaluep).datetime_field_t)->deep_delete(); }
#line 3991 "bison_parser.cpp"
        break;

    case 375: /* array_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).array_expr_t)!=NULL)((*yyvaluep).array_expr_t)->deep_delete(); }
#line 3997 "bison_parser.cpp"
        break;

    case 376: /* array_index  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).array_index_t)!=NULL)((*yyvaluep).array_index_t)->deep_delete(); }
#line 4003 "bison_parser.cpp"
        break;

    case 377: /* between_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).between_expr_t)!=NULL)((*yyvaluep).between_expr_t)->deep_delete(); }
#line 4009 "bison_parser.cpp"
        break;

    case 378: /* column_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_name_t)!=NULL)((*yyvaluep).column_name_t)->deep_delete(); }
#line 4015 "bison_parser.cpp"
        break;

    case 379: /* literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).literal_t)!=NULL)((*yyvaluep).literal_t)->deep_delete(); }
#line 4021 "bison_parser.cpp"
        break;

    case 380: /* string_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).string_literal_t)!=NULL)((*yyvaluep).string_literal_t)->deep_delete(); }
#line 4027 "bison_parser.cpp"
        break;

    case 381: /* bool_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).bool_literal_t)!=NULL)((*yyvaluep).bool_literal_t)->deep_delete(); }
#line 4033 "bison_parser.cpp"
        break;

    case 382: /* num_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).num_literal_t)!=NULL)((*yyvaluep).num_literal_t)->deep_delete(); }
#line 4039 "bison_parser.cpp"
        break;

    case 383: /* int_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).int_literal_t)!=NULL)((*yyvaluep).int_literal_t)->deep_delete(); }
#line 4045 "bison_parser.cpp"
        break;

    case 384: /* null_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).null_literal_t)!=NULL)((*yyvaluep).null_literal_t)->deep_delete(); }
#line 4051 "bison_parser.cpp"
        break;

    case 385: /* param_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).param_expr_t)!=NULL)((*yyvaluep).param_expr_t)->deep_delete(); }
#line 4057 "bison_parser.cpp"
        break;

    case 386: /* table_ref  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_ref_t)!=NULL)((*yyvaluep).table_ref_t)->deep_delete(); }
#line 4063 "bison_parser.cpp"
        break;

    case 387: /* table_prefix  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_prefix_t)!=NULL)((*yyvaluep).table_prefix_t)->deep_delete(); }
#line 4069 "bison_parser.cpp"
        break;

    case 388: /* join_op  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).join_op_t)!=NULL)((*yyvaluep).join_op_t)->deep_delete(); }
#line 4075 "bison_parser.cpp"
        break;

    case 389: /* opt_index  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_index_t)!=NULL)((*yyvaluep).opt_index_t)->deep_delete(); }
#line 4081 "bison_parser.cpp"
        break;

    case 390: /* opt_on  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_on_t)!=NULL)((*yyvaluep).opt_on_t)->deep_delete(); }
#line 4087 "bison_parser.cpp"
        break;

    case 391: /* opt_using  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_using_t)!=NULL)((*yyvaluep).opt_using_t)->deep_delete(); }
#line 4093 "bison_parser.cpp"
        break;

    case 392: /* table_ref_name_no_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_ref_name_no_alias_t)!=NULL)((*yyvaluep).table_ref_name_no_alias_t)->deep_delete(); }
#line 4099 "bison_parser.cpp"
        break;

    case 393: /* table_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_name_t)!=NULL)((*yyvaluep).table_name_t)->deep_delete(); }
#line 4105 "bison_parser.cpp"
        break;

    case 394: /* alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).alias_t)!=NULL)((*yyvaluep).alias_t)->deep_delete(); }
#line 4111 "bison_parser.cpp"
        break;

    case 395: /* opt_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_alias_t)!=NULL)((*yyvaluep).opt_alias_t)->deep_delete(); }
#line 4117 "bison_parser.cpp"
        break;

    case 396: /* opt_with_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_with_clause_t)!=NULL)((*yyvaluep).opt_with_clause_t)->deep_delete(); }
#line 4123 "bison_parser.cpp"
        break;

    case 397: /* with_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_clause_t)!=NULL)((*yyvaluep).with_clause_t)->deep_delete(); }
#line 4129 "bison_parser.cpp"
        break;

    case 398: /* with_description_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_description_list_t)!=NULL)((*yyvaluep).with_description_list_t)->deep_delete(); }
#line 4135 "bison_parser.cpp"
        break;

    case 399: /* with_description  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_description_t)!=NULL)((*yyvaluep).with_description_t)->deep_delete(); }
#line 4141 "bison_parser.cpp"
        break;

    case 400: /* join_kw  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).join_kw_t)!=NULL)((*yyvaluep).join_kw_t)->deep_delete(); }
#line 4147 "bison_parser.cpp"
        break;

    case 401: /* opt_semicolon  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_semicolon_t)!=NULL)((*yyvaluep).opt_semicolon_t)->deep_delete(); }
#line 4153 "bison_parser.cpp"
        break;

    case 402: /* ident_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).ident_commalist_t)!=NULL)((*yyvaluep).ident_commalist_t)->deep_delete(); }
#line 4159 "bison_parser.cpp"
        break;

      default:
        break;
    }
  YY_IGNORE_MAYBE_UNINITIALIZED_END
}




/*----------.
| yyparse.  |
`----------*/

int
yyparse (Program * result, yyscan_t scanner)
{
/* The lookahead symbol.  */
int yychar;


/* The semantic value of the lookahead symbol.  */
/* Default value used for initialization, for pacifying older GCCs
   or non-GCC compilers.  */
YY_INITIAL_VALUE (static YYSTYPE yyval_default;)
YYSTYPE yylval YY_INITIAL_VALUE (= yyval_default);

/* Location data for the lookahead symbol.  */
static YYLTYPE yyloc_default
# if defined FF_LTYPE_IS_TRIVIAL && FF_LTYPE_IS_TRIVIAL
  = { 1, 1, 1, 1 }
# endif
;
YYLTYPE yylloc = yyloc_default;

    /* Number of syntax errors so far.  */
    int yynerrs;

    yy_state_fast_t yystate;
    /* Number of tokens to shift before error messages enabled.  */
    int yyerrstatus;

    /* The stacks and their tools:
       'yyss': related to states.
       'yyvs': related to semantic values.
       'yyls': related to locations.

       Refer to the stacks through separate pointers, to allow yyoverflow
       to reallocate them elsewhere.  */

    /* The state stack.  */
    yy_state_t yyssa[YYINITDEPTH];
    yy_state_t *yyss;
    yy_state_t *yyssp;

    /* The semantic value stack.  */
    YYSTYPE yyvsa[YYINITDEPTH];
    YYSTYPE *yyvs;
    YYSTYPE *yyvsp;

    /* The location stack.  */
    YYLTYPE yylsa[YYINITDEPTH];
    YYLTYPE *yyls;
    YYLTYPE *yylsp;

    /* The locations where the error started and ended.  */
    YYLTYPE yyerror_range[3];

    YYPTRDIFF_T yystacksize;

  int yyn;
  int yyresult;
  /* Lookahead token as an internal (translated) token number.  */
  int yytoken = 0;
  /* The variables used to return semantic value and location from the
     action routines.  */
  YYSTYPE yyval;
  YYLTYPE yyloc;

#if YYERROR_VERBOSE
  /* Buffer for error messages, and its allocated size.  */
  char yymsgbuf[128];
  char *yymsg = yymsgbuf;
  YYPTRDIFF_T yymsg_alloc = sizeof yymsgbuf;
#endif

#define YYPOPSTACK(N)   (yyvsp -= (N), yyssp -= (N), yylsp -= (N))

  /* The number of symbols on the RHS of the reduced rule.
     Keep to zero when no symbol should be popped.  */
  int yylen = 0;

  yyssp = yyss = yyssa;
  yyvsp = yyvs = yyvsa;
  yylsp = yyls = yylsa;
  yystacksize = YYINITDEPTH;

  YYDPRINTF ((stderr, "Starting parse\n"));

  yystate = 0;
  yyerrstatus = 0;
  yynerrs = 0;
  yychar = YYEMPTY; /* Cause a token to be read.  */

/* User initialization code.  */
#line 73 "bison_parser.y"
{
    // Initialize
    yylloc.first_column = 0;
    yylloc.last_column = 0;
    yylloc.first_line = 0;
    yylloc.last_line = 0;
    yylloc.total_column = 0;
    yylloc.string_length = 0;
}

#line 4277 "bison_parser.cpp"

  yylsp[0] = yylloc;
  goto yysetstate;


/*------------------------------------------------------------.
| yynewstate -- push a new state, which is found in yystate.  |
`------------------------------------------------------------*/
yynewstate:
  /* In all cases, when you get here, the value and location stacks
     have just been pushed.  So pushing a state here evens the stacks.  */
  yyssp++;


/*--------------------------------------------------------------------.
| yysetstate -- set current state (the top of the stack) to yystate.  |
`--------------------------------------------------------------------*/
yysetstate:
  YYDPRINTF ((stderr, "Entering state %d\n", yystate));
  YY_ASSERT (0 <= yystate && yystate < YYNSTATES);
  YY_IGNORE_USELESS_CAST_BEGIN
  *yyssp = YY_CAST (yy_state_t, yystate);
  YY_IGNORE_USELESS_CAST_END

  if (yyss + yystacksize - 1 <= yyssp)
#if !defined yyoverflow && !defined YYSTACK_RELOCATE
    goto yyexhaustedlab;
#else
    {
      /* Get the current used size of the three stacks, in elements.  */
      YYPTRDIFF_T yysize = yyssp - yyss + 1;

# if defined yyoverflow
      {
        /* Give user a chance to reallocate the stack.  Use copies of
           these so that the &'s don't force the real ones into
           memory.  */
        yy_state_t *yyss1 = yyss;
        YYSTYPE *yyvs1 = yyvs;
        YYLTYPE *yyls1 = yyls;

        /* Each stack pointer address is followed by the size of the
           data in use in that stack, in bytes.  This used to be a
           conditional around just the two extra args, but that might
           be undefined if yyoverflow is a macro.  */
        yyoverflow (YY_("memory exhausted"),
                    &yyss1, yysize * YYSIZEOF (*yyssp),
                    &yyvs1, yysize * YYSIZEOF (*yyvsp),
                    &yyls1, yysize * YYSIZEOF (*yylsp),
                    &yystacksize);
        yyss = yyss1;
        yyvs = yyvs1;
        yyls = yyls1;
      }
# else /* defined YYSTACK_RELOCATE */
      /* Extend the stack our own way.  */
      if (YYMAXDEPTH <= yystacksize)
        goto yyexhaustedlab;
      yystacksize *= 2;
      if (YYMAXDEPTH < yystacksize)
        yystacksize = YYMAXDEPTH;

      {
        yy_state_t *yyss1 = yyss;
        union yyalloc *yyptr =
          YY_CAST (union yyalloc *,
                   YYSTACK_ALLOC (YY_CAST (YYSIZE_T, YYSTACK_BYTES (yystacksize))));
        if (! yyptr)
          goto yyexhaustedlab;
        YYSTACK_RELOCATE (yyss_alloc, yyss);
        YYSTACK_RELOCATE (yyvs_alloc, yyvs);
        YYSTACK_RELOCATE (yyls_alloc, yyls);
# undef YYSTACK_RELOCATE
        if (yyss1 != yyssa)
          YYSTACK_FREE (yyss1);
      }
# endif

      yyssp = yyss + yysize - 1;
      yyvsp = yyvs + yysize - 1;
      yylsp = yyls + yysize - 1;

      YY_IGNORE_USELESS_CAST_BEGIN
      YYDPRINTF ((stderr, "Stack size increased to %ld\n",
                  YY_CAST (long, yystacksize)));
      YY_IGNORE_USELESS_CAST_END

      if (yyss + yystacksize - 1 <= yyssp)
        YYABORT;
    }
#endif /* !defined yyoverflow && !defined YYSTACK_RELOCATE */

  if (yystate == YYFINAL)
    YYACCEPT;

  goto yybackup;


/*-----------.
| yybackup.  |
`-----------*/
yybackup:
  /* Do appropriate processing given the current state.  Read a
     lookahead token if we need one and don't already have one.  */

  /* First try to decide what to do without reference to lookahead token.  */
  yyn = yypact[yystate];
  if (yypact_value_is_default (yyn))
    goto yydefault;

  /* Not known => get a lookahead token if don't already have one.  */

  /* YYCHAR is either YYEMPTY or YYEOF or a valid lookahead symbol.  */
  if (yychar == YYEMPTY)
    {
      YYDPRINTF ((stderr, "Reading a token: "));
      yychar = yylex (&yylval, &yylloc, scanner);
    }

  if (yychar <= YYEOF)
    {
      yychar = yytoken = YYEOF;
      YYDPRINTF ((stderr, "Now at end of input.\n"));
    }
  else
    {
      yytoken = YYTRANSLATE (yychar);
      YY_SYMBOL_PRINT ("Next token is", yytoken, &yylval, &yylloc);
    }

  /* If the proper action on seeing token YYTOKEN is to reduce or to
     detect an error, take that action.  */
  yyn += yytoken;
  if (yyn < 0 || YYLAST < yyn || yycheck[yyn] != yytoken)
    goto yydefault;
  yyn = yytable[yyn];
  if (yyn <= 0)
    {
      if (yytable_value_is_error (yyn))
        goto yyerrlab;
      yyn = -yyn;
      goto yyreduce;
    }

  /* Count tokens shifted since error; after three, turn off error
     status.  */
  if (yyerrstatus)
    yyerrstatus--;

  /* Shift the lookahead token.  */
  YY_SYMBOL_PRINT ("Shifting", yytoken, &yylval, &yylloc);
  yystate = yyn;
  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END
  *++yylsp = yylloc;

  /* Discard the shifted token.  */
  yychar = YYEMPTY;
  goto yynewstate;


/*-----------------------------------------------------------.
| yydefault -- do the default action for the current state.  |
`-----------------------------------------------------------*/
yydefault:
  yyn = yydefact[yystate];
  if (yyn == 0)
    goto yyerrlab;
  goto yyreduce;


/*-----------------------------.
| yyreduce -- do a reduction.  |
`-----------------------------*/
yyreduce:
  /* yyn is the number of a rule to reduce with.  */
  yylen = yyr2[yyn];

  /* If YYLEN is nonzero, implement the default value of the action:
     '$$ = $1'.

     Otherwise, the following line sets YYVAL to garbage.
     This behavior is undocumented and Bison
     users should not rely upon it.  Assigning to YYVAL
     unconditionally makes the parser a bit smaller, and it avoids a
     GCC warning that YYVAL may be used uninitialized.  */
  yyval = yyvsp[1-yylen];

  /* Default location. */
  YYLLOC_DEFAULT (yyloc, (yylsp - yylen), yylen);
  yyerror_range[1] = yyloc;
  YY_REDUCE_PRINT (yyn);
  switch (yyn)
    {
  case 2:
#line 576 "bison_parser.y"
                { (yyval.program_t) = (yyvsp[0].program_t);  }
#line 4476 "bison_parser.cpp"
    break;

  case 3:
#line 577 "bison_parser.y"
                                     {
            (yyval.program_t) = NULL;
            result->statement_list_ = (yyvsp[-1].statement_list_t);
            result->opt_semicolon_ = (yyvsp[0].opt_semicolon_t);
        }
#line 4486 "bison_parser.cpp"
    break;

  case 4:
#line 586 "bison_parser.y"
                         { (yyval.statement_list_t) = (yyvsp[0].statement_list_t);  }
#line 4492 "bison_parser.cpp"
    break;

  case 5:
#line 587 "bison_parser.y"
                  {
            (yyval.statement_list_t) = new StatementList();
            if ((yyvsp[0].statement_t) != NULL) (yyval.statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
        }
#line 4501 "bison_parser.cpp"
    break;

  case 6:
#line 591 "bison_parser.y"
                                     {
            if ((yyvsp[0].statement_t) != NULL) (yyvsp[-2].statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
            (yyval.statement_list_t) = (yyvsp[-2].statement_list_t);
        }
#line 4510 "bison_parser.cpp"
    break;

  case 7:
#line 598 "bison_parser.y"
                    { (yyval.statement_t) = (yyvsp[0].statement_t);  }
#line 4516 "bison_parser.cpp"
    break;

  case 8:
#line 599 "bison_parser.y"
                                    {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE1;
            (yyval.statement_t)->prepare_statement_ = (yyvsp[-1].prepare_statement_t);
            (yyval.statement_t)->optional_hints_ = (yyvsp[0].optional_hints_t);
        }
#line 4527 "bison_parser.cpp"
    break;

  case 9:
#line 605 "bison_parser.y"
                                       {
    	    if ((yyvsp[-1].preparable_statement_t) == NULL) {
    	    	(yyval.statement_t) = NULL;
    	    } else {
  	        (yyval.statement_t) = new Statement();
	        (yyval.statement_t)->sub_type_ = CASE0;
	        (yyval.statement_t)->preparable_statement_ = (yyvsp[-1].preparable_statement_t);
	        (yyval.statement_t)->optional_hints_ = (yyvsp[0].optional_hints_t);
            }
        }
#line 4542 "bison_parser.cpp"
    break;

  case 10:
#line 615 "bison_parser.y"
                       {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE2;
            (yyval.statement_t)->show_statement_ = (yyvsp[0].show_statement_t);
        }
#line 4552 "bison_parser.cpp"
    break;

  case 11:
#line 621 "bison_parser.y"
            {
    	if ((yyvsp[0].cmd_t) == NULL) {
    	    (yyval.statement_t) = NULL;
    	} else {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE3;
            (yyval.statement_t)->cmd_ = (yyvsp[0].cmd_t);
        }
    }
#line 4566 "bison_parser.cpp"
    break;

  case 12:
#line 634 "bison_parser.y"
              { (yyval.cmd_t) = (yyvsp[0].cmd_t);  }
#line 4572 "bison_parser.cpp"
    break;

  case 13:
#line 635 "bison_parser.y"
                   {(yyval.cmd_t) = (yyvsp[0].cmd_pragma_t);}
#line 4578 "bison_parser.cpp"
    break;

  case 14:
#line 636 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_reindex_t);}
#line 4584 "bison_parser.cpp"
    break;

  case 15:
#line 637 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_analyze_t);}
#line 4590 "bison_parser.cpp"
    break;

  case 16:
#line 638 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_attach_t);}
#line 4596 "bison_parser.cpp"
    break;

  case 17:
#line 639 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_detach_t);}
#line 4602 "bison_parser.cpp"
    break;

  case 18:
#line 640 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_release_t);}
#line 4608 "bison_parser.cpp"
    break;

  case 19:
#line 641 "bison_parser.y"
                           {(yyval.cmd_t) = (yyvsp[0].rollback_statement_t);}
#line 4614 "bison_parser.cpp"
    break;

  case 20:
#line 642 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].vacuum_statement_t);}
#line 4620 "bison_parser.cpp"
    break;

  case 21:
#line 643 "bison_parser.y"
                        {(yyval.cmd_t) = (yyvsp[0].begin_statement_t);}
#line 4626 "bison_parser.cpp"
    break;

  case 22:
#line 644 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].commit_statement_t);}
#line 4632 "bison_parser.cpp"
    break;

  case 23:
#line 649 "bison_parser.y"
                      { (yyval.cmd_release_t) = (yyvsp[0].cmd_release_t);  }
#line 4638 "bison_parser.cpp"
    break;

  case 24:
#line 650 "bison_parser.y"
                                         {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE0;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 4648 "bison_parser.cpp"
    break;

  case 25:
#line 655 "bison_parser.y"
                               {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE1;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 4658 "bison_parser.cpp"
    break;

  case 26:
#line 667 "bison_parser.y"
                         { (yyval.savepoint_name_t) = (yyvsp[0].savepoint_name_t);  }
#line 4664 "bison_parser.cpp"
    break;

  case 27:
#line 668 "bison_parser.y"
                   {
            (yyval.savepoint_name_t) = new SavepointName();
            (yyval.savepoint_name_t)->id_ = new Identifier((yyvsp[0].sval), id_savepoint_name);
            free((yyvsp[0].sval));
        }
#line 4674 "bison_parser.cpp"
    break;

  case 28:
#line 676 "bison_parser.y"
                     { (yyval.cmd_pragma_t) = (yyvsp[0].cmd_pragma_t);  }
#line 4680 "bison_parser.cpp"
    break;

  case 29:
#line 677 "bison_parser.y"
                         {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE0;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[0].pragma_key_t);
        }
#line 4690 "bison_parser.cpp"
    break;

  case 30:
#line 682 "bison_parser.y"
                                           {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE1;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-2].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[0].pragma_value_t);
    }
#line 4701 "bison_parser.cpp"
    break;

  case 31:
#line 688 "bison_parser.y"
                                               {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE2;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-3].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[-1].pragma_value_t);
    }
#line 4712 "bison_parser.cpp"
    break;

  case 32:
#line 697 "bison_parser.y"
                      { (yyval.cmd_reindex_t) = (yyvsp[0].cmd_reindex_t);  }
#line 4718 "bison_parser.cpp"
    break;

  case 33:
#line 698 "bison_parser.y"
               {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE0;}
#line 4724 "bison_parser.cpp"
    break;

  case 34:
#line 699 "bison_parser.y"
                           {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE1; (yyval.cmd_reindex_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_reindex_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 4730 "bison_parser.cpp"
    break;

  case 35:
#line 703 "bison_parser.y"
                      { (yyval.cmd_analyze_t) = (yyvsp[0].cmd_analyze_t);  }
#line 4736 "bison_parser.cpp"
    break;

  case 36:
#line 704 "bison_parser.y"
               {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE0;}
#line 4742 "bison_parser.cpp"
    break;

  case 37:
#line 705 "bison_parser.y"
                           {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE1; (yyval.cmd_analyze_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_analyze_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 4748 "bison_parser.cpp"
    break;

  case 38:
#line 709 "bison_parser.y"
                     { (yyval.cmd_attach_t) = (yyvsp[0].cmd_attach_t);  }
#line 4754 "bison_parser.cpp"
    break;

  case 39:
#line 710 "bison_parser.y"
                                  {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE0;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 4765 "bison_parser.cpp"
    break;

  case 40:
#line 716 "bison_parser.y"
                                           {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE1;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 4776 "bison_parser.cpp"
    break;

  case 41:
#line 725 "bison_parser.y"
                     { (yyval.cmd_detach_t) = (yyvsp[0].cmd_detach_t);  }
#line 4782 "bison_parser.cpp"
    break;

  case 42:
#line 726 "bison_parser.y"
                           {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE0;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 4792 "bison_parser.cpp"
    break;

  case 43:
#line 731 "bison_parser.y"
                                   {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE1;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
    }
#line 4802 "bison_parser.cpp"
    break;

  case 44:
#line 739 "bison_parser.y"
                     { (yyval.pragma_key_t) = (yyvsp[0].pragma_key_t);  }
#line 4808 "bison_parser.cpp"
    break;

  case 45:
#line 740 "bison_parser.y"
                    {(yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE0; (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 4814 "bison_parser.cpp"
    break;

  case 46:
#line 741 "bison_parser.y"
                                    { (yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE1; (yyval.pragma_key_t)->schema_name_ = (yyvsp[-2].schema_name_t); (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 4820 "bison_parser.cpp"
    break;

  case 47:
#line 745 "bison_parser.y"
                       { (yyval.pragma_value_t) = (yyvsp[0].pragma_value_t);  }
#line 4826 "bison_parser.cpp"
    break;

  case 48:
#line 746 "bison_parser.y"
                    {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE0; (yyval.pragma_value_t)->num_literal_ = (yyvsp[0].num_literal_t);}
#line 4832 "bison_parser.cpp"
    break;

  case 49:
#line 747 "bison_parser.y"
                       {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE1; (yyval.pragma_value_t)->string_literal_ = (yyvsp[0].string_literal_t);}
#line 4838 "bison_parser.cpp"
    break;

  case 50:
#line 748 "bison_parser.y"
                   {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_value); free((yyvsp[0].sval));}
#line 4844 "bison_parser.cpp"
    break;

  case 51:
#line 749 "bison_parser.y"
           {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("ON", id_pragma_value); }
#line 4850 "bison_parser.cpp"
    break;

  case 52:
#line 750 "bison_parser.y"
               {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DELETE", id_pragma_value); }
#line 4856 "bison_parser.cpp"
    break;

  case 53:
#line 751 "bison_parser.y"
                {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DEFAULT", id_pragma_value); }
#line 4862 "bison_parser.cpp"
    break;

  case 54:
#line 755 "bison_parser.y"
                      { (yyval.schema_name_t) = (yyvsp[0].schema_name_t);  }
#line 4868 "bison_parser.cpp"
    break;

  case 55:
#line 756 "bison_parser.y"
                   {
            (yyval.schema_name_t) = new SchemaName(); (yyval.schema_name_t)->id_ = new Identifier((yyvsp[0].sval), id_schema_name); free((yyvsp[0].sval));
            }
#line 4876 "bison_parser.cpp"
    break;

  case 56:
#line 762 "bison_parser.y"
                      { (yyval.pragma_name_t) = (yyvsp[0].pragma_name_t);  }
#line 4882 "bison_parser.cpp"
    break;

  case 57:
#line 763 "bison_parser.y"
                   {(yyval.pragma_name_t) = new PragmaName(); (yyval.pragma_name_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_name); free((yyvsp[0].sval));}
#line 4888 "bison_parser.cpp"
    break;

  case 58:
#line 769 "bison_parser.y"
                               { (yyval.preparable_statement_t) = (yyvsp[0].preparable_statement_t);  }
#line 4894 "bison_parser.cpp"
    break;

  case 59:
#line 770 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].select_statement_t); }
#line 4900 "bison_parser.cpp"
    break;

  case 60:
#line 771 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].import_statement_t); }
#line 4906 "bison_parser.cpp"
    break;

  case 61:
#line 772 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].create_statement_t); }
#line 4912 "bison_parser.cpp"
    break;

  case 62:
#line 773 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].insert_statement_t); }
#line 4918 "bison_parser.cpp"
    break;

  case 63:
#line 774 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 4924 "bison_parser.cpp"
    break;

  case 64:
#line 775 "bison_parser.y"
                           { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 4930 "bison_parser.cpp"
    break;

  case 65:
#line 776 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].update_statement_t); }
#line 4936 "bison_parser.cpp"
    break;

  case 66:
#line 777 "bison_parser.y"
                       { (yyval.preparable_statement_t) = (yyvsp[0].drop_statement_t); }
#line 4942 "bison_parser.cpp"
    break;

  case 67:
#line 778 "bison_parser.y"
                          { (yyval.preparable_statement_t) = (yyvsp[0].execute_statement_t); }
#line 4948 "bison_parser.cpp"
    break;

  case 68:
#line 779 "bison_parser.y"
                        {(yyval.preparable_statement_t) = (yyvsp[0].alter_statement_t);}
#line 4954 "bison_parser.cpp"
    break;

  case 69:
#line 783 "bison_parser.y"
                             { (yyval.rollback_statement_t) = (yyvsp[0].rollback_statement_t);  }
#line 4960 "bison_parser.cpp"
    break;

  case 70:
#line 784 "bison_parser.y"
                                                  {
            (yyval.rollback_statement_t) = new RollbackStatement();
            (yyval.rollback_statement_t)->opt_transaction_ = (yyvsp[-1].opt_transaction_t);
            (yyval.rollback_statement_t)->opt_to_savepoint_ = (yyvsp[0].opt_to_savepoint_t);
        }
#line 4970 "bison_parser.cpp"
    break;

  case 71:
#line 792 "bison_parser.y"
                          { (yyval.opt_transaction_t) = (yyvsp[0].opt_transaction_t);  }
#line 4976 "bison_parser.cpp"
    break;

  case 72:
#line 793 "bison_parser.y"
                    {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE0;
            (yyval.opt_transaction_t)->str_val_ = string("TRANSACTION");
        }
#line 4986 "bison_parser.cpp"
    break;

  case 73:
#line 798 "bison_parser.y"
                   {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE1;
            (yyval.opt_transaction_t)->str_val_ = string("");
        }
#line 4996 "bison_parser.cpp"
    break;

  case 74:
#line 806 "bison_parser.y"
                          {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE0;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5006 "bison_parser.cpp"
    break;

  case 75:
#line 811 "bison_parser.y"
                                    {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE1;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5016 "bison_parser.cpp"
    break;

  case 76:
#line 816 "bison_parser.y"
                   {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE2;
        }
#line 5025 "bison_parser.cpp"
    break;

  case 77:
#line 824 "bison_parser.y"
                           { (yyval.vacuum_statement_t) = (yyvsp[0].vacuum_statement_t);  }
#line 5031 "bison_parser.cpp"
    break;

  case 78:
#line 825 "bison_parser.y"
                                             {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE0;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[-2].opt_schema_name_t);
            (yyval.vacuum_statement_t)->file_path_ = (yyvsp[0].file_path_t);
        }
#line 5042 "bison_parser.cpp"
    break;

  case 79:
#line 831 "bison_parser.y"
                              {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE1;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[0].opt_schema_name_t);
        }
#line 5052 "bison_parser.cpp"
    break;

  case 80:
#line 839 "bison_parser.y"
                          { (yyval.opt_schema_name_t) = (yyvsp[0].opt_schema_name_t);  }
#line 5058 "bison_parser.cpp"
    break;

  case 81:
#line 840 "bison_parser.y"
                    {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE0;
            (yyval.opt_schema_name_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 5068 "bison_parser.cpp"
    break;

  case 82:
#line 845 "bison_parser.y"
                  {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE1;
        }
#line 5077 "bison_parser.cpp"
    break;

  case 83:
#line 852 "bison_parser.y"
                          { (yyval.begin_statement_t) = (yyvsp[0].begin_statement_t);  }
#line 5083 "bison_parser.cpp"
    break;

  case 84:
#line 853 "bison_parser.y"
                              {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE0;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5093 "bison_parser.cpp"
    break;

  case 85:
#line 858 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE1;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5103 "bison_parser.cpp"
    break;

  case 86:
#line 863 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE2;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5113 "bison_parser.cpp"
    break;

  case 87:
#line 868 "bison_parser.y"
                                        {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE3;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5123 "bison_parser.cpp"
    break;

  case 88:
#line 876 "bison_parser.y"
                           { (yyval.commit_statement_t) = (yyvsp[0].commit_statement_t);  }
#line 5129 "bison_parser.cpp"
    break;

  case 89:
#line 877 "bison_parser.y"
                               {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE0;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5139 "bison_parser.cpp"
    break;

  case 90:
#line 882 "bison_parser.y"
                            {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE1;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5149 "bison_parser.cpp"
    break;

  case 91:
#line 891 "bison_parser.y"
                            { (yyval.opt_upsert_clause_t) = (yyvsp[0].opt_upsert_clause_t);  }
#line 5155 "bison_parser.cpp"
    break;

  case 92:
#line 892 "bison_parser.y"
                      {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE0; (yyval.opt_upsert_clause_t)->upsert_clause_ = (yyvsp[0].upsert_clause_t);}
#line 5161 "bison_parser.cpp"
    break;

  case 93:
#line 893 "bison_parser.y"
                    {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE1;}
#line 5167 "bison_parser.cpp"
    break;

  case 94:
#line 896 "bison_parser.y"
                        { (yyval.upsert_clause_t) = (yyvsp[0].upsert_clause_t);  }
#line 5173 "bison_parser.cpp"
    break;

  case 95:
#line 897 "bison_parser.y"
                               {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE0;
        }
#line 5182 "bison_parser.cpp"
    break;

  case 96:
#line 901 "bison_parser.y"
                                                        {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE1;
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[0].opt_where_t);
        }
#line 5193 "bison_parser.cpp"
    break;

  case 97:
#line 907 "bison_parser.y"
                                                                     {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE2;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-4].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-2].opt_where_t);
        }
#line 5204 "bison_parser.cpp"
    break;

  case 98:
#line 913 "bison_parser.y"
                                                                                              {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE3;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-7].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-5].opt_where_t);
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where2_ = (yyvsp[0].opt_where_t);
        }
#line 5217 "bison_parser.cpp"
    break;

  case 99:
#line 925 "bison_parser.y"
                              { (yyval.indexed_column_list_t) = (yyvsp[0].indexed_column_list_t);  }
#line 5223 "bison_parser.cpp"
    break;

  case 100:
#line 926 "bison_parser.y"
                       {
            (yyval.indexed_column_list_t) = new IndexedColumnList();
            (yyval.indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
        }
#line 5232 "bison_parser.cpp"
    break;

  case 101:
#line 930 "bison_parser.y"
                                               {
            (yyvsp[-2].indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
            (yyval.indexed_column_list_t) = (yyvsp[-2].indexed_column_list_t);
        }
#line 5241 "bison_parser.cpp"
    break;

  case 102:
#line 937 "bison_parser.y"
                         { (yyval.indexed_column_t) = (yyvsp[0].indexed_column_t);  }
#line 5247 "bison_parser.cpp"
    break;

  case 103:
#line 938 "bison_parser.y"
                                        {
            (yyval.indexed_column_t) = new IndexedColumn();
            (yyval.indexed_column_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.indexed_column_t)->opt_collate_ = (yyvsp[-1].opt_collate_t);
            (yyval.indexed_column_t)->opt_order_type_ = (yyvsp[0].opt_order_type_t);
        }
#line 5258 "bison_parser.cpp"
    break;

  case 104:
#line 947 "bison_parser.y"
                      { (yyval.opt_collate_t) = (yyvsp[0].opt_collate_t);  }
#line 5264 "bison_parser.cpp"
    break;

  case 105:
#line 948 "bison_parser.y"
                               {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE0;
            (yyval.opt_collate_t)->collation_name_ = (yyvsp[0].collation_name_t);
        }
#line 5274 "bison_parser.cpp"
    break;

  case 106:
#line 953 "bison_parser.y"
                   {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE1;
            (yyval.opt_collate_t)->str_val_ = string("");
        }
#line 5284 "bison_parser.cpp"
    break;

  case 107:
#line 962 "bison_parser.y"
                      { (yyval.assign_list_t) = (yyvsp[0].assign_list_t);  }
#line 5290 "bison_parser.cpp"
    break;

  case 108:
#line 963 "bison_parser.y"
                      {
            (yyval.assign_list_t) = new AssignList();
            (yyval.assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));

        }
#line 5300 "bison_parser.cpp"
    break;

  case 109:
#line 968 "bison_parser.y"
                                      {
            (yyvsp[-2].assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));
            (yyval.assign_list_t) = (yyvsp[-2].assign_list_t);
        }
#line 5309 "bison_parser.cpp"
    break;

  case 110:
#line 976 "bison_parser.y"
                   { (yyval.opt_null_t) = (yyvsp[0].opt_null_t);  }
#line 5315 "bison_parser.cpp"
    break;

  case 111:
#line 977 "bison_parser.y"
                    {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS FIRST");
        }
#line 5324 "bison_parser.cpp"
    break;

  case 112:
#line 981 "bison_parser.y"
                   {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS LAST");
        }
#line 5333 "bison_parser.cpp"
    break;

  case 113:
#line 985 "bison_parser.y"
        {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("");
        }
#line 5342 "bison_parser.cpp"
    break;

  case 114:
#line 992 "bison_parser.y"
                        { (yyval.assign_clause_t) = (yyvsp[0].assign_clause_t);  }
#line 5348 "bison_parser.cpp"
    break;

  case 115:
#line 993 "bison_parser.y"
                                  {
            (yyval.assign_clause_t) = new AssignClause();
            (yyval.assign_clause_t)->column_name_list_ = (yyvsp[-2].column_name_list_t);
            (yyval.assign_clause_t)->expr_ = (yyvsp[0].expr_t);
        }
#line 5358 "bison_parser.cpp"
    break;

  case 116:
#line 1001 "bison_parser.y"
                           { (yyval.column_name_list_t) = (yyvsp[0].column_name_list_t);  }
#line 5364 "bison_parser.cpp"
    break;

  case 117:
#line 1002 "bison_parser.y"
                    {
            (yyval.column_name_list_t) = new ColumnNameList();
            (yyval.column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
        }
#line 5373 "bison_parser.cpp"
    break;

  case 118:
#line 1006 "bison_parser.y"
                                         {
            (yyvsp[-2].column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
            (yyval.column_name_list_t) = (yyvsp[-2].column_name_list_t);
        }
#line 5382 "bison_parser.cpp"
    break;

  case 119:
#line 1013 "bison_parser.y"
                         { (yyval.collation_name_t) = (yyvsp[0].collation_name_t);  }
#line 5388 "bison_parser.cpp"
    break;

  case 120:
#line 1014 "bison_parser.y"
                   {
            (yyval.collation_name_t) = new CollationName(); 
            (yyval.collation_name_t)->id_ = new Identifier((yyvsp[0].sval), id_collation_name); 
            free((yyvsp[0].sval));
        }
#line 5398 "bison_parser.cpp"
    break;

  case 121:
#line 1026 "bison_parser.y"
                    { (yyval.optional_hints_t) = (yyvsp[0].optional_hints_t);  }
#line 5404 "bison_parser.cpp"
    break;

  case 122:
#line 1027 "bison_parser.y"
                                { 
        (yyval.optional_hints_t) = new OptionalHints();
        (yyval.optional_hints_t)->sub_type_ = CASE0;
        (yyval.optional_hints_t)->hint_list_ = (yyvsp[-1].hint_list_t); 
        }
#line 5414 "bison_parser.cpp"
    break;

  case 123:
#line 1032 "bison_parser.y"
                { (yyval.optional_hints_t) = new OptionalHints(); (yyval.optional_hints_t)->sub_type_ = CASE1;}
#line 5420 "bison_parser.cpp"
    break;

  case 124:
#line 1037 "bison_parser.y"
                    { (yyval.hint_list_t) = (yyvsp[0].hint_list_t);  }
#line 5426 "bison_parser.cpp"
    break;

  case 125:
#line 1038 "bison_parser.y"
           { 
          (yyval.hint_list_t) = new HintList();
          (yyval.hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); 
          }
#line 5435 "bison_parser.cpp"
    break;

  case 126:
#line 1042 "bison_parser.y"
                         { (yyvsp[-2].hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); (yyval.hint_list_t) = (yyvsp[-2].hint_list_t); }
#line 5441 "bison_parser.cpp"
    break;

  case 127:
#line 1046 "bison_parser.y"
               { (yyval.hint_t) = (yyvsp[0].hint_t);  }
#line 5447 "bison_parser.cpp"
    break;

  case 128:
#line 1047 "bison_parser.y"
                   {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE1;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 5458 "bison_parser.cpp"
    break;

  case 129:
#line 1053 "bison_parser.y"
                                      {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE0;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.hint_t)->literal_list_ = (yyvsp[-1].literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 5470 "bison_parser.cpp"
    break;

  case 130:
#line 1067 "bison_parser.y"
                            { (yyval.prepare_statement_t) = (yyvsp[0].prepare_statement_t);  }
#line 5476 "bison_parser.cpp"
    break;

  case 131:
#line 1068 "bison_parser.y"
                                                     {
            (yyval.prepare_statement_t) = new PrepareStatement();
            (yyval.prepare_statement_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.prepare_statement_t)->prep_target_que_ = (yyvsp[0].prepare_target_query_t);
            free((yyvsp[-2].sval));
        }
#line 5487 "bison_parser.cpp"
    break;

  case 132:
#line 1077 "bison_parser.y"
                               { (yyval.prepare_target_query_t) = (yyvsp[0].prepare_target_query_t);  }
#line 5493 "bison_parser.cpp"
    break;

  case 133:
#line 1078 "bison_parser.y"
        {
            (yyval.prepare_target_query_t) = new PrepareTargetQuery();
            (yyval.prepare_target_query_t)->prep_target_que_ = "'" + string((yyvsp[0].sval)) + "'";
            free((yyvsp[0].sval));
        }
#line 5503 "bison_parser.cpp"
    break;

  case 134:
#line 1086 "bison_parser.y"
                            { (yyval.execute_statement_t) = (yyvsp[0].execute_statement_t);  }
#line 5509 "bison_parser.cpp"
    break;

  case 135:
#line 1087 "bison_parser.y"
                           {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE0;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 5520 "bison_parser.cpp"
    break;

  case 136:
#line 1093 "bison_parser.y"
                                                    {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE1;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.execute_statement_t)->opt_literal_list_ = (yyvsp[-1].opt_literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 5532 "bison_parser.cpp"
    break;

  case 137:
#line 1107 "bison_parser.y"
                           { (yyval.import_statement_t) = (yyvsp[0].import_statement_t);  }
#line 5538 "bison_parser.cpp"
    break;

  case 138:
#line 1108 "bison_parser.y"
                                                                    {
            (yyval.import_statement_t) = new ImportStatement();
            (yyval.import_statement_t)->import_file_type_ = (yyvsp[-4].import_file_type_t);
            (yyval.import_statement_t)->file_path_ = (yyvsp[-2].file_path_t);
            (yyval.import_statement_t)->table_name_ = (yyvsp[0].table_name_t);
        }
#line 5549 "bison_parser.cpp"
    break;

  case 139:
#line 1117 "bison_parser.y"
                           { (yyval.import_file_type_t) = (yyvsp[0].import_file_type_t);  }
#line 5555 "bison_parser.cpp"
    break;

  case 140:
#line 1118 "bison_parser.y"
            { (yyval.import_file_type_t) = new ImportFileType(); (yyval.import_file_type_t)->str_val_ = "CSV"; }
#line 5561 "bison_parser.cpp"
    break;

  case 141:
#line 1122 "bison_parser.y"
                    { (yyval.file_path_t) = (yyvsp[0].file_path_t);  }
#line 5567 "bison_parser.cpp"
    break;

  case 142:
#line 1123 "bison_parser.y"
                       { 
            (yyval.file_path_t) = new FilePath();
            (yyval.file_path_t)->str_val_ = (yyvsp[0].string_literal_t)->str_val_;
            delete((yyvsp[0].string_literal_t));
         }
#line 5577 "bison_parser.cpp"
    break;

  case 143:
#line 1137 "bison_parser.y"
                         { (yyval.show_statement_t) = (yyvsp[0].show_statement_t);  }
#line 5583 "bison_parser.cpp"
    break;

  case 144:
#line 1138 "bison_parser.y"
                    {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE0;
        }
#line 5592 "bison_parser.cpp"
    break;

  case 145:
#line 1142 "bison_parser.y"
                                {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE1;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 5603 "bison_parser.cpp"
    break;

  case 146:
#line 1148 "bison_parser.y"
                            {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE2;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 5614 "bison_parser.cpp"
    break;

  case 147:
#line 1163 "bison_parser.y"
                          { (yyval.alter_statement_t) = (yyvsp[0].alter_statement_t);  }
#line 5620 "bison_parser.cpp"
    break;

  case 148:
#line 1164 "bison_parser.y"
                                                    {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE0;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->table_name2_ = (yyvsp[0].table_name_t);
	}
#line 5631 "bison_parser.cpp"
    break;

  case 149:
#line 1170 "bison_parser.y"
                                                                            {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE1;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-5].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-3].opt_column_t);
        (yyval.alter_statement_t)->column_name1_ = (yyvsp[-2].column_name_t);
        (yyval.alter_statement_t)->column_name2_ = (yyvsp[0].column_name_t);
	}
#line 5644 "bison_parser.cpp"
    break;

  case 150:
#line 1178 "bison_parser.y"
                                                         {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE2;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-1].opt_column_t);
        (yyval.alter_statement_t)->column_def_ = (yyvsp[0].column_def_t);
	}
#line 5656 "bison_parser.cpp"
    break;

  case 151:
#line 1188 "bison_parser.y"
                     { (yyval.opt_column_t) = (yyvsp[0].opt_column_t);  }
#line 5662 "bison_parser.cpp"
    break;

  case 152:
#line 1189 "bison_parser.y"
               {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE0;
        (yyval.opt_column_t)->str_val_ = string("COLUMN");
	}
#line 5672 "bison_parser.cpp"
    break;

  case 153:
#line 1194 "bison_parser.y"
                   {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE1;
        (yyval.opt_column_t)->str_val_ = string("");
	}
#line 5682 "bison_parser.cpp"
    break;

  case 154:
#line 1208 "bison_parser.y"
                           { (yyval.create_statement_t) = (yyvsp[0].create_statement_t);  }
#line 5688 "bison_parser.cpp"
    break;

  case 155:
#line 1209 "bison_parser.y"
                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE0;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-5].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.create_statement_t)->file_path_ = (yyvsp[0].file_path_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 5701 "bison_parser.cpp"
    break;

  case 156:
#line 1217 "bison_parser.y"
                                                                                                                                  {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE1;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-6].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-3].column_def_comma_list_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 5714 "bison_parser.cpp"
    break;

  case 157:
#line 1225 "bison_parser.y"
                                                                   {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE2;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->select_statement_ = (yyvsp[0].select_statement_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 5727 "bison_parser.cpp"
    break;

  case 158:
#line 1233 "bison_parser.y"
                                                                                  {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE3;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-4].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-3].table_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
            (yyval.create_statement_t)->opt_column_list_ = (yyvsp[-2].opt_column_list_t);
            if((yyval.create_statement_t)->opt_column_list_->sub_type_ == CASE0)
                for(auto &i: (yyval.create_statement_t)->opt_column_list_->ident_comma_list_->v_iden_comma_list_){
                    i->id_type_ = id_create_column_name;
                }
            (yyval.create_statement_t)->select_statement_ = (yyvsp[0].select_statement_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 5746 "bison_parser.cpp"
    break;

  case 159:
#line 1248 "bison_parser.y"
                                                                                                                                            {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE4;
            (yyval.create_statement_t)->opt_unique_ = (yyvsp[-10].opt_unique_t);
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-8].opt_not_exists_t);
            (yyval.create_statement_t)->index_name_ = (yyvsp[-7].index_name_t);   
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.create_statement_t)->ident_commalist_ = (yyvsp[-3].ident_commalist_t);
            for(auto &i: (yyval.create_statement_t)->ident_commalist_->v_iden_comma_list_){
                i->id_type_ = id_column_name;
            }
            (yyval.create_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
        }
#line 5765 "bison_parser.cpp"
    break;

  case 160:
#line 1262 "bison_parser.y"
                                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE5;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[0].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 5778 "bison_parser.cpp"
    break;

  case 161:
#line 1270 "bison_parser.y"
                                                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE6;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-6].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[-3].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-1].column_def_comma_list_t);
        }
#line 5792 "bison_parser.cpp"
    break;

  case 162:
#line 1279 "bison_parser.y"
                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE7;
            (yyval.create_statement_t)->trigger_declare_ = (yyvsp[-3].trigger_declare_t);
            (yyval.create_statement_t)->trigger_cmd_list_ = (yyvsp[-1].trigger_cmd_list_t);
        }
#line 5803 "bison_parser.cpp"
    break;

  case 163:
#line 1288 "bison_parser.y"
                                       { /* TODO */ }
#line 5809 "bison_parser.cpp"
    break;

  case 164:
#line 1289 "bison_parser.y"
                      { }
#line 5815 "bison_parser.cpp"
    break;

  case 165:
#line 1293 "bison_parser.y"
                         { /* TODO */ }
#line 5821 "bison_parser.cpp"
    break;

  case 166:
#line 1294 "bison_parser.y"
                                                          { /* TODO */ }
#line 5827 "bison_parser.cpp"
    break;

  case 167:
#line 1298 "bison_parser.y"
                                      { /* TODO */ }
#line 5833 "bison_parser.cpp"
    break;

  case 168:
#line 1302 "bison_parser.y"
                      { /*TODO*/ }
#line 5839 "bison_parser.cpp"
    break;

  case 169:
#line 1303 "bison_parser.y"
                  {}
#line 5845 "bison_parser.cpp"
    break;

  case 170:
#line 1307 "bison_parser.y"
                                       { /*TODO*/ }
#line 5851 "bison_parser.cpp"
    break;

  case 171:
#line 1308 "bison_parser.y"
                  {}
#line 5857 "bison_parser.cpp"
    break;

  case 172:
#line 1312 "bison_parser.y"
                                          {/* TODO */}
#line 5863 "bison_parser.cpp"
    break;

  case 173:
#line 1313 "bison_parser.y"
                                                                       { /* TODO */ }
#line 5869 "bison_parser.cpp"
    break;

  case 174:
#line 1317 "bison_parser.y"
                         {/* TODO */}
#line 5875 "bison_parser.cpp"
    break;

  case 175:
#line 1318 "bison_parser.y"
                                             { /* TODO */ }
#line 5881 "bison_parser.cpp"
    break;

  case 176:
#line 1322 "bison_parser.y"
                                            { (yyvsp[-1].ident_commalist_t)->deep_delete(); /* TODO */ }
#line 5887 "bison_parser.cpp"
    break;

  case 177:
#line 1323 "bison_parser.y"
                         { /* TODO */ }
#line 5893 "bison_parser.cpp"
    break;

  case 178:
#line 1324 "bison_parser.y"
                                  { /* TODO */ }
#line 5899 "bison_parser.cpp"
    break;

  case 179:
#line 1325 "bison_parser.y"
                                                                                           { (yyvsp[-4].ident_commalist_t)->deep_delete(); /*TODO*/ }
#line 5905 "bison_parser.cpp"
    break;

  case 180:
#line 1326 "bison_parser.y"
                                                       { /* TODO */ }
#line 5911 "bison_parser.cpp"
    break;

  case 181:
#line 1329 "bison_parser.y"
                                { /* TODO */ }
#line 5917 "bison_parser.cpp"
    break;

  case 182:
#line 1330 "bison_parser.y"
                                                                        { /* TODO */ }
#line 5923 "bison_parser.cpp"
    break;

  case 183:
#line 1333 "bison_parser.y"
                   { /* TODO */ }
#line 5929 "bison_parser.cpp"
    break;

  case 184:
#line 1334 "bison_parser.y"
                                    { /* TODO */ }
#line 5935 "bison_parser.cpp"
    break;

  case 185:
#line 1337 "bison_parser.y"
                                       { /* TODO */ }
#line 5941 "bison_parser.cpp"
    break;

  case 186:
#line 1338 "bison_parser.y"
                  {}
#line 5947 "bison_parser.cpp"
    break;

  case 187:
#line 1341 "bison_parser.y"
                     { (yyval.opt_unique_t) = (yyvsp[0].opt_unique_t);  }
#line 5953 "bison_parser.cpp"
    break;

  case 188:
#line 1342 "bison_parser.y"
               {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("UNIQUE");}
#line 5959 "bison_parser.cpp"
    break;

  case 189:
#line 1343 "bison_parser.y"
                  {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("");}
#line 5965 "bison_parser.cpp"
    break;

  case 190:
#line 1347 "bison_parser.y"
                     { (yyval.index_name_t) = (yyvsp[0].index_name_t);  }
#line 5971 "bison_parser.cpp"
    break;

  case 191:
#line 1348 "bison_parser.y"
                   {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 5977 "bison_parser.cpp"
    break;

  case 192:
#line 1349 "bison_parser.y"
                                    {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 5983 "bison_parser.cpp"
    break;

  case 193:
#line 1353 "bison_parser.y"
                          { (yyval.trigger_declare_t) = (yyvsp[0].trigger_declare_t);  }
#line 5989 "bison_parser.cpp"
    break;

  case 194:
#line 1354 "bison_parser.y"
                                                                                                                       {
            (yyval.trigger_declare_t) = new TriggerDeclare();
            (yyval.trigger_declare_t)->opt_tmp_ = (yyvsp[-9].opt_tmp_t);
            (yyval.trigger_declare_t)->opt_not_exists_ = (yyvsp[-7].opt_not_exists_t);
            (yyval.trigger_declare_t)->trigger_name_ = (yyvsp[-6].trigger_name_t);
            (yyval.trigger_declare_t)->opt_trigger_time_ = (yyvsp[-5].opt_trigger_time_t);
            (yyval.trigger_declare_t)->trigger_event_ = (yyvsp[-4].trigger_event_t);
            (yyval.trigger_declare_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.trigger_declare_t)->opt_for_each_ = (yyvsp[-1].opt_for_each_t);
            (yyval.trigger_declare_t)->opt_when_ = (yyvsp[0].opt_when_t);
        }
#line 6005 "bison_parser.cpp"
    break;

  case 195:
#line 1368 "bison_parser.y"
                  { (yyval.opt_tmp_t) = (yyvsp[0].opt_tmp_t);  }
#line 6011 "bison_parser.cpp"
    break;

  case 196:
#line 1369 "bison_parser.y"
             {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("TEMP");}
#line 6017 "bison_parser.cpp"
    break;

  case 197:
#line 1370 "bison_parser.y"
                     {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("");}
#line 6023 "bison_parser.cpp"
    break;

  case 198:
#line 1374 "bison_parser.y"
                       { (yyval.trigger_name_t) = (yyvsp[0].trigger_name_t);  }
#line 6029 "bison_parser.cpp"
    break;

  case 199:
#line 1375 "bison_parser.y"
                   {(yyval.trigger_name_t) = new TriggerName(); (yyval.trigger_name_t)->id_ = new Identifier((yyvsp[0].sval), id_trigger_name); free((yyvsp[0].sval));}
#line 6035 "bison_parser.cpp"
    break;

  case 200:
#line 1379 "bison_parser.y"
                           { (yyval.opt_trigger_time_t) = (yyvsp[0].opt_trigger_time_t);  }
#line 6041 "bison_parser.cpp"
    break;

  case 201:
#line 1380 "bison_parser.y"
               {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("BEFORE");}
#line 6047 "bison_parser.cpp"
    break;

  case 202:
#line 1381 "bison_parser.y"
              {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("AFTER");}
#line 6053 "bison_parser.cpp"
    break;

  case 203:
#line 1382 "bison_parser.y"
                   {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("INSTEAD OF");}
#line 6059 "bison_parser.cpp"
    break;

  case 204:
#line 1383 "bison_parser.y"
                    {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("");}
#line 6065 "bison_parser.cpp"
    break;

  case 205:
#line 1387 "bison_parser.y"
                        { (yyval.trigger_event_t) = (yyvsp[0].trigger_event_t);  }
#line 6071 "bison_parser.cpp"
    break;

  case 206:
#line 1388 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE0;}
#line 6077 "bison_parser.cpp"
    break;

  case 207:
#line 1389 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE1;}
#line 6083 "bison_parser.cpp"
    break;

  case 208:
#line 1390 "bison_parser.y"
                                  {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE2; (yyval.trigger_event_t)->opt_of_column_list_ = (yyvsp[0].opt_of_column_list_t);}
#line 6089 "bison_parser.cpp"
    break;

  case 209:
#line 1394 "bison_parser.y"
                             { (yyval.opt_of_column_list_t) = (yyvsp[0].opt_of_column_list_t);  }
#line 6095 "bison_parser.cpp"
    break;

  case 210:
#line 1395 "bison_parser.y"
                           {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE0; (yyval.opt_of_column_list_t)->ident_commalist_ = (yyvsp[0].ident_commalist_t);}
#line 6101 "bison_parser.cpp"
    break;

  case 211:
#line 1396 "bison_parser.y"
                    {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE1;}
#line 6107 "bison_parser.cpp"
    break;

  case 212:
#line 1400 "bison_parser.y"
                       { (yyval.opt_for_each_t) = (yyvsp[0].opt_for_each_t);  }
#line 6113 "bison_parser.cpp"
    break;

  case 213:
#line 1401 "bison_parser.y"
                     {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("FOR EACH ROW");}
#line 6119 "bison_parser.cpp"
    break;

  case 214:
#line 1402 "bison_parser.y"
                    {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("");}
#line 6125 "bison_parser.cpp"
    break;

  case 215:
#line 1406 "bison_parser.y"
                   { (yyval.opt_when_t) = (yyvsp[0].opt_when_t);  }
#line 6131 "bison_parser.cpp"
    break;

  case 216:
#line 1407 "bison_parser.y"
                  {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE0; (yyval.opt_when_t)->expr_ = (yyvsp[0].expr_t);}
#line 6137 "bison_parser.cpp"
    break;

  case 217:
#line 1408 "bison_parser.y"
                    {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE1;}
#line 6143 "bison_parser.cpp"
    break;

  case 218:
#line 1412 "bison_parser.y"
                           { (yyval.trigger_cmd_list_t) = (yyvsp[0].trigger_cmd_list_t);  }
#line 6149 "bison_parser.cpp"
    break;

  case 219:
#line 1413 "bison_parser.y"
                        {(yyval.trigger_cmd_list_t) = new TriggerCmdList(); if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyval.trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t));}
#line 6155 "bison_parser.cpp"
    break;

  case 220:
#line 1414 "bison_parser.y"
                                         { if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyvsp[-2].trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t)); (yyval.trigger_cmd_list_t) = (yyvsp[-2].trigger_cmd_list_t);}
#line 6161 "bison_parser.cpp"
    break;

  case 221:
#line 1418 "bison_parser.y"
                      { (yyval.trigger_cmd_t) = (yyvsp[0].trigger_cmd_t);  }
#line 6167 "bison_parser.cpp"
    break;

  case 222:
#line 1419 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].select_statement_t);}
#line 6173 "bison_parser.cpp"
    break;

  case 223:
#line 1420 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].update_statement_t);}
#line 6179 "bison_parser.cpp"
    break;

  case 224:
#line 1421 "bison_parser.y"
                         { if ((yyvsp[0].insert_statement_t) == NULL) (yyval.trigger_cmd_t) = NULL; else { (yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].insert_statement_t); } }
#line 6185 "bison_parser.cpp"
    break;

  case 225:
#line 1422 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].delete_statement_t);}
#line 6191 "bison_parser.cpp"
    break;

  case 226:
#line 1426 "bison_parser.y"
                      { (yyval.module_name_t) = (yyvsp[0].module_name_t);  }
#line 6197 "bison_parser.cpp"
    break;

  case 227:
#line 1427 "bison_parser.y"
                   {(yyval.module_name_t) = new ModuleName(); (yyval.module_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 6203 "bison_parser.cpp"
    break;

  case 228:
#line 1432 "bison_parser.y"
                         { (yyval.opt_not_exists_t) = (yyvsp[0].opt_not_exists_t);  }
#line 6209 "bison_parser.cpp"
    break;

  case 229:
#line 1433 "bison_parser.y"
                      { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE0; }
#line 6215 "bison_parser.cpp"
    break;

  case 230:
#line 1434 "bison_parser.y"
                    { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE1; }
#line 6221 "bison_parser.cpp"
    break;

  case 231:
#line 1438 "bison_parser.y"
                               { (yyval.column_def_comma_list_t) = (yyvsp[0].column_def_comma_list_t);  }
#line 6227 "bison_parser.cpp"
    break;

  case 232:
#line 1439 "bison_parser.y"
                   { 
            (yyval.column_def_comma_list_t) = new ColumnDefCommaList(); 
            (yyval.column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
            }
#line 6236 "bison_parser.cpp"
    break;

  case 233:
#line 1443 "bison_parser.y"
                                            { 
        (yyvsp[-2].column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
        (yyval.column_def_comma_list_t) = (yyvsp[-2].column_def_comma_list_t); 
        }
#line 6245 "bison_parser.cpp"
    break;

  case 234:
#line 1450 "bison_parser.y"
                     { (yyval.column_def_t) = (yyvsp[0].column_def_t);  }
#line 6251 "bison_parser.cpp"
    break;

  case 235:
#line 1451 "bison_parser.y"
                                                  {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier((yyvsp[-2].sval), id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
            free((yyvsp[-2].sval)); 
        }
#line 6263 "bison_parser.cpp"
    break;

  case 236:
#line 1458 "bison_parser.y"
                                               {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier("rowid", id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
        }
#line 6274 "bison_parser.cpp"
    break;

  case 237:
#line 1467 "bison_parser.y"
                             { (yyval.opt_column_arglist_t) = (yyvsp[0].opt_column_arglist_t);  }
#line 6280 "bison_parser.cpp"
    break;

  case 238:
#line 1468 "bison_parser.y"
                       {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE0; (yyval.opt_column_arglist_t)->column_arglist_ = (yyvsp[0].column_arglist_t);}
#line 6286 "bison_parser.cpp"
    break;

  case 239:
#line 1469 "bison_parser.y"
                    {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE1;}
#line 6292 "bison_parser.cpp"
    break;

  case 240:
#line 1473 "bison_parser.y"
                         { (yyval.column_arglist_t) = (yyvsp[0].column_arglist_t);  }
#line 6298 "bison_parser.cpp"
    break;

  case 241:
#line 1474 "bison_parser.y"
                                  {
            if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-1].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-1].column_arglist_t);
            }
#line 6307 "bison_parser.cpp"
    break;

  case 242:
#line 1478 "bison_parser.y"
                   {
        (yyval.column_arglist_t) = new ColumnArglist(); 
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
        }
#line 6316 "bison_parser.cpp"
    break;

  case 243:
#line 1482 "bison_parser.y"
                                       {
        (yyval.column_arglist_t) = new ColumnArglist();
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
    }
#line 6325 "bison_parser.cpp"
    break;

  case 244:
#line 1486 "bison_parser.y"
                                                      {
	    if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-3].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-3].column_arglist_t);
    }
#line 6334 "bison_parser.cpp"
    break;

  case 245:
#line 1493 "bison_parser.y"
                     { (yyval.column_arg_t) = (yyvsp[0].column_arg_t);  }
#line 6340 "bison_parser.cpp"
    break;

  case 246:
#line 1494 "bison_parser.y"
                             {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6346 "bison_parser.cpp"
    break;

  case 247:
#line 1495 "bison_parser.y"
                                 {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE1; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6352 "bison_parser.cpp"
    break;

  case 248:
#line 1496 "bison_parser.y"
                                                               {
                (yyval.column_arg_t) = new ColumnArg(); 
                (yyval.column_arg_t)->sub_type_ = CASE2; 
                (yyval.column_arg_t)->opt_order_type_ = (yyvsp[-2].opt_order_type_t);
                (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[-1].opt_on_conflict_t);
                (yyval.column_arg_t)->opt_autoinc_ = (yyvsp[0].opt_autoinc_t);
        }
#line 6364 "bison_parser.cpp"
    break;

  case 249:
#line 1503 "bison_parser.y"
                               {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE3; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6370 "bison_parser.cpp"
    break;

  case 250:
#line 1504 "bison_parser.y"
                                         {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE4; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6376 "bison_parser.cpp"
    break;

  case 251:
#line 1505 "bison_parser.y"
                        {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE5; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6382 "bison_parser.cpp"
    break;

  case 252:
#line 1506 "bison_parser.y"
                           {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE6; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6388 "bison_parser.cpp"
    break;

  case 253:
#line 1507 "bison_parser.y"
                                      { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 6394 "bison_parser.cpp"
    break;

  case 254:
#line 1508 "bison_parser.y"
                             { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 6400 "bison_parser.cpp"
    break;

  case 255:
#line 1509 "bison_parser.y"
                        { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 6406 "bison_parser.cpp"
    break;

  case 256:
#line 1513 "bison_parser.y"
                          { (yyval.opt_on_conflict_t) = (yyvsp[0].opt_on_conflict_t);  }
#line 6412 "bison_parser.cpp"
    break;

  case 257:
#line 1514 "bison_parser.y"
                                 {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE0; (yyval.opt_on_conflict_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 6418 "bison_parser.cpp"
    break;

  case 258:
#line 1515 "bison_parser.y"
                    {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE1;}
#line 6424 "bison_parser.cpp"
    break;

  case 259:
#line 1519 "bison_parser.y"
                       { (yyval.resolve_type_t) = (yyvsp[0].resolve_type_t);  }
#line 6430 "bison_parser.cpp"
    break;

  case 260:
#line 1520 "bison_parser.y"
               {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("IGNORE");}
#line 6436 "bison_parser.cpp"
    break;

  case 261:
#line 1521 "bison_parser.y"
                {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("REPLACE");}
#line 6442 "bison_parser.cpp"
    break;

  case 262:
#line 1522 "bison_parser.y"
                 {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ROLLBACK");}
#line 6448 "bison_parser.cpp"
    break;

  case 263:
#line 1523 "bison_parser.y"
              {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ABORT");}
#line 6454 "bison_parser.cpp"
    break;

  case 264:
#line 1524 "bison_parser.y"
             {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("FAIL");}
#line 6460 "bison_parser.cpp"
    break;

  case 265:
#line 1528 "bison_parser.y"
                      { (yyval.opt_autoinc_t) = (yyvsp[0].opt_autoinc_t);  }
#line 6466 "bison_parser.cpp"
    break;

  case 266:
#line 1529 "bison_parser.y"
                 {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("AUTOINCR");}
#line 6472 "bison_parser.cpp"
    break;

  case 267:
#line 1530 "bison_parser.y"
                    {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("");}
#line 6478 "bison_parser.cpp"
    break;

  case 268:
#line 1535 "bison_parser.y"
                      { (yyval.column_type_t) = (yyvsp[0].column_type_t);  }
#line 6484 "bison_parser.cpp"
    break;

  case 269:
#line 1536 "bison_parser.y"
            { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INT"); }
#line 6490 "bison_parser.cpp"
    break;

  case 270:
#line 1537 "bison_parser.y"
                { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INTEGER"); }
#line 6496 "bison_parser.cpp"
    break;

  case 271:
#line 1538 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("LONG"); }
#line 6502 "bison_parser.cpp"
    break;

  case 272:
#line 1539 "bison_parser.y"
              { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("FLOAT"); }
#line 6508 "bison_parser.cpp"
    break;

  case 273:
#line 1540 "bison_parser.y"
               { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DOUBLE"); }
#line 6514 "bison_parser.cpp"
    break;

  case 274:
#line 1541 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("REAL"); }
#line 6520 "bison_parser.cpp"
    break;

  case 275:
#line 1542 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DATE"); }
#line 6526 "bison_parser.cpp"
    break;

  case 276:
#line 1543 "bison_parser.y"
                               { 
            (yyval.column_type_t) = new ColumnType();
            (yyval.column_type_t)->str_val_ = string("VARCHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 6535 "bison_parser.cpp"
    break;

  case 277:
#line 1547 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType(); 
            (yyval.column_type_t)->str_val_ = string("CHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 6543 "bison_parser.cpp"
    break;

  case 278:
#line 1550 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType();
	    (yyval.column_type_t)->str_val_ = string("REAL(") + to_string((yyvsp[-1].ival)) + ")";
	    }
#line 6551 "bison_parser.cpp"
    break;

  case 279:
#line 1553 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("TEXT"); }
#line 6557 "bison_parser.cpp"
    break;

  case 280:
#line 1554 "bison_parser.y"
                                { (yyval.column_type_t) = new ColumnType();
    	(yyval.column_type_t)->str_val_ = string("DATETIME(") + to_string((yyvsp[-1].ival)) + ")";
    	}
#line 6565 "bison_parser.cpp"
    break;

  case 281:
#line 1557 "bison_parser.y"
                   { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string(""); }
#line 6571 "bison_parser.cpp"
    break;

  case 282:
#line 1567 "bison_parser.y"
                         { (yyval.drop_statement_t) = (yyvsp[0].drop_statement_t);  }
#line 6577 "bison_parser.cpp"
    break;

  case 283:
#line 1568 "bison_parser.y"
                                         {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE0;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 6590 "bison_parser.cpp"
    break;

  case 284:
#line 1576 "bison_parser.y"
                                        {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE1;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 6603 "bison_parser.cpp"
    break;

  case 285:
#line 1584 "bison_parser.y"
                                      {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE2;
            (yyval.drop_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 6614 "bison_parser.cpp"
    break;

  case 286:
#line 1590 "bison_parser.y"
                                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE3;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-3].opt_exists_t);
            (yyval.drop_statement_t)->schema_name_ = (yyvsp[-2].schema_name_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 6626 "bison_parser.cpp"
    break;

  case 287:
#line 1598 "bison_parser.y"
                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE4;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 6637 "bison_parser.cpp"
    break;

  case 288:
#line 1607 "bison_parser.y"
                     { (yyval.opt_exists_t) = (yyvsp[0].opt_exists_t);  }
#line 6643 "bison_parser.cpp"
    break;

  case 289:
#line 1608 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string("IF EXISTS"); }
#line 6649 "bison_parser.cpp"
    break;

  case 290:
#line 1609 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string(""); }
#line 6655 "bison_parser.cpp"
    break;

  case 291:
#line 1618 "bison_parser.y"
                           { (yyval.delete_statement_t) = (yyvsp[0].delete_statement_t);  }
#line 6661 "bison_parser.cpp"
    break;

  case 292:
#line 1619 "bison_parser.y"
                                         {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE0;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[-1].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.delete_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
        }
#line 6673 "bison_parser.cpp"
    break;

  case 293:
#line 1629 "bison_parser.y"
                             { (yyval.delete_statement_t) = (yyvsp[0].delete_statement_t);  }
#line 6679 "bison_parser.cpp"
    break;

  case 294:
#line 1630 "bison_parser.y"
                            {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE1;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;

        }
#line 6691 "bison_parser.cpp"
    break;

  case 295:
#line 1645 "bison_parser.y"
                           { (yyval.insert_statement_t) = (yyvsp[0].insert_statement_t);  }
#line 6697 "bison_parser.cpp"
    break;

  case 296:
#line 1646 "bison_parser.y"
                                                                                       {
            (yyval.insert_statement_t) = new InsertStatement();
            (yyval.insert_statement_t)->sub_type_ = CASE0;
            (yyval.insert_statement_t)->insert_type_ = (yyvsp[-6].insert_type_t);
            (yyval.insert_statement_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.insert_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.insert_statement_t)->opt_column_list_ = (yyvsp[-3].opt_column_list_t);
            (yyval.insert_statement_t)->super_list_ = (yyvsp[-1].super_list_t);
            (yyval.insert_statement_t)->opt_upsert_clause_ = (yyvsp[0].opt_upsert_clause_t);
            if((yyval.insert_statement_t)->opt_column_list_->sub_type_ == CASE0){
                for(auto &cname: (yyval.insert_statement_t)->opt_column_list_->ident_comma_list_->v_iden_comma_list_){
                    cname->id_type_ = id_column_name;
                }    
            }
        }
#line 6717 "bison_parser.cpp"
    break;

  case 297:
#line 1661 "bison_parser.y"
                                                                                     {
            (yyval.insert_statement_t) = new InsertStatement();
            (yyval.insert_statement_t)->sub_type_ = CASE1;
            (yyval.insert_statement_t)->insert_type_ = (yyvsp[-5].insert_type_t);
            (yyval.insert_statement_t)->table_name_ = (yyvsp[-3].table_name_t);
            (yyval.insert_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.insert_statement_t)->opt_column_list_ = (yyvsp[-2].opt_column_list_t);
            (yyval.insert_statement_t)->select_no_paren_ = (yyvsp[-1].select_no_paren_t);
            (yyval.insert_statement_t)->opt_upsert_clause_ = (yyvsp[0].opt_upsert_clause_t);
            if((yyval.insert_statement_t)->opt_column_list_->sub_type_ == CASE0){
                for(auto &cname: (yyval.insert_statement_t)->opt_column_list_->ident_comma_list_->v_iden_comma_list_){
                    cname->id_type_ = id_column_name;
                }    
            }
        }
#line 6737 "bison_parser.cpp"
    break;

  case 298:
#line 1681 "bison_parser.y"
                     { (yyval.super_list_t) = (yyvsp[0].super_list_t);  }
#line 6743 "bison_parser.cpp"
    break;

  case 299:
#line 1682 "bison_parser.y"
                            {
            (yyval.super_list_t) = new SuperList(); (yyval.super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
        }
#line 6751 "bison_parser.cpp"
    break;

  case 300:
#line 1685 "bison_parser.y"
                                           {
            (yyvsp[-4].super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
            (yyval.super_list_t) = (yyvsp[-4].super_list_t);
        }
#line 6760 "bison_parser.cpp"
    break;

  case 301:
#line 1692 "bison_parser.y"
                      { (yyval.insert_type_t) = (yyvsp[0].insert_type_t);  }
#line 6766 "bison_parser.cpp"
    break;

  case 302:
#line 1693 "bison_parser.y"
               { (yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE0; (yyval.insert_type_t)->str_val_ = string("INSERT"); }
#line 6772 "bison_parser.cpp"
    break;

  case 303:
#line 1694 "bison_parser.y"
                  {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE1; (yyval.insert_type_t)->str_val_  = string("REPLACE");}
#line 6778 "bison_parser.cpp"
    break;

  case 304:
#line 1695 "bison_parser.y"
                                 {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE2; (yyval.insert_type_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 6784 "bison_parser.cpp"
    break;

  case 305:
#line 1699 "bison_parser.y"
                          { (yyval.opt_column_list_t) = (yyvsp[0].opt_column_list_t);  }
#line 6790 "bison_parser.cpp"
    break;

  case 306:
#line 1700 "bison_parser.y"
                                { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE0; (yyval.opt_column_list_t)->ident_comma_list_ = (yyvsp[-1].ident_commalist_t); }
#line 6796 "bison_parser.cpp"
    break;

  case 307:
#line 1701 "bison_parser.y"
                    { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE1; }
#line 6802 "bison_parser.cpp"
    break;

  case 308:
#line 1711 "bison_parser.y"
                           { (yyval.update_statement_t) = (yyvsp[0].update_statement_t);  }
#line 6808 "bison_parser.cpp"
    break;

  case 309:
#line 1712 "bison_parser.y"
                                                                         {
        (yyval.update_statement_t) = new UpdateStatement();
        (yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
        (yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
        (yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 6819 "bison_parser.cpp"
    break;

  case 310:
#line 1718 "bison_parser.y"
                                                                                       {
    	(yyval.update_statement_t) = new UpdateStatement();
	(yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
	(yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
	(yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 6830 "bison_parser.cpp"
    break;

  case 311:
#line 1727 "bison_parser.y"
                                  { (yyval.update_clause_commalist_t) = (yyvsp[0].update_clause_commalist_t);  }
#line 6836 "bison_parser.cpp"
    break;

  case 312:
#line 1728 "bison_parser.y"
                      { 
            (yyval.update_clause_commalist_t) = new UpdateClauseCommalist(); 
            (yyval.update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
            }
#line 6845 "bison_parser.cpp"
    break;

  case 313:
#line 1732 "bison_parser.y"
                                                  { 
        (yyvsp[-2].update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
        (yyval.update_clause_commalist_t) = (yyvsp[-2].update_clause_commalist_t); }
#line 6853 "bison_parser.cpp"
    break;

  case 314:
#line 1738 "bison_parser.y"
                        { (yyval.update_clause_t) = (yyvsp[0].update_clause_t);  }
#line 6859 "bison_parser.cpp"
    break;

  case 315:
#line 1739 "bison_parser.y"
                            {
            (yyval.update_clause_t) = new UpdateClause();
            (yyval.update_clause_t)->id_ = new Identifier((yyvsp[-2].sval), id_column_name);
            (yyval.update_clause_t)->expr_ = (yyvsp[0].expr_t);
            free((yyvsp[-2].sval));
        }
#line 6870 "bison_parser.cpp"
    break;

  case 316:
#line 1753 "bison_parser.y"
                           { (yyval.select_statement_t) = (yyvsp[0].select_statement_t);  }
#line 6876 "bison_parser.cpp"
    break;

  case 317:
#line 1754 "bison_parser.y"
                                          {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE0;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
        }
#line 6887 "bison_parser.cpp"
    break;

  case 318:
#line 1760 "bison_parser.y"
                                        {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE1;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_no_paren_ = (yyvsp[0].select_no_paren_t);
        }
#line 6898 "bison_parser.cpp"
    break;

  case 319:
#line 1766 "bison_parser.y"
                                                                                                  {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE2;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-5].opt_with_clause_t);
            (yyval.select_statement_t)->select_with_paren_ = (yyvsp[-4].select_with_paren_t);
            (yyval.select_statement_t)->set_operator_ = (yyvsp[-3].set_operator_t);
            (yyval.select_statement_t)->select_paren_or_clause_ = (yyvsp[-2].select_paren_or_clause_t);
            (yyval.select_statement_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_statement_t)->opt_limit_ = (yyvsp[0].opt_limit_t);
            
        }
#line 6914 "bison_parser.cpp"
    break;

  case 320:
#line 1780 "bison_parser.y"
                            { (yyval.select_with_paren_t) = (yyvsp[0].select_with_paren_t);  }
#line 6920 "bison_parser.cpp"
    break;

  case 321:
#line 1781 "bison_parser.y"
                                { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE0; (yyval.select_with_paren_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 6926 "bison_parser.cpp"
    break;

  case 322:
#line 1782 "bison_parser.y"
                                  { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE1; (yyval.select_with_paren_t)->select_with_paren_=(yyvsp[-1].select_with_paren_t);}
#line 6932 "bison_parser.cpp"
    break;

  case 323:
#line 1786 "bison_parser.y"
                                 { (yyval.select_paren_or_clause_t) = (yyvsp[0].select_paren_or_clause_t);  }
#line 6938 "bison_parser.cpp"
    break;

  case 324:
#line 1787 "bison_parser.y"
                          {(yyval.select_paren_or_clause_t) = new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE0; (yyval.select_paren_or_clause_t)->select_with_paren_=(yyvsp[0].select_with_paren_t);}
#line 6944 "bison_parser.cpp"
    break;

  case 325:
#line 1788 "bison_parser.y"
                      {(yyval.select_paren_or_clause_t)=new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE1; (yyval.select_paren_or_clause_t)->select_clause_=(yyvsp[0].select_clause_t);}
#line 6950 "bison_parser.cpp"
    break;

  case 326:
#line 1792 "bison_parser.y"
                          { (yyval.select_no_paren_t) = (yyvsp[0].select_no_paren_t);  }
#line 6956 "bison_parser.cpp"
    break;

  case 327:
#line 1793 "bison_parser.y"
                                          {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE0;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-2].select_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);
        }
#line 6968 "bison_parser.cpp"
    break;

  case 328:
#line 1800 "bison_parser.y"
                                                                              {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE1;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-4].select_clause_t);
            (yyval.select_no_paren_t)->set_operator_ = (yyvsp[-3].set_operator_t);
            (yyval.select_no_paren_t)->select_paren_or_clause_ = (yyvsp[-2].select_paren_or_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);    
        }
#line 6982 "bison_parser.cpp"
    break;

  case 329:
#line 1812 "bison_parser.y"
                       { (yyval.set_operator_t) = (yyvsp[0].set_operator_t);  }
#line 6988 "bison_parser.cpp"
    break;

  case 330:
#line 1813 "bison_parser.y"
                         {
            (yyval.set_operator_t) = new SetOperator();
            (yyval.set_operator_t)->set_type_ = (yyvsp[-1].set_type_t);
            (yyval.set_operator_t)->opt_all_ = (yyvsp[0].opt_all_t);
            }
#line 6998 "bison_parser.cpp"
    break;

  case 331:
#line 1821 "bison_parser.y"
                   { (yyval.set_type_t) = (yyvsp[0].set_type_t);  }
#line 7004 "bison_parser.cpp"
    break;

  case 332:
#line 1822 "bison_parser.y"
              {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("UNION");}
#line 7010 "bison_parser.cpp"
    break;

  case 333:
#line 1823 "bison_parser.y"
                  {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("INTERSECT");}
#line 7016 "bison_parser.cpp"
    break;

  case 334:
#line 1824 "bison_parser.y"
                {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("EXCEPT");}
#line 7022 "bison_parser.cpp"
    break;

  case 335:
#line 1828 "bison_parser.y"
                  { (yyval.opt_all_t) = (yyvsp[0].opt_all_t);  }
#line 7028 "bison_parser.cpp"
    break;

  case 336:
#line 1829 "bison_parser.y"
            {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("ALL");}
#line 7034 "bison_parser.cpp"
    break;

  case 337:
#line 1830 "bison_parser.y"
                    {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("");}
#line 7040 "bison_parser.cpp"
    break;

  case 338:
#line 1834 "bison_parser.y"
                        { (yyval.select_clause_t) = (yyvsp[0].select_clause_t);  }
#line 7046 "bison_parser.cpp"
    break;

  case 339:
#line 1835 "bison_parser.y"
                                                                                    {
            (yyval.select_clause_t) = new SelectClause();
            (yyval.select_clause_t)->sub_type_ = CASE0;
            (yyval.select_clause_t)->opt_top_ = (yyvsp[-5].opt_top_t);
            (yyval.select_clause_t)->opt_distinct_ = (yyvsp[-4].opt_distinct_t);
            (yyval.select_clause_t)->select_list_ = (yyvsp[-3].select_list_t);
            (yyval.select_clause_t)->opt_from_clause_ = (yyvsp[-2].opt_from_clause_t);
            (yyval.select_clause_t)->opt_where_ = (yyvsp[-1].opt_where_t);
            (yyval.select_clause_t)->opt_group_ = (yyvsp[0].opt_group_t);
        }
#line 7061 "bison_parser.cpp"
    break;

  case 340:
#line 1846 "bison_parser.y"
                                                                                                  {
            (yyval.select_clause_t) = new SelectClause();
            (yyval.select_clause_t)->sub_type_ = CASE1;
            (yyval.select_clause_t)->opt_top_ = (yyvsp[-6].opt_top_t);
            (yyval.select_clause_t)->opt_distinct_ = (yyvsp[-5].opt_distinct_t);
            (yyval.select_clause_t)->select_list_ = (yyvsp[-4].select_list_t);
            (yyval.select_clause_t)->opt_from_clause_ = (yyvsp[-3].opt_from_clause_t);
            (yyval.select_clause_t)->opt_where_ = (yyvsp[-2].opt_where_t);
            (yyval.select_clause_t)->opt_group_ = (yyvsp[-1].opt_group_t);
            (yyval.select_clause_t)->window_clause_ = (yyvsp[0].window_clause_t);
        }
#line 7077 "bison_parser.cpp"
    break;

  case 341:
#line 1860 "bison_parser.y"
                        { (yyval.window_clause_t) = (yyvsp[0].window_clause_t);  }
#line 7083 "bison_parser.cpp"
    break;

  case 342:
#line 1861 "bison_parser.y"
                               {(yyval.window_clause_t) = new WindowClause(); (yyval.window_clause_t)->windowdefn_list_ = (yyvsp[0].window_defn_list_t);}
#line 7089 "bison_parser.cpp"
    break;

  case 343:
#line 1865 "bison_parser.y"
                          { (yyval.window_defn_list_t) = (yyvsp[0].window_defn_list_t);  }
#line 7095 "bison_parser.cpp"
    break;

  case 344:
#line 1866 "bison_parser.y"
                   {(yyval.window_defn_list_t) = new WindowDefnList(); (yyval.window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t));}
#line 7101 "bison_parser.cpp"
    break;

  case 345:
#line 1867 "bison_parser.y"
                                       {(yyvsp[-2].window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t)); (yyval.window_defn_list_t) = (yyvsp[-2].window_defn_list_t);}
#line 7107 "bison_parser.cpp"
    break;

  case 346:
#line 1871 "bison_parser.y"
                     { (yyval.window_defn_t) = (yyvsp[0].window_defn_t);  }
#line 7113 "bison_parser.cpp"
    break;

  case 347:
#line 1872 "bison_parser.y"
                                     {(yyval.window_defn_t) = new WindowDefn(); (yyval.window_defn_t)->id_ = new Identifier((yyvsp[-4].sval)); (yyval.window_defn_t)->window_ = (yyvsp[-1].window_t); free((yyvsp[-4].sval));}
#line 7119 "bison_parser.cpp"
    break;

  case 348:
#line 1876 "bison_parser.y"
                 { (yyval.window_t) = (yyvsp[0].window_t);  }
#line 7125 "bison_parser.cpp"
    break;

  case 349:
#line 1877 "bison_parser.y"
                                                                        {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE0;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-5].opt_base_window_name_t);
            (yyval.window_t)->expr_list_ = (yyvsp[-2].expr_list_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 7138 "bison_parser.cpp"
    break;

  case 350:
#line 1885 "bison_parser.y"
                                                 {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE1;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-2].opt_base_window_name_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 7150 "bison_parser.cpp"
    break;

  case 351:
#line 1895 "bison_parser.y"
                               { (yyval.opt_base_window_name_t) = (yyvsp[0].opt_base_window_name_t);  }
#line 7156 "bison_parser.cpp"
    break;

  case 352:
#line 1896 "bison_parser.y"
                   {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE0; (yyval.opt_base_window_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 7162 "bison_parser.cpp"
    break;

  case 353:
#line 1897 "bison_parser.y"
                  {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE1;}
#line 7168 "bison_parser.cpp"
    break;

  case 354:
#line 1901 "bison_parser.y"
                    { (yyval.opt_frame_t) = (yyvsp[0].opt_frame_t);  }
#line 7174 "bison_parser.cpp"
    break;

  case 355:
#line 1902 "bison_parser.y"
                                                      {
            (yyval.opt_frame_t) = new OptFrame(); 
            (yyval.opt_frame_t)->sub_type_ = CASE0; 
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-2].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-1].frame_bound_s_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 7186 "bison_parser.cpp"
    break;

  case 356:
#line 1909 "bison_parser.y"
                                                                                {
            (yyval.opt_frame_t) = new OptFrame();
            (yyval.opt_frame_t)->sub_type_ = CASE1;
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-5].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-3].frame_bound_s_t);
            (yyval.opt_frame_t)->frame_bound_e_ = (yyvsp[-1].frame_bound_e_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 7199 "bison_parser.cpp"
    break;

  case 357:
#line 1917 "bison_parser.y"
                  {(yyval.opt_frame_t) = new OptFrame(); (yyval.opt_frame_t)->sub_type_ = CASE2;}
#line 7205 "bison_parser.cpp"
    break;

  case 358:
#line 1921 "bison_parser.y"
                        { (yyval.range_or_rows_t) = (yyvsp[0].range_or_rows_t);  }
#line 7211 "bison_parser.cpp"
    break;

  case 359:
#line 1922 "bison_parser.y"
              {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("RANGE");}
#line 7217 "bison_parser.cpp"
    break;

  case 360:
#line 1923 "bison_parser.y"
             {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("ROWS");}
#line 7223 "bison_parser.cpp"
    break;

  case 361:
#line 1924 "bison_parser.y"
               {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("GROUPS");}
#line 7229 "bison_parser.cpp"
    break;

  case 362:
#line 1928 "bison_parser.y"
                        { (yyval.frame_bound_s_t) = (yyvsp[0].frame_bound_s_t);  }
#line 7235 "bison_parser.cpp"
    break;

  case 363:
#line 1929 "bison_parser.y"
                    {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE0; (yyval.frame_bound_s_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 7241 "bison_parser.cpp"
    break;

  case 364:
#line 1930 "bison_parser.y"
                            {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE1;}
#line 7247 "bison_parser.cpp"
    break;

  case 365:
#line 1934 "bison_parser.y"
                        { (yyval.frame_bound_e_t) = (yyvsp[0].frame_bound_e_t);  }
#line 7253 "bison_parser.cpp"
    break;

  case 366:
#line 1935 "bison_parser.y"
                    {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE0; (yyval.frame_bound_e_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 7259 "bison_parser.cpp"
    break;

  case 367:
#line 1936 "bison_parser.y"
                            {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE1;}
#line 7265 "bison_parser.cpp"
    break;

  case 368:
#line 1940 "bison_parser.y"
                      { (yyval.frame_bound_t) = (yyvsp[0].frame_bound_t);  }
#line 7271 "bison_parser.cpp"
    break;

  case 369:
#line 1941 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE0; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 7277 "bison_parser.cpp"
    break;

  case 370:
#line 1942 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE1; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 7283 "bison_parser.cpp"
    break;

  case 371:
#line 1943 "bison_parser.y"
                    {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE2;}
#line 7289 "bison_parser.cpp"
    break;

  case 372:
#line 1947 "bison_parser.y"
                            { (yyval.opt_frame_exclude_t) = (yyvsp[0].opt_frame_exclude_t);  }
#line 7295 "bison_parser.cpp"
    break;

  case 373:
#line 1948 "bison_parser.y"
                              {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE0; (yyval.opt_frame_exclude_t)->frame_exclude_ = (yyvsp[0].frame_exclude_t);}
#line 7301 "bison_parser.cpp"
    break;

  case 374:
#line 1949 "bison_parser.y"
                    {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE1; }
#line 7307 "bison_parser.cpp"
    break;

  case 375:
#line 1953 "bison_parser.y"
                        { (yyval.frame_exclude_t) = (yyvsp[0].frame_exclude_t);  }
#line 7313 "bison_parser.cpp"
    break;

  case 376:
#line 1954 "bison_parser.y"
                  {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("NO OTHERS");}
#line 7319 "bison_parser.cpp"
    break;

  case 377:
#line 1955 "bison_parser.y"
                    {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("CURRENT ROW");}
#line 7325 "bison_parser.cpp"
    break;

  case 378:
#line 1956 "bison_parser.y"
              {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("GROUP");}
#line 7331 "bison_parser.cpp"
    break;

  case 379:
#line 1957 "bison_parser.y"
             {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("TIES");}
#line 7337 "bison_parser.cpp"
    break;

  case 380:
#line 1962 "bison_parser.y"
                       { (yyval.opt_distinct_t) = (yyvsp[0].opt_distinct_t);  }
#line 7343 "bison_parser.cpp"
    break;

  case 381:
#line 1963 "bison_parser.y"
                 { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("DISTINCT");}
#line 7349 "bison_parser.cpp"
    break;

  case 382:
#line 1964 "bison_parser.y"
                    { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("");}
#line 7355 "bison_parser.cpp"
    break;

  case 383:
#line 1968 "bison_parser.y"
                      { (yyval.select_list_t) = (yyvsp[0].select_list_t);  }
#line 7361 "bison_parser.cpp"
    break;

  case 384:
#line 1969 "bison_parser.y"
                  {
            (yyval.select_list_t) = new SelectList();
            (yyval.select_list_t)->expr_list_ = (yyvsp[0].expr_list_t);
        }
#line 7370 "bison_parser.cpp"
    break;

  case 385:
#line 1976 "bison_parser.y"
                          { (yyval.opt_from_clause_t) = (yyvsp[0].opt_from_clause_t);  }
#line 7376 "bison_parser.cpp"
    break;

  case 386:
#line 1977 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE0; (yyval.opt_from_clause_t)->from_clause_ = (yyvsp[0].from_clause_t);}
#line 7382 "bison_parser.cpp"
    break;

  case 387:
#line 1978 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE1;}
#line 7388 "bison_parser.cpp"
    break;

  case 388:
#line 1982 "bison_parser.y"
                      { (yyval.from_clause_t) = (yyvsp[0].from_clause_t);  }
#line 7394 "bison_parser.cpp"
    break;

  case 389:
#line 1983 "bison_parser.y"
                       { (yyval.from_clause_t) = new FromClause(); (yyval.from_clause_t)->table_ref_ = (yyvsp[0].table_ref_t);}
#line 7400 "bison_parser.cpp"
    break;

  case 390:
#line 1988 "bison_parser.y"
                    { (yyval.opt_where_t) = (yyvsp[0].opt_where_t);  }
#line 7406 "bison_parser.cpp"
    break;

  case 391:
#line 1989 "bison_parser.y"
                   { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE0; (yyval.opt_where_t)->expr_ = (yyvsp[0].expr_t); }
#line 7412 "bison_parser.cpp"
    break;

  case 392:
#line 1990 "bison_parser.y"
                             {  /*TODO*/  (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1; }
#line 7418 "bison_parser.cpp"
    break;

  case 393:
#line 1991 "bison_parser.y"
                           { /*TODO*/ (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1; }
#line 7424 "bison_parser.cpp"
    break;

  case 394:
#line 1992 "bison_parser.y"
                    { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1;}
#line 7430 "bison_parser.cpp"
    break;

  case 395:
#line 1996 "bison_parser.y"
                    { (yyval.opt_group_t) = (yyvsp[0].opt_group_t);  }
#line 7436 "bison_parser.cpp"
    break;

  case 396:
#line 1997 "bison_parser.y"
                                      {
            (yyval.opt_group_t) = new OptGroup();
            (yyval.opt_group_t)->sub_type_ = CASE0;
            (yyval.opt_group_t)->expr_list_ = (yyvsp[-1].expr_list_t);
            (yyval.opt_group_t)->opt_having_ = (yyvsp[0].opt_having_t);
        }
#line 7447 "bison_parser.cpp"
    break;

  case 397:
#line 2003 "bison_parser.y"
                    { (yyval.opt_group_t) = new OptGroup(); (yyval.opt_group_t)->sub_type_ = CASE1;}
#line 7453 "bison_parser.cpp"
    break;

  case 398:
#line 2007 "bison_parser.y"
                     { (yyval.opt_having_t) = (yyvsp[0].opt_having_t);  }
#line 7459 "bison_parser.cpp"
    break;

  case 399:
#line 2008 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE0; (yyval.opt_having_t)->expr_ = (yyvsp[0].expr_t); }
#line 7465 "bison_parser.cpp"
    break;

  case 400:
#line 2009 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE1;}
#line 7471 "bison_parser.cpp"
    break;

  case 401:
#line 2012 "bison_parser.y"
                    { (yyval.opt_order_t) = (yyvsp[0].opt_order_t);  }
#line 7477 "bison_parser.cpp"
    break;

  case 402:
#line 2013 "bison_parser.y"
                                        { (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE0; (yyval.opt_order_t)->order_list_ = (yyvsp[-1].order_list_t); (yyvsp[0].opt_collate_t)->deep_delete(); }
#line 7483 "bison_parser.cpp"
    break;

  case 403:
#line 2014 "bison_parser.y"
                    {  (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE1;}
#line 7489 "bison_parser.cpp"
    break;

  case 404:
#line 2018 "bison_parser.y"
                     { (yyval.order_list_t) = (yyvsp[0].order_list_t);  }
#line 7495 "bison_parser.cpp"
    break;

  case 405:
#line 2019 "bison_parser.y"
                   { (yyval.order_list_t) = new OrderList(); (yyval.order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); }
#line 7501 "bison_parser.cpp"
    break;

  case 406:
#line 2020 "bison_parser.y"
                                  { (yyvsp[-2].order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); (yyval.order_list_t) = (yyvsp[-2].order_list_t); }
#line 7507 "bison_parser.cpp"
    break;

  case 407:
#line 2024 "bison_parser.y"
                     { (yyval.order_desc_t) = (yyvsp[0].order_desc_t);  }
#line 7513 "bison_parser.cpp"
    break;

  case 408:
#line 2025 "bison_parser.y"
                                    { (yyval.order_desc_t) = new OrderDesc(); (yyval.order_desc_t)->expr_ = (yyvsp[-2].expr_t); (yyval.order_desc_t)->opt_order_type_ = (yyvsp[-1].opt_order_type_t); (yyval.order_desc_t)->opt_null_ = (yyvsp[0].opt_null_t);}
#line 7519 "bison_parser.cpp"
    break;

  case 409:
#line 2029 "bison_parser.y"
                         { (yyval.opt_order_type_t) = (yyvsp[0].opt_order_type_t);  }
#line 7525 "bison_parser.cpp"
    break;

  case 410:
#line 2030 "bison_parser.y"
            { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("ASC"); }
#line 7531 "bison_parser.cpp"
    break;

  case 411:
#line 2031 "bison_parser.y"
             { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("DESC"); }
#line 7537 "bison_parser.cpp"
    break;

  case 412:
#line 2032 "bison_parser.y"
                    { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string(""); }
#line 7543 "bison_parser.cpp"
    break;

  case 413:
#line 2037 "bison_parser.y"
                  { (yyval.opt_top_t) = (yyvsp[0].opt_top_t);  }
#line 7549 "bison_parser.cpp"
    break;

  case 414:
#line 2038 "bison_parser.y"
                        { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE0;
            (yyval.opt_top_t)->int_literal_ = (yyvsp[0].int_literal_t);
            }
#line 7559 "bison_parser.cpp"
    break;

  case 415:
#line 2043 "bison_parser.y"
                    { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE1;
            }
#line 7568 "bison_parser.cpp"
    break;

  case 416:
#line 2050 "bison_parser.y"
                    { (yyval.opt_limit_t) = (yyvsp[0].opt_limit_t);  }
#line 7574 "bison_parser.cpp"
    break;

  case 417:
#line 2051 "bison_parser.y"
                   { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE0; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7580 "bison_parser.cpp"
    break;

  case 418:
#line 2052 "bison_parser.y"
                    { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE1; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7586 "bison_parser.cpp"
    break;

  case 419:
#line 2053 "bison_parser.y"
                               { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE2; (yyval.opt_limit_t)->expr1_ = (yyvsp[-2].expr_t); (yyval.opt_limit_t)->expr2_ = (yyvsp[0].expr_t);}
#line 7592 "bison_parser.cpp"
    break;

  case 420:
#line 2054 "bison_parser.y"
                  { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE3;}
#line 7598 "bison_parser.cpp"
    break;

  case 421:
#line 2055 "bison_parser.y"
                              { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE4; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7604 "bison_parser.cpp"
    break;

  case 422:
#line 2056 "bison_parser.y"
                    { (yyval.opt_limit_t) = nullptr; }
#line 7610 "bison_parser.cpp"
    break;

  case 423:
#line 2063 "bison_parser.y"
                    { (yyval.expr_list_t) = (yyvsp[0].expr_list_t);  }
#line 7616 "bison_parser.cpp"
    break;

  case 424:
#line 2064 "bison_parser.y"
                   { 
            (yyval.expr_list_t) = new ExprList(); 
            (yyval.expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
            }
#line 7625 "bison_parser.cpp"
    break;

  case 425:
#line 2068 "bison_parser.y"
                                 { 
        (yyvsp[-2].expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
        (yyval.expr_list_t) = (yyvsp[-2].expr_list_t); }
#line 7633 "bison_parser.cpp"
    break;

  case 426:
#line 2074 "bison_parser.y"
                           { (yyval.opt_literal_list_t) = (yyvsp[0].opt_literal_list_t);  }
#line 7639 "bison_parser.cpp"
    break;

  case 427:
#line 2075 "bison_parser.y"
                     { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE0;
            (yyval.opt_literal_list_t)->literal_list_ = (yyvsp[0].literal_list_t);
            }
#line 7649 "bison_parser.cpp"
    break;

  case 428:
#line 2080 "bison_parser.y"
                    { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE1; }
#line 7657 "bison_parser.cpp"
    break;

  case 429:
#line 2086 "bison_parser.y"
                       { (yyval.literal_list_t) = (yyvsp[0].literal_list_t);  }
#line 7663 "bison_parser.cpp"
    break;

  case 430:
#line 2087 "bison_parser.y"
                { 
            (yyval.literal_list_t) = new LiteralList(); 
            (yyval.literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
            }
#line 7672 "bison_parser.cpp"
    break;

  case 431:
#line 2091 "bison_parser.y"
                                 { 
        (yyvsp[-2].literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
        (yyval.literal_list_t) = (yyvsp[-2].literal_list_t); 
        }
#line 7681 "bison_parser.cpp"
    break;

  case 432:
#line 2098 "bison_parser.y"
                     { (yyval.expr_alias_t) = (yyvsp[0].expr_alias_t);  }
#line 7687 "bison_parser.cpp"
    break;

  case 433:
#line 2099 "bison_parser.y"
                       {
            (yyval.expr_alias_t) = new ExprAlias();
            (yyval.expr_alias_t)->expr_ = (yyvsp[-1].expr_t);
            (yyval.expr_alias_t)->opt_alias_ = (yyvsp[0].opt_alias_t);
        }
#line 7697 "bison_parser.cpp"
    break;

  case 434:
#line 2107 "bison_parser.y"
               { (yyval.expr_t) = (yyvsp[0].expr_t);  }
#line 7703 "bison_parser.cpp"
    break;

  case 435:
#line 2108 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].operand_t);}
#line 7709 "bison_parser.cpp"
    break;

  case 436:
#line 2109 "bison_parser.y"
                     {(yyval.expr_t) = (yyvsp[0].between_expr_t);}
#line 7715 "bison_parser.cpp"
    break;

  case 437:
#line 2110 "bison_parser.y"
                   {(yyval.expr_t) = (yyvsp[0].logic_expr_t);}
#line 7721 "bison_parser.cpp"
    break;

  case 438:
#line 2111 "bison_parser.y"
                    {(yyval.expr_t) = (yyvsp[0].exists_expr_t);}
#line 7727 "bison_parser.cpp"
    break;

  case 439:
#line 2112 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].in_expr_t);}
#line 7733 "bison_parser.cpp"
    break;

  case 440:
#line 2113 "bison_parser.y"
                  {(yyval.expr_t) = (yyvsp[0].cast_expr_t);}
#line 7739 "bison_parser.cpp"
    break;

  case 441:
#line 2117 "bison_parser.y"
                  { (yyval.operand_t) = (yyvsp[0].operand_t);  }
#line 7745 "bison_parser.cpp"
    break;

  case 442:
#line 2118 "bison_parser.y"
                     { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE0; (yyval.operand_t)->expr_ = (yyvsp[-1].expr_t); }
#line 7751 "bison_parser.cpp"
    break;

  case 443:
#line 2119 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_index_t); }
#line 7757 "bison_parser.cpp"
    break;

  case 444:
#line 2120 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].scalar_expr_t); }
#line 7763 "bison_parser.cpp"
    break;

  case 445:
#line 2121 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].unary_expr_t); }
#line 7769 "bison_parser.cpp"
    break;

  case 446:
#line 2122 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].binary_expr_t); }
#line 7775 "bison_parser.cpp"
    break;

  case 447:
#line 2123 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].case_expr_t); }
#line 7781 "bison_parser.cpp"
    break;

  case 448:
#line 2124 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].function_expr_t); }
#line 7787 "bison_parser.cpp"
    break;

  case 449:
#line 2125 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].extract_expr_t); }
#line 7793 "bison_parser.cpp"
    break;

  case 450:
#line 2126 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_expr_t); }
#line 7799 "bison_parser.cpp"
    break;

  case 451:
#line 2127 "bison_parser.y"
                                { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE2; (yyval.operand_t)->select_no_paren_ = (yyvsp[-1].select_no_paren_t); }
#line 7805 "bison_parser.cpp"
    break;

  case 452:
#line 2131 "bison_parser.y"
                    { (yyval.cast_expr_t) = (yyvsp[0].cast_expr_t);  }
#line 7811 "bison_parser.cpp"
    break;

  case 453:
#line 2132 "bison_parser.y"
                                             {
		    (yyval.cast_expr_t) = new CastExpr();
		    (yyval.cast_expr_t)->expr_ = (yyvsp[-3].expr_t);
            (yyval.cast_expr_t)->column_type_ = (yyvsp[-1].column_type_t);
	    }
#line 7821 "bison_parser.cpp"
    break;

  case 454:
#line 2140 "bison_parser.y"
                      { (yyval.scalar_expr_t) = (yyvsp[0].scalar_expr_t);  }
#line 7827 "bison_parser.cpp"
    break;

  case 455:
#line 2141 "bison_parser.y"
                    {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE0; (yyval.scalar_expr_t)->column_name_ = (yyvsp[0].column_name_t);}
#line 7833 "bison_parser.cpp"
    break;

  case 456:
#line 2142 "bison_parser.y"
                {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE1; (yyval.scalar_expr_t)->literal_ = (yyvsp[0].literal_t);}
#line 7839 "bison_parser.cpp"
    break;

  case 457:
#line 2146 "bison_parser.y"
                     { (yyval.unary_expr_t) = (yyvsp[0].unary_expr_t);  }
#line 7845 "bison_parser.cpp"
    break;

  case 458:
#line 2147 "bison_parser.y"
                    { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE0;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("-");
            }
#line 7856 "bison_parser.cpp"
    break;

  case 459:
#line 2153 "bison_parser.y"
                    { 
        (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE1;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("NOT");
        }
#line 7867 "bison_parser.cpp"
    break;

  case 460:
#line 2159 "bison_parser.y"
                       { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE2;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-1].operand_t);
            (yyval.unary_expr_t)->operator_ = string("ISNULL");
        }
#line 7878 "bison_parser.cpp"
    break;

  case 461:
#line 2165 "bison_parser.y"
                        { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE3;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-2].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NULL");
        }
#line 7889 "bison_parser.cpp"
    break;

  case 462:
#line 2171 "bison_parser.y"
                            { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE4;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-3].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NOT NULL");
        }
#line 7900 "bison_parser.cpp"
    break;

  case 463:
#line 2180 "bison_parser.y"
                      { (yyval.binary_expr_t) = (yyvsp[0].binary_expr_t);  }
#line 7906 "bison_parser.cpp"
    break;

  case 464:
#line 2181 "bison_parser.y"
                  {(yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE0; (yyval.binary_expr_t)->comp_expr_ = (yyvsp[0].comp_expr_t);}
#line 7912 "bison_parser.cpp"
    break;

  case 465:
#line 2182 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("-");}
#line 7918 "bison_parser.cpp"
    break;

  case 466:
#line 2183 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("+");}
#line 7924 "bison_parser.cpp"
    break;

  case 467:
#line 2184 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("/");}
#line 7930 "bison_parser.cpp"
    break;

  case 468:
#line 2185 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("*");}
#line 7936 "bison_parser.cpp"
    break;

  case 469:
#line 2186 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("%");}
#line 7942 "bison_parser.cpp"
    break;

  case 470:
#line 2187 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("^");}
#line 7948 "bison_parser.cpp"
    break;

  case 471:
#line 2188 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("LIKE");}
#line 7954 "bison_parser.cpp"
    break;

  case 472:
#line 2189 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-3].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("NOT LIKE");}
#line 7960 "bison_parser.cpp"
    break;

  case 473:
#line 2190 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("ILIKE");}
#line 7966 "bison_parser.cpp"
    break;

  case 474:
#line 2191 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("CONCAT");}
#line 7972 "bison_parser.cpp"
    break;

  case 475:
#line 2192 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("GLOB");}
#line 7978 "bison_parser.cpp"
    break;

  case 476:
#line 2193 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("MATCH");}
#line 7984 "bison_parser.cpp"
    break;

  case 477:
#line 2194 "bison_parser.y"
                               { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("REGEX");}
#line 7990 "bison_parser.cpp"
    break;

  case 478:
#line 2198 "bison_parser.y"
                     { (yyval.logic_expr_t) = (yyvsp[0].logic_expr_t);  }
#line 7996 "bison_parser.cpp"
    break;

  case 479:
#line 2199 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("AND"); }
#line 8002 "bison_parser.cpp"
    break;

  case 480:
#line 2200 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("OR"); }
#line 8008 "bison_parser.cpp"
    break;

  case 481:
#line 2204 "bison_parser.y"
                  { (yyval.in_expr_t) = (yyvsp[0].in_expr_t);  }
#line 8014 "bison_parser.cpp"
    break;

  case 482:
#line 2205 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE0; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 8020 "bison_parser.cpp"
    break;

  case 483:
#line 2206 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE1; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 8026 "bison_parser.cpp"
    break;

  case 484:
#line 2207 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE2; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8032 "bison_parser.cpp"
    break;

  case 485:
#line 2208 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE3; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8038 "bison_parser.cpp"
    break;

  case 486:
#line 2214 "bison_parser.y"
                    { (yyval.case_expr_t) = (yyvsp[0].case_expr_t);  }
#line 8044 "bison_parser.cpp"
    break;

  case 487:
#line 2215 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE0; (yyval.case_expr_t)->case_expr_=(yyvsp[-2].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 8050 "bison_parser.cpp"
    break;

  case 488:
#line 2216 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE1; (yyval.case_expr_t)->case_expr_=(yyvsp[-4].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t);}
#line 8056 "bison_parser.cpp"
    break;

  case 489:
#line 2217 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE2; (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 8062 "bison_parser.cpp"
    break;

  case 490:
#line 2218 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE3; (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); }
#line 8068 "bison_parser.cpp"
    break;

  case 491:
#line 2222 "bison_parser.y"
                    { (yyval.case_list_t) = (yyvsp[0].case_list_t);  }
#line 8074 "bison_parser.cpp"
    break;

  case 492:
#line 2223 "bison_parser.y"
                                         { (yyval.case_list_t) = new CaseList(); (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t),(yyvsp[0].expr_t))); }
#line 8080 "bison_parser.cpp"
    break;

  case 493:
#line 2224 "bison_parser.y"
                                         { (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t), (yyvsp[0].expr_t))); (yyval.case_list_t) = (yyvsp[-4].case_list_t); }
#line 8086 "bison_parser.cpp"
    break;

  case 494:
#line 2228 "bison_parser.y"
                      { (yyval.exists_expr_t) = (yyvsp[0].exists_expr_t);  }
#line 8092 "bison_parser.cpp"
    break;

  case 495:
#line 2229 "bison_parser.y"
                                       { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE0; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8098 "bison_parser.cpp"
    break;

  case 496:
#line 2230 "bison_parser.y"
                                           { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE1; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8104 "bison_parser.cpp"
    break;

  case 497:
#line 2234 "bison_parser.y"
                    { (yyval.comp_expr_t) = (yyvsp[0].comp_expr_t);  }
#line 8110 "bison_parser.cpp"
    break;

  case 498:
#line 2235 "bison_parser.y"
                                    {(yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("="); }
#line 8116 "bison_parser.cpp"
    break;

  case 499:
#line 2236 "bison_parser.y"
                                        { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("=="); }
#line 8122 "bison_parser.cpp"
    break;

  case 500:
#line 2237 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("!="); }
#line 8128 "bison_parser.cpp"
    break;

  case 501:
#line 2238 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<"); }
#line 8134 "bison_parser.cpp"
    break;

  case 502:
#line 2239 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">"); }
#line 8140 "bison_parser.cpp"
    break;

  case 503:
#line 2240 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<="); }
#line 8146 "bison_parser.cpp"
    break;

  case 504:
#line 2241 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">="); }
#line 8152 "bison_parser.cpp"
    break;

  case 505:
#line 2245 "bison_parser.y"
                        { (yyval.function_expr_t) = (yyvsp[0].function_expr_t);  }
#line 8158 "bison_parser.cpp"
    break;

  case 506:
#line 2246 "bison_parser.y"
                                                                   { 
                   (yyval.function_expr_t) = new FunctionExpr(); 
                   (yyval.function_expr_t)->sub_type_ = CASE0; 
                   (yyval.function_expr_t)->id_ = new Identifier((yyvsp[-4].sval)); 
                   (yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
                   (yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
                   free((yyvsp[-4].sval));
                   }
#line 8171 "bison_parser.cpp"
    break;

  case 507:
#line 2254 "bison_parser.y"
                                                                                          { 
                   (yyval.function_expr_t) = new FunctionExpr(); 
                   (yyval.function_expr_t)->sub_type_ = CASE1; 
                   (yyval.function_expr_t)->id_ = new Identifier((yyvsp[-6].sval)); 
                   (yyval.function_expr_t)->opt_distinct_ = (yyvsp[-4].opt_distinct_t);
                   (yyval.function_expr_t)->expr_list_ = (yyvsp[-3].expr_list_t);
                   (yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
                   (yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
                   free((yyvsp[-6].sval));
                   }
#line 8186 "bison_parser.cpp"
    break;

  case 508:
#line 2267 "bison_parser.y"
                          { (yyval.opt_over_clause_t) = (yyvsp[0].opt_over_clause_t);  }
#line 8192 "bison_parser.cpp"
    break;

  case 509:
#line 2268 "bison_parser.y"
                            {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE0; (yyval.opt_over_clause_t)->window_ = (yyvsp[-1].window_t);}
#line 8198 "bison_parser.cpp"
    break;

  case 510:
#line 2269 "bison_parser.y"
                                                {
        (yyval.opt_over_clause_t) = new OptOverClause(); 
        (yyval.opt_over_clause_t)->sub_type_ = CASE1; 
        (yyval.opt_over_clause_t)->id_ = new Identifier((yyvsp[0].sval), id_window_name);
        free((yyvsp[0].sval));
    }
#line 8209 "bison_parser.cpp"
    break;

  case 511:
#line 2275 "bison_parser.y"
                  {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE2;}
#line 8215 "bison_parser.cpp"
    break;

  case 512:
#line 2279 "bison_parser.y"
                            { (yyval.opt_filter_clause_t) = (yyvsp[0].opt_filter_clause_t);  }
#line 8221 "bison_parser.cpp"
    break;

  case 513:
#line 2280 "bison_parser.y"
                                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE0; (yyval.opt_filter_clause_t)->expr_ = (yyvsp[-1].expr_t);}
#line 8227 "bison_parser.cpp"
    break;

  case 514:
#line 2281 "bison_parser.y"
                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE1;}
#line 8233 "bison_parser.cpp"
    break;

  case 515:
#line 2286 "bison_parser.y"
                       { (yyval.extract_expr_t) = (yyvsp[0].extract_expr_t);  }
#line 8239 "bison_parser.cpp"
    break;

  case 516:
#line 2287 "bison_parser.y"
                                                     { 
             (yyval.extract_expr_t) = new ExtractExpr();
             (yyval.extract_expr_t)->datetime_field_ = (yyvsp[-3].datetime_field_t);
             (yyval.extract_expr_t)->expr_ = (yyvsp[-1].expr_t); 
             (yyval.extract_expr_t)->sub_type_ = CASE0;
             }
#line 8250 "bison_parser.cpp"
    break;

  case 517:
#line 2296 "bison_parser.y"
                         { (yyval.datetime_field_t) = (yyvsp[0].datetime_field_t);  }
#line 8256 "bison_parser.cpp"
    break;

  case 518:
#line 2297 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("SECOND"); }
#line 8262 "bison_parser.cpp"
    break;

  case 519:
#line 2298 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MINUTE"); }
#line 8268 "bison_parser.cpp"
    break;

  case 520:
#line 2299 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("HOUR"); }
#line 8274 "bison_parser.cpp"
    break;

  case 521:
#line 2300 "bison_parser.y"
            { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("DAY"); }
#line 8280 "bison_parser.cpp"
    break;

  case 522:
#line 2301 "bison_parser.y"
              { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MONTH"); }
#line 8286 "bison_parser.cpp"
    break;

  case 523:
#line 2302 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("YEAR"); }
#line 8292 "bison_parser.cpp"
    break;

  case 524:
#line 2306 "bison_parser.y"
                     { (yyval.array_expr_t) = (yyvsp[0].array_expr_t);  }
#line 8298 "bison_parser.cpp"
    break;

  case 525:
#line 2307 "bison_parser.y"
                                { (yyval.array_expr_t) = new ArrayExpr(); (yyval.array_expr_t)->expr_list_=(yyvsp[-1].expr_list_t); }
#line 8304 "bison_parser.cpp"
    break;

  case 526:
#line 2311 "bison_parser.y"
                      { (yyval.array_index_t) = (yyvsp[0].array_index_t);  }
#line 8310 "bison_parser.cpp"
    break;

  case 527:
#line 2312 "bison_parser.y"
                                    { (yyval.array_index_t) = new ArrayIndex(); (yyval.array_index_t)->operand_ = (yyvsp[-3].operand_t); (yyval.array_index_t)->int_literal_ = (yyvsp[-1].int_literal_t);}
#line 8316 "bison_parser.cpp"
    break;

  case 528:
#line 2316 "bison_parser.y"
                       { (yyval.between_expr_t) = (yyvsp[0].between_expr_t);  }
#line 8322 "bison_parser.cpp"
    break;

  case 529:
#line 2317 "bison_parser.y"
                                            { (yyval.between_expr_t) = new BetweenExpr(); (yyval.between_expr_t)->operand1_=(yyvsp[-4].operand_t); (yyval.between_expr_t)->operand2_=(yyvsp[-2].operand_t); (yyval.between_expr_t)->operand3_=(yyvsp[0].operand_t);}
#line 8328 "bison_parser.cpp"
    break;

  case 530:
#line 2321 "bison_parser.y"
                      { (yyval.column_name_t) = (yyvsp[0].column_name_t);  }
#line 8334 "bison_parser.cpp"
    break;

  case 531:
#line 2322 "bison_parser.y"
                   { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE0; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[0].sval));}
#line 8340 "bison_parser.cpp"
    break;

  case 532:
#line 2323 "bison_parser.y"
                                  { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE1; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); (yyval.column_name_t)->identifier2_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[-2].sval)); free((yyvsp[0].sval));}
#line 8346 "bison_parser.cpp"
    break;

  case 533:
#line 2324 "bison_parser.y"
            { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE2; }
#line 8352 "bison_parser.cpp"
    break;

  case 534:
#line 2325 "bison_parser.y"
                           { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE3; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); free((yyvsp[-2].sval));}
#line 8358 "bison_parser.cpp"
    break;

  case 535:
#line 2329 "bison_parser.y"
                  { (yyval.literal_t) = (yyvsp[0].literal_t);  }
#line 8364 "bison_parser.cpp"
    break;

  case 536:
#line 2330 "bison_parser.y"
                        {(yyval.literal_t)=(yyvsp[0].string_literal_t);}
#line 8370 "bison_parser.cpp"
    break;

  case 537:
#line 2331 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].bool_literal_t);}
#line 8376 "bison_parser.cpp"
    break;

  case 538:
#line 2332 "bison_parser.y"
                     {(yyval.literal_t)=(yyvsp[0].num_literal_t);}
#line 8382 "bison_parser.cpp"
    break;

  case 539:
#line 2333 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].null_literal_t);}
#line 8388 "bison_parser.cpp"
    break;

  case 540:
#line 2334 "bison_parser.y"
                    {(yyval.literal_t)=(yyvsp[0].param_expr_t);}
#line 8394 "bison_parser.cpp"
    break;

  case 541:
#line 2338 "bison_parser.y"
                         { (yyval.string_literal_t) = (yyvsp[0].string_literal_t);  }
#line 8400 "bison_parser.cpp"
    break;

  case 542:
#line 2339 "bison_parser.y"
               { (yyval.string_literal_t) = new StringLiteral(); (yyval.string_literal_t)->str_val_ = (yyvsp[0].sval); free((yyvsp[0].sval));}
#line 8406 "bison_parser.cpp"
    break;

  case 543:
#line 2343 "bison_parser.y"
                       { (yyval.bool_literal_t) = (yyvsp[0].bool_literal_t);  }
#line 8412 "bison_parser.cpp"
    break;

  case 544:
#line 2344 "bison_parser.y"
             { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=true; }
#line 8418 "bison_parser.cpp"
    break;

  case 545:
#line 2345 "bison_parser.y"
              { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=false; }
#line 8424 "bison_parser.cpp"
    break;

  case 546:
#line 2349 "bison_parser.y"
                      { (yyval.num_literal_t) = (yyvsp[0].num_literal_t);  }
#line 8430 "bison_parser.cpp"
    break;

  case 547:
#line 2350 "bison_parser.y"
                 { (yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE0; (yyval.num_literal_t)->f_val_ = (yyvsp[0].fval); }
#line 8436 "bison_parser.cpp"
    break;

  case 548:
#line 2351 "bison_parser.y"
                    {(yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE1; (yyval.num_literal_t)->int_literal_ = (yyvsp[0].int_literal_t);}
#line 8442 "bison_parser.cpp"
    break;

  case 549:
#line 2355 "bison_parser.y"
                      { (yyval.int_literal_t) = (yyvsp[0].int_literal_t);  }
#line 8448 "bison_parser.cpp"
    break;

  case 550:
#line 2356 "bison_parser.y"
               {(yyval.int_literal_t) = new IntLiteral(); (yyval.int_literal_t)->int_val_=(yyvsp[0].ival); }
#line 8454 "bison_parser.cpp"
    break;

  case 551:
#line 2360 "bison_parser.y"
                       { (yyval.null_literal_t) = (yyvsp[0].null_literal_t);  }
#line 8460 "bison_parser.cpp"
    break;

  case 552:
#line 2361 "bison_parser.y"
                 { (yyval.null_literal_t) = new NullLiteral(); }
#line 8466 "bison_parser.cpp"
    break;

  case 553:
#line 2365 "bison_parser.y"
                     { (yyval.param_expr_t) = (yyvsp[0].param_expr_t);  }
#line 8472 "bison_parser.cpp"
    break;

  case 554:
#line 2366 "bison_parser.y"
            {
            (yyval.param_expr_t) = new ParamExpr();
        }
#line 8480 "bison_parser.cpp"
    break;

  case 555:
#line 2378 "bison_parser.y"
                    { (yyval.table_ref_t) = (yyvsp[0].table_ref_t);  }
#line 8486 "bison_parser.cpp"
    break;

  case 556:
#line 2379 "bison_parser.y"
                                                                    {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE0;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-5].table_prefix_t);
            (yyval.table_ref_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-3].opt_alias_t);
            (yyval.table_ref_t)->opt_index_ = (yyvsp[-2].opt_index_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
            (yyval.table_ref_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 8502 "bison_parser.cpp"
    break;

  case 557:
#line 2390 "bison_parser.y"
                                                                            {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE1;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-7].table_prefix_t);
            (yyval.table_ref_t)->table_name_ = (yyvsp[-6].table_name_t);
            (yyval.table_ref_t)->expr_list_ = (yyvsp[-4].expr_list_t);
            (yyval.table_ref_t)->opt_alias_  = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
            (yyval.table_ref_t)->table_name_->table_name_->id_type_ = id_top_table_name;
    }
#line 8518 "bison_parser.cpp"
    break;

  case 558:
#line 2401 "bison_parser.y"
                                                                        {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE2;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->select_no_paren_ = (yyvsp[-4].select_no_paren_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 8532 "bison_parser.cpp"
    break;

  case 559:
#line 2410 "bison_parser.y"
                                                                 {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE3;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->table_ref_ = (yyvsp[-4].table_ref_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 8546 "bison_parser.cpp"
    break;

  case 560:
#line 2422 "bison_parser.y"
                       { (yyval.table_prefix_t) = (yyvsp[0].table_prefix_t);  }
#line 8552 "bison_parser.cpp"
    break;

  case 561:
#line 2423 "bison_parser.y"
                         {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE0;
            (yyval.table_prefix_t)->table_ref_ = (yyvsp[-1].table_ref_t);
            (yyval.table_prefix_t)->join_op_ = (yyvsp[0].join_op_t);
        }
#line 8563 "bison_parser.cpp"
    break;

  case 562:
#line 2429 "bison_parser.y"
                  {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE1;
        }
#line 8572 "bison_parser.cpp"
    break;

  case 563:
#line 2435 "bison_parser.y"
                  { (yyval.join_op_t) = (yyvsp[0].join_op_t);  }
#line 8578 "bison_parser.cpp"
    break;

  case 564:
#line 2436 "bison_parser.y"
            {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE0; }
#line 8584 "bison_parser.cpp"
    break;

  case 565:
#line 2437 "bison_parser.y"
             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE1; }
#line 8590 "bison_parser.cpp"
    break;

  case 566:
#line 2438 "bison_parser.y"
                     {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-1].join_kw_t);}
#line 8596 "bison_parser.cpp"
    break;

  case 567:
#line 2439 "bison_parser.y"
                             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t);}
#line 8602 "bison_parser.cpp"
    break;

  case 568:
#line 2440 "bison_parser.y"
                                {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE3; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-1].sval), id_top_table_name); 
            (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t); 
            free((yyvsp[-1].sval));}
#line 8613 "bison_parser.cpp"
    break;

  case 569:
#line 2446 "bison_parser.y"
                                           {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE4; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-2].sval));
            (yyval.join_op_t)->id2_ = new Identifier((yyvsp[-1].sval));
            (yyval.join_op_t)->join_kw_ = (yyvsp[-3].join_kw_t);
            free((yyvsp[-2].sval));
            free((yyvsp[-1].sval));
        }
#line 8627 "bison_parser.cpp"
    break;

  case 570:
#line 2458 "bison_parser.y"
                    { (yyval.opt_index_t) = (yyvsp[0].opt_index_t);  }
#line 8633 "bison_parser.cpp"
    break;

  case 571:
#line 2459 "bison_parser.y"
                               {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE0; (yyval.opt_index_t)->column_name_ = (yyvsp[0].column_name_t); }
#line 8639 "bison_parser.cpp"
    break;

  case 572:
#line 2460 "bison_parser.y"
                    {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE1; }
#line 8645 "bison_parser.cpp"
    break;

  case 573:
#line 2461 "bison_parser.y"
                  {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE2; }
#line 8651 "bison_parser.cpp"
    break;

  case 574:
#line 2465 "bison_parser.y"
                 { (yyval.opt_on_t) = (yyvsp[0].opt_on_t);  }
#line 8657 "bison_parser.cpp"
    break;

  case 575:
#line 2466 "bison_parser.y"
               {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE0; (yyval.opt_on_t)->expr_ = (yyvsp[0].expr_t); }
#line 8663 "bison_parser.cpp"
    break;

  case 576:
#line 2467 "bison_parser.y"
                  {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE1; }
#line 8669 "bison_parser.cpp"
    break;

  case 577:
#line 2471 "bison_parser.y"
                    { (yyval.opt_using_t) = (yyvsp[0].opt_using_t);  }
#line 8675 "bison_parser.cpp"
    break;

  case 578:
#line 2472 "bison_parser.y"
                                      {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE0; (yyval.opt_using_t)->ident_commalist_ = (yyvsp[-1].ident_commalist_t); }
#line 8681 "bison_parser.cpp"
    break;

  case 579:
#line 2473 "bison_parser.y"
                  {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE1; }
#line 8687 "bison_parser.cpp"
    break;

  case 580:
#line 2478 "bison_parser.y"
                                  { (yyval.table_ref_name_no_alias_t) = (yyvsp[0].table_ref_name_no_alias_t);  }
#line 8693 "bison_parser.cpp"
    break;

  case 581:
#line 2479 "bison_parser.y"
                   {
            (yyval.table_ref_name_no_alias_t) = new TableRefNameNoAlias();
            (yyval.table_ref_name_no_alias_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.table_ref_name_no_alias_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 8703 "bison_parser.cpp"
    break;

  case 582:
#line 2486 "bison_parser.y"
                     { (yyval.table_name_t) = (yyvsp[0].table_name_t);  }
#line 8709 "bison_parser.cpp"
    break;

  case 583:
#line 2487 "bison_parser.y"
                                  { (yyval.table_name_t) = new TableName(); (yyval.table_name_t)->sub_type_ = CASE0; (yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name); (yyval.table_name_t)->database_name_ = NULL; free((yyvsp[0].sval));}
#line 8715 "bison_parser.cpp"
    break;

  case 584:
#line 2488 "bison_parser.y"
                                  { 
			(yyval.table_name_t) = new TableName(); 
			(yyval.table_name_t)->sub_type_ = CASE1; 
			(yyval.table_name_t)->database_name_ = new Identifier((yyvsp[-2].sval),id_database_name); 
			(yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name);
            free((yyvsp[-2].sval));
            free((yyvsp[0].sval));
		}
#line 8728 "bison_parser.cpp"
    break;

  case 585:
#line 2499 "bison_parser.y"
                { (yyval.alias_t) = (yyvsp[0].alias_t);  }
#line 8734 "bison_parser.cpp"
    break;

  case 586:
#line 2500 "bison_parser.y"
                      { (yyval.alias_t) = new Alias(); (yyval.alias_t)->sub_type_ = CASE0; (yyval.alias_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 8740 "bison_parser.cpp"
    break;

  case 587:
#line 2505 "bison_parser.y"
                    { (yyval.opt_alias_t) = (yyvsp[0].opt_alias_t);  }
#line 8746 "bison_parser.cpp"
    break;

  case 588:
#line 2506 "bison_parser.y"
              { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE0; (yyval.opt_alias_t)->alias_=(yyvsp[0].alias_t);}
#line 8752 "bison_parser.cpp"
    break;

  case 589:
#line 2507 "bison_parser.y"
                    { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE1; }
#line 8758 "bison_parser.cpp"
    break;

  case 590:
#line 2515 "bison_parser.y"
                          { (yyval.opt_with_clause_t) = (yyvsp[0].opt_with_clause_t);  }
#line 8764 "bison_parser.cpp"
    break;

  case 591:
#line 2516 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE0; (yyval.opt_with_clause_t)->with_clause_=(yyvsp[0].with_clause_t);}
#line 8770 "bison_parser.cpp"
    break;

  case 592:
#line 2517 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE1; }
#line 8776 "bison_parser.cpp"
    break;

  case 593:
#line 2521 "bison_parser.y"
                      { (yyval.with_clause_t) = (yyvsp[0].with_clause_t);  }
#line 8782 "bison_parser.cpp"
    break;

  case 594:
#line 2522 "bison_parser.y"
                                   { (yyval.with_clause_t) = new WithClause(); (yyval.with_clause_t)->with_description_list_ = (yyvsp[0].with_description_list_t); }
#line 8788 "bison_parser.cpp"
    break;

  case 595:
#line 2526 "bison_parser.y"
                                { (yyval.with_description_list_t) = (yyvsp[0].with_description_list_t);  }
#line 8794 "bison_parser.cpp"
    break;

  case 596:
#line 2527 "bison_parser.y"
                         {
            (yyval.with_description_list_t) = new WithDescriptionList();
            (yyval.with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
        }
#line 8803 "bison_parser.cpp"
    break;

  case 597:
#line 2531 "bison_parser.y"
                                                   {
            (yyvsp[-2].with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
            (yyval.with_description_list_t) = (yyvsp[-2].with_description_list_t);
        }
#line 8812 "bison_parser.cpp"
    break;

  case 598:
#line 2538 "bison_parser.y"
                           { (yyval.with_description_t) = (yyvsp[0].with_description_t);  }
#line 8818 "bison_parser.cpp"
    break;

  case 599:
#line 2539 "bison_parser.y"
                                        {
            (yyval.with_description_t) = new WithDescription();
            (yyval.with_description_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.with_description_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
            free((yyvsp[-2].sval));
        }
#line 8829 "bison_parser.cpp"
    break;

  case 600:
#line 2553 "bison_parser.y"
                  { (yyval.join_kw_t) = (yyvsp[0].join_kw_t);  }
#line 8835 "bison_parser.cpp"
    break;

  case 601:
#line 2554 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("INNER"); }
#line 8841 "bison_parser.cpp"
    break;

  case 602:
#line 2555 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT OUTER"); }
#line 8847 "bison_parser.cpp"
    break;

  case 603:
#line 2556 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT"); }
#line 8853 "bison_parser.cpp"
    break;

  case 604:
#line 2557 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT OUTER"); }
#line 8859 "bison_parser.cpp"
    break;

  case 605:
#line 2558 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT"); }
#line 8865 "bison_parser.cpp"
    break;

  case 606:
#line 2559 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL OUTER"); }
#line 8871 "bison_parser.cpp"
    break;

  case 607:
#line 2560 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("OUTER"); }
#line 8877 "bison_parser.cpp"
    break;

  case 608:
#line 2561 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL"); }
#line 8883 "bison_parser.cpp"
    break;

  case 609:
#line 2562 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("CROSS"); }
#line 8889 "bison_parser.cpp"
    break;

  case 610:
#line 2563 "bison_parser.y"
                    {(yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("NATURAL");}
#line 8895 "bison_parser.cpp"
    break;

  case 611:
#line 2579 "bison_parser.y"
                        { (yyval.opt_semicolon_t) = (yyvsp[0].opt_semicolon_t);  }
#line 8901 "bison_parser.cpp"
    break;

  case 612:
#line 2580 "bison_parser.y"
            {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string(";");}
#line 8907 "bison_parser.cpp"
    break;

  case 613:
#line 2581 "bison_parser.y"
                   {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string("");}
#line 8913 "bison_parser.cpp"
    break;

  case 614:
#line 2586 "bison_parser.y"
                          { (yyval.ident_commalist_t) = (yyvsp[0].ident_commalist_t);  }
#line 8919 "bison_parser.cpp"
    break;

  case 615:
#line 2587 "bison_parser.y"
                   { (yyval.ident_commalist_t) = new IdentCommaList(); (yyval.ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); free((yyvsp[0].sval));}
#line 8925 "bison_parser.cpp"
    break;

  case 616:
#line 2588 "bison_parser.y"
                                       { (yyvsp[-2].ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); (yyval.ident_commalist_t) = (yyvsp[-2].ident_commalist_t); free((yyvsp[0].sval));}
#line 8931 "bison_parser.cpp"
    break;


#line 8935 "bison_parser.cpp"

      default: break;
    }
  /* User semantic actions sometimes alter yychar, and that requires
     that yytoken be updated with the new translation.  We take the
     approach of translating immediately before every use of yytoken.
     One alternative is translating here after every semantic action,
     but that translation would be missed if the semantic action invokes
     YYABORT, YYACCEPT, or YYERROR immediately after altering yychar or
     if it invokes YYBACKUP.  In the case of YYABORT or YYACCEPT, an
     incorrect destructor might then be invoked immediately.  In the
     case of YYERROR or YYBACKUP, subsequent parser actions might lead
     to an incorrect destructor call or verbose syntax error message
     before the lookahead is translated.  */
  YY_SYMBOL_PRINT ("-> $$ =", yyr1[yyn], &yyval, &yyloc);

  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);

  *++yyvsp = yyval;
  *++yylsp = yyloc;

  /* Now 'shift' the result of the reduction.  Determine what state
     that goes to, based on the state we popped back to and the rule
     number reduced by.  */
  {
    const int yylhs = yyr1[yyn] - YYNTOKENS;
    const int yyi = yypgoto[yylhs] + *yyssp;
    yystate = (0 <= yyi && yyi <= YYLAST && yycheck[yyi] == *yyssp
               ? yytable[yyi]
               : yydefgoto[yylhs]);
  }

  goto yynewstate;


/*--------------------------------------.
| yyerrlab -- here on detecting error.  |
`--------------------------------------*/
yyerrlab:
  /* Make sure we have latest lookahead translation.  See comments at
     user semantic actions for why this is necessary.  */
  yytoken = yychar == YYEMPTY ? YYEMPTY : YYTRANSLATE (yychar);

  /* If not already recovering from an error, report this error.  */
  if (!yyerrstatus)
    {
      ++yynerrs;
#if ! YYERROR_VERBOSE
      yyerror (&yylloc, result, scanner, YY_("syntax error"));
#else
# define YYSYNTAX_ERROR yysyntax_error (&yymsg_alloc, &yymsg, \
                                        yyssp, yytoken)
      {
        char const *yymsgp = YY_("syntax error");
        int yysyntax_error_status;
        yysyntax_error_status = YYSYNTAX_ERROR;
        if (yysyntax_error_status == 0)
          yymsgp = yymsg;
        else if (yysyntax_error_status == 1)
          {
            if (yymsg != yymsgbuf)
              YYSTACK_FREE (yymsg);
            yymsg = YY_CAST (char *, YYSTACK_ALLOC (YY_CAST (YYSIZE_T, yymsg_alloc)));
            if (!yymsg)
              {
                yymsg = yymsgbuf;
                yymsg_alloc = sizeof yymsgbuf;
                yysyntax_error_status = 2;
              }
            else
              {
                yysyntax_error_status = YYSYNTAX_ERROR;
                yymsgp = yymsg;
              }
          }
        yyerror (&yylloc, result, scanner, yymsgp);
        if (yysyntax_error_status == 2)
          goto yyexhaustedlab;
      }
# undef YYSYNTAX_ERROR
#endif
    }

  yyerror_range[1] = yylloc;

  if (yyerrstatus == 3)
    {
      /* If just tried and failed to reuse lookahead token after an
         error, discard it.  */

      if (yychar <= YYEOF)
        {
          /* Return failure if at end of input.  */
          if (yychar == YYEOF)
            YYABORT;
        }
      else
        {
          yydestruct ("Error: discarding",
                      yytoken, &yylval, &yylloc, result, scanner);
          yychar = YYEMPTY;
        }
    }

  /* Else will try to reuse lookahead token after shifting the error
     token.  */
  goto yyerrlab1;


/*---------------------------------------------------.
| yyerrorlab -- error raised explicitly by YYERROR.  |
`---------------------------------------------------*/
yyerrorlab:
  /* Pacify compilers when the user code never invokes YYERROR and the
     label yyerrorlab therefore never appears in user code.  */
  if (0)
    YYERROR;

  /* Do not reclaim the symbols of the rule whose action triggered
     this YYERROR.  */
  YYPOPSTACK (yylen);
  yylen = 0;
  YY_STACK_PRINT (yyss, yyssp);
  yystate = *yyssp;
  goto yyerrlab1;


/*-------------------------------------------------------------.
| yyerrlab1 -- common code for both syntax error and YYERROR.  |
`-------------------------------------------------------------*/
yyerrlab1:
  yyerrstatus = 3;      /* Each real token shifted decrements this.  */

  for (;;)
    {
      yyn = yypact[yystate];
      if (!yypact_value_is_default (yyn))
        {
          yyn += YYTERROR;
          if (0 <= yyn && yyn <= YYLAST && yycheck[yyn] == YYTERROR)
            {
              yyn = yytable[yyn];
              if (0 < yyn)
                break;
            }
        }

      /* Pop the current state because it cannot handle the error token.  */
      if (yyssp == yyss)
        YYABORT;

      yyerror_range[1] = *yylsp;
      yydestruct ("Error: popping",
                  yystos[yystate], yyvsp, yylsp, result, scanner);
      YYPOPSTACK (1);
      yystate = *yyssp;
      YY_STACK_PRINT (yyss, yyssp);
    }

  YY_IGNORE_MAYBE_UNINITIALIZED_BEGIN
  *++yyvsp = yylval;
  YY_IGNORE_MAYBE_UNINITIALIZED_END

  yyerror_range[2] = yylloc;
  /* Using YYLLOC is tempting, but would change the location of
     the lookahead.  YYLOC is available though.  */
  YYLLOC_DEFAULT (yyloc, yyerror_range, 2);
  *++yylsp = yyloc;

  /* Shift the error token.  */
  YY_SYMBOL_PRINT ("Shifting", yystos[yyn], yyvsp, yylsp);

  yystate = yyn;
  goto yynewstate;


/*-------------------------------------.
| yyacceptlab -- YYACCEPT comes here.  |
`-------------------------------------*/
yyacceptlab:
  yyresult = 0;
  goto yyreturn;


/*-----------------------------------.
| yyabortlab -- YYABORT comes here.  |
`-----------------------------------*/
yyabortlab:
  yyresult = 1;
  goto yyreturn;


#if !defined yyoverflow || YYERROR_VERBOSE
/*-------------------------------------------------.
| yyexhaustedlab -- memory exhaustion comes here.  |
`-------------------------------------------------*/
yyexhaustedlab:
  yyerror (&yylloc, result, scanner, YY_("memory exhausted"));
  yyresult = 2;
  /* Fall through.  */
#endif


/*-----------------------------------------------------.
| yyreturn -- parsing is finished, return the result.  |
`-----------------------------------------------------*/
yyreturn:
  if (yychar != YYEMPTY)
    {
      /* Make sure we have latest lookahead translation.  See comments at
         user semantic actions for why this is necessary.  */
      yytoken = YYTRANSLATE (yychar);
      yydestruct ("Cleanup: discarding lookahead",
                  yytoken, &yylval, &yylloc, result, scanner);
    }
  /* Do not reclaim the symbols of the rule whose action triggered
     this YYABORT or YYACCEPT.  */
  YYPOPSTACK (yylen);
  YY_STACK_PRINT (yyss, yyssp);
  while (yyssp != yyss)
    {
      yydestruct ("Cleanup: popping",
                  yystos[+*yyssp], yyvsp, yylsp, result, scanner);
      YYPOPSTACK (1);
    }
#ifndef yyoverflow
  if (yyss != yyssa)
    YYSTACK_FREE (yyss);
#endif
#if YYERROR_VERBOSE
  if (yymsg != yymsgbuf)
    YYSTACK_FREE (yymsg);
#endif
  return yyresult;
}
#line 2591 "bison_parser.y"

/*********************************
 ** Section 4: Additional C code
 *********************************/

/* empty */
