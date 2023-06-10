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
#define YYFINAL  149
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   1287

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  229
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  174
/* YYNRULES -- Number of rules.  */
#define YYNRULES  455
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  866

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
       0,   576,   576,   585,   589,   596,   602,   612,   618,   631,
     632,   633,   634,   635,   636,   637,   638,   639,   640,   645,
     650,   662,   670,   675,   681,   690,   691,   695,   696,   700,
     706,   715,   720,   728,   729,   733,   734,   735,   736,   737,
     738,   742,   748,   754,   755,   756,   757,   758,   759,   760,
     761,   762,   763,   767,   775,   780,   788,   793,   798,   806,
     812,   820,   825,   832,   837,   842,   847,   855,   860,   869,
     870,   873,   877,   883,   889,   901,   905,   912,   921,   926,
     935,   940,   948,   952,   956,   963,   971,   975,   982,   994,
     999,  1004,  1008,  1012,  1018,  1032,  1040,  1049,  1055,  1069,
    1078,  1082,  1096,  1100,  1106,  1121,  1127,  1135,  1145,  1150,
    1164,  1172,  1180,  1188,  1203,  1217,  1225,  1234,  1243,  1244,
    1248,  1249,  1253,  1257,  1258,  1262,  1263,  1267,  1268,  1272,
    1273,  1277,  1278,  1279,  1280,  1281,  1284,  1285,  1288,  1289,
    1292,  1293,  1296,  1297,  1301,  1302,  1306,  1320,  1321,  1325,
    1329,  1330,  1331,  1332,  1336,  1337,  1338,  1342,  1343,  1347,
    1348,  1352,  1353,  1357,  1358,  1362,  1363,  1364,  1365,  1369,
    1374,  1375,  1379,  1383,  1390,  1397,  1406,  1407,  1411,  1415,
    1419,  1423,  1430,  1431,  1432,  1439,  1440,  1441,  1442,  1443,
    1444,  1445,  1449,  1450,  1454,  1455,  1456,  1457,  1458,  1462,
    1463,  1468,  1469,  1470,  1471,  1472,  1473,  1474,  1475,  1479,
    1482,  1485,  1486,  1489,  1499,  1507,  1515,  1521,  1529,  1538,
    1539,  1548,  1558,  1573,  1588,  1608,  1611,  1618,  1619,  1620,
    1624,  1625,  1635,  1641,  1650,  1654,  1660,  1674,  1680,  1686,
    1700,  1701,  1705,  1706,  1710,  1717,  1729,  1737,  1738,  1739,
    1743,  1744,  1748,  1759,  1773,  1777,  1778,  1782,  1786,  1794,
    1804,  1805,  1809,  1816,  1824,  1828,  1829,  1830,  1834,  1835,
    1839,  1840,  1844,  1845,  1846,  1850,  1851,  1855,  1856,  1857,
    1858,  1863,  1864,  1868,  1875,  1876,  1880,  1885,  1886,  1887,
    1888,  1892,  1898,  1902,  1903,  1906,  1907,  1911,  1912,  1916,
    1920,  1921,  1922,  1927,  1932,  1939,  1940,  1941,  1942,  1943,
    1944,  1951,  1955,  1961,  1966,  1972,  1976,  1983,  1991,  1992,
    1993,  1994,  1995,  1996,  2000,  2001,  2002,  2003,  2004,  2005,
    2006,  2007,  2008,  2009,  2013,  2021,  2022,  2026,  2032,  2038,
    2044,  2050,  2059,  2060,  2061,  2062,  2063,  2064,  2065,  2066,
    2067,  2068,  2069,  2070,  2071,  2072,  2076,  2077,  2081,  2082,
    2083,  2084,  2090,  2091,  2092,  2093,  2097,  2098,  2102,  2103,
    2107,  2108,  2109,  2110,  2111,  2112,  2113,  2117,  2125,  2138,
    2139,  2145,  2149,  2150,  2155,  2164,  2165,  2166,  2167,  2168,
    2169,  2173,  2177,  2181,  2185,  2186,  2187,  2188,  2192,  2193,
    2194,  2195,  2196,  2200,  2204,  2205,  2209,  2210,  2214,  2218,
    2222,  2234,  2245,  2256,  2265,  2277,  2283,  2289,  2290,  2291,
    2292,  2293,  2299,  2311,  2312,  2313,  2317,  2318,  2322,  2323,
    2328,  2335,  2336,  2347,  2352,  2353,  2361,  2362,  2366,  2370,
    2374,  2381,  2395,  2396,  2397,  2398,  2399,  2400,  2401,  2402,
    2403,  2404,  2419,  2420,  2425,  2426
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

#define YYPACT_NINF (-717)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-453)

#define yytable_value_is_error(Yyn) \
  ((Yyn) == YYTABLE_NINF)

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int16 yypact[] =
{
    1003,    74,   235,   235,   289,   302,   235,   219,   241,   274,
     238,   235,   303,   159,   237,   379,   228,   420,   235,  -717,
     228,   490,   428,    30,    26,   445,   228,   576,   264,  -717,
    -717,  -717,  -717,  -717,  -717,  -717,  -717,   393,  -717,  -717,
    -717,  -717,   393,  -717,  -717,  -717,  -717,  -717,  -717,  -717,
    -717,  -717,   518,  -717,  -717,   -15,   522,   609,   406,  -717,
    -717,   407,   540,  -717,   566,  -717,   520,   520,  -717,   577,
     487,   491,   235,   542,   628,   547,  -717,   235,   535,   535,
     535,   235,  -717,   545,   441,  -717,  -717,  -717,   449,   334,
     452,  -717,  -717,   561,   228,   228,   228,  -717,  -717,   314,
    -717,  -717,   455,   470,   456,  -717,   738,   467,  -717,  -717,
     655,   484,   753,  -717,   539,  -717,   -26,   787,  -717,  -717,
    -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,
    -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,  -717,
    -717,   445,  -717,  -717,   690,  -717,  -717,   612,  -717,  -717,
     914,  -717,   623,  -717,  -717,   235,   598,   -15,   496,  -717,
     434,   235,  -717,   708,    23,   714,   520,   606,   235,   235,
     520,   283,   520,   644,  -717,   637,  -717,  -717,  -717,  -717,
    -717,  -717,   719,    -7,   683,   235,   235,   722,  -717,   506,
     379,   389,   389,   726,    28,  -717,  -717,  -717,  -717,    11,
      21,   684,   488,   655,   193,   405,   513,   753,  1033,   655,
     385,   655,   308,   514,   -44,   655,   445,   655,   753,  -717,
     753,   166,   517,   215,   753,   753,   753,   753,   753,   753,
     753,   753,   753,   753,   753,   753,   753,   753,   753,   753,
     753,   753,   731,  -717,  -717,   742,  -717,   523,   524,   731,
     736,   527,   529,  -717,  -717,  -717,   -15,   656,   645,   -15,
     356,   648,  -717,   541,   543,  -717,  -717,  -717,   235,   728,
      -1,   524,   768,    12,   548,  -717,  -717,  -717,  -717,   771,
     591,  -717,   742,   574,   -38,  -717,   199,   754,  -717,  -717,
    -717,   449,   564,  -717,  -717,  -717,  -717,  -717,  -717,  -717,
    -717,  -717,  -717,   569,  -717,  -717,   690,  -717,  -717,   622,
     655,  -717,  -717,   570,  -717,  -717,  -717,  -717,  -717,  -717,
     711,   329,   410,   655,   655,  -717,   684,   707,  -172,  -717,
     442,   445,   450,  -717,  -717,  -717,  -717,   694,   924,  1066,
     753,   578,   539,  -717,   710,   581,  1066,  1066,  1066,  1066,
    1066,  1066,  1066,   638,   638,   638,   638,   308,   308,   112,
     112,   112,   -39,   586,  -717,  -717,   799,   805,   304,  -717,
     655,  -717,  -717,  -717,   743,  -717,  -717,  -717,   655,   743,
     655,   595,  -717,   719,  -717,    23,   737,  -717,   701,   717,
      45,   703,   597,   700,  -717,   599,  -717,  -717,    14,  -717,
     466,   122,   739,   655,   719,  -717,  -717,   235,    27,    45,
     771,  -717,  -717,   604,   662,  -119,  -717,   655,   655,   655,
    -717,   478,   339,   611,  -717,   655,   826,  -717,  -717,  -717,
    1071,   753,  1066,   539,   614,   265,  -717,  -717,   613,   350,
    -717,  -717,   362,   616,   716,   757,   620,   356,  -117,  -717,
     375,   356,   466,   812,   323,   -38,  -717,   857,   780,  -717,
    -717,  1071,  1071,   640,  -717,   717,   864,   235,  -717,  -717,
    -717,   746,   494,   235,   466,  -717,  -717,   647,   747,  -717,
    -717,   800,     8,  -717,   622,     0,   466,   479,  -717,   655,
    -717,  -717,  -717,  -717,   654,  -717,  -717,   658,  -717,  -717,
    -717,  -717,   659,   661,   663,  1033,   664,   378,  -717,  -717,
      23,  -717,   799,  -717,   881,    23,   -10,   732,  -717,  -717,
    -717,   644,  -717,  -717,   887,   655,  -717,  -717,  -717,   693,
    -717,   655,   655,  -717,  -717,   670,   742,   324,   324,    33,
     671,  -717,  -717,   673,  -717,  -717,  -717,   774,   770,  -717,
      27,   655,  -717,   894,   662,  -717,  -717,   466,   893,   895,
     896,   897,  -717,  -717,  -717,   400,  -717,  -717,   402,   681,
    -717,  -100,   325,    18,   842,  -717,  -717,  -717,   114,  -717,
     466,   466,    45,  -717,    68,   794,   783,   783,   815,   688,
     908,   761,   695,  -717,   552,  -717,  -717,   807,   697,   913,
     810,   702,   696,  -717,  -717,  -717,   779,   805,   805,  -717,
     235,  -717,     3,  -717,   704,    42,  -717,   709,   713,   715,
     718,  -717,  -717,    23,     5,   655,  -717,  -717,  -717,  -717,
     855,   856,  -717,   860,  -717,  -717,   772,   684,   -42,   813,
     760,  -717,  -717,   422,   655,  -717,   -22,   781,  -717,  -717,
     783,   655,   191,   816,   655,   934,  -717,   720,   940,   217,
     724,   655,   144,   802,  -717,   725,   729,   835,  -717,  -717,
     832,   438,  -717,  -717,  -717,  -717,   430,   840,  -717,   440,
    -717,   315,  -717,  -717,  -717,   266,  -717,   867,   734,    -8,
     655,   -59,   655,   958,  -717,  -717,    45,   128,   740,   783,
     628,  -717,   153,  -717,   744,   155,   191,   805,   -22,   465,
    -717,  -717,   805,   175,   741,  -717,  -717,   409,   748,   798,
     872,   655,  -717,  -717,  -717,  -717,   152,  -717,    27,   644,
     655,   -22,   885,  -717,  -717,   859,   859,   471,   793,   861,
     862,   -17,   869,   752,  -717,  -717,  -717,   825,  -717,  -717,
     655,  -717,  -717,   475,  -717,  -717,   940,   482,  -717,  -717,
     762,  -717,   -22,   644,   822,   655,  -717,   -27,   271,   824,
     821,   829,  -717,   377,   -37,  -717,   226,  -717,   811,  -717,
    -717,  -717,   862,   862,   859,  -717,    27,   655,   932,   655,
    -717,   786,   958,  -717,  -717,   176,  -717,  -717,   871,   742,
    -717,  -717,  -717,   466,   438,   909,  -717,  -717,   306,  -717,
    -717,  -717,    27,  -717,   655,    27,     9,   932,   932,   862,
    -717,   466,   791,  -717,   466,   894,  -717,  -717,   235,  -717,
    -717,   331,  -717,   854,   846,  -717,  -717,  -717,   466,  -717,
     907,  -717,  -717,  -717,   932,   805,   803,   882,   868,   829,
    -717,  -717,  -717,    27,  -717,   489,  -717,   883,  -717,  -717,
    -717,   -37,  -717,   884,  -717,  -717
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_int16 yydefact[] =
{
     437,     0,     0,    27,     0,     0,     0,   143,     0,     0,
     227,     0,     0,     0,     0,     0,    55,     0,    25,   228,
      55,    55,     0,     0,     0,    62,    55,     0,   453,     3,
       8,    14,     9,    10,    11,    12,    13,    90,    15,    16,
      17,    18,    90,    51,    44,     7,    52,    45,    50,    47,
      48,    46,     0,    49,    43,     0,   436,     0,   431,   222,
      28,    97,     0,   104,     0,   142,   171,   171,   147,     0,
       0,     0,     0,     0,     0,     0,   430,     0,   220,   220,
     220,     0,   102,     0,   438,   439,    54,    68,    42,    22,
       0,    33,    26,    58,    55,    55,    55,    63,   403,   394,
     406,   408,     0,     0,     0,   409,     0,     0,   404,   405,
       0,     0,     0,   396,     0,   410,     0,   318,   323,   326,
     327,   328,   320,   322,   329,   321,   342,   330,   331,   332,
     325,   319,   335,   336,   398,   399,   400,   407,   401,   402,
      41,     0,    31,    21,     0,    20,    61,    60,    67,     1,
     437,     2,     0,     6,     5,     0,   304,     0,   237,   238,
     296,     0,   216,     0,   314,     0,   171,     0,     0,     0,
     171,   437,   171,   290,   100,     0,   194,   195,   196,   197,
     198,   229,     0,     0,     0,     0,     0,     0,   103,     0,
       0,     0,     0,     0,     0,    53,    64,    66,    65,   282,
       0,     0,     0,     0,     0,     0,     0,     0,   338,     0,
       0,     0,   337,     0,     0,     0,     0,     0,     0,   339,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,    32,    19,     0,     4,     0,   231,     0,
     282,     0,     0,   248,   249,   247,     0,   251,     0,     0,
     310,     0,   432,     0,   313,   315,    96,    95,     0,     0,
       0,   231,     0,   437,     0,   168,   167,   166,   165,     0,
       0,   221,     0,     0,   290,   234,   109,   109,   219,   214,
     215,   149,     0,   218,   441,   440,    37,    40,    39,    38,
      23,    36,    35,     0,    42,    34,     0,    56,   281,   383,
       0,   395,   397,     0,   385,   386,   387,   388,   389,   390,
       0,     0,     0,     0,     0,   364,     0,     0,     0,   311,
     435,     0,     0,   333,   324,   356,    29,   357,     0,   349,
       0,     0,     0,   340,     0,   352,   351,   353,   354,   355,
     370,   371,   372,   373,   374,   375,   376,   344,   343,   346,
     345,   347,   348,     0,    59,   101,     0,     0,     0,   303,
       0,   241,   240,   242,   296,   243,   250,   246,     0,   296,
       0,     0,   244,     0,    98,     0,     0,   170,     0,   437,
       0,     0,   144,     0,   117,     0,   163,   149,   153,   289,
     287,   398,     0,     0,     0,   232,   108,     0,     0,     0,
       0,    24,    57,     0,   381,     0,   368,     0,     0,     0,
     362,     0,     0,     0,   391,     0,     0,   434,   317,    30,
     213,     0,   350,     0,     0,     0,   341,   392,    93,     0,
      91,   454,     0,     0,    70,   285,   283,   310,    79,   297,
     302,   310,   306,   308,   305,   290,   316,     0,     0,   112,
     436,   213,   213,   126,   172,   437,     0,     0,   164,   150,
     151,     0,     0,     0,   236,   235,   105,   394,     0,   107,
     217,     0,     0,   377,   383,     0,   366,     0,   365,     0,
     369,   312,   433,   202,     0,   205,   204,     0,   207,   203,
     211,   201,     0,   206,     0,   393,     0,     0,   360,   358,
       0,    89,     0,   230,     0,     0,    70,     0,   224,    69,
     416,   290,   284,   239,     0,     0,   295,   301,   300,    84,
     245,     0,     0,   233,   169,   115,     0,   177,   177,     0,
       0,   113,   145,     0,   152,   154,   155,   158,     0,    99,
       0,     0,   380,   261,   381,   384,   363,   367,     0,     0,
       0,     0,   334,   361,   359,     0,    92,   455,     0,     0,
     223,     0,   286,     0,   292,    88,    78,   298,     0,   299,
     309,   307,     0,   110,     0,     0,   193,   193,     0,     0,
       0,     0,     0,   174,   176,   179,   175,     0,     0,     0,
       0,     0,   125,   127,   129,   173,   124,     0,     0,   156,
       0,   106,     0,   260,     0,   296,   378,     0,     0,     0,
       0,    94,   225,     0,     0,     0,   451,   450,   442,   448,
     446,   449,   418,   444,   417,   415,     0,   416,   435,     0,
     252,    83,    82,     0,     0,   191,   302,     0,   185,   182,
     193,     0,     0,     0,     0,     0,   178,     0,     0,     0,
       0,     0,     0,     0,   111,   119,   157,   160,   382,   379,
       0,   264,   208,   209,   212,   210,     0,     0,    71,     0,
      75,    79,   445,   447,   443,     0,   419,     0,     0,     0,
       0,   425,     0,     0,   253,   116,     0,     0,   330,   193,
       0,   183,     0,   180,     0,     0,     0,     0,   138,     0,
     136,   130,     0,     0,   330,   128,   123,     0,     0,     0,
     162,     0,   267,   265,   266,   259,     0,   226,     0,   290,
       0,   302,     0,   421,   420,   435,   435,     0,     0,     0,
     427,   294,     0,   254,   255,   190,   189,   200,   192,   187,
       0,   188,   181,     0,   139,   135,     0,     0,   132,   133,
     118,   120,   302,   290,     0,     0,   146,   296,     0,     0,
       0,   276,   268,     0,   290,    80,     0,    86,     0,    76,
      77,   422,   427,   427,   435,   424,     0,     0,   429,     0,
     291,     0,     0,   199,   184,     0,   131,   137,     0,     0,
     122,   114,   159,   161,   264,     0,   274,   269,     0,   262,
     273,   272,     0,    72,     0,     0,     0,   429,   429,   427,
     423,   426,     0,   411,   293,   261,   256,   186,     0,   121,
     258,     0,   279,     0,     0,   280,   275,    81,    85,    87,
       0,    73,   413,   414,   429,     0,     0,   141,     0,   276,
     270,   278,   277,     0,   412,     0,   257,     0,   134,   271,
     263,   290,   428,     0,    74,   140
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -717,  -717,  -717,   886,  -717,  -717,  -104,  -717,  -717,  -717,
    -717,  -717,  -717,   839,    10,   841,  -717,  -717,   426,  -717,
    -717,  -717,  -717,  -717,   516,  -717,  -717,   311,   352,   189,
    -717,   231,  -717,  -717,  1002,  -717,   533,  -717,  -717,  -717,
    -717,  -717,  -268,  -717,  -717,   763,  -717,  -717,  -717,   248,
    -717,  -717,  -717,   392,   396,  -717,   295,  -717,  -717,  -717,
    -717,  -717,  -233,  -717,  -717,  -717,  -717,  -717,  -717,   784,
    -717,    97,   474,  -385,   528,  -717,  -541,  -227,   358,  -717,
      17,  -717,   453,    50,  -717,    81,  -717,  -717,   789,   101,
     678,   665,  -160,    49,   806,  -106,   912,  -717,  -717,   307,
    -717,  -717,   275,   243,  -717,   269,  -717,   309,  -717,   245,
     225,  -717,   828,  -717,  -717,  -717,  -279,  -717,  -717,  -361,
    -717,   554,  -601,  -717,  -153,  -301,  -717,  -414,   657,   -16,
     -91,  -717,  -717,  -717,  -717,  -717,  -717,  -717,   877,  -717,
    -717,  -359,   530,   602,  -717,  -717,  -717,  -717,  -717,  -398,
    -157,  -189,  -717,   370,     6,  -717,  -717,   446,  -717,  -717,
    -717,  -716,  -501,   926,    -2,  -717,  -561,  -717,  -345,  -717,
     898,   454,  -717,  -588
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
      -1,    27,    28,    29,    30,    31,   145,    32,    33,    34,
      35,    36,    89,   300,    90,    91,    37,    38,    87,   195,
      39,   147,    40,    41,   518,   519,   679,   680,   526,   774,
     579,   775,   776,   576,   153,   439,   440,    42,   267,    43,
      44,   175,   364,    45,    46,   408,    47,   718,   760,   761,
     664,   540,   602,   603,   604,   709,   710,   858,    69,   393,
      70,    71,   293,   472,   548,   609,   720,   766,   273,   274,
     535,   168,   463,   464,   593,   594,   595,   648,   181,   794,
     504,    48,   185,    49,    50,    51,   516,    52,   368,    53,
     284,   285,    54,   373,   374,   159,   256,   257,   377,   160,
     694,   743,   744,   614,   615,   725,   726,   771,   849,   772,
     809,   836,   310,   445,   521,   522,   281,   640,   790,   260,
     448,   449,   529,   250,   382,   328,   263,   264,   329,   330,
     117,   118,   119,   120,   121,   122,   123,   124,   205,   125,
     126,   127,   483,   414,   128,   320,   129,   130,   131,   132,
     133,   134,   135,   136,   137,   138,   139,   572,   573,   635,
     740,   788,   823,    75,    76,   427,   428,    55,    56,    84,
      85,   636,   151,   442
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
      59,    60,   301,   301,    63,   405,   116,   265,   213,   415,
     478,   278,   552,   447,   402,   208,    92,   626,   451,   665,
     666,   212,    58,   308,   479,   311,    98,   789,   100,   101,
     143,   477,   143,   142,   140,   146,   156,   461,   280,   280,
     244,   435,   286,   258,   460,   699,   398,   469,     8,   461,
     424,   252,   627,   656,   738,   425,   365,   628,    10,   527,
     597,   677,   215,   629,   630,   840,   817,   818,    11,   446,
     173,    98,   470,   100,   101,   183,   426,   691,   631,   188,
     215,   217,   632,   633,   388,   528,   524,   598,   204,   224,
     307,   401,   216,   365,   210,   313,   565,   287,   214,   217,
      57,   568,   624,   844,   158,   484,   215,   754,   425,   215,
     525,   703,   258,   278,   517,    15,   208,   389,   105,   753,
     460,   394,  -288,   625,   757,   217,   739,   338,   217,   339,
     780,  -288,   507,   345,   346,   347,   348,   349,   350,   351,
     352,   353,   354,   355,   356,   357,   358,   359,   360,   361,
     362,   243,   611,   248,   605,    98,    99,   100,   101,   108,
     109,   800,  -288,   105,   169,   752,   270,   271,    19,   768,
    -288,   597,   599,   600,   782,   783,   533,   480,   471,   462,
     334,   690,   242,   289,   290,  -288,   601,   321,  -288,   404,
     812,   462,  -288,   102,   103,   332,  -288,   292,   598,   335,
     425,   337,   412,   678,   108,   109,   251,   841,   157,   676,
     425,   670,   584,   144,   141,   306,   736,   569,   585,   634,
     423,   275,   390,   819,   555,  -288,   336,   668,   456,   459,
     104,   553,    78,   406,   215,   309,   434,   312,   294,    58,
     224,   637,   574,   113,   597,   586,  -288,   105,   363,   432,
      64,   115,   276,   217,   671,   369,    81,   855,   340,   215,
      79,   215,   444,   268,   400,   106,   386,   272,   583,   279,
     732,   598,   277,    65,    98,    99,   100,   101,   217,   107,
     217,   215,   215,   599,   600,   698,   587,   341,   108,   109,
      82,   644,    66,    61,   523,   203,   115,   601,   530,   215,
     217,   217,   714,  -288,   588,   541,    62,   421,   422,   589,
     343,   605,   102,   103,   641,   642,   842,   843,   217,     8,
      67,    80,   769,   275,  -288,   407,    72,   506,   344,    10,
     777,   241,   770,   242,    98,    99,   100,   101,   111,    11,
     505,   429,   591,   854,   592,   584,  -288,   365,  -288,   104,
     626,   585,   745,   265,   276,   156,   733,   600,   265,    73,
     649,   443,   450,    74,   452,   454,   105,   112,   113,   832,
     601,   532,   102,   103,   277,   114,    77,   749,   586,   751,
     115,  -148,    68,    83,   106,   627,    15,   474,   820,   737,
     628,   741,    98,   296,   100,   101,   629,   630,   107,   758,
     827,   485,   486,   487,   380,   476,   804,   108,   109,   104,
     297,   631,    98,   567,   777,   632,   633,   839,    86,   587,
     767,   215,   381,   701,    88,   298,   105,   645,   418,   215,
     814,    98,    99,   100,   101,   215,   224,   588,   489,    19,
     217,   769,   589,   253,   106,   215,    93,    97,   217,   140,
     778,   770,   148,   815,   217,   777,   527,   111,   107,    98,
      99,   100,   101,   590,   217,   543,   265,   108,   109,   102,
     103,   549,   747,   557,   254,   591,   833,   592,   537,   538,
     834,   215,   528,   215,   801,   835,   112,   113,   323,   509,
     150,   215,   425,   419,   114,   813,   152,   102,   103,   115,
     217,   769,   217,   331,   258,   253,   104,   324,   255,   450,
     217,   848,   324,   299,   325,   580,   581,   111,   524,   420,
     196,   197,   198,   105,   238,   239,   240,   241,   762,   242,
     545,   688,   186,   187,   104,   612,   254,   199,   191,   200,
     546,   106,    98,    99,   100,   101,   112,   113,   215,   810,
     547,   105,   634,   811,   114,   107,   215,   192,   203,   115,
     426,   302,   302,   375,   108,   109,   375,   217,   430,   106,
     255,   638,   215,   584,   511,   217,   149,   512,   161,   585,
     102,   103,   864,   107,   215,   215,   513,   488,   556,   514,
     156,   217,   108,   109,    98,    99,   100,   101,    98,    99,
     100,   101,   564,   217,   217,   425,   586,   155,   667,   681,
     762,   722,   110,   162,   111,   723,   724,   104,   314,   315,
     316,   317,   318,   319,   621,   165,   622,   385,   697,   385,
     164,   163,   102,   103,   105,   702,   102,   103,   705,   166,
     167,   170,   111,   112,   113,   713,   695,   587,   171,   696,
     174,   114,   106,   172,   727,   184,   115,   385,    98,    99,
     100,   101,   182,   189,   729,   588,   107,   730,   190,   104,
     589,   112,   113,   104,   -41,   108,   109,   193,   201,   114,
      86,    94,    95,    96,   115,   219,   105,   194,   209,   755,
     105,   655,   756,   202,   143,   784,   102,   103,   425,   796,
     453,   245,   514,   591,   106,   592,   798,   211,   106,   514,
     773,   247,   262,   862,   681,   249,   514,   266,   107,   269,
     280,   282,   107,   283,   288,   111,   291,   108,   109,   157,
     304,   108,   109,   104,   795,   156,   326,   101,   333,   399,
     342,    98,    99,   100,   101,    98,   366,   367,   308,   803,
     105,   371,   773,   372,   112,   113,    98,    99,   100,   101,
     223,   376,   114,   383,   378,   384,   224,   115,   106,   387,
     385,   821,   392,   824,   396,   397,   685,   111,   403,   206,
     103,   111,   107,   176,   177,   178,   179,   180,   406,   410,
     413,   108,   109,   411,   416,   103,   417,   626,   838,   340,
     215,   433,   242,   438,   218,   436,   112,   113,   437,   441,
     112,   113,   457,   258,   114,   773,   104,   458,   114,   115,
      15,   465,   466,   115,   467,   468,   847,   481,   473,   482,
     492,   104,   627,   105,   219,   490,   510,   628,   508,   515,
     517,   111,   520,   629,   630,  -453,  -453,   425,   105,  -453,
    -453,   207,   236,   237,   238,   239,   240,   241,   631,   242,
     531,   534,   686,   633,   536,   107,   207,   539,   542,   544,
     112,   113,   200,   550,   108,   109,   551,   558,   114,   220,
     107,   559,   560,   115,   561,   567,   571,   562,   563,   108,
     109,   575,   578,   582,   610,   606,   607,   608,   613,   617,
     221,   618,   619,   620,   623,   639,   646,   647,   222,   223,
     650,   651,   652,   653,  -452,   224,   225,   659,   654,   657,
     658,     1,   660,   662,   663,   661,   682,   683,   669,     2,
       3,   684,   692,   672,   704,   700,     4,   673,   706,   674,
       5,   693,   675,   707,   708,   719,     6,   712,   716,     7,
       8,   721,   717,   112,   113,   728,   514,   734,   735,     9,
      10,   114,   742,   764,   746,   759,   115,   750,   112,   113,
      11,   219,   763,    12,   765,   781,   114,   426,   785,   792,
     786,   115,   226,   227,   228,   793,   787,   791,   802,   799,
     806,   229,   230,   231,   232,   233,    13,   807,   234,   235,
     808,   236,   237,   238,   239,   240,   241,   822,   242,   825,
       1,    14,   828,   816,   845,   831,   220,    15,     2,     3,
     851,   852,   853,    16,   857,     4,   863,   856,   865,     5,
     431,   303,   570,   731,   305,     6,   246,   327,     7,     8,
     859,   779,   861,   837,   154,   566,   223,   829,     9,    10,
     409,   797,   224,   225,   715,   711,   643,   395,   748,    11,
     391,   455,    12,    17,    18,   379,   596,   826,   846,   475,
      19,    20,   259,   830,   860,    21,   850,   805,   370,   577,
     219,   322,   491,   689,   616,    13,   554,   261,   295,     0,
     687,     0,     0,     0,     0,   493,    22,    23,     0,     0,
      14,   494,    24,    25,     0,     0,    15,     0,    26,   495,
       0,     0,    16,   219,     0,     0,     0,     0,     0,   226,
     227,   228,     0,     0,     0,   220,     0,     0,   229,   230,
     231,   232,   233,   496,     0,   234,   235,     0,   236,   237,
     238,   239,   240,   241,     0,   242,   327,     0,     0,     0,
     497,   498,    17,    18,     0,   223,     0,     0,  -453,    19,
      20,   224,   225,     0,    21,   499,     0,     0,     0,   500,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,   501,     0,     0,    22,    23,     0,   223,     0,
       0,    24,    25,     0,   224,  -453,     0,    26,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,   502,
       0,     0,     0,     0,     0,     0,     0,     0,   503,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   226,   227,
     228,     0,     0,     0,     0,     0,     0,   229,   230,   231,
     232,   233,     0,     0,   234,   235,     0,   236,   237,   238,
     239,   240,   241,     0,   242,     0,     0,     0,     0,     0,
       0,  -453,  -453,  -453,     0,     0,     0,     0,     0,     0,
    -453,  -453,  -453,   232,   233,     0,     0,   234,   235,     0,
     236,   237,   238,   239,   240,   241,     0,   242
};

static const yytype_int16 yycheck[] =
{
       2,     3,   191,   192,     6,   284,    22,   164,   114,   310,
     408,   171,     4,   374,   282,   106,    18,    25,   379,   607,
     608,   112,     4,    12,   409,     4,     3,    44,     5,     6,
       4,     4,     4,    23,     4,    25,    51,     4,    76,    76,
     144,   342,    49,    70,   389,   646,   279,    33,    36,     4,
     222,   157,    60,   594,   113,   227,   245,    65,    46,    81,
      27,    56,   106,    71,    72,    56,   782,   783,    56,   370,
      72,     3,    58,     5,     6,    77,   118,   638,    86,    81,
     106,   125,    90,    91,    85,   107,   203,    54,   104,   128,
     194,   280,   118,   282,   110,   201,   510,   104,   114,   125,
      26,   515,   202,   819,    55,   224,   106,   708,   227,   106,
     227,   652,    70,   273,   124,   103,   207,   118,    95,   707,
     465,   109,     0,   223,   712,   125,   185,   218,   125,   220,
     731,     9,   433,   224,   225,   226,   227,   228,   229,   230,
     231,   232,   233,   234,   235,   236,   237,   238,   239,   240,
     241,   141,   550,   155,   539,     3,     4,     5,     6,   136,
     137,   762,    40,    95,    67,   706,   168,   169,   156,    17,
      48,    27,   139,   140,   735,   736,   455,   410,   164,   146,
     224,   223,   221,   185,   186,    63,   153,   203,    66,   227,
     227,   146,    70,    41,    42,   211,    74,   187,    54,   215,
     227,   217,   306,   198,   136,   137,   157,   198,   223,   623,
     227,   169,    21,   187,   184,   187,   224,   227,    27,   227,
     326,   171,   223,   784,   224,   103,   216,   224,   385,   389,
      78,   223,    73,    34,   106,   224,   342,   216,   189,     4,
     128,   223,   521,   216,    27,    54,   124,    95,   242,   340,
      31,   228,   171,   125,   615,   249,    19,   845,    92,   106,
     101,   106,   368,   166,   280,   113,   268,   170,   536,   172,
       4,    54,   171,    54,     3,     4,     5,     6,   125,   127,
     125,   106,   106,   139,   140,   644,    95,   121,   136,   137,
      53,   223,    73,     4,   447,   102,   228,   153,   451,   106,
     125,   125,   661,   181,   113,   465,     4,   323,   324,   118,
      95,   696,    41,    42,   200,   201,   817,   818,   125,    36,
     101,   162,   170,   273,   202,   126,    85,   433,   113,    46,
     728,   219,   180,   221,     3,     4,     5,     6,   186,    56,
     431,   331,   151,   844,   153,    21,   224,   536,   226,    78,
      25,    27,   224,   510,   273,    51,    90,   140,   515,    85,
     587,    57,   378,   125,   380,   381,    95,   215,   216,    63,
     153,    48,    41,    42,   273,   223,    73,   224,    54,   224,
     228,   162,   163,     4,   113,    60,   103,   403,   786,   690,
      65,   692,     3,     4,     5,     6,    71,    72,   127,   224,
     224,   417,   418,   419,    48,   407,   767,   136,   137,    78,
      21,    86,     3,     4,   812,    90,    91,   815,   190,    95,
     721,   106,    66,   650,     4,    36,    95,   584,    99,   106,
     204,     3,     4,     5,     6,   106,   128,   113,    99,   156,
     125,   170,   118,     9,   113,   106,    20,    21,   125,     4,
     729,   180,    26,   227,   125,   853,    81,   186,   127,     3,
       4,     5,     6,   139,   125,   467,   623,   136,   137,    41,
      42,   473,   699,   489,    40,   151,   170,   153,   461,   462,
     174,   106,   107,   106,   763,   179,   215,   216,    83,   224,
     226,   106,   227,    83,   223,   774,   103,    41,    42,   228,
     125,   170,   125,   118,    70,     9,    78,   102,    74,   525,
     125,   180,   102,   124,   109,   531,   532,   186,   203,   109,
      94,    95,    96,    95,   216,   217,   218,   219,   717,   221,
      36,   637,    79,    80,    78,   551,    40,   223,   204,   225,
      46,   113,     3,     4,     5,     6,   215,   216,   106,   172,
      56,    95,   227,   176,   223,   127,   106,   223,   102,   228,
     118,   191,   192,   256,   136,   137,   259,   125,   118,   113,
      74,   573,   106,    21,   224,   125,     0,   227,    56,    27,
      41,    42,   861,   127,   106,   106,   224,   109,   109,   227,
      51,   125,   136,   137,     3,     4,     5,     6,     3,     4,
       5,     6,   224,   125,   125,   227,    54,    89,   610,   625,
     799,   173,   184,     4,   186,   177,   178,    78,   130,   131,
     132,   133,   134,   135,   224,    85,   224,   227,   644,   227,
     223,   225,    41,    42,    95,   651,    41,    42,   654,    73,
     120,    64,   186,   215,   216,   661,   224,    95,   161,   227,
     108,   223,   113,   162,   224,   120,   228,   227,     3,     4,
       5,     6,   115,   118,   224,   113,   127,   227,   227,    78,
     118,   215,   216,    78,   225,   136,   137,   225,   223,   223,
     190,   191,   192,   193,   228,    47,    95,   126,   221,   224,
      95,   139,   227,   223,     4,   224,    41,    42,   227,   224,
     105,    89,   227,   151,   113,   153,   224,   223,   113,   227,
     726,    88,     4,   224,   730,   117,   227,     3,   127,   113,
      76,    84,   127,     4,    41,   186,     4,   136,   137,   223,
       4,   136,   137,    78,   750,    51,   223,     6,   224,   148,
     223,     3,     4,     5,     6,     3,   223,   223,    12,   765,
      95,   224,   768,   224,   215,   216,     3,     4,     5,     6,
     122,   105,   223,   115,   119,   224,   128,   228,   113,    41,
     227,   787,     4,   789,   226,     4,     4,   186,   204,    41,
      42,   186,   127,   155,   156,   157,   158,   159,    34,   225,
     168,   136,   137,   224,   224,    42,    85,    25,   814,    92,
     106,   223,   221,     4,    17,    95,   215,   216,   222,     4,
     215,   216,    75,    70,   223,   831,    78,   116,   223,   228,
     103,   118,   225,   228,   124,   226,   828,   223,    89,   167,
       4,    78,    60,    95,    47,   224,   223,    65,   224,   223,
     124,   186,    85,    71,    72,   207,   208,   227,    95,   211,
     212,   113,   214,   215,   216,   217,   218,   219,    86,   221,
      48,     4,    90,    91,    84,   127,   113,   227,     4,   123,
     215,   216,   225,   126,   136,   137,    76,   223,   223,    92,
     127,   223,   223,   228,   223,     4,   154,   224,   224,   136,
     137,     4,   199,   223,   124,   224,   223,   123,     4,     6,
     113,     6,     6,     6,   223,    63,   112,   124,   121,   122,
      95,   223,     4,   152,     0,   128,   129,     4,   223,   112,
     223,     7,   112,   227,   145,   223,    71,    71,   224,    15,
      16,    71,   119,   224,   118,   154,    22,   224,     4,   224,
      26,   181,   224,   223,     4,   110,    32,   223,   146,    35,
      36,   119,   227,   215,   216,   115,   227,    90,   224,    45,
      46,   223,     4,   165,   224,   224,   228,   223,   215,   216,
      56,    47,   224,    59,   102,    90,   223,   118,   185,   227,
     119,   228,   195,   196,   197,   160,   124,   118,   166,   227,
     166,   204,   205,   206,   207,   208,    82,   176,   211,   212,
     171,   214,   215,   216,   217,   218,   219,    75,   221,   223,
       7,    97,   141,   202,   223,   106,    92,   103,    15,    16,
     166,   175,   115,   109,   142,    22,   143,   224,   144,    26,
     106,   192,   516,   681,   193,    32,   150,   113,    35,    36,
     172,   730,   853,   812,    42,   512,   122,   799,    45,    46,
     287,   756,   128,   129,   662,   659,   582,   273,   700,    56,
     271,   383,    59,   149,   150,   259,   538,   792,   825,   404,
     156,   157,   160,   804,   849,   161,   831,   768,   250,   525,
      47,   204,   425,   637,   554,    82,   484,   161,   190,    -1,
     636,    -1,    -1,    -1,    -1,    24,   182,   183,    -1,    -1,
      97,    30,   188,   189,    -1,    -1,   103,    -1,   194,    38,
      -1,    -1,   109,    47,    -1,    -1,    -1,    -1,    -1,   195,
     196,   197,    -1,    -1,    -1,    92,    -1,    -1,   204,   205,
     206,   207,   208,    62,    -1,   211,   212,    -1,   214,   215,
     216,   217,   218,   219,    -1,   221,   113,    -1,    -1,    -1,
      79,    80,   149,   150,    -1,   122,    -1,    -1,    92,   156,
     157,   128,   129,    -1,   161,    94,    -1,    -1,    -1,    98,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,   182,   183,    -1,   122,    -1,
      -1,   188,   189,    -1,   128,   129,    -1,   194,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   138,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   147,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   195,   196,
     197,    -1,    -1,    -1,    -1,    -1,    -1,   204,   205,   206,
     207,   208,    -1,    -1,   211,   212,    -1,   214,   215,   216,
     217,   218,   219,    -1,   221,    -1,    -1,    -1,    -1,    -1,
      -1,   195,   196,   197,    -1,    -1,    -1,    -1,    -1,    -1,
     204,   205,   206,   207,   208,    -1,    -1,   211,   212,    -1,
     214,   215,   216,   217,   218,   219,    -1,   221
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     7,    15,    16,    22,    26,    32,    35,    36,    45,
      46,    56,    59,    82,    97,   103,   109,   149,   150,   156,
     157,   161,   182,   183,   188,   189,   194,   230,   231,   232,
     233,   234,   236,   237,   238,   239,   240,   245,   246,   249,
     251,   252,   266,   268,   269,   272,   273,   275,   310,   312,
     313,   314,   316,   318,   321,   396,   397,    26,     4,   393,
     393,     4,     4,   393,    31,    54,    73,   101,   163,   287,
     289,   290,    85,    85,   125,   392,   393,    73,    73,   101,
     162,    19,    53,     4,   398,   399,   190,   247,     4,   241,
     243,   244,   393,   247,   191,   192,   193,   247,     3,     4,
       5,     6,    41,    42,    78,    95,   113,   127,   136,   137,
     184,   186,   215,   216,   223,   228,   358,   359,   360,   361,
     362,   363,   364,   365,   366,   368,   369,   370,   373,   375,
     376,   377,   378,   379,   380,   381,   382,   383,   384,   385,
       4,   184,   243,     4,   187,   235,   243,   250,   247,     0,
     226,   401,   103,   263,   263,    89,    51,   223,   322,   324,
     328,    56,     4,   225,   223,    85,    73,   120,   300,   300,
      64,   161,   162,   393,   108,   270,   155,   156,   157,   158,
     159,   307,   115,   393,   120,   311,   311,   311,   393,   118,
     227,   204,   223,   225,   126,   248,   247,   247,   247,   223,
     225,   223,   223,   102,   358,   367,    41,   113,   359,   221,
     358,   223,   359,   324,   358,   106,   118,   125,    17,    47,
      92,   113,   121,   122,   128,   129,   195,   196,   197,   204,
     205,   206,   207,   208,   211,   212,   214,   215,   216,   217,
     218,   219,   221,   243,   235,    89,   232,    88,   393,   117,
     352,   322,   324,     9,    40,    74,   325,   326,    70,   325,
     348,   392,     4,   355,   356,   379,     3,   267,   300,   113,
     393,   393,   300,   297,   298,   312,   314,   318,   321,   300,
      76,   345,    84,     4,   319,   320,    49,   104,    41,   393,
     393,     4,   243,   291,   322,   399,     4,    21,    36,   124,
     242,   380,   382,   242,     4,   244,   187,   235,    12,   224,
     341,     4,   216,   324,   130,   131,   132,   133,   134,   135,
     374,   358,   367,    83,   102,   109,   223,   113,   354,   357,
     358,   118,   358,   224,   224,   358,   243,   358,   359,   359,
      92,   121,   223,    95,   113,   359,   359,   359,   359,   359,
     359,   359,   359,   359,   359,   359,   359,   359,   359,   359,
     359,   359,   359,   383,   271,   380,   223,   223,   317,   383,
     341,   224,   224,   322,   323,   328,   105,   327,   119,   323,
      48,    66,   353,   115,   224,   227,   393,    41,    85,   118,
     223,   317,     4,   288,   109,   298,   226,     4,   291,   148,
     358,   380,   271,   204,   227,   345,    34,   126,   274,   274,
     225,   224,   235,   168,   372,   354,   224,    85,    99,    83,
     109,   358,   358,   324,   222,   227,   118,   394,   395,   243,
     118,   106,   359,   223,   324,   354,    95,   222,     4,   264,
     265,     4,   402,    57,   324,   342,   354,   348,   349,   350,
     358,   348,   358,   105,   358,   319,   379,    75,   116,   321,
     397,     4,   146,   301,   302,   118,   225,   124,   226,    33,
      58,   164,   292,    89,   358,   320,   393,     4,   378,   302,
     291,   223,   167,   371,   224,   358,   358,   358,   109,    99,
     224,   357,     4,    24,    30,    38,    62,    79,    80,    94,
      98,   111,   138,   147,   309,   359,   324,   354,   224,   224,
     223,   224,   227,   224,   227,   223,   315,   124,   253,   254,
      85,   343,   344,   353,   203,   227,   257,    81,   107,   351,
     353,    48,    48,   345,     4,   299,    84,   309,   309,   227,
     280,   321,     4,   393,   123,    36,    46,    56,   293,   393,
     126,    76,     4,   223,   372,   224,   109,   358,   223,   223,
     223,   223,   224,   224,   224,   356,   265,     4,   356,   227,
     253,   154,   386,   387,   345,     4,   262,   350,   199,   259,
     358,   358,   223,   271,    21,    27,    54,    95,   113,   118,
     139,   151,   153,   303,   304,   305,   303,    27,    54,   139,
     140,   153,   281,   282,   283,   302,   224,   223,   123,   294,
     124,   378,   358,     4,   332,   333,   371,     6,     6,     6,
       6,   224,   224,   223,   202,   223,    25,    60,    65,    71,
      72,    86,    90,    91,   227,   388,   400,   223,   393,    63,
     346,   200,   201,   301,   223,   379,   112,   124,   306,   306,
      95,   223,     4,   152,   223,   139,   305,   112,   223,     4,
     112,   223,   227,   145,   279,   402,   402,   393,   224,   224,
     169,   348,   224,   224,   224,   224,   356,    56,   198,   255,
     256,   358,    71,    71,    71,     4,    90,   400,   324,   386,
     223,   395,   119,   181,   329,   224,   227,   358,   370,   351,
     154,   306,   358,   305,   118,   358,     4,   223,     4,   284,
     285,   283,   223,   358,   370,   282,   146,   227,   276,   110,
     295,   119,   173,   177,   178,   334,   335,   224,   115,   224,
     227,   257,     4,    90,    90,   224,   224,   354,   113,   185,
     389,   354,     4,   330,   331,   224,   224,   306,   307,   224,
     223,   224,   305,   402,   351,   224,   227,   402,   224,   224,
     277,   278,   380,   224,   165,   102,   296,   354,    17,   170,
     180,   336,   338,   358,   258,   260,   261,   378,   345,   256,
     351,    90,   395,   395,   224,   185,   119,   124,   390,    44,
     347,   118,   227,   160,   308,   358,   224,   285,   224,   227,
     351,   345,   166,   358,   348,   336,   166,   176,   171,   339,
     172,   176,   227,   345,   204,   227,   202,   390,   390,   395,
     378,   358,    75,   391,   358,   223,   331,   224,   141,   278,
     334,   106,    63,   170,   174,   179,   340,   260,   358,   378,
      56,   198,   391,   391,   390,   223,   332,   393,   180,   337,
     338,   166,   175,   115,   391,   402,   224,   142,   286,   172,
     339,   258,   224,   143,   345,   144
};

  /* YYR1[YYN] -- Symbol number of symbol that rule YYN derives.  */
static const yytype_int16 yyr1[] =
{
       0,   229,   230,   231,   231,   232,   232,   232,   232,   233,
     233,   233,   233,   233,   233,   233,   233,   233,   233,   234,
     234,   235,   236,   236,   236,   237,   237,   238,   238,   239,
     239,   240,   240,   241,   241,   242,   242,   242,   242,   242,
     242,   243,   244,   245,   245,   245,   245,   245,   245,   245,
     245,   245,   245,   246,   247,   247,   248,   248,   248,   249,
     249,   250,   250,   251,   251,   251,   251,   252,   252,   253,
     253,   254,   254,   254,   254,   255,   255,   256,   257,   257,
     258,   258,   259,   259,   259,   260,   261,   261,   262,   263,
     263,   264,   264,   265,   265,   266,   267,   268,   268,   269,
     270,   271,   272,   272,   272,   273,   273,   273,   274,   274,
     275,   275,   275,   275,   275,   275,   275,   275,   276,   276,
     277,   277,   278,   279,   279,   280,   280,   281,   281,   282,
     282,   283,   283,   283,   283,   283,   284,   284,   285,   285,
     286,   286,   287,   287,   288,   288,   289,   290,   290,   291,
     292,   292,   292,   292,   293,   293,   293,   294,   294,   295,
     295,   296,   296,   297,   297,   298,   298,   298,   298,   299,
     300,   300,   301,   301,   302,   302,   303,   303,   304,   304,
     304,   304,   305,   305,   305,   305,   305,   305,   305,   305,
     305,   305,   306,   306,   307,   307,   307,   307,   307,   308,
     308,   309,   309,   309,   309,   309,   309,   309,   309,   309,
     309,   309,   309,   309,   310,   310,   310,   310,   310,   311,
     311,   312,   313,   314,   314,   315,   315,   316,   316,   316,
     317,   317,   318,   318,   319,   319,   320,   321,   321,   321,
     322,   322,   323,   323,   324,   324,   325,   326,   326,   326,
     327,   327,   328,   328,   329,   330,   330,   331,   332,   332,
     333,   333,   334,   334,   334,   335,   335,   335,   336,   336,
     337,   337,   338,   338,   338,   339,   339,   340,   340,   340,
     340,   341,   341,   342,   343,   343,   344,   345,   345,   345,
     345,   346,   346,   347,   347,   348,   348,   349,   349,   350,
     351,   351,   351,   352,   352,   353,   353,   353,   353,   353,
     353,   354,   354,   355,   355,   356,   356,   357,   358,   358,
     358,   358,   358,   358,   359,   359,   359,   359,   359,   359,
     359,   359,   359,   359,   360,   361,   361,   362,   362,   362,
     362,   362,   363,   363,   363,   363,   363,   363,   363,   363,
     363,   363,   363,   363,   363,   363,   364,   364,   365,   365,
     365,   365,   366,   366,   366,   366,   367,   367,   368,   368,
     369,   369,   369,   369,   369,   369,   369,   370,   370,   371,
     371,   371,   372,   372,   373,   374,   374,   374,   374,   374,
     374,   375,   376,   377,   378,   378,   378,   378,   379,   379,
     379,   379,   379,   380,   381,   381,   382,   382,   383,   384,
     385,   386,   386,   386,   386,   387,   387,   388,   388,   388,
     388,   388,   388,   389,   389,   389,   390,   390,   391,   391,
     392,   393,   393,   394,   395,   395,   396,   396,   397,   398,
     398,   399,   400,   400,   400,   400,   400,   400,   400,   400,
     400,   400,   401,   401,   402,   402
};

  /* YYR2[YYN] -- Number of symbols on the right hand side of rule YYN.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     1,     3,     2,     2,     1,     1,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     3,
       2,     1,     2,     4,     5,     1,     2,     1,     2,     4,
       5,     2,     3,     1,     3,     1,     1,     1,     1,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     1,
       1,     1,     1,     3,     1,     0,     2,     3,     0,     4,
       2,     1,     0,     2,     3,     3,     3,     2,     2,     1,
       0,     4,     7,     8,    11,     1,     3,     3,     2,     0,
       1,     3,     2,     2,     0,     3,     1,     3,     1,     5,
       0,     1,     3,     1,     4,     4,     1,     2,     5,     7,
       1,     1,     2,     3,     2,     6,     8,     6,     1,     0,
       8,     9,     6,     7,    12,     7,    10,     5,     2,     0,
       1,     3,     2,     2,     0,     2,     0,     1,     3,     1,
       3,     5,     4,     4,     8,     4,     1,     3,     1,     2,
       3,     0,     1,     0,     1,     3,    10,     1,     0,     1,
       1,     1,     2,     0,     1,     1,     2,     2,     0,     3,
       0,     2,     0,     2,     3,     1,     1,     1,     1,     1,
       3,     0,     1,     3,     3,     3,     1,     0,     2,     1,
       3,     4,     2,     3,     5,     2,     6,     4,     4,     4,
       4,     2,     3,     0,     1,     1,     1,     1,     1,     1,
       0,     1,     1,     1,     1,     1,     1,     1,     4,     4,
       4,     1,     4,     0,     4,     4,     3,     6,     4,     2,
       0,     4,     2,     7,     6,     3,     5,     1,     1,     3,
       3,     0,     5,     6,     1,     3,     3,     2,     2,     6,
       3,     3,     1,     1,     3,     5,     2,     1,     1,     1,
       1,     0,     7,     8,     2,     1,     3,     5,     6,     3,
       1,     0,     3,     6,     0,     1,     1,     1,     1,     2,
       1,     2,     2,     2,     2,     2,     0,     2,     2,     1,
       1,     1,     0,     1,     1,     0,     2,     2,     2,     2,
       0,     4,     0,     2,     0,     4,     0,     1,     3,     3,
       1,     1,     0,     2,     0,     2,     2,     4,     2,     4,
       0,     1,     3,     1,     0,     1,     3,     2,     1,     1,
       1,     1,     1,     1,     3,     1,     1,     1,     1,     1,
       1,     1,     1,     3,     6,     1,     1,     2,     2,     2,
       3,     4,     1,     3,     3,     3,     3,     3,     3,     3,
       4,     3,     3,     3,     3,     3,     3,     3,     5,     6,
       5,     6,     4,     6,     3,     5,     4,     5,     4,     5,
       3,     3,     3,     3,     3,     3,     3,     5,     7,     4,
       2,     0,     5,     0,     6,     1,     1,     1,     1,     1,
       1,     4,     4,     5,     1,     3,     1,     3,     1,     1,
       1,     1,     1,     1,     1,     1,     1,     1,     1,     1,
       1,     6,     8,     7,     7,     2,     0,     1,     1,     2,
       3,     3,     4,     3,     2,     0,     2,     0,     4,     0,
       1,     1,     3,     2,     1,     0,     1,     0,     2,     1,
       3,     3,     1,     2,     1,     2,     1,     2,     1,     1,
       1,     1,     1,     0,     1,     3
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
#line 2390 "bison_parser.cpp"
        break;

    case 4: /* IDENTIFIER  */
#line 500 "bison_parser.y"
            { free( (((*yyvaluep).sval)) ); }
#line 2396 "bison_parser.cpp"
        break;

    case 5: /* FLOATVAL  */
#line 499 "bison_parser.y"
            { }
#line 2402 "bison_parser.cpp"
        break;

    case 6: /* INTVAL  */
#line 499 "bison_parser.y"
            { }
#line 2408 "bison_parser.cpp"
        break;

    case 230: /* input  */
#line 499 "bison_parser.y"
            { }
#line 2414 "bison_parser.cpp"
        break;

    case 231: /* statement_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).statement_list_t)!=NULL)((*yyvaluep).statement_list_t)->deep_delete(); }
#line 2420 "bison_parser.cpp"
        break;

    case 232: /* statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).statement_t)!=NULL)((*yyvaluep).statement_t)->deep_delete(); }
#line 2426 "bison_parser.cpp"
        break;

    case 233: /* cmd  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_t)!=NULL)((*yyvaluep).cmd_t)->deep_delete(); }
#line 2432 "bison_parser.cpp"
        break;

    case 234: /* cmd_release  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_release_t)!=NULL)((*yyvaluep).cmd_release_t)->deep_delete(); }
#line 2438 "bison_parser.cpp"
        break;

    case 235: /* savepoint_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).savepoint_name_t)!=NULL)((*yyvaluep).savepoint_name_t)->deep_delete(); }
#line 2444 "bison_parser.cpp"
        break;

    case 236: /* cmd_pragma  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_pragma_t)!=NULL)((*yyvaluep).cmd_pragma_t)->deep_delete(); }
#line 2450 "bison_parser.cpp"
        break;

    case 237: /* cmd_reindex  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_reindex_t)!=NULL)((*yyvaluep).cmd_reindex_t)->deep_delete(); }
#line 2456 "bison_parser.cpp"
        break;

    case 238: /* cmd_analyze  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_analyze_t)!=NULL)((*yyvaluep).cmd_analyze_t)->deep_delete(); }
#line 2462 "bison_parser.cpp"
        break;

    case 239: /* cmd_attach  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_attach_t)!=NULL)((*yyvaluep).cmd_attach_t)->deep_delete(); }
#line 2468 "bison_parser.cpp"
        break;

    case 240: /* cmd_detach  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cmd_detach_t)!=NULL)((*yyvaluep).cmd_detach_t)->deep_delete(); }
#line 2474 "bison_parser.cpp"
        break;

    case 241: /* pragma_key  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_key_t)!=NULL)((*yyvaluep).pragma_key_t)->deep_delete(); }
#line 2480 "bison_parser.cpp"
        break;

    case 242: /* pragma_value  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_value_t)!=NULL)((*yyvaluep).pragma_value_t)->deep_delete(); }
#line 2486 "bison_parser.cpp"
        break;

    case 243: /* schema_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).schema_name_t)!=NULL)((*yyvaluep).schema_name_t)->deep_delete(); }
#line 2492 "bison_parser.cpp"
        break;

    case 244: /* pragma_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).pragma_name_t)!=NULL)((*yyvaluep).pragma_name_t)->deep_delete(); }
#line 2498 "bison_parser.cpp"
        break;

    case 245: /* preparable_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).preparable_statement_t)!=NULL)((*yyvaluep).preparable_statement_t)->deep_delete(); }
#line 2504 "bison_parser.cpp"
        break;

    case 246: /* rollback_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).rollback_statement_t)!=NULL)((*yyvaluep).rollback_statement_t)->deep_delete(); }
#line 2510 "bison_parser.cpp"
        break;

    case 247: /* opt_transaction  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_transaction_t)!=NULL)((*yyvaluep).opt_transaction_t)->deep_delete(); }
#line 2516 "bison_parser.cpp"
        break;

    case 248: /* opt_to_savepoint  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_to_savepoint_t)!=NULL)((*yyvaluep).opt_to_savepoint_t)->deep_delete(); }
#line 2522 "bison_parser.cpp"
        break;

    case 249: /* vacuum_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).vacuum_statement_t)!=NULL)((*yyvaluep).vacuum_statement_t)->deep_delete(); }
#line 2528 "bison_parser.cpp"
        break;

    case 250: /* opt_schema_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_schema_name_t)!=NULL)((*yyvaluep).opt_schema_name_t)->deep_delete(); }
#line 2534 "bison_parser.cpp"
        break;

    case 251: /* begin_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).begin_statement_t)!=NULL)((*yyvaluep).begin_statement_t)->deep_delete(); }
#line 2540 "bison_parser.cpp"
        break;

    case 252: /* commit_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).commit_statement_t)!=NULL)((*yyvaluep).commit_statement_t)->deep_delete(); }
#line 2546 "bison_parser.cpp"
        break;

    case 253: /* opt_upsert_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_upsert_clause_t)!=NULL)((*yyvaluep).opt_upsert_clause_t)->deep_delete(); }
#line 2552 "bison_parser.cpp"
        break;

    case 254: /* upsert_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).upsert_clause_t)!=NULL)((*yyvaluep).upsert_clause_t)->deep_delete(); }
#line 2558 "bison_parser.cpp"
        break;

    case 255: /* indexed_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).indexed_column_list_t)!=NULL)((*yyvaluep).indexed_column_list_t)->deep_delete(); }
#line 2564 "bison_parser.cpp"
        break;

    case 256: /* indexed_column  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).indexed_column_t)!=NULL)((*yyvaluep).indexed_column_t)->deep_delete(); }
#line 2570 "bison_parser.cpp"
        break;

    case 257: /* opt_collate  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_collate_t)!=NULL)((*yyvaluep).opt_collate_t)->deep_delete(); }
#line 2576 "bison_parser.cpp"
        break;

    case 258: /* assign_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).assign_list_t)!=NULL)((*yyvaluep).assign_list_t)->deep_delete(); }
#line 2582 "bison_parser.cpp"
        break;

    case 259: /* opt_null  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_null_t)!=NULL)((*yyvaluep).opt_null_t)->deep_delete(); }
#line 2588 "bison_parser.cpp"
        break;

    case 260: /* assign_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).assign_clause_t)!=NULL)((*yyvaluep).assign_clause_t)->deep_delete(); }
#line 2594 "bison_parser.cpp"
        break;

    case 261: /* column_name_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_name_list_t)!=NULL)((*yyvaluep).column_name_list_t)->deep_delete(); }
#line 2600 "bison_parser.cpp"
        break;

    case 262: /* collation_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).collation_name_t)!=NULL)((*yyvaluep).collation_name_t)->deep_delete(); }
#line 2606 "bison_parser.cpp"
        break;

    case 263: /* opt_hints  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).optional_hints_t)!=NULL)((*yyvaluep).optional_hints_t)->deep_delete(); }
#line 2612 "bison_parser.cpp"
        break;

    case 264: /* hint_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).hint_list_t)!=NULL)((*yyvaluep).hint_list_t)->deep_delete(); }
#line 2618 "bison_parser.cpp"
        break;

    case 265: /* hint  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).hint_t)!=NULL)((*yyvaluep).hint_t)->deep_delete(); }
#line 2624 "bison_parser.cpp"
        break;

    case 266: /* prepare_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).prepare_statement_t)!=NULL)((*yyvaluep).prepare_statement_t)->deep_delete(); }
#line 2630 "bison_parser.cpp"
        break;

    case 267: /* prepare_target_query  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).prepare_target_query_t)!=NULL)((*yyvaluep).prepare_target_query_t)->deep_delete(); }
#line 2636 "bison_parser.cpp"
        break;

    case 268: /* execute_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).execute_statement_t)!=NULL)((*yyvaluep).execute_statement_t)->deep_delete(); }
#line 2642 "bison_parser.cpp"
        break;

    case 269: /* import_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).import_statement_t)!=NULL)((*yyvaluep).import_statement_t)->deep_delete(); }
#line 2648 "bison_parser.cpp"
        break;

    case 270: /* import_file_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).import_file_type_t)!=NULL)((*yyvaluep).import_file_type_t)->deep_delete(); }
#line 2654 "bison_parser.cpp"
        break;

    case 271: /* file_path  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).file_path_t)!=NULL)((*yyvaluep).file_path_t)->deep_delete(); }
#line 2660 "bison_parser.cpp"
        break;

    case 272: /* show_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).show_statement_t)!=NULL)((*yyvaluep).show_statement_t)->deep_delete(); }
#line 2666 "bison_parser.cpp"
        break;

    case 273: /* alter_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).alter_statement_t)!=NULL)((*yyvaluep).alter_statement_t)->deep_delete(); }
#line 2672 "bison_parser.cpp"
        break;

    case 274: /* opt_column  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_t)!=NULL)((*yyvaluep).opt_column_t)->deep_delete(); }
#line 2678 "bison_parser.cpp"
        break;

    case 275: /* create_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).create_statement_t)!=NULL)((*yyvaluep).create_statement_t)->deep_delete(); }
#line 2684 "bison_parser.cpp"
        break;

    case 287: /* opt_unique  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_unique_t)!=NULL)((*yyvaluep).opt_unique_t)->deep_delete(); }
#line 2690 "bison_parser.cpp"
        break;

    case 288: /* index_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).index_name_t)!=NULL)((*yyvaluep).index_name_t)->deep_delete(); }
#line 2696 "bison_parser.cpp"
        break;

    case 289: /* trigger_declare  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_declare_t)!=NULL)((*yyvaluep).trigger_declare_t)->deep_delete(); }
#line 2702 "bison_parser.cpp"
        break;

    case 290: /* opt_tmp  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_tmp_t)!=NULL)((*yyvaluep).opt_tmp_t)->deep_delete(); }
#line 2708 "bison_parser.cpp"
        break;

    case 291: /* trigger_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_name_t)!=NULL)((*yyvaluep).trigger_name_t)->deep_delete(); }
#line 2714 "bison_parser.cpp"
        break;

    case 292: /* opt_trigger_time  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_trigger_time_t)!=NULL)((*yyvaluep).opt_trigger_time_t)->deep_delete(); }
#line 2720 "bison_parser.cpp"
        break;

    case 293: /* trigger_event  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_event_t)!=NULL)((*yyvaluep).trigger_event_t)->deep_delete(); }
#line 2726 "bison_parser.cpp"
        break;

    case 294: /* opt_of_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_of_column_list_t)!=NULL)((*yyvaluep).opt_of_column_list_t)->deep_delete(); }
#line 2732 "bison_parser.cpp"
        break;

    case 295: /* opt_for_each  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_for_each_t)!=NULL)((*yyvaluep).opt_for_each_t)->deep_delete(); }
#line 2738 "bison_parser.cpp"
        break;

    case 296: /* opt_when  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_when_t)!=NULL)((*yyvaluep).opt_when_t)->deep_delete(); }
#line 2744 "bison_parser.cpp"
        break;

    case 297: /* trigger_cmd_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_cmd_list_t)!=NULL)((*yyvaluep).trigger_cmd_list_t)->deep_delete(); }
#line 2750 "bison_parser.cpp"
        break;

    case 298: /* trigger_cmd  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).trigger_cmd_t)!=NULL)((*yyvaluep).trigger_cmd_t)->deep_delete(); }
#line 2756 "bison_parser.cpp"
        break;

    case 299: /* module_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).module_name_t)!=NULL)((*yyvaluep).module_name_t)->deep_delete(); }
#line 2762 "bison_parser.cpp"
        break;

    case 300: /* opt_not_exists  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_not_exists_t)!=NULL)((*yyvaluep).opt_not_exists_t)->deep_delete(); }
#line 2768 "bison_parser.cpp"
        break;

    case 301: /* column_def_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_def_comma_list_t)!=NULL)((*yyvaluep).column_def_comma_list_t)->deep_delete(); }
#line 2774 "bison_parser.cpp"
        break;

    case 302: /* column_def  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_def_t)!=NULL)((*yyvaluep).column_def_t)->deep_delete(); }
#line 2780 "bison_parser.cpp"
        break;

    case 303: /* opt_column_arglist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_arglist_t)!=NULL)((*yyvaluep).opt_column_arglist_t)->deep_delete(); }
#line 2786 "bison_parser.cpp"
        break;

    case 304: /* column_arglist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_arglist_t)!=NULL)((*yyvaluep).column_arglist_t)->deep_delete(); }
#line 2792 "bison_parser.cpp"
        break;

    case 305: /* column_arg  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_arg_t)!=NULL)((*yyvaluep).column_arg_t)->deep_delete(); }
#line 2798 "bison_parser.cpp"
        break;

    case 306: /* opt_on_conflict  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_on_conflict_t)!=NULL)((*yyvaluep).opt_on_conflict_t)->deep_delete(); }
#line 2804 "bison_parser.cpp"
        break;

    case 307: /* resolve_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).resolve_type_t)!=NULL)((*yyvaluep).resolve_type_t)->deep_delete(); }
#line 2810 "bison_parser.cpp"
        break;

    case 308: /* opt_autoinc  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_autoinc_t)!=NULL)((*yyvaluep).opt_autoinc_t)->deep_delete(); }
#line 2816 "bison_parser.cpp"
        break;

    case 309: /* column_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_type_t)!=NULL)((*yyvaluep).column_type_t)->deep_delete(); }
#line 2822 "bison_parser.cpp"
        break;

    case 310: /* drop_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).drop_statement_t)!=NULL)((*yyvaluep).drop_statement_t)->deep_delete(); }
#line 2828 "bison_parser.cpp"
        break;

    case 311: /* opt_exists  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_exists_t)!=NULL)((*yyvaluep).opt_exists_t)->deep_delete(); }
#line 2834 "bison_parser.cpp"
        break;

    case 312: /* delete_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); }
#line 2840 "bison_parser.cpp"
        break;

    case 313: /* truncate_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); }
#line 2846 "bison_parser.cpp"
        break;

    case 314: /* insert_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).insert_statement_t)!=NULL)((*yyvaluep).insert_statement_t)->deep_delete(); }
#line 2852 "bison_parser.cpp"
        break;

    case 315: /* super_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).super_list_t)!=NULL)((*yyvaluep).super_list_t)->deep_delete(); }
#line 2858 "bison_parser.cpp"
        break;

    case 316: /* insert_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).insert_type_t)!=NULL)((*yyvaluep).insert_type_t)->deep_delete(); }
#line 2864 "bison_parser.cpp"
        break;

    case 317: /* opt_column_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_column_list_t)!=NULL)((*yyvaluep).opt_column_list_t)->deep_delete(); }
#line 2870 "bison_parser.cpp"
        break;

    case 318: /* update_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_statement_t)!=NULL)((*yyvaluep).update_statement_t)->deep_delete(); }
#line 2876 "bison_parser.cpp"
        break;

    case 319: /* update_clause_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_clause_commalist_t)!=NULL)((*yyvaluep).update_clause_commalist_t)->deep_delete(); }
#line 2882 "bison_parser.cpp"
        break;

    case 320: /* update_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).update_clause_t)!=NULL)((*yyvaluep).update_clause_t)->deep_delete(); }
#line 2888 "bison_parser.cpp"
        break;

    case 321: /* select_statement  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_statement_t)!=NULL)((*yyvaluep).select_statement_t)->deep_delete(); }
#line 2894 "bison_parser.cpp"
        break;

    case 322: /* select_with_paren  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_with_paren_t)!=NULL)((*yyvaluep).select_with_paren_t)->deep_delete(); }
#line 2900 "bison_parser.cpp"
        break;

    case 323: /* select_paren_or_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_paren_or_clause_t)!=NULL)((*yyvaluep).select_paren_or_clause_t)->deep_delete(); }
#line 2906 "bison_parser.cpp"
        break;

    case 324: /* select_no_paren  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_no_paren_t)!=NULL)((*yyvaluep).select_no_paren_t)->deep_delete(); }
#line 2912 "bison_parser.cpp"
        break;

    case 325: /* set_operator  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).set_operator_t)!=NULL)((*yyvaluep).set_operator_t)->deep_delete(); }
#line 2918 "bison_parser.cpp"
        break;

    case 326: /* set_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).set_type_t)!=NULL)((*yyvaluep).set_type_t)->deep_delete(); }
#line 2924 "bison_parser.cpp"
        break;

    case 327: /* opt_all  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_all_t)!=NULL)((*yyvaluep).opt_all_t)->deep_delete(); }
#line 2930 "bison_parser.cpp"
        break;

    case 328: /* select_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_clause_t)!=NULL)((*yyvaluep).select_clause_t)->deep_delete(); }
#line 2936 "bison_parser.cpp"
        break;

    case 329: /* window_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_clause_t)!=NULL)((*yyvaluep).window_clause_t)->deep_delete(); }
#line 2942 "bison_parser.cpp"
        break;

    case 330: /* windowdefn_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_defn_list_t)!=NULL)((*yyvaluep).window_defn_list_t)->deep_delete(); }
#line 2948 "bison_parser.cpp"
        break;

    case 331: /* windowdefn  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_defn_t)!=NULL)((*yyvaluep).window_defn_t)->deep_delete(); }
#line 2954 "bison_parser.cpp"
        break;

    case 332: /* window  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).window_t)!=NULL)((*yyvaluep).window_t)->deep_delete(); }
#line 2960 "bison_parser.cpp"
        break;

    case 333: /* opt_base_window_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_base_window_name_t)!=NULL)((*yyvaluep).opt_base_window_name_t)->deep_delete(); }
#line 2966 "bison_parser.cpp"
        break;

    case 334: /* opt_frame  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_frame_t)!=NULL)((*yyvaluep).opt_frame_t)->deep_delete(); }
#line 2972 "bison_parser.cpp"
        break;

    case 335: /* range_or_rows  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).range_or_rows_t)!=NULL)((*yyvaluep).range_or_rows_t)->deep_delete(); }
#line 2978 "bison_parser.cpp"
        break;

    case 336: /* frame_bound_s  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_s_t)!=NULL)((*yyvaluep).frame_bound_s_t)->deep_delete(); }
#line 2984 "bison_parser.cpp"
        break;

    case 337: /* frame_bound_e  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_e_t)!=NULL)((*yyvaluep).frame_bound_e_t)->deep_delete(); }
#line 2990 "bison_parser.cpp"
        break;

    case 338: /* frame_bound  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_bound_t)!=NULL)((*yyvaluep).frame_bound_t)->deep_delete(); }
#line 2996 "bison_parser.cpp"
        break;

    case 339: /* opt_frame_exclude  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_frame_exclude_t)!=NULL)((*yyvaluep).opt_frame_exclude_t)->deep_delete(); }
#line 3002 "bison_parser.cpp"
        break;

    case 340: /* frame_exclude  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).frame_exclude_t)!=NULL)((*yyvaluep).frame_exclude_t)->deep_delete(); }
#line 3008 "bison_parser.cpp"
        break;

    case 341: /* opt_distinct  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_distinct_t)!=NULL)((*yyvaluep).opt_distinct_t)->deep_delete(); }
#line 3014 "bison_parser.cpp"
        break;

    case 342: /* select_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).select_list_t)!=NULL)((*yyvaluep).select_list_t)->deep_delete(); }
#line 3020 "bison_parser.cpp"
        break;

    case 343: /* opt_from_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_from_clause_t)!=NULL)((*yyvaluep).opt_from_clause_t)->deep_delete(); }
#line 3026 "bison_parser.cpp"
        break;

    case 344: /* from_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).from_clause_t)!=NULL)((*yyvaluep).from_clause_t)->deep_delete(); }
#line 3032 "bison_parser.cpp"
        break;

    case 345: /* opt_where  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_where_t)!=NULL)((*yyvaluep).opt_where_t)->deep_delete(); }
#line 3038 "bison_parser.cpp"
        break;

    case 346: /* opt_group  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_group_t)!=NULL)((*yyvaluep).opt_group_t)->deep_delete(); }
#line 3044 "bison_parser.cpp"
        break;

    case 347: /* opt_having  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_having_t)!=NULL)((*yyvaluep).opt_having_t)->deep_delete(); }
#line 3050 "bison_parser.cpp"
        break;

    case 348: /* opt_order  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_order_t)!=NULL)((*yyvaluep).opt_order_t)->deep_delete(); }
#line 3056 "bison_parser.cpp"
        break;

    case 349: /* order_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).order_list_t)!=NULL)((*yyvaluep).order_list_t)->deep_delete(); }
#line 3062 "bison_parser.cpp"
        break;

    case 350: /* order_desc  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).order_desc_t)!=NULL)((*yyvaluep).order_desc_t)->deep_delete(); }
#line 3068 "bison_parser.cpp"
        break;

    case 351: /* opt_order_type  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_order_type_t)!=NULL)((*yyvaluep).opt_order_type_t)->deep_delete(); }
#line 3074 "bison_parser.cpp"
        break;

    case 352: /* opt_top  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_top_t)!=NULL)((*yyvaluep).opt_top_t)->deep_delete(); }
#line 3080 "bison_parser.cpp"
        break;

    case 353: /* opt_limit  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_limit_t)!=NULL)((*yyvaluep).opt_limit_t)->deep_delete(); }
#line 3086 "bison_parser.cpp"
        break;

    case 354: /* expr_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_list_t)!=NULL)((*yyvaluep).expr_list_t)->deep_delete(); }
#line 3092 "bison_parser.cpp"
        break;

    case 355: /* opt_literal_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_literal_list_t)!=NULL)((*yyvaluep).opt_literal_list_t)->deep_delete(); }
#line 3098 "bison_parser.cpp"
        break;

    case 356: /* literal_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).literal_list_t)!=NULL)((*yyvaluep).literal_list_t)->deep_delete(); }
#line 3104 "bison_parser.cpp"
        break;

    case 357: /* expr_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_alias_t)!=NULL)((*yyvaluep).expr_alias_t)->deep_delete(); }
#line 3110 "bison_parser.cpp"
        break;

    case 358: /* expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).expr_t)!=NULL)((*yyvaluep).expr_t)->deep_delete(); }
#line 3116 "bison_parser.cpp"
        break;

    case 359: /* operand  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).operand_t)!=NULL)((*yyvaluep).operand_t)->deep_delete(); }
#line 3122 "bison_parser.cpp"
        break;

    case 360: /* cast_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).cast_expr_t)!=NULL)((*yyvaluep).cast_expr_t)->deep_delete(); }
#line 3128 "bison_parser.cpp"
        break;

    case 361: /* scalar_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).scalar_expr_t)!=NULL)((*yyvaluep).scalar_expr_t)->deep_delete(); }
#line 3134 "bison_parser.cpp"
        break;

    case 362: /* unary_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).unary_expr_t)!=NULL)((*yyvaluep).unary_expr_t)->deep_delete(); }
#line 3140 "bison_parser.cpp"
        break;

    case 363: /* binary_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).binary_expr_t)!=NULL)((*yyvaluep).binary_expr_t)->deep_delete(); }
#line 3146 "bison_parser.cpp"
        break;

    case 364: /* logic_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).logic_expr_t)!=NULL)((*yyvaluep).logic_expr_t)->deep_delete(); }
#line 3152 "bison_parser.cpp"
        break;

    case 365: /* in_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).in_expr_t)!=NULL)((*yyvaluep).in_expr_t)->deep_delete(); }
#line 3158 "bison_parser.cpp"
        break;

    case 366: /* case_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).case_expr_t)!=NULL)((*yyvaluep).case_expr_t)->deep_delete(); }
#line 3164 "bison_parser.cpp"
        break;

    case 367: /* case_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).case_list_t)!=NULL)((*yyvaluep).case_list_t)->deep_delete(); }
#line 3170 "bison_parser.cpp"
        break;

    case 368: /* exists_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).exists_expr_t)!=NULL)((*yyvaluep).exists_expr_t)->deep_delete(); }
#line 3176 "bison_parser.cpp"
        break;

    case 369: /* comp_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).comp_expr_t)!=NULL)((*yyvaluep).comp_expr_t)->deep_delete(); }
#line 3182 "bison_parser.cpp"
        break;

    case 370: /* function_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).function_expr_t)!=NULL)((*yyvaluep).function_expr_t)->deep_delete(); }
#line 3188 "bison_parser.cpp"
        break;

    case 371: /* opt_over_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_over_clause_t)!=NULL)((*yyvaluep).opt_over_clause_t)->deep_delete(); }
#line 3194 "bison_parser.cpp"
        break;

    case 372: /* opt_filter_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_filter_clause_t)!=NULL)((*yyvaluep).opt_filter_clause_t)->deep_delete(); }
#line 3200 "bison_parser.cpp"
        break;

    case 373: /* extract_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).extract_expr_t)!=NULL)((*yyvaluep).extract_expr_t)->deep_delete(); }
#line 3206 "bison_parser.cpp"
        break;

    case 374: /* datetime_field  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).datetime_field_t)!=NULL)((*yyvaluep).datetime_field_t)->deep_delete(); }
#line 3212 "bison_parser.cpp"
        break;

    case 375: /* array_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).array_expr_t)!=NULL)((*yyvaluep).array_expr_t)->deep_delete(); }
#line 3218 "bison_parser.cpp"
        break;

    case 376: /* array_index  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).array_index_t)!=NULL)((*yyvaluep).array_index_t)->deep_delete(); }
#line 3224 "bison_parser.cpp"
        break;

    case 377: /* between_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).between_expr_t)!=NULL)((*yyvaluep).between_expr_t)->deep_delete(); }
#line 3230 "bison_parser.cpp"
        break;

    case 378: /* column_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).column_name_t)!=NULL)((*yyvaluep).column_name_t)->deep_delete(); }
#line 3236 "bison_parser.cpp"
        break;

    case 379: /* literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).literal_t)!=NULL)((*yyvaluep).literal_t)->deep_delete(); }
#line 3242 "bison_parser.cpp"
        break;

    case 380: /* string_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).string_literal_t)!=NULL)((*yyvaluep).string_literal_t)->deep_delete(); }
#line 3248 "bison_parser.cpp"
        break;

    case 381: /* bool_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).bool_literal_t)!=NULL)((*yyvaluep).bool_literal_t)->deep_delete(); }
#line 3254 "bison_parser.cpp"
        break;

    case 382: /* num_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).num_literal_t)!=NULL)((*yyvaluep).num_literal_t)->deep_delete(); }
#line 3260 "bison_parser.cpp"
        break;

    case 383: /* int_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).int_literal_t)!=NULL)((*yyvaluep).int_literal_t)->deep_delete(); }
#line 3266 "bison_parser.cpp"
        break;

    case 384: /* null_literal  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).null_literal_t)!=NULL)((*yyvaluep).null_literal_t)->deep_delete(); }
#line 3272 "bison_parser.cpp"
        break;

    case 385: /* param_expr  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).param_expr_t)!=NULL)((*yyvaluep).param_expr_t)->deep_delete(); }
#line 3278 "bison_parser.cpp"
        break;

    case 386: /* table_ref  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_ref_t)!=NULL)((*yyvaluep).table_ref_t)->deep_delete(); }
#line 3284 "bison_parser.cpp"
        break;

    case 387: /* table_prefix  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_prefix_t)!=NULL)((*yyvaluep).table_prefix_t)->deep_delete(); }
#line 3290 "bison_parser.cpp"
        break;

    case 388: /* join_op  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).join_op_t)!=NULL)((*yyvaluep).join_op_t)->deep_delete(); }
#line 3296 "bison_parser.cpp"
        break;

    case 389: /* opt_index  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_index_t)!=NULL)((*yyvaluep).opt_index_t)->deep_delete(); }
#line 3302 "bison_parser.cpp"
        break;

    case 390: /* opt_on  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_on_t)!=NULL)((*yyvaluep).opt_on_t)->deep_delete(); }
#line 3308 "bison_parser.cpp"
        break;

    case 391: /* opt_using  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_using_t)!=NULL)((*yyvaluep).opt_using_t)->deep_delete(); }
#line 3314 "bison_parser.cpp"
        break;

    case 392: /* table_ref_name_no_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_ref_name_no_alias_t)!=NULL)((*yyvaluep).table_ref_name_no_alias_t)->deep_delete(); }
#line 3320 "bison_parser.cpp"
        break;

    case 393: /* table_name  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).table_name_t)!=NULL)((*yyvaluep).table_name_t)->deep_delete(); }
#line 3326 "bison_parser.cpp"
        break;

    case 394: /* alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).alias_t)!=NULL)((*yyvaluep).alias_t)->deep_delete(); }
#line 3332 "bison_parser.cpp"
        break;

    case 395: /* opt_alias  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_alias_t)!=NULL)((*yyvaluep).opt_alias_t)->deep_delete(); }
#line 3338 "bison_parser.cpp"
        break;

    case 396: /* opt_with_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_with_clause_t)!=NULL)((*yyvaluep).opt_with_clause_t)->deep_delete(); }
#line 3344 "bison_parser.cpp"
        break;

    case 397: /* with_clause  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_clause_t)!=NULL)((*yyvaluep).with_clause_t)->deep_delete(); }
#line 3350 "bison_parser.cpp"
        break;

    case 398: /* with_description_list  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_description_list_t)!=NULL)((*yyvaluep).with_description_list_t)->deep_delete(); }
#line 3356 "bison_parser.cpp"
        break;

    case 399: /* with_description  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).with_description_t)!=NULL)((*yyvaluep).with_description_t)->deep_delete(); }
#line 3362 "bison_parser.cpp"
        break;

    case 400: /* join_kw  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).join_kw_t)!=NULL)((*yyvaluep).join_kw_t)->deep_delete(); }
#line 3368 "bison_parser.cpp"
        break;

    case 401: /* opt_semicolon  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).opt_semicolon_t)!=NULL)((*yyvaluep).opt_semicolon_t)->deep_delete(); }
#line 3374 "bison_parser.cpp"
        break;

    case 402: /* ident_commalist  */
#line 539 "bison_parser.y"
            { if(((*yyvaluep).ident_commalist_t)!=NULL)((*yyvaluep).ident_commalist_t)->deep_delete(); }
#line 3380 "bison_parser.cpp"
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

#line 3498 "bison_parser.cpp"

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
                                     {
            (yyval.program_t) = NULL;
            result->statement_list_ = (yyvsp[-1].statement_list_t);
            result->opt_semicolon_ = (yyvsp[0].opt_semicolon_t);
        }
#line 3701 "bison_parser.cpp"
    break;

  case 3:
#line 585 "bison_parser.y"
                  {
            (yyval.statement_list_t) = new StatementList();
            if ((yyvsp[0].statement_t) != NULL) (yyval.statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
        }
#line 3710 "bison_parser.cpp"
    break;

  case 4:
#line 589 "bison_parser.y"
                                     {
            if ((yyvsp[0].statement_t) != NULL) (yyvsp[-2].statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
            (yyval.statement_list_t) = (yyvsp[-2].statement_list_t);
        }
#line 3719 "bison_parser.cpp"
    break;

  case 5:
#line 596 "bison_parser.y"
                                    {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE1;
            (yyval.statement_t)->prepare_statement_ = (yyvsp[-1].prepare_statement_t);
            (yyval.statement_t)->optional_hints_ = (yyvsp[0].optional_hints_t);
        }
#line 3730 "bison_parser.cpp"
    break;

  case 6:
#line 602 "bison_parser.y"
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
#line 3745 "bison_parser.cpp"
    break;

  case 7:
#line 612 "bison_parser.y"
                       {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE2;
            (yyval.statement_t)->show_statement_ = (yyvsp[0].show_statement_t);
        }
#line 3755 "bison_parser.cpp"
    break;

  case 8:
#line 618 "bison_parser.y"
            {
    	if ((yyvsp[0].cmd_t) == NULL) {
    	    (yyval.statement_t) = NULL;
    	} else {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE3;
            (yyval.statement_t)->cmd_ = (yyvsp[0].cmd_t);
        }
    }
#line 3769 "bison_parser.cpp"
    break;

  case 9:
#line 631 "bison_parser.y"
                   {(yyval.cmd_t) = (yyvsp[0].cmd_pragma_t);}
#line 3775 "bison_parser.cpp"
    break;

  case 10:
#line 632 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_reindex_t);}
#line 3781 "bison_parser.cpp"
    break;

  case 11:
#line 633 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_analyze_t);}
#line 3787 "bison_parser.cpp"
    break;

  case 12:
#line 634 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_attach_t);}
#line 3793 "bison_parser.cpp"
    break;

  case 13:
#line 635 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_detach_t);}
#line 3799 "bison_parser.cpp"
    break;

  case 14:
#line 636 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_release_t);}
#line 3805 "bison_parser.cpp"
    break;

  case 15:
#line 637 "bison_parser.y"
                           {(yyval.cmd_t) = (yyvsp[0].rollback_statement_t);}
#line 3811 "bison_parser.cpp"
    break;

  case 16:
#line 638 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].vacuum_statement_t);}
#line 3817 "bison_parser.cpp"
    break;

  case 17:
#line 639 "bison_parser.y"
                        {(yyval.cmd_t) = (yyvsp[0].begin_statement_t);}
#line 3823 "bison_parser.cpp"
    break;

  case 18:
#line 640 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].commit_statement_t);}
#line 3829 "bison_parser.cpp"
    break;

  case 19:
#line 645 "bison_parser.y"
                                         {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE0;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 3839 "bison_parser.cpp"
    break;

  case 20:
#line 650 "bison_parser.y"
                               {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE1;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 3849 "bison_parser.cpp"
    break;

  case 21:
#line 662 "bison_parser.y"
                   {
            (yyval.savepoint_name_t) = new SavepointName();
            (yyval.savepoint_name_t)->id_ = new Identifier((yyvsp[0].sval), id_savepoint_name);
            free((yyvsp[0].sval));
        }
#line 3859 "bison_parser.cpp"
    break;

  case 22:
#line 670 "bison_parser.y"
                         {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE0;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[0].pragma_key_t);
        }
#line 3869 "bison_parser.cpp"
    break;

  case 23:
#line 675 "bison_parser.y"
                                           {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE1;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-2].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[0].pragma_value_t);
    }
#line 3880 "bison_parser.cpp"
    break;

  case 24:
#line 681 "bison_parser.y"
                                               {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE2;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-3].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[-1].pragma_value_t);
    }
#line 3891 "bison_parser.cpp"
    break;

  case 25:
#line 690 "bison_parser.y"
               {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE0;}
#line 3897 "bison_parser.cpp"
    break;

  case 26:
#line 691 "bison_parser.y"
                           {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE1; (yyval.cmd_reindex_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_reindex_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 3903 "bison_parser.cpp"
    break;

  case 27:
#line 695 "bison_parser.y"
               {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE0;}
#line 3909 "bison_parser.cpp"
    break;

  case 28:
#line 696 "bison_parser.y"
                           {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE1; (yyval.cmd_analyze_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_analyze_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 3915 "bison_parser.cpp"
    break;

  case 29:
#line 700 "bison_parser.y"
                                  {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE0;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 3926 "bison_parser.cpp"
    break;

  case 30:
#line 706 "bison_parser.y"
                                           {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE1;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 3937 "bison_parser.cpp"
    break;

  case 31:
#line 715 "bison_parser.y"
                           {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE0;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 3947 "bison_parser.cpp"
    break;

  case 32:
#line 720 "bison_parser.y"
                                   {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE1;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
    }
#line 3957 "bison_parser.cpp"
    break;

  case 33:
#line 728 "bison_parser.y"
                    {(yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE0; (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 3963 "bison_parser.cpp"
    break;

  case 34:
#line 729 "bison_parser.y"
                                    { (yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE1; (yyval.pragma_key_t)->schema_name_ = (yyvsp[-2].schema_name_t); (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 3969 "bison_parser.cpp"
    break;

  case 35:
#line 733 "bison_parser.y"
                    {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE0; (yyval.pragma_value_t)->num_literal_ = (yyvsp[0].num_literal_t);}
#line 3975 "bison_parser.cpp"
    break;

  case 36:
#line 734 "bison_parser.y"
                       {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE1; (yyval.pragma_value_t)->string_literal_ = (yyvsp[0].string_literal_t);}
#line 3981 "bison_parser.cpp"
    break;

  case 37:
#line 735 "bison_parser.y"
                   {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_value); free((yyvsp[0].sval));}
#line 3987 "bison_parser.cpp"
    break;

  case 38:
#line 736 "bison_parser.y"
           {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("ON", id_pragma_value); }
#line 3993 "bison_parser.cpp"
    break;

  case 39:
#line 737 "bison_parser.y"
               {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DELETE", id_pragma_value); }
#line 3999 "bison_parser.cpp"
    break;

  case 40:
#line 738 "bison_parser.y"
                {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DEFAULT", id_pragma_value); }
#line 4005 "bison_parser.cpp"
    break;

  case 41:
#line 742 "bison_parser.y"
                   {
            (yyval.schema_name_t) = new SchemaName(); (yyval.schema_name_t)->id_ = new Identifier((yyvsp[0].sval), id_schema_name); free((yyvsp[0].sval));
            }
#line 4013 "bison_parser.cpp"
    break;

  case 42:
#line 748 "bison_parser.y"
                   {(yyval.pragma_name_t) = new PragmaName(); (yyval.pragma_name_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_name); free((yyvsp[0].sval));}
#line 4019 "bison_parser.cpp"
    break;

  case 43:
#line 754 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].select_statement_t); }
#line 4025 "bison_parser.cpp"
    break;

  case 44:
#line 755 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].import_statement_t); }
#line 4031 "bison_parser.cpp"
    break;

  case 45:
#line 756 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].create_statement_t); }
#line 4037 "bison_parser.cpp"
    break;

  case 46:
#line 757 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].insert_statement_t); }
#line 4043 "bison_parser.cpp"
    break;

  case 47:
#line 758 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 4049 "bison_parser.cpp"
    break;

  case 48:
#line 759 "bison_parser.y"
                           { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 4055 "bison_parser.cpp"
    break;

  case 49:
#line 760 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].update_statement_t); }
#line 4061 "bison_parser.cpp"
    break;

  case 50:
#line 761 "bison_parser.y"
                       { (yyval.preparable_statement_t) = (yyvsp[0].drop_statement_t); }
#line 4067 "bison_parser.cpp"
    break;

  case 51:
#line 762 "bison_parser.y"
                          { (yyval.preparable_statement_t) = (yyvsp[0].execute_statement_t); }
#line 4073 "bison_parser.cpp"
    break;

  case 52:
#line 763 "bison_parser.y"
                        {(yyval.preparable_statement_t) = (yyvsp[0].alter_statement_t);}
#line 4079 "bison_parser.cpp"
    break;

  case 53:
#line 767 "bison_parser.y"
                                                  {
            (yyval.rollback_statement_t) = new RollbackStatement();
            (yyval.rollback_statement_t)->opt_transaction_ = (yyvsp[-1].opt_transaction_t);
            (yyval.rollback_statement_t)->opt_to_savepoint_ = (yyvsp[0].opt_to_savepoint_t);
        }
#line 4089 "bison_parser.cpp"
    break;

  case 54:
#line 775 "bison_parser.y"
                    {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE0;
            (yyval.opt_transaction_t)->str_val_ = string("TRANSACTION");
        }
#line 4099 "bison_parser.cpp"
    break;

  case 55:
#line 780 "bison_parser.y"
                   {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE1;
            (yyval.opt_transaction_t)->str_val_ = string("");
        }
#line 4109 "bison_parser.cpp"
    break;

  case 56:
#line 788 "bison_parser.y"
                          {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE0;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 4119 "bison_parser.cpp"
    break;

  case 57:
#line 793 "bison_parser.y"
                                    {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE1;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 4129 "bison_parser.cpp"
    break;

  case 58:
#line 798 "bison_parser.y"
                   {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE2;
        }
#line 4138 "bison_parser.cpp"
    break;

  case 59:
#line 806 "bison_parser.y"
                                             {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE0;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[-2].opt_schema_name_t);
            (yyval.vacuum_statement_t)->file_path_ = (yyvsp[0].file_path_t);
        }
#line 4149 "bison_parser.cpp"
    break;

  case 60:
#line 812 "bison_parser.y"
                              {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE1;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[0].opt_schema_name_t);
        }
#line 4159 "bison_parser.cpp"
    break;

  case 61:
#line 820 "bison_parser.y"
                    {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE0;
            (yyval.opt_schema_name_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 4169 "bison_parser.cpp"
    break;

  case 62:
#line 825 "bison_parser.y"
                  {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE1;
        }
#line 4178 "bison_parser.cpp"
    break;

  case 63:
#line 832 "bison_parser.y"
                              {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE0;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4188 "bison_parser.cpp"
    break;

  case 64:
#line 837 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE1;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4198 "bison_parser.cpp"
    break;

  case 65:
#line 842 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE2;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4208 "bison_parser.cpp"
    break;

  case 66:
#line 847 "bison_parser.y"
                                        {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE3;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4218 "bison_parser.cpp"
    break;

  case 67:
#line 855 "bison_parser.y"
                               {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE0;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4228 "bison_parser.cpp"
    break;

  case 68:
#line 860 "bison_parser.y"
                            {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE1;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 4238 "bison_parser.cpp"
    break;

  case 69:
#line 869 "bison_parser.y"
                      {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE0; (yyval.opt_upsert_clause_t)->upsert_clause_ = (yyvsp[0].upsert_clause_t);}
#line 4244 "bison_parser.cpp"
    break;

  case 70:
#line 870 "bison_parser.y"
                    {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE1;}
#line 4250 "bison_parser.cpp"
    break;

  case 71:
#line 873 "bison_parser.y"
                               {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE0;
        }
#line 4259 "bison_parser.cpp"
    break;

  case 72:
#line 877 "bison_parser.y"
                                                        {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE1;
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[0].opt_where_t);
        }
#line 4270 "bison_parser.cpp"
    break;

  case 73:
#line 883 "bison_parser.y"
                                                                     {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE2;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-4].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-2].opt_where_t);
        }
#line 4281 "bison_parser.cpp"
    break;

  case 74:
#line 889 "bison_parser.y"
                                                                                              {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE3;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-7].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-5].opt_where_t);
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where2_ = (yyvsp[0].opt_where_t);
        }
#line 4294 "bison_parser.cpp"
    break;

  case 75:
#line 901 "bison_parser.y"
                       {
            (yyval.indexed_column_list_t) = new IndexedColumnList();
            (yyval.indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
        }
#line 4303 "bison_parser.cpp"
    break;

  case 76:
#line 905 "bison_parser.y"
                                               {
            (yyvsp[-2].indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
            (yyval.indexed_column_list_t) = (yyvsp[-2].indexed_column_list_t);
        }
#line 4312 "bison_parser.cpp"
    break;

  case 77:
#line 912 "bison_parser.y"
                                        {
            (yyval.indexed_column_t) = new IndexedColumn();
            (yyval.indexed_column_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.indexed_column_t)->opt_collate_ = (yyvsp[-1].opt_collate_t);
            (yyval.indexed_column_t)->opt_order_type_ = (yyvsp[0].opt_order_type_t);
        }
#line 4323 "bison_parser.cpp"
    break;

  case 78:
#line 921 "bison_parser.y"
                               {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE0;
            (yyval.opt_collate_t)->collation_name_ = (yyvsp[0].collation_name_t);
        }
#line 4333 "bison_parser.cpp"
    break;

  case 79:
#line 926 "bison_parser.y"
                   {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE1;
            (yyval.opt_collate_t)->str_val_ = string("");
        }
#line 4343 "bison_parser.cpp"
    break;

  case 80:
#line 935 "bison_parser.y"
                      {
            (yyval.assign_list_t) = new AssignList();
            (yyval.assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));

        }
#line 4353 "bison_parser.cpp"
    break;

  case 81:
#line 940 "bison_parser.y"
                                      {
            (yyvsp[-2].assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));
            (yyval.assign_list_t) = (yyvsp[-2].assign_list_t);
        }
#line 4362 "bison_parser.cpp"
    break;

  case 82:
#line 948 "bison_parser.y"
                    {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS FIRST");
        }
#line 4371 "bison_parser.cpp"
    break;

  case 83:
#line 952 "bison_parser.y"
                   {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS LAST");
        }
#line 4380 "bison_parser.cpp"
    break;

  case 84:
#line 956 "bison_parser.y"
        {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("");
        }
#line 4389 "bison_parser.cpp"
    break;

  case 85:
#line 963 "bison_parser.y"
                                  {
            (yyval.assign_clause_t) = new AssignClause();
            (yyval.assign_clause_t)->column_name_list_ = (yyvsp[-2].column_name_list_t);
            (yyval.assign_clause_t)->expr_ = (yyvsp[0].expr_t);
        }
#line 4399 "bison_parser.cpp"
    break;

  case 86:
#line 971 "bison_parser.y"
                    {
            (yyval.column_name_list_t) = new ColumnNameList();
            (yyval.column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
        }
#line 4408 "bison_parser.cpp"
    break;

  case 87:
#line 975 "bison_parser.y"
                                         {
            (yyvsp[-2].column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
            (yyval.column_name_list_t) = (yyvsp[-2].column_name_list_t);
        }
#line 4417 "bison_parser.cpp"
    break;

  case 88:
#line 982 "bison_parser.y"
                   {
            (yyval.collation_name_t) = new CollationName(); 
            (yyval.collation_name_t)->id_ = new Identifier((yyvsp[0].sval), id_collation_name); 
            free((yyvsp[0].sval));
        }
#line 4427 "bison_parser.cpp"
    break;

  case 89:
#line 994 "bison_parser.y"
                                { 
        (yyval.optional_hints_t) = new OptionalHints();
        (yyval.optional_hints_t)->sub_type_ = CASE0;
        (yyval.optional_hints_t)->hint_list_ = (yyvsp[-1].hint_list_t); 
        }
#line 4437 "bison_parser.cpp"
    break;

  case 90:
#line 999 "bison_parser.y"
                { (yyval.optional_hints_t) = new OptionalHints(); (yyval.optional_hints_t)->sub_type_ = CASE1;}
#line 4443 "bison_parser.cpp"
    break;

  case 91:
#line 1004 "bison_parser.y"
           { 
          (yyval.hint_list_t) = new HintList();
          (yyval.hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); 
          }
#line 4452 "bison_parser.cpp"
    break;

  case 92:
#line 1008 "bison_parser.y"
                         { (yyvsp[-2].hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); (yyval.hint_list_t) = (yyvsp[-2].hint_list_t); }
#line 4458 "bison_parser.cpp"
    break;

  case 93:
#line 1012 "bison_parser.y"
                   {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE1;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 4469 "bison_parser.cpp"
    break;

  case 94:
#line 1018 "bison_parser.y"
                                      {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE0;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.hint_t)->literal_list_ = (yyvsp[-1].literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 4481 "bison_parser.cpp"
    break;

  case 95:
#line 1032 "bison_parser.y"
                                                     {
            (yyval.prepare_statement_t) = new PrepareStatement();
            (yyval.prepare_statement_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.prepare_statement_t)->prep_target_que_ = (yyvsp[0].prepare_target_query_t);
            free((yyvsp[-2].sval));
        }
#line 4492 "bison_parser.cpp"
    break;

  case 96:
#line 1041 "bison_parser.y"
        {
            (yyval.prepare_target_query_t) = new PrepareTargetQuery();
            (yyval.prepare_target_query_t)->prep_target_que_ = "'" + string((yyvsp[0].sval)) + "'";
            free((yyvsp[0].sval));
        }
#line 4502 "bison_parser.cpp"
    break;

  case 97:
#line 1049 "bison_parser.y"
                           {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE0;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 4513 "bison_parser.cpp"
    break;

  case 98:
#line 1055 "bison_parser.y"
                                                    {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE1;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.execute_statement_t)->opt_literal_list_ = (yyvsp[-1].opt_literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 4525 "bison_parser.cpp"
    break;

  case 99:
#line 1069 "bison_parser.y"
                                                                    {
            (yyval.import_statement_t) = new ImportStatement();
            (yyval.import_statement_t)->import_file_type_ = (yyvsp[-4].import_file_type_t);
            (yyval.import_statement_t)->file_path_ = (yyvsp[-2].file_path_t);
            (yyval.import_statement_t)->table_name_ = (yyvsp[0].table_name_t);
        }
#line 4536 "bison_parser.cpp"
    break;

  case 100:
#line 1078 "bison_parser.y"
            { (yyval.import_file_type_t) = new ImportFileType(); (yyval.import_file_type_t)->str_val_ = "CSV"; }
#line 4542 "bison_parser.cpp"
    break;

  case 101:
#line 1082 "bison_parser.y"
                       { 
            (yyval.file_path_t) = new FilePath();
            (yyval.file_path_t)->str_val_ = (yyvsp[0].string_literal_t)->str_val_;
            delete((yyvsp[0].string_literal_t));
         }
#line 4552 "bison_parser.cpp"
    break;

  case 102:
#line 1096 "bison_parser.y"
                    {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE0;
        }
#line 4561 "bison_parser.cpp"
    break;

  case 103:
#line 1100 "bison_parser.y"
                                {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE1;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 4572 "bison_parser.cpp"
    break;

  case 104:
#line 1106 "bison_parser.y"
                            {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE2;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 4583 "bison_parser.cpp"
    break;

  case 105:
#line 1121 "bison_parser.y"
                                                    {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE0;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->table_name2_ = (yyvsp[0].table_name_t);
	}
#line 4594 "bison_parser.cpp"
    break;

  case 106:
#line 1127 "bison_parser.y"
                                                                            {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE1;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-5].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-3].opt_column_t);
        (yyval.alter_statement_t)->column_name1_ = (yyvsp[-2].column_name_t);
        (yyval.alter_statement_t)->column_name2_ = (yyvsp[0].column_name_t);
	}
#line 4607 "bison_parser.cpp"
    break;

  case 107:
#line 1135 "bison_parser.y"
                                                         {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE2;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-1].opt_column_t);
        (yyval.alter_statement_t)->column_def_ = (yyvsp[0].column_def_t);
	}
#line 4619 "bison_parser.cpp"
    break;

  case 108:
#line 1145 "bison_parser.y"
               {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE0;
        (yyval.opt_column_t)->str_val_ = string("COLUMN");
	}
#line 4629 "bison_parser.cpp"
    break;

  case 109:
#line 1150 "bison_parser.y"
                   {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE1;
        (yyval.opt_column_t)->str_val_ = string("");
	}
#line 4639 "bison_parser.cpp"
    break;

  case 110:
#line 1164 "bison_parser.y"
                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE0;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-5].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.create_statement_t)->file_path_ = (yyvsp[0].file_path_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 4652 "bison_parser.cpp"
    break;

  case 111:
#line 1172 "bison_parser.y"
                                                                                                                                  {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE1;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-6].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-3].column_def_comma_list_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 4665 "bison_parser.cpp"
    break;

  case 112:
#line 1180 "bison_parser.y"
                                                                   {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE2;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->select_statement_ = (yyvsp[0].select_statement_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 4678 "bison_parser.cpp"
    break;

  case 113:
#line 1188 "bison_parser.y"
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
#line 4697 "bison_parser.cpp"
    break;

  case 114:
#line 1203 "bison_parser.y"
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
#line 4716 "bison_parser.cpp"
    break;

  case 115:
#line 1217 "bison_parser.y"
                                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE5;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[0].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 4729 "bison_parser.cpp"
    break;

  case 116:
#line 1225 "bison_parser.y"
                                                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE6;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-6].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[-3].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-1].column_def_comma_list_t);
        }
#line 4743 "bison_parser.cpp"
    break;

  case 117:
#line 1234 "bison_parser.y"
                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE7;
            (yyval.create_statement_t)->trigger_declare_ = (yyvsp[-3].trigger_declare_t);
            (yyval.create_statement_t)->trigger_cmd_list_ = (yyvsp[-1].trigger_cmd_list_t);
        }
#line 4754 "bison_parser.cpp"
    break;

  case 118:
#line 1243 "bison_parser.y"
                                       { /* TODO */ }
#line 4760 "bison_parser.cpp"
    break;

  case 119:
#line 1244 "bison_parser.y"
                      { }
#line 4766 "bison_parser.cpp"
    break;

  case 120:
#line 1248 "bison_parser.y"
                         { /* TODO */ }
#line 4772 "bison_parser.cpp"
    break;

  case 121:
#line 1249 "bison_parser.y"
                                                          { /* TODO */ }
#line 4778 "bison_parser.cpp"
    break;

  case 122:
#line 1253 "bison_parser.y"
                                      { /* TODO */ }
#line 4784 "bison_parser.cpp"
    break;

  case 123:
#line 1257 "bison_parser.y"
                      { /*TODO*/ }
#line 4790 "bison_parser.cpp"
    break;

  case 124:
#line 1258 "bison_parser.y"
                  {}
#line 4796 "bison_parser.cpp"
    break;

  case 125:
#line 1262 "bison_parser.y"
                                       { /*TODO*/ }
#line 4802 "bison_parser.cpp"
    break;

  case 126:
#line 1263 "bison_parser.y"
                  {}
#line 4808 "bison_parser.cpp"
    break;

  case 127:
#line 1267 "bison_parser.y"
                                          {/* TODO */}
#line 4814 "bison_parser.cpp"
    break;

  case 128:
#line 1268 "bison_parser.y"
                                                                       { /* TODO */ }
#line 4820 "bison_parser.cpp"
    break;

  case 129:
#line 1272 "bison_parser.y"
                         {/* TODO */}
#line 4826 "bison_parser.cpp"
    break;

  case 130:
#line 1273 "bison_parser.y"
                                             { /* TODO */ }
#line 4832 "bison_parser.cpp"
    break;

  case 131:
#line 1277 "bison_parser.y"
                                            { /* TODO */ }
#line 4838 "bison_parser.cpp"
    break;

  case 132:
#line 1278 "bison_parser.y"
                         { /* TODO */ }
#line 4844 "bison_parser.cpp"
    break;

  case 133:
#line 1279 "bison_parser.y"
                                  { /* TODO */ }
#line 4850 "bison_parser.cpp"
    break;

  case 134:
#line 1280 "bison_parser.y"
                                                                                           { /*TODO*/ }
#line 4856 "bison_parser.cpp"
    break;

  case 135:
#line 1281 "bison_parser.y"
                                                       { /* TODO */ }
#line 4862 "bison_parser.cpp"
    break;

  case 136:
#line 1284 "bison_parser.y"
                                { /* TODO */ }
#line 4868 "bison_parser.cpp"
    break;

  case 137:
#line 1285 "bison_parser.y"
                                                                        { /* TODO */ }
#line 4874 "bison_parser.cpp"
    break;

  case 138:
#line 1288 "bison_parser.y"
                   { /* TODO */ }
#line 4880 "bison_parser.cpp"
    break;

  case 139:
#line 1289 "bison_parser.y"
                                    { /* TODO */ }
#line 4886 "bison_parser.cpp"
    break;

  case 140:
#line 1292 "bison_parser.y"
                                       { /* TODO */ }
#line 4892 "bison_parser.cpp"
    break;

  case 141:
#line 1293 "bison_parser.y"
                  {}
#line 4898 "bison_parser.cpp"
    break;

  case 142:
#line 1296 "bison_parser.y"
               {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("UNIQUE");}
#line 4904 "bison_parser.cpp"
    break;

  case 143:
#line 1297 "bison_parser.y"
                  {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("");}
#line 4910 "bison_parser.cpp"
    break;

  case 144:
#line 1301 "bison_parser.y"
                   {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 4916 "bison_parser.cpp"
    break;

  case 145:
#line 1302 "bison_parser.y"
                                    {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 4922 "bison_parser.cpp"
    break;

  case 146:
#line 1306 "bison_parser.y"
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
#line 4938 "bison_parser.cpp"
    break;

  case 147:
#line 1320 "bison_parser.y"
             {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("TEMP");}
#line 4944 "bison_parser.cpp"
    break;

  case 148:
#line 1321 "bison_parser.y"
                     {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("");}
#line 4950 "bison_parser.cpp"
    break;

  case 149:
#line 1325 "bison_parser.y"
                   {(yyval.trigger_name_t) = new TriggerName(); (yyval.trigger_name_t)->id_ = new Identifier((yyvsp[0].sval), id_trigger_name); free((yyvsp[0].sval));}
#line 4956 "bison_parser.cpp"
    break;

  case 150:
#line 1329 "bison_parser.y"
               {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("BEFORE");}
#line 4962 "bison_parser.cpp"
    break;

  case 151:
#line 1330 "bison_parser.y"
              {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("AFTER");}
#line 4968 "bison_parser.cpp"
    break;

  case 152:
#line 1331 "bison_parser.y"
                   {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("INSTEAD OF");}
#line 4974 "bison_parser.cpp"
    break;

  case 153:
#line 1332 "bison_parser.y"
                    {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("");}
#line 4980 "bison_parser.cpp"
    break;

  case 154:
#line 1336 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE0;}
#line 4986 "bison_parser.cpp"
    break;

  case 155:
#line 1337 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE1;}
#line 4992 "bison_parser.cpp"
    break;

  case 156:
#line 1338 "bison_parser.y"
                                  {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE2; (yyval.trigger_event_t)->opt_of_column_list_ = (yyvsp[0].opt_of_column_list_t);}
#line 4998 "bison_parser.cpp"
    break;

  case 157:
#line 1342 "bison_parser.y"
                           {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE0; (yyval.opt_of_column_list_t)->ident_commalist_ = (yyvsp[0].ident_commalist_t);}
#line 5004 "bison_parser.cpp"
    break;

  case 158:
#line 1343 "bison_parser.y"
                    {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE1;}
#line 5010 "bison_parser.cpp"
    break;

  case 159:
#line 1347 "bison_parser.y"
                     {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("FOR EACH ROW");}
#line 5016 "bison_parser.cpp"
    break;

  case 160:
#line 1348 "bison_parser.y"
                    {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("");}
#line 5022 "bison_parser.cpp"
    break;

  case 161:
#line 1352 "bison_parser.y"
                  {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE0; (yyval.opt_when_t)->expr_ = (yyvsp[0].expr_t);}
#line 5028 "bison_parser.cpp"
    break;

  case 162:
#line 1353 "bison_parser.y"
                    {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE1;}
#line 5034 "bison_parser.cpp"
    break;

  case 163:
#line 1357 "bison_parser.y"
                        {(yyval.trigger_cmd_list_t) = new TriggerCmdList(); if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyval.trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t));}
#line 5040 "bison_parser.cpp"
    break;

  case 164:
#line 1358 "bison_parser.y"
                                         { if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyvsp[-2].trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t)); (yyval.trigger_cmd_list_t) = (yyvsp[-2].trigger_cmd_list_t);}
#line 5046 "bison_parser.cpp"
    break;

  case 165:
#line 1362 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].select_statement_t);}
#line 5052 "bison_parser.cpp"
    break;

  case 166:
#line 1363 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].update_statement_t);}
#line 5058 "bison_parser.cpp"
    break;

  case 167:
#line 1364 "bison_parser.y"
                         { if ((yyvsp[0].insert_statement_t) == NULL) (yyval.trigger_cmd_t) = NULL; else { (yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].insert_statement_t); } }
#line 5064 "bison_parser.cpp"
    break;

  case 168:
#line 1365 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].delete_statement_t);}
#line 5070 "bison_parser.cpp"
    break;

  case 169:
#line 1369 "bison_parser.y"
                   {(yyval.module_name_t) = new ModuleName(); (yyval.module_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 5076 "bison_parser.cpp"
    break;

  case 170:
#line 1374 "bison_parser.y"
                      { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE0; }
#line 5082 "bison_parser.cpp"
    break;

  case 171:
#line 1375 "bison_parser.y"
                    { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE1; }
#line 5088 "bison_parser.cpp"
    break;

  case 172:
#line 1379 "bison_parser.y"
                   { 
            (yyval.column_def_comma_list_t) = new ColumnDefCommaList(); 
            (yyval.column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
            }
#line 5097 "bison_parser.cpp"
    break;

  case 173:
#line 1383 "bison_parser.y"
                                            { 
        (yyvsp[-2].column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
        (yyval.column_def_comma_list_t) = (yyvsp[-2].column_def_comma_list_t); 
        }
#line 5106 "bison_parser.cpp"
    break;

  case 174:
#line 1390 "bison_parser.y"
                                                  {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier((yyvsp[-2].sval), id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
            free((yyvsp[-2].sval)); 
        }
#line 5118 "bison_parser.cpp"
    break;

  case 175:
#line 1397 "bison_parser.y"
                                               {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier("rowid", id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
        }
#line 5129 "bison_parser.cpp"
    break;

  case 176:
#line 1406 "bison_parser.y"
                       {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE0; (yyval.opt_column_arglist_t)->column_arglist_ = (yyvsp[0].column_arglist_t);}
#line 5135 "bison_parser.cpp"
    break;

  case 177:
#line 1407 "bison_parser.y"
                    {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE1;}
#line 5141 "bison_parser.cpp"
    break;

  case 178:
#line 1411 "bison_parser.y"
                                  {
            if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-1].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-1].column_arglist_t);
            }
#line 5150 "bison_parser.cpp"
    break;

  case 179:
#line 1415 "bison_parser.y"
                   {
        (yyval.column_arglist_t) = new ColumnArglist(); 
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
        }
#line 5159 "bison_parser.cpp"
    break;

  case 180:
#line 1419 "bison_parser.y"
                                       {
        (yyval.column_arglist_t) = new ColumnArglist();
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
    }
#line 5168 "bison_parser.cpp"
    break;

  case 181:
#line 1423 "bison_parser.y"
                                                      {
	    if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-3].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-3].column_arglist_t);
    }
#line 5177 "bison_parser.cpp"
    break;

  case 182:
#line 1430 "bison_parser.y"
                             {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 5183 "bison_parser.cpp"
    break;

  case 183:
#line 1431 "bison_parser.y"
                                 {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE1; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 5189 "bison_parser.cpp"
    break;

  case 184:
#line 1432 "bison_parser.y"
                                                               {
                (yyval.column_arg_t) = new ColumnArg(); 
                (yyval.column_arg_t)->sub_type_ = CASE2; 
                (yyval.column_arg_t)->opt_order_type_ = (yyvsp[-2].opt_order_type_t);
                (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[-1].opt_on_conflict_t);
                (yyval.column_arg_t)->opt_autoinc_ = (yyvsp[0].opt_autoinc_t);
        }
#line 5201 "bison_parser.cpp"
    break;

  case 185:
#line 1439 "bison_parser.y"
                               {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE3; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 5207 "bison_parser.cpp"
    break;

  case 186:
#line 1440 "bison_parser.y"
                                         {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE4; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 5213 "bison_parser.cpp"
    break;

  case 187:
#line 1441 "bison_parser.y"
                        {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE5; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 5219 "bison_parser.cpp"
    break;

  case 188:
#line 1442 "bison_parser.y"
                           {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE6; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 5225 "bison_parser.cpp"
    break;

  case 189:
#line 1443 "bison_parser.y"
                                      { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 5231 "bison_parser.cpp"
    break;

  case 190:
#line 1444 "bison_parser.y"
                             { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 5237 "bison_parser.cpp"
    break;

  case 191:
#line 1445 "bison_parser.y"
                        { (yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = new OptOnConflict(); (yyval.column_arg_t)->opt_on_conflict_->sub_type_ = CASE1;/* TODO */ }
#line 5243 "bison_parser.cpp"
    break;

  case 192:
#line 1449 "bison_parser.y"
                                 {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE0; (yyval.opt_on_conflict_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 5249 "bison_parser.cpp"
    break;

  case 193:
#line 1450 "bison_parser.y"
                    {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE1;}
#line 5255 "bison_parser.cpp"
    break;

  case 194:
#line 1454 "bison_parser.y"
               {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("IGNORE");}
#line 5261 "bison_parser.cpp"
    break;

  case 195:
#line 1455 "bison_parser.y"
                {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("REPLACE");}
#line 5267 "bison_parser.cpp"
    break;

  case 196:
#line 1456 "bison_parser.y"
                 {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ROLLBACK");}
#line 5273 "bison_parser.cpp"
    break;

  case 197:
#line 1457 "bison_parser.y"
              {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ABORT");}
#line 5279 "bison_parser.cpp"
    break;

  case 198:
#line 1458 "bison_parser.y"
             {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("FAIL");}
#line 5285 "bison_parser.cpp"
    break;

  case 199:
#line 1462 "bison_parser.y"
                 {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("AUTOINCR");}
#line 5291 "bison_parser.cpp"
    break;

  case 200:
#line 1463 "bison_parser.y"
                    {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("");}
#line 5297 "bison_parser.cpp"
    break;

  case 201:
#line 1468 "bison_parser.y"
            { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INT"); }
#line 5303 "bison_parser.cpp"
    break;

  case 202:
#line 1469 "bison_parser.y"
                { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INTEGER"); }
#line 5309 "bison_parser.cpp"
    break;

  case 203:
#line 1470 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("LONG"); }
#line 5315 "bison_parser.cpp"
    break;

  case 204:
#line 1471 "bison_parser.y"
              { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("FLOAT"); }
#line 5321 "bison_parser.cpp"
    break;

  case 205:
#line 1472 "bison_parser.y"
               { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DOUBLE"); }
#line 5327 "bison_parser.cpp"
    break;

  case 206:
#line 1473 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("REAL"); }
#line 5333 "bison_parser.cpp"
    break;

  case 207:
#line 1474 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DATE"); }
#line 5339 "bison_parser.cpp"
    break;

  case 208:
#line 1475 "bison_parser.y"
                               { 
            (yyval.column_type_t) = new ColumnType();
            (yyval.column_type_t)->str_val_ = string("VARCHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 5348 "bison_parser.cpp"
    break;

  case 209:
#line 1479 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType(); 
            (yyval.column_type_t)->str_val_ = string("CHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 5356 "bison_parser.cpp"
    break;

  case 210:
#line 1482 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType();
	    (yyval.column_type_t)->str_val_ = string("REAL(") + to_string((yyvsp[-1].ival)) + ")";
	    }
#line 5364 "bison_parser.cpp"
    break;

  case 211:
#line 1485 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("TEXT"); }
#line 5370 "bison_parser.cpp"
    break;

  case 212:
#line 1486 "bison_parser.y"
                                { (yyval.column_type_t) = new ColumnType();
    	(yyval.column_type_t)->str_val_ = string("DATETIME(") + to_string((yyvsp[-1].ival)) + ")";
    	}
#line 5378 "bison_parser.cpp"
    break;

  case 213:
#line 1489 "bison_parser.y"
                   { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string(""); }
#line 5384 "bison_parser.cpp"
    break;

  case 214:
#line 1499 "bison_parser.y"
                                         {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE0;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 5397 "bison_parser.cpp"
    break;

  case 215:
#line 1507 "bison_parser.y"
                                        {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE1;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 5410 "bison_parser.cpp"
    break;

  case 216:
#line 1515 "bison_parser.y"
                                      {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE2;
            (yyval.drop_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 5421 "bison_parser.cpp"
    break;

  case 217:
#line 1521 "bison_parser.y"
                                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE3;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-3].opt_exists_t);
            (yyval.drop_statement_t)->schema_name_ = (yyvsp[-2].schema_name_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 5433 "bison_parser.cpp"
    break;

  case 218:
#line 1529 "bison_parser.y"
                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE4;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 5444 "bison_parser.cpp"
    break;

  case 219:
#line 1538 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string("IF EXISTS"); }
#line 5450 "bison_parser.cpp"
    break;

  case 220:
#line 1539 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string(""); }
#line 5456 "bison_parser.cpp"
    break;

  case 221:
#line 1548 "bison_parser.y"
                                         {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE0;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[-1].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.delete_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
        }
#line 5468 "bison_parser.cpp"
    break;

  case 222:
#line 1558 "bison_parser.y"
                            {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE1;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;

        }
#line 5480 "bison_parser.cpp"
    break;

  case 223:
#line 1573 "bison_parser.y"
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
#line 5500 "bison_parser.cpp"
    break;

  case 224:
#line 1588 "bison_parser.y"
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
#line 5520 "bison_parser.cpp"
    break;

  case 225:
#line 1608 "bison_parser.y"
                            {
            (yyval.super_list_t) = new SuperList(); (yyval.super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
        }
#line 5528 "bison_parser.cpp"
    break;

  case 226:
#line 1611 "bison_parser.y"
                                           {
            (yyvsp[-4].super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
            (yyval.super_list_t) = (yyvsp[-4].super_list_t);
        }
#line 5537 "bison_parser.cpp"
    break;

  case 227:
#line 1618 "bison_parser.y"
               { (yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE0; (yyval.insert_type_t)->str_val_ = string("INSERT"); }
#line 5543 "bison_parser.cpp"
    break;

  case 228:
#line 1619 "bison_parser.y"
                  {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE1; (yyval.insert_type_t)->str_val_  = string("REPLACE");}
#line 5549 "bison_parser.cpp"
    break;

  case 229:
#line 1620 "bison_parser.y"
                                 {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE2; (yyval.insert_type_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 5555 "bison_parser.cpp"
    break;

  case 230:
#line 1624 "bison_parser.y"
                                { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE0; (yyval.opt_column_list_t)->ident_comma_list_ = (yyvsp[-1].ident_commalist_t); }
#line 5561 "bison_parser.cpp"
    break;

  case 231:
#line 1625 "bison_parser.y"
                    { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE1; }
#line 5567 "bison_parser.cpp"
    break;

  case 232:
#line 1635 "bison_parser.y"
                                                                         {
        (yyval.update_statement_t) = new UpdateStatement();
        (yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
        (yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
        (yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 5578 "bison_parser.cpp"
    break;

  case 233:
#line 1641 "bison_parser.y"
                                                                                       {
    	(yyval.update_statement_t) = new UpdateStatement();
	(yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
	(yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
	(yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 5589 "bison_parser.cpp"
    break;

  case 234:
#line 1650 "bison_parser.y"
                      { 
            (yyval.update_clause_commalist_t) = new UpdateClauseCommalist(); 
            (yyval.update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
            }
#line 5598 "bison_parser.cpp"
    break;

  case 235:
#line 1654 "bison_parser.y"
                                                  { 
        (yyvsp[-2].update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
        (yyval.update_clause_commalist_t) = (yyvsp[-2].update_clause_commalist_t); }
#line 5606 "bison_parser.cpp"
    break;

  case 236:
#line 1660 "bison_parser.y"
                            {
            (yyval.update_clause_t) = new UpdateClause();
            (yyval.update_clause_t)->id_ = new Identifier((yyvsp[-2].sval), id_column_name);
            (yyval.update_clause_t)->expr_ = (yyvsp[0].expr_t);
            free((yyvsp[-2].sval));
        }
#line 5617 "bison_parser.cpp"
    break;

  case 237:
#line 1674 "bison_parser.y"
                                          {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE0;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
        }
#line 5628 "bison_parser.cpp"
    break;

  case 238:
#line 1680 "bison_parser.y"
                                        {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE1;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_no_paren_ = (yyvsp[0].select_no_paren_t);
        }
#line 5639 "bison_parser.cpp"
    break;

  case 239:
#line 1686 "bison_parser.y"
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
#line 5655 "bison_parser.cpp"
    break;

  case 240:
#line 1700 "bison_parser.y"
                                { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE0; (yyval.select_with_paren_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 5661 "bison_parser.cpp"
    break;

  case 241:
#line 1701 "bison_parser.y"
                                  { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE1; (yyval.select_with_paren_t)->select_with_paren_=(yyvsp[-1].select_with_paren_t);}
#line 5667 "bison_parser.cpp"
    break;

  case 242:
#line 1705 "bison_parser.y"
                          {(yyval.select_paren_or_clause_t) = new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE0; (yyval.select_paren_or_clause_t)->select_with_paren_=(yyvsp[0].select_with_paren_t);}
#line 5673 "bison_parser.cpp"
    break;

  case 243:
#line 1706 "bison_parser.y"
                      {(yyval.select_paren_or_clause_t)=new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE1; (yyval.select_paren_or_clause_t)->select_clause_=(yyvsp[0].select_clause_t);}
#line 5679 "bison_parser.cpp"
    break;

  case 244:
#line 1710 "bison_parser.y"
                                          {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE0;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-2].select_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);
        }
#line 5691 "bison_parser.cpp"
    break;

  case 245:
#line 1717 "bison_parser.y"
                                                                              {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE1;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-4].select_clause_t);
            (yyval.select_no_paren_t)->set_operator_ = (yyvsp[-3].set_operator_t);
            (yyval.select_no_paren_t)->select_paren_or_clause_ = (yyvsp[-2].select_paren_or_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);    
        }
#line 5705 "bison_parser.cpp"
    break;

  case 246:
#line 1729 "bison_parser.y"
                         {
            (yyval.set_operator_t) = new SetOperator();
            (yyval.set_operator_t)->set_type_ = (yyvsp[-1].set_type_t);
            (yyval.set_operator_t)->opt_all_ = (yyvsp[0].opt_all_t);
            }
#line 5715 "bison_parser.cpp"
    break;

  case 247:
#line 1737 "bison_parser.y"
              {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("UNION");}
#line 5721 "bison_parser.cpp"
    break;

  case 248:
#line 1738 "bison_parser.y"
                  {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("INTERSECT");}
#line 5727 "bison_parser.cpp"
    break;

  case 249:
#line 1739 "bison_parser.y"
                {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("EXCEPT");}
#line 5733 "bison_parser.cpp"
    break;

  case 250:
#line 1743 "bison_parser.y"
            {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("ALL");}
#line 5739 "bison_parser.cpp"
    break;

  case 251:
#line 1744 "bison_parser.y"
                    {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("");}
#line 5745 "bison_parser.cpp"
    break;

  case 252:
#line 1748 "bison_parser.y"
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
#line 5760 "bison_parser.cpp"
    break;

  case 253:
#line 1759 "bison_parser.y"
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
#line 5776 "bison_parser.cpp"
    break;

  case 254:
#line 1773 "bison_parser.y"
                               {(yyval.window_clause_t) = new WindowClause(); (yyval.window_clause_t)->windowdefn_list_ = (yyvsp[0].window_defn_list_t);}
#line 5782 "bison_parser.cpp"
    break;

  case 255:
#line 1777 "bison_parser.y"
                   {(yyval.window_defn_list_t) = new WindowDefnList(); (yyval.window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t));}
#line 5788 "bison_parser.cpp"
    break;

  case 256:
#line 1778 "bison_parser.y"
                                       {(yyvsp[-2].window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t)); (yyval.window_defn_list_t) = (yyvsp[-2].window_defn_list_t);}
#line 5794 "bison_parser.cpp"
    break;

  case 257:
#line 1782 "bison_parser.y"
                                     {(yyval.window_defn_t) = new WindowDefn(); (yyval.window_defn_t)->id_ = new Identifier((yyvsp[-4].sval)); (yyval.window_defn_t)->window_ = (yyvsp[-1].window_t); free((yyvsp[-4].sval));}
#line 5800 "bison_parser.cpp"
    break;

  case 258:
#line 1786 "bison_parser.y"
                                                                        {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE0;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-5].opt_base_window_name_t);
            (yyval.window_t)->expr_list_ = (yyvsp[-2].expr_list_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 5813 "bison_parser.cpp"
    break;

  case 259:
#line 1794 "bison_parser.y"
                                                 {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE1;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-2].opt_base_window_name_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 5825 "bison_parser.cpp"
    break;

  case 260:
#line 1804 "bison_parser.y"
                   {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE0; (yyval.opt_base_window_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 5831 "bison_parser.cpp"
    break;

  case 261:
#line 1805 "bison_parser.y"
                  {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE1;}
#line 5837 "bison_parser.cpp"
    break;

  case 262:
#line 1809 "bison_parser.y"
                                                      {
            (yyval.opt_frame_t) = new OptFrame(); 
            (yyval.opt_frame_t)->sub_type_ = CASE0; 
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-2].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-1].frame_bound_s_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 5849 "bison_parser.cpp"
    break;

  case 263:
#line 1816 "bison_parser.y"
                                                                                {
            (yyval.opt_frame_t) = new OptFrame();
            (yyval.opt_frame_t)->sub_type_ = CASE1;
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-5].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-3].frame_bound_s_t);
            (yyval.opt_frame_t)->frame_bound_e_ = (yyvsp[-1].frame_bound_e_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 5862 "bison_parser.cpp"
    break;

  case 264:
#line 1824 "bison_parser.y"
                  {(yyval.opt_frame_t) = new OptFrame(); (yyval.opt_frame_t)->sub_type_ = CASE2;}
#line 5868 "bison_parser.cpp"
    break;

  case 265:
#line 1828 "bison_parser.y"
              {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("RANGE");}
#line 5874 "bison_parser.cpp"
    break;

  case 266:
#line 1829 "bison_parser.y"
             {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("ROWS");}
#line 5880 "bison_parser.cpp"
    break;

  case 267:
#line 1830 "bison_parser.y"
               {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("GROUPS");}
#line 5886 "bison_parser.cpp"
    break;

  case 268:
#line 1834 "bison_parser.y"
                    {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE0; (yyval.frame_bound_s_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 5892 "bison_parser.cpp"
    break;

  case 269:
#line 1835 "bison_parser.y"
                            {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE1;}
#line 5898 "bison_parser.cpp"
    break;

  case 270:
#line 1839 "bison_parser.y"
                    {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE0; (yyval.frame_bound_e_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 5904 "bison_parser.cpp"
    break;

  case 271:
#line 1840 "bison_parser.y"
                            {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE1;}
#line 5910 "bison_parser.cpp"
    break;

  case 272:
#line 1844 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE0; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 5916 "bison_parser.cpp"
    break;

  case 273:
#line 1845 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE1; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 5922 "bison_parser.cpp"
    break;

  case 274:
#line 1846 "bison_parser.y"
                    {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE2;}
#line 5928 "bison_parser.cpp"
    break;

  case 275:
#line 1850 "bison_parser.y"
                              {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE0; (yyval.opt_frame_exclude_t)->frame_exclude_ = (yyvsp[0].frame_exclude_t);}
#line 5934 "bison_parser.cpp"
    break;

  case 276:
#line 1851 "bison_parser.y"
                    {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE1; }
#line 5940 "bison_parser.cpp"
    break;

  case 277:
#line 1855 "bison_parser.y"
                  {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("NO OTHERS");}
#line 5946 "bison_parser.cpp"
    break;

  case 278:
#line 1856 "bison_parser.y"
                    {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("CURRENT ROW");}
#line 5952 "bison_parser.cpp"
    break;

  case 279:
#line 1857 "bison_parser.y"
              {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("GROUP");}
#line 5958 "bison_parser.cpp"
    break;

  case 280:
#line 1858 "bison_parser.y"
             {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("TIES");}
#line 5964 "bison_parser.cpp"
    break;

  case 281:
#line 1863 "bison_parser.y"
                 { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("DISTINCT");}
#line 5970 "bison_parser.cpp"
    break;

  case 282:
#line 1864 "bison_parser.y"
                    { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("");}
#line 5976 "bison_parser.cpp"
    break;

  case 283:
#line 1868 "bison_parser.y"
                  {
            (yyval.select_list_t) = new SelectList();
            (yyval.select_list_t)->expr_list_ = (yyvsp[0].expr_list_t);
        }
#line 5985 "bison_parser.cpp"
    break;

  case 284:
#line 1875 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE0; (yyval.opt_from_clause_t)->from_clause_ = (yyvsp[0].from_clause_t);}
#line 5991 "bison_parser.cpp"
    break;

  case 285:
#line 1876 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE1;}
#line 5997 "bison_parser.cpp"
    break;

  case 286:
#line 1880 "bison_parser.y"
                       { (yyval.from_clause_t) = new FromClause(); (yyval.from_clause_t)->table_ref_ = (yyvsp[0].table_ref_t);}
#line 6003 "bison_parser.cpp"
    break;

  case 287:
#line 1885 "bison_parser.y"
                   { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE0; (yyval.opt_where_t)->expr_ = (yyvsp[0].expr_t); }
#line 6009 "bison_parser.cpp"
    break;

  case 288:
#line 1886 "bison_parser.y"
                             {  /*TODO*/  (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1; }
#line 6015 "bison_parser.cpp"
    break;

  case 289:
#line 1887 "bison_parser.y"
                           { /*TODO*/ (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1; }
#line 6021 "bison_parser.cpp"
    break;

  case 290:
#line 1888 "bison_parser.y"
                    { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1;}
#line 6027 "bison_parser.cpp"
    break;

  case 291:
#line 1892 "bison_parser.y"
                                      {
            (yyval.opt_group_t) = new OptGroup();
            (yyval.opt_group_t)->sub_type_ = CASE0;
            (yyval.opt_group_t)->expr_list_ = (yyvsp[-1].expr_list_t);
            (yyval.opt_group_t)->opt_having_ = (yyvsp[0].opt_having_t);
        }
#line 6038 "bison_parser.cpp"
    break;

  case 292:
#line 1898 "bison_parser.y"
                    { (yyval.opt_group_t) = new OptGroup(); (yyval.opt_group_t)->sub_type_ = CASE1;}
#line 6044 "bison_parser.cpp"
    break;

  case 293:
#line 1902 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE0; (yyval.opt_having_t)->expr_ = (yyvsp[0].expr_t); }
#line 6050 "bison_parser.cpp"
    break;

  case 294:
#line 1903 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE1;}
#line 6056 "bison_parser.cpp"
    break;

  case 295:
#line 1906 "bison_parser.y"
                                        { (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE0; (yyval.opt_order_t)->order_list_ = (yyvsp[-1].order_list_t); }
#line 6062 "bison_parser.cpp"
    break;

  case 296:
#line 1907 "bison_parser.y"
                    {  (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE1;}
#line 6068 "bison_parser.cpp"
    break;

  case 297:
#line 1911 "bison_parser.y"
                   { (yyval.order_list_t) = new OrderList(); (yyval.order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); }
#line 6074 "bison_parser.cpp"
    break;

  case 298:
#line 1912 "bison_parser.y"
                                  { (yyvsp[-2].order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); (yyval.order_list_t) = (yyvsp[-2].order_list_t); }
#line 6080 "bison_parser.cpp"
    break;

  case 299:
#line 1916 "bison_parser.y"
                                    { (yyval.order_desc_t) = new OrderDesc(); (yyval.order_desc_t)->expr_ = (yyvsp[-2].expr_t); (yyval.order_desc_t)->opt_order_type_ = (yyvsp[-1].opt_order_type_t); (yyval.order_desc_t)->opt_null_ = (yyvsp[0].opt_null_t);}
#line 6086 "bison_parser.cpp"
    break;

  case 300:
#line 1920 "bison_parser.y"
            { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("ASC"); }
#line 6092 "bison_parser.cpp"
    break;

  case 301:
#line 1921 "bison_parser.y"
             { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("DESC"); }
#line 6098 "bison_parser.cpp"
    break;

  case 302:
#line 1922 "bison_parser.y"
                    { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string(""); }
#line 6104 "bison_parser.cpp"
    break;

  case 303:
#line 1927 "bison_parser.y"
                        { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE0;
            (yyval.opt_top_t)->int_literal_ = (yyvsp[0].int_literal_t);
            }
#line 6114 "bison_parser.cpp"
    break;

  case 304:
#line 1932 "bison_parser.y"
                    { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE1;
            }
#line 6123 "bison_parser.cpp"
    break;

  case 305:
#line 1939 "bison_parser.y"
                   { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE0; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 6129 "bison_parser.cpp"
    break;

  case 306:
#line 1940 "bison_parser.y"
                    { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE1; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 6135 "bison_parser.cpp"
    break;

  case 307:
#line 1941 "bison_parser.y"
                               { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE2; (yyval.opt_limit_t)->expr1_ = (yyvsp[-2].expr_t); (yyval.opt_limit_t)->expr2_ = (yyvsp[0].expr_t);}
#line 6141 "bison_parser.cpp"
    break;

  case 308:
#line 1942 "bison_parser.y"
                  { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE3;}
#line 6147 "bison_parser.cpp"
    break;

  case 309:
#line 1943 "bison_parser.y"
                              { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE4; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 6153 "bison_parser.cpp"
    break;

  case 310:
#line 1944 "bison_parser.y"
                    { (yyval.opt_limit_t) = nullptr; }
#line 6159 "bison_parser.cpp"
    break;

  case 311:
#line 1951 "bison_parser.y"
                   { 
            (yyval.expr_list_t) = new ExprList(); 
            (yyval.expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
            }
#line 6168 "bison_parser.cpp"
    break;

  case 312:
#line 1955 "bison_parser.y"
                                 { 
        (yyvsp[-2].expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
        (yyval.expr_list_t) = (yyvsp[-2].expr_list_t); }
#line 6176 "bison_parser.cpp"
    break;

  case 313:
#line 1961 "bison_parser.y"
                     { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE0;
            (yyval.opt_literal_list_t)->literal_list_ = (yyvsp[0].literal_list_t);
            }
#line 6186 "bison_parser.cpp"
    break;

  case 314:
#line 1966 "bison_parser.y"
                    { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE1; }
#line 6194 "bison_parser.cpp"
    break;

  case 315:
#line 1972 "bison_parser.y"
                { 
            (yyval.literal_list_t) = new LiteralList(); 
            (yyval.literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
            }
#line 6203 "bison_parser.cpp"
    break;

  case 316:
#line 1976 "bison_parser.y"
                                 { 
        (yyvsp[-2].literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
        (yyval.literal_list_t) = (yyvsp[-2].literal_list_t); 
        }
#line 6212 "bison_parser.cpp"
    break;

  case 317:
#line 1983 "bison_parser.y"
                       {
            (yyval.expr_alias_t) = new ExprAlias();
            (yyval.expr_alias_t)->expr_ = (yyvsp[-1].expr_t);
            (yyval.expr_alias_t)->opt_alias_ = (yyvsp[0].opt_alias_t);
        }
#line 6222 "bison_parser.cpp"
    break;

  case 318:
#line 1991 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].operand_t);}
#line 6228 "bison_parser.cpp"
    break;

  case 319:
#line 1992 "bison_parser.y"
                     {(yyval.expr_t) = (yyvsp[0].between_expr_t);}
#line 6234 "bison_parser.cpp"
    break;

  case 320:
#line 1993 "bison_parser.y"
                   {(yyval.expr_t) = (yyvsp[0].logic_expr_t);}
#line 6240 "bison_parser.cpp"
    break;

  case 321:
#line 1994 "bison_parser.y"
                    {(yyval.expr_t) = (yyvsp[0].exists_expr_t);}
#line 6246 "bison_parser.cpp"
    break;

  case 322:
#line 1995 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].in_expr_t);}
#line 6252 "bison_parser.cpp"
    break;

  case 323:
#line 1996 "bison_parser.y"
                  {(yyval.expr_t) = (yyvsp[0].cast_expr_t);}
#line 6258 "bison_parser.cpp"
    break;

  case 324:
#line 2000 "bison_parser.y"
                     { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE0; (yyval.operand_t)->expr_ = (yyvsp[-1].expr_t); }
#line 6264 "bison_parser.cpp"
    break;

  case 325:
#line 2001 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_index_t); }
#line 6270 "bison_parser.cpp"
    break;

  case 326:
#line 2002 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].scalar_expr_t); }
#line 6276 "bison_parser.cpp"
    break;

  case 327:
#line 2003 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].unary_expr_t); }
#line 6282 "bison_parser.cpp"
    break;

  case 328:
#line 2004 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].binary_expr_t); }
#line 6288 "bison_parser.cpp"
    break;

  case 329:
#line 2005 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].case_expr_t); }
#line 6294 "bison_parser.cpp"
    break;

  case 330:
#line 2006 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].function_expr_t); }
#line 6300 "bison_parser.cpp"
    break;

  case 331:
#line 2007 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].extract_expr_t); }
#line 6306 "bison_parser.cpp"
    break;

  case 332:
#line 2008 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_expr_t); }
#line 6312 "bison_parser.cpp"
    break;

  case 333:
#line 2009 "bison_parser.y"
                                { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE2; (yyval.operand_t)->select_no_paren_ = (yyvsp[-1].select_no_paren_t); }
#line 6318 "bison_parser.cpp"
    break;

  case 334:
#line 2013 "bison_parser.y"
                                             {
		    (yyval.cast_expr_t) = new CastExpr();
		    (yyval.cast_expr_t)->expr_ = (yyvsp[-3].expr_t);
            (yyval.cast_expr_t)->column_type_ = (yyvsp[-1].column_type_t);
	    }
#line 6328 "bison_parser.cpp"
    break;

  case 335:
#line 2021 "bison_parser.y"
                    {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE0; (yyval.scalar_expr_t)->column_name_ = (yyvsp[0].column_name_t);}
#line 6334 "bison_parser.cpp"
    break;

  case 336:
#line 2022 "bison_parser.y"
                {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE1; (yyval.scalar_expr_t)->literal_ = (yyvsp[0].literal_t);}
#line 6340 "bison_parser.cpp"
    break;

  case 337:
#line 2026 "bison_parser.y"
                    { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE0;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("-");
            }
#line 6351 "bison_parser.cpp"
    break;

  case 338:
#line 2032 "bison_parser.y"
                    { 
        (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE1;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("NOT");
        }
#line 6362 "bison_parser.cpp"
    break;

  case 339:
#line 2038 "bison_parser.y"
                       { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE2;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-1].operand_t);
            (yyval.unary_expr_t)->operator_ = string("ISNULL");
        }
#line 6373 "bison_parser.cpp"
    break;

  case 340:
#line 2044 "bison_parser.y"
                        { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE3;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-2].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NULL");
        }
#line 6384 "bison_parser.cpp"
    break;

  case 341:
#line 2050 "bison_parser.y"
                            { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE4;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-3].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NOT NULL");
        }
#line 6395 "bison_parser.cpp"
    break;

  case 342:
#line 2059 "bison_parser.y"
                  {(yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE0; (yyval.binary_expr_t)->comp_expr_ = (yyvsp[0].comp_expr_t);}
#line 6401 "bison_parser.cpp"
    break;

  case 343:
#line 2060 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("-");}
#line 6407 "bison_parser.cpp"
    break;

  case 344:
#line 2061 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("+");}
#line 6413 "bison_parser.cpp"
    break;

  case 345:
#line 2062 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("/");}
#line 6419 "bison_parser.cpp"
    break;

  case 346:
#line 2063 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("*");}
#line 6425 "bison_parser.cpp"
    break;

  case 347:
#line 2064 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("%");}
#line 6431 "bison_parser.cpp"
    break;

  case 348:
#line 2065 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("^");}
#line 6437 "bison_parser.cpp"
    break;

  case 349:
#line 2066 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("LIKE");}
#line 6443 "bison_parser.cpp"
    break;

  case 350:
#line 2067 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-3].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("NOT LIKE");}
#line 6449 "bison_parser.cpp"
    break;

  case 351:
#line 2068 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("ILIKE");}
#line 6455 "bison_parser.cpp"
    break;

  case 352:
#line 2069 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("CONCAT");}
#line 6461 "bison_parser.cpp"
    break;

  case 353:
#line 2070 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("GLOB");}
#line 6467 "bison_parser.cpp"
    break;

  case 354:
#line 2071 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("MATCH");}
#line 6473 "bison_parser.cpp"
    break;

  case 355:
#line 2072 "bison_parser.y"
                               { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("REGEX");}
#line 6479 "bison_parser.cpp"
    break;

  case 356:
#line 2076 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("AND"); }
#line 6485 "bison_parser.cpp"
    break;

  case 357:
#line 2077 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("OR"); }
#line 6491 "bison_parser.cpp"
    break;

  case 358:
#line 2081 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE0; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 6497 "bison_parser.cpp"
    break;

  case 359:
#line 2082 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE1; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 6503 "bison_parser.cpp"
    break;

  case 360:
#line 2083 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE2; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 6509 "bison_parser.cpp"
    break;

  case 361:
#line 2084 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE3; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 6515 "bison_parser.cpp"
    break;

  case 362:
#line 2090 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE0; (yyval.case_expr_t)->case_expr_=(yyvsp[-2].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 6521 "bison_parser.cpp"
    break;

  case 363:
#line 2091 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE1; (yyval.case_expr_t)->case_expr_=(yyvsp[-4].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t);}
#line 6527 "bison_parser.cpp"
    break;

  case 364:
#line 2092 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE2; (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 6533 "bison_parser.cpp"
    break;

  case 365:
#line 2093 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE3; (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); }
#line 6539 "bison_parser.cpp"
    break;

  case 366:
#line 2097 "bison_parser.y"
                                         { (yyval.case_list_t) = new CaseList(); (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t),(yyvsp[0].expr_t))); }
#line 6545 "bison_parser.cpp"
    break;

  case 367:
#line 2098 "bison_parser.y"
                                         { (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t), (yyvsp[0].expr_t))); (yyval.case_list_t) = (yyvsp[-4].case_list_t); }
#line 6551 "bison_parser.cpp"
    break;

  case 368:
#line 2102 "bison_parser.y"
                                       { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE0; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 6557 "bison_parser.cpp"
    break;

  case 369:
#line 2103 "bison_parser.y"
                                           { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE1; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 6563 "bison_parser.cpp"
    break;

  case 370:
#line 2107 "bison_parser.y"
                                    {(yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("="); }
#line 6569 "bison_parser.cpp"
    break;

  case 371:
#line 2108 "bison_parser.y"
                                        { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("=="); }
#line 6575 "bison_parser.cpp"
    break;

  case 372:
#line 2109 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("!="); }
#line 6581 "bison_parser.cpp"
    break;

  case 373:
#line 2110 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<"); }
#line 6587 "bison_parser.cpp"
    break;

  case 374:
#line 2111 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">"); }
#line 6593 "bison_parser.cpp"
    break;

  case 375:
#line 2112 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<="); }
#line 6599 "bison_parser.cpp"
    break;

  case 376:
#line 2113 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">="); }
#line 6605 "bison_parser.cpp"
    break;

  case 377:
#line 2117 "bison_parser.y"
                                                                   { 
                   (yyval.function_expr_t) = new FunctionExpr(); 
                   (yyval.function_expr_t)->sub_type_ = CASE0; 
                   (yyval.function_expr_t)->id_ = new Identifier((yyvsp[-4].sval)); 
                   (yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
                   (yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
                   free((yyvsp[-4].sval));
                   }
#line 6618 "bison_parser.cpp"
    break;

  case 378:
#line 2125 "bison_parser.y"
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
#line 6633 "bison_parser.cpp"
    break;

  case 379:
#line 2138 "bison_parser.y"
                            {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE0; (yyval.opt_over_clause_t)->window_ = (yyvsp[-1].window_t);}
#line 6639 "bison_parser.cpp"
    break;

  case 380:
#line 2139 "bison_parser.y"
                                                {
        (yyval.opt_over_clause_t) = new OptOverClause(); 
        (yyval.opt_over_clause_t)->sub_type_ = CASE1; 
        (yyval.opt_over_clause_t)->id_ = new Identifier((yyvsp[0].sval), id_window_name);
        free((yyvsp[0].sval));
    }
#line 6650 "bison_parser.cpp"
    break;

  case 381:
#line 2145 "bison_parser.y"
                  {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE2;}
#line 6656 "bison_parser.cpp"
    break;

  case 382:
#line 2149 "bison_parser.y"
                                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE0; (yyval.opt_filter_clause_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6662 "bison_parser.cpp"
    break;

  case 383:
#line 2150 "bison_parser.y"
                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE1;}
#line 6668 "bison_parser.cpp"
    break;

  case 384:
#line 2155 "bison_parser.y"
                                                     { 
             (yyval.extract_expr_t) = new ExtractExpr();
             (yyval.extract_expr_t)->datetime_field_ = (yyvsp[-3].datetime_field_t);
             (yyval.extract_expr_t)->expr_ = (yyvsp[-1].expr_t); 
             (yyval.extract_expr_t)->sub_type_ = CASE0;
             }
#line 6679 "bison_parser.cpp"
    break;

  case 385:
#line 2164 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("SECOND"); }
#line 6685 "bison_parser.cpp"
    break;

  case 386:
#line 2165 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MINUTE"); }
#line 6691 "bison_parser.cpp"
    break;

  case 387:
#line 2166 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("HOUR"); }
#line 6697 "bison_parser.cpp"
    break;

  case 388:
#line 2167 "bison_parser.y"
            { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("DAY"); }
#line 6703 "bison_parser.cpp"
    break;

  case 389:
#line 2168 "bison_parser.y"
              { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MONTH"); }
#line 6709 "bison_parser.cpp"
    break;

  case 390:
#line 2169 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("YEAR"); }
#line 6715 "bison_parser.cpp"
    break;

  case 391:
#line 2173 "bison_parser.y"
                                { (yyval.array_expr_t) = new ArrayExpr(); (yyval.array_expr_t)->expr_list_=(yyvsp[-1].expr_list_t); }
#line 6721 "bison_parser.cpp"
    break;

  case 392:
#line 2177 "bison_parser.y"
                                    { (yyval.array_index_t) = new ArrayIndex(); (yyval.array_index_t)->operand_ = (yyvsp[-3].operand_t); (yyval.array_index_t)->int_literal_ = (yyvsp[-1].int_literal_t);}
#line 6727 "bison_parser.cpp"
    break;

  case 393:
#line 2181 "bison_parser.y"
                                            { (yyval.between_expr_t) = new BetweenExpr(); (yyval.between_expr_t)->operand1_=(yyvsp[-4].operand_t); (yyval.between_expr_t)->operand2_=(yyvsp[-2].operand_t); (yyval.between_expr_t)->operand3_=(yyvsp[0].operand_t);}
#line 6733 "bison_parser.cpp"
    break;

  case 394:
#line 2185 "bison_parser.y"
                   { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE0; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[0].sval));}
#line 6739 "bison_parser.cpp"
    break;

  case 395:
#line 2186 "bison_parser.y"
                                  { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE1; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); (yyval.column_name_t)->identifier2_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[-2].sval)); free((yyvsp[0].sval));}
#line 6745 "bison_parser.cpp"
    break;

  case 396:
#line 2187 "bison_parser.y"
            { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE2; }
#line 6751 "bison_parser.cpp"
    break;

  case 397:
#line 2188 "bison_parser.y"
                           { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE3; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); free((yyvsp[-2].sval));}
#line 6757 "bison_parser.cpp"
    break;

  case 398:
#line 2192 "bison_parser.y"
                        {(yyval.literal_t)=(yyvsp[0].string_literal_t);}
#line 6763 "bison_parser.cpp"
    break;

  case 399:
#line 2193 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].bool_literal_t);}
#line 6769 "bison_parser.cpp"
    break;

  case 400:
#line 2194 "bison_parser.y"
                     {(yyval.literal_t)=(yyvsp[0].num_literal_t);}
#line 6775 "bison_parser.cpp"
    break;

  case 401:
#line 2195 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].null_literal_t);}
#line 6781 "bison_parser.cpp"
    break;

  case 402:
#line 2196 "bison_parser.y"
                    {(yyval.literal_t)=(yyvsp[0].param_expr_t);}
#line 6787 "bison_parser.cpp"
    break;

  case 403:
#line 2200 "bison_parser.y"
               { (yyval.string_literal_t) = new StringLiteral(); (yyval.string_literal_t)->str_val_ = (yyvsp[0].sval); free((yyvsp[0].sval));}
#line 6793 "bison_parser.cpp"
    break;

  case 404:
#line 2204 "bison_parser.y"
             { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=true; }
#line 6799 "bison_parser.cpp"
    break;

  case 405:
#line 2205 "bison_parser.y"
              { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=false; }
#line 6805 "bison_parser.cpp"
    break;

  case 406:
#line 2209 "bison_parser.y"
                 { (yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE0; (yyval.num_literal_t)->f_val_ = (yyvsp[0].fval); }
#line 6811 "bison_parser.cpp"
    break;

  case 407:
#line 2210 "bison_parser.y"
                    {(yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE1; (yyval.num_literal_t)->int_literal_ = (yyvsp[0].int_literal_t);}
#line 6817 "bison_parser.cpp"
    break;

  case 408:
#line 2214 "bison_parser.y"
               {(yyval.int_literal_t) = new IntLiteral(); (yyval.int_literal_t)->int_val_=(yyvsp[0].ival); }
#line 6823 "bison_parser.cpp"
    break;

  case 409:
#line 2218 "bison_parser.y"
                 { (yyval.null_literal_t) = new NullLiteral(); }
#line 6829 "bison_parser.cpp"
    break;

  case 410:
#line 2222 "bison_parser.y"
            {
            (yyval.param_expr_t) = new ParamExpr();
        }
#line 6837 "bison_parser.cpp"
    break;

  case 411:
#line 2234 "bison_parser.y"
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
#line 6853 "bison_parser.cpp"
    break;

  case 412:
#line 2245 "bison_parser.y"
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
#line 6869 "bison_parser.cpp"
    break;

  case 413:
#line 2256 "bison_parser.y"
                                                                        {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE2;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->select_no_paren_ = (yyvsp[-4].select_no_paren_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 6883 "bison_parser.cpp"
    break;

  case 414:
#line 2265 "bison_parser.y"
                                                                 {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE3;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->table_ref_ = (yyvsp[-4].table_ref_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 6897 "bison_parser.cpp"
    break;

  case 415:
#line 2277 "bison_parser.y"
                         {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE0;
            (yyval.table_prefix_t)->table_ref_ = (yyvsp[-1].table_ref_t);
            (yyval.table_prefix_t)->join_op_ = (yyvsp[0].join_op_t);
        }
#line 6908 "bison_parser.cpp"
    break;

  case 416:
#line 2283 "bison_parser.y"
                  {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE1;
        }
#line 6917 "bison_parser.cpp"
    break;

  case 417:
#line 2289 "bison_parser.y"
            {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE0; }
#line 6923 "bison_parser.cpp"
    break;

  case 418:
#line 2290 "bison_parser.y"
             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE1; }
#line 6929 "bison_parser.cpp"
    break;

  case 419:
#line 2291 "bison_parser.y"
                     {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-1].join_kw_t);}
#line 6935 "bison_parser.cpp"
    break;

  case 420:
#line 2292 "bison_parser.y"
                             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t);}
#line 6941 "bison_parser.cpp"
    break;

  case 421:
#line 2293 "bison_parser.y"
                                {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE3; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-1].sval), id_top_table_name); 
            (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t); 
            free((yyvsp[-1].sval));}
#line 6952 "bison_parser.cpp"
    break;

  case 422:
#line 2299 "bison_parser.y"
                                           {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE4; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-2].sval));
            (yyval.join_op_t)->id2_ = new Identifier((yyvsp[-1].sval));
            (yyval.join_op_t)->join_kw_ = (yyvsp[-3].join_kw_t);
            free((yyvsp[-2].sval));
            free((yyvsp[-1].sval));
        }
#line 6966 "bison_parser.cpp"
    break;

  case 423:
#line 2311 "bison_parser.y"
                               {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE0; (yyval.opt_index_t)->column_name_ = (yyvsp[0].column_name_t); }
#line 6972 "bison_parser.cpp"
    break;

  case 424:
#line 2312 "bison_parser.y"
                    {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE1; }
#line 6978 "bison_parser.cpp"
    break;

  case 425:
#line 2313 "bison_parser.y"
                  {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE2; }
#line 6984 "bison_parser.cpp"
    break;

  case 426:
#line 2317 "bison_parser.y"
               {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE0; (yyval.opt_on_t)->expr_ = (yyvsp[0].expr_t); }
#line 6990 "bison_parser.cpp"
    break;

  case 427:
#line 2318 "bison_parser.y"
                  {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE1; }
#line 6996 "bison_parser.cpp"
    break;

  case 428:
#line 2322 "bison_parser.y"
                                      {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE0; (yyval.opt_using_t)->ident_commalist_ = (yyvsp[-1].ident_commalist_t); }
#line 7002 "bison_parser.cpp"
    break;

  case 429:
#line 2323 "bison_parser.y"
                  {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE1; }
#line 7008 "bison_parser.cpp"
    break;

  case 430:
#line 2328 "bison_parser.y"
                   {
            (yyval.table_ref_name_no_alias_t) = new TableRefNameNoAlias();
            (yyval.table_ref_name_no_alias_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.table_ref_name_no_alias_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 7018 "bison_parser.cpp"
    break;

  case 431:
#line 2335 "bison_parser.y"
                                  { (yyval.table_name_t) = new TableName(); (yyval.table_name_t)->sub_type_ = CASE0; (yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name); (yyval.table_name_t)->database_name_ = NULL; free((yyvsp[0].sval));}
#line 7024 "bison_parser.cpp"
    break;

  case 432:
#line 2336 "bison_parser.y"
                                  { 
			(yyval.table_name_t) = new TableName(); 
			(yyval.table_name_t)->sub_type_ = CASE1; 
			(yyval.table_name_t)->database_name_ = new Identifier((yyvsp[-2].sval),id_database_name); 
			(yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name);
            free((yyvsp[-2].sval));
            free((yyvsp[0].sval));
		}
#line 7037 "bison_parser.cpp"
    break;

  case 433:
#line 2347 "bison_parser.y"
                      { (yyval.alias_t) = new Alias(); (yyval.alias_t)->sub_type_ = CASE0; (yyval.alias_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 7043 "bison_parser.cpp"
    break;

  case 434:
#line 2352 "bison_parser.y"
              { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE0; (yyval.opt_alias_t)->alias_=(yyvsp[0].alias_t);}
#line 7049 "bison_parser.cpp"
    break;

  case 435:
#line 2353 "bison_parser.y"
                    { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE1; }
#line 7055 "bison_parser.cpp"
    break;

  case 436:
#line 2361 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE0; (yyval.opt_with_clause_t)->with_clause_=(yyvsp[0].with_clause_t);}
#line 7061 "bison_parser.cpp"
    break;

  case 437:
#line 2362 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE1; }
#line 7067 "bison_parser.cpp"
    break;

  case 438:
#line 2366 "bison_parser.y"
                                   { (yyval.with_clause_t) = new WithClause(); (yyval.with_clause_t)->with_description_list_ = (yyvsp[0].with_description_list_t); }
#line 7073 "bison_parser.cpp"
    break;

  case 439:
#line 2370 "bison_parser.y"
                         {
            (yyval.with_description_list_t) = new WithDescriptionList();
            (yyval.with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
        }
#line 7082 "bison_parser.cpp"
    break;

  case 440:
#line 2374 "bison_parser.y"
                                                   {
            (yyvsp[-2].with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
            (yyval.with_description_list_t) = (yyvsp[-2].with_description_list_t);
        }
#line 7091 "bison_parser.cpp"
    break;

  case 441:
#line 2381 "bison_parser.y"
                                        {
            (yyval.with_description_t) = new WithDescription();
            (yyval.with_description_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.with_description_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
            free((yyvsp[-2].sval));
        }
#line 7102 "bison_parser.cpp"
    break;

  case 442:
#line 2395 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("INNER"); }
#line 7108 "bison_parser.cpp"
    break;

  case 443:
#line 2396 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT OUTER"); }
#line 7114 "bison_parser.cpp"
    break;

  case 444:
#line 2397 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT"); }
#line 7120 "bison_parser.cpp"
    break;

  case 445:
#line 2398 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT OUTER"); }
#line 7126 "bison_parser.cpp"
    break;

  case 446:
#line 2399 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT"); }
#line 7132 "bison_parser.cpp"
    break;

  case 447:
#line 2400 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL OUTER"); }
#line 7138 "bison_parser.cpp"
    break;

  case 448:
#line 2401 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("OUTER"); }
#line 7144 "bison_parser.cpp"
    break;

  case 449:
#line 2402 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL"); }
#line 7150 "bison_parser.cpp"
    break;

  case 450:
#line 2403 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("CROSS"); }
#line 7156 "bison_parser.cpp"
    break;

  case 451:
#line 2404 "bison_parser.y"
                    {(yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("NATURAL");}
#line 7162 "bison_parser.cpp"
    break;

  case 452:
#line 2419 "bison_parser.y"
            {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string(";");}
#line 7168 "bison_parser.cpp"
    break;

  case 453:
#line 2420 "bison_parser.y"
                   {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string("");}
#line 7174 "bison_parser.cpp"
    break;

  case 454:
#line 2425 "bison_parser.y"
                   { (yyval.ident_commalist_t) = new IdentCommaList(); (yyval.ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); free((yyvsp[0].sval));}
#line 7180 "bison_parser.cpp"
    break;

  case 455:
#line 2426 "bison_parser.y"
                                       { (yyvsp[-2].ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); (yyval.ident_commalist_t) = (yyvsp[-2].ident_commalist_t); free((yyvsp[0].sval));}
#line 7186 "bison_parser.cpp"
    break;


#line 7190 "bison_parser.cpp"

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
#line 2429 "bison_parser.y"

/*********************************
 ** Section 4: Additional C code
 *********************************/

/* empty */
