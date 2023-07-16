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
#define my_yyclearin do { \
      yydestruct ("Clearin: discarding", yytoken, &yylval, &yylloc, result, scanner); \
      yychar = YYEMPTY; } while (0)

#line 184 "bison_parser.cpp"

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
#line 98 "bison_parser.y"
union HSQL_STYPE
{
#line 98 "bison_parser.y"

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

#line 600 "bison_parser.cpp"

};
#line 98 "bison_parser.y"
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
#define YYLAST   4327

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  229
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  163
/* YYNRULES -- Number of rules.  */
#define YYNRULES  587
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  1117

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
       0,   544,   544,   545,   554,   555,   559,   566,   567,   573,
     583,   589,   602,   603,   604,   605,   606,   607,   608,   609,
     610,   611,   612,   616,   617,   622,   630,   631,   639,   640,
     645,   651,   660,   661,   662,   666,   667,   668,   672,   673,
     679,   688,   689,   694,   702,   703,   704,   708,   709,   710,
     711,   712,   713,   714,   718,   719,   725,   726,   732,   733,
     734,   735,   736,   737,   738,   739,   740,   741,   742,   746,
     747,   755,   756,   761,   769,   774,   779,   787,   788,   794,
     802,   803,   808,   815,   816,   821,   826,   831,   839,   840,
     845,   854,   855,   856,   859,   860,   864,   870,   876,   888,
     889,   893,   900,   901,   910,   911,   916,   925,   926,   931,
     939,   940,   944,   948,   955,   956,   964,   965,   969,   976,
     977,   989,   990,   995,  1000,  1001,  1005,  1009,  1010,  1016,
    1030,  1031,  1040,  1040,  1049,  1050,  1056,  1070,  1071,  1080,
    1081,  1085,  1086,  1100,  1101,  1105,  1111,  1126,  1127,  1133,
    1141,  1151,  1152,  1157,  1171,  1172,  1180,  1188,  1196,  1211,
    1225,  1233,  1242,  1251,  1252,  1253,  1257,  1258,  1259,  1263,
    1264,  1278,  1279,  1280,  1284,  1285,  1289,  1290,  1291,  1292,
    1293,  1297,  1298,  1299,  1300,  1304,  1305,  1306,  1310,  1311,
    1312,  1316,  1317,  1318,  1322,  1323,  1324,  1328,  1329,  1330,
    1331,  1332,  1336,  1337,  1342,  1343,  1344,  1348,  1349,  1353,
    1360,  1361,  1368,  1377,  1378,  1379,  1383,  1384,  1388,  1392,
    1396,  1403,  1404,  1405,  1406,  1413,  1414,  1415,  1416,  1419,
    1420,  1421,  1425,  1426,  1427,  1428,  1429,  1430,  1434,  1435,
    1436,  1441,  1442,  1443,  1444,  1445,  1446,  1447,  1448,  1449,
    1453,  1456,  1459,  1460,  1463,  1473,  1474,  1482,  1490,  1496,
    1504,  1513,  1514,  1515,  1524,  1525,  1535,  1536,  1551,  1552,
    1567,  1587,  1588,  1591,  1598,  1599,  1600,  1601,  1605,  1606,
    1607,  1617,  1618,  1624,  1633,  1634,  1638,  1644,  1645,  1659,
    1660,  1666,  1672,  1686,  1687,  1688,  1692,  1693,  1694,  1698,
    1699,  1706,  1718,  1719,  1727,  1728,  1729,  1730,  1734,  1735,
    1736,  1740,  1741,  1752,  1766,  1767,  1771,  1772,  1773,  1777,
    1778,  1782,  1783,  1791,  1801,  1802,  1803,  1807,  1808,  1815,
    1823,  1827,  1828,  1829,  1830,  1834,  1835,  1836,  1840,  1841,
    1842,  1846,  1847,  1848,  1849,  1853,  1854,  1855,  1859,  1860,
    1861,  1862,  1863,  1868,  1869,  1870,  1874,  1875,  1882,  1883,
    1884,  1888,  1889,  1894,  1895,  1896,  1900,  1901,  1907,  1911,
    1912,  1913,  1916,  1917,  1918,  1922,  1923,  1924,  1928,  1929,
    1933,  1934,  1935,  1936,  1941,  1942,  1947,  1954,  1955,  1956,
    1957,  1958,  1959,  1960,  1967,  1968,  1972,  1978,  1979,  1984,
    1990,  1991,  1995,  2002,  2003,  2011,  2012,  2013,  2014,  2015,
    2016,  2017,  2021,  2022,  2023,  2024,  2025,  2026,  2027,  2028,
    2029,  2030,  2031,  2035,  2036,  2044,  2045,  2046,  2050,  2051,
    2057,  2063,  2069,  2075,  2084,  2085,  2086,  2087,  2088,  2089,
    2090,  2091,  2092,  2093,  2094,  2095,  2096,  2097,  2098,  2102,
    2103,  2104,  2108,  2109,  2110,  2111,  2112,  2118,  2119,  2120,
    2121,  2122,  2126,  2127,  2128,  2132,  2133,  2134,  2138,  2139,
    2140,  2141,  2142,  2143,  2144,  2145,  2149,  2150,  2158,  2171,
    2172,  2173,  2179,  2183,  2184,  2185,  2190,  2191,  2200,  2201,
    2202,  2203,  2204,  2205,  2206,  2210,  2211,  2215,  2216,  2220,
    2221,  2225,  2226,  2227,  2228,  2229,  2233,  2234,  2235,  2236,
    2237,  2238,  2242,  2243,  2247,  2248,  2249,  2253,  2254,  2255,
    2259,  2260,  2264,  2265,  2269,  2270,  2282,  2283,  2294,  2305,
    2314,  2326,  2327,  2333,  2339,  2340,  2341,  2342,  2343,  2344,
    2350,  2362,  2363,  2364,  2365,  2369,  2370,  2371,  2375,  2376,
    2377,  2382,  2383,  2390,  2391,  2392,  2403,  2404,  2409,  2410,
    2411,  2419,  2420,  2421,  2425,  2426,  2430,  2431,  2435,  2442,
    2443,  2457,  2458,  2459,  2460,  2461,  2462,  2463,  2464,  2465,
    2466,  2467,  2483,  2484,  2485,  2490,  2491,  2492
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
  "opt_unique", "index_name", "trigger_declare", "opt_tmp", "trigger_name",
  "opt_trigger_time", "trigger_event", "opt_of_column_list",
  "opt_for_each", "opt_when", "trigger_cmd_list", "trigger_cmd",
  "module_name", "opt_not_exists", "column_def_commalist", "column_def",
  "opt_column_arglist", "column_arglist", "column_arg", "opt_on_conflict",
  "resolve_type", "opt_autoinc", "column_type", "drop_statement",
  "opt_exists", "delete_statement", "truncate_statement",
  "insert_statement", "super_list", "insert_type", "opt_column_list",
  "update_statement", "update_clause_commalist", "update_clause",
  "select_statement", "select_with_paren", "select_paren_or_clause",
  "select_no_paren", "set_operator", "set_type", "opt_all",
  "select_clause", "window_clause", "windowdefn_list", "windowdefn",
  "window", "opt_base_window_name", "opt_frame", "range_or_rows",
  "frame_bound_s", "frame_bound_e", "frame_bound", "opt_frame_exclude",
  "frame_exclude", "opt_distinct", "select_list", "opt_from_clause",
  "from_clause", "opt_where", "opt_group", "opt_having", "opt_order",
  "order_list", "order_desc", "opt_order_type", "opt_top", "opt_limit",
  "expr_list", "opt_literal_list", "literal_list", "expr_alias", "expr",
  "operand", "cast_expr", "scalar_expr", "unary_expr", "binary_expr",
  "logic_expr", "in_expr", "case_expr", "case_list", "exists_expr",
  "comp_expr", "function_expr", "opt_over_clause", "opt_filter_clause",
  "extract_expr", "datetime_field", "array_expr", "array_index",
  "between_expr", "column_name", "literal", "string_literal",
  "bool_literal", "num_literal", "int_literal", "null_literal",
  "param_expr", "table_ref", "table_prefix", "join_op", "opt_index",
  "opt_on", "opt_using", "table_ref_name_no_alias", "table_name", "alias",
  "opt_alias", "opt_with_clause", "with_clause", "with_description_list",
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

#define YYPACT_NINF (-943)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-585)

#define yytable_value_is_error(Yyn) \
  ((Yyn) == YYTABLE_NINF)

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int16 yypact[] =
{
    3848,  3848,    64,   928,    58,   132,   420,   928,  1920,   353,
     368,   407,  1062,   498,   411,   399,  1137,   225,  1150,   113,
    -943,   121,   109,  2627,   513,   247,    81,   225,   659,    91,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,   700,  -943,
    -943,  -943,  -943,   700,  -943,  -943,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,   588,  -943,  -943,   427,   627,  -943,   106,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,   745,  -943,
    -943,  -943,  -943,   700,  -943,  -943,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,   588,  -943,  -943,   427,   627,   721,   928,
     511,  -943,  -943,   613,   762,  -943,   932,   784,  -943,   629,
     629,  -943,   818,   742,   747,   928,    40,   694,  1062,   815,
    -943,   928,   661,   661,   661,   928,  -943,  1137,   877,   781,
    -943,   121,  -943,  -943,  1150,   797,   301,   844,  -943,  -943,
     921,   225,   225,   225,  -943,  2910,  -943,  -137,  -943,  -943,
     853,   854,  2720,  -943,  2129,   860,  -943,  -943,  2910,   863,
    3290,  -943,  2741,  -943,  1088,  4008,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  1246,  -943,
    1246,  -943,  1250,  -943,  1250,  -943,    81,  -943,  1003,  -943,
    -943,   205,  3830,  -943,   700,  1005,  -943,  -943,   928,   427,
    1586,   427,   950,  -943,  2893,  1062,  -943,  -943,  1113,   480,
     817,  -943,  -943,   747,   629,   629,  1018,   928,   928,   629,
    1902,   629,   740,    40,  -943,  1053,   694,  -943,  -943,  -943,
    -943,  -943,  -943,  -943,  -943,  1261,    38,   661,  1099,   928,
     928,  1265,  -943,   781,  -943,   100,  1270,  -943,  -943,   844,
    -943,  1144,  1144,  1315,   580,  -943,  -943,  -943,  -943,   514,
    4008,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,
    -943,  -943,  -943,  1827,    59,    69,   992,  2720,  2910,   761,
     997,  3290,   929,  3290,  4064,  2979,  1096,  2910,  1401,  2741,
     934,   -60,  2910,  1246,  2910,  3290,  -943,  3290,   -28,   933,
     483,  3290,  3290,  3290,  3290,  3290,  3290,  3290,  3290,  3290,
    3290,  3290,  3290,  3290,  3290,  3290,  3290,  3290,  3290,   898,
    -943,  -943,  -943,  -943,  -943,  -943,  1112,  -943,  -943,  4013,
    -943,  -943,   944,    47,  -943,  -943,  3758,  1586,   898,  2785,
     945,   949,  1069,  -943,  -943,  -943,   534,   237,  2893,  1063,
     534,   644,  1074,  -943,   480,   976,   982,  -943,   817,  -943,
    -943,   928,  -943,  1188,   614,   125,  1331,  1902,   911,   996,
    -943,  -943,  -943,  -943,  1352,  3502,  2910,  -943,  -943,  1112,
    -943,  1261,  1032,   210,  -943,   555,   888,  -943,  -943,  -943,
    -943,  1265,   797,  1013,  -943,   100,  -943,  1270,  -943,  1144,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  1021,  1315,  -943,
    -943,  1250,  -943,  2785,  -943,  1435,  2979,  -943,  -943,    69,
    1034,   992,  -943,  -943,  -943,  -943,  -943,  -943,  1191,  1175,
    1093,   586,  1110,  2910,  2910,  -943,  4064,    69,  1194,  2979,
     822,  -943,  1215,  1246,  1243,  -943,  -943,  -943,  -943,  1182,
    4036,  4106,  3290,  1067,  2866,  -943,  1213,  1071,  4106,  4106,
    4106,  4106,  4106,  4106,  4106,  2464,  2464,  2464,  2464,  1401,
    1401,   484,   484,   484,   370,   898,  1100,  1112,  -943,  -943,
    -943,  1358,   408,  1382,   988,  -943,  -943,  3023,  -943,  -943,
    -943,   424,   534,  -943,   718,  -943,   237,  -943,  -943,  -943,
    3136,   689,   644,  2910,  2882,  -943,  1261,  -943,   982,  -943,
    -943,   801,  -943,  1248,  -943,  1211,   757,   469,  1225,  1331,
    1106,  1217,  1128,   996,  -943,  -943,  -943,  -943,  1914,  -943,
    1139,  -943,  1352,  -943,  1422,  -943,   514,  1278,  1146,  -943,
    2910,  1383,  -943,   462,  -943,   928,   171,   606,  -943,  1352,
    -943,  -943,  -943,  -943,  -943,  -943,  -943,  -943,  1435,  1148,
    1668,  1167,  -943,  -943,  2910,  2910,  2910,  -943,   736,  1136,
    1154,  1152,  -943,  2103,  -943,  3142,  1239,  1381,  -943,  -943,
    -943,  2896,  3290,  4106,  2866,  2866,  1166,  1171,  -943,  -943,
    -943,  -943,  -943,  1358,  1176,  1173,  -943,  -943,  1382,  -943,
    1181,   154,   217,  3023,  3615,  1152,  -943,  -943,  -943,  1120,
     502,  -943,  3136,  1204,  -943,  2997,   644,  -943,   514,  1361,
     913,   210,   801,  -943,  1414,  1329,   757,  -943,  -943,   469,
    2122,  2122,  1216,  -943,   757,  -943,  1410,   928,  -943,  -943,
    1422,  -943,  -943,  1299,  1135,   928,   514,  1383,  -943,  -943,
    -943,   171,  1202,  1312,   606,  -943,  -943,  -943,  1378,  1668,
      30,  -943,  1435,   545,   514,   885,  -943,  2910,  -943,  3142,
    -943,  -943,  -943,  -943,  2122,  -943,  1236,  -943,  -943,  1254,
    -943,  -943,  -943,  -943,  1269,  1271,  1279,  4064,  1284,  1223,
    -943,  -943,  1275,  -943,   905,  -943,  1428,  1285,  -943,  1509,
     154,   905,    95,   217,  1360,  -943,  -943,  -943,  1152,  3615,
     114,  3627,  -943,  -943,  1296,  -943,  2997,   984,  1447,  3163,
    -943,  2164,  -943,  -943,  1177,  -943,  2910,  2910,  -943,  -943,
    1414,  -943,  1305,  1112,  -943,  -943,  1303,  -943,  3453,  3453,
    -943,   606,  -943,  -943,  1308,  -943,  -943,  1135,  -943,  -943,
     710,  1408,  -943,  -943,  -943,   171,  -943,  2910,  -943,  -943,
     858,  1668,  -943,  -943,   514,  -943,  -943,  1529,  1530,  1533,
    1534,  -943,  -943,  -943,   905,  1229,  1428,  -943,  -943,  1316,
    1240,  1322,  -943,  -943,  -943,   592,  -943,  -943,   114,  2422,
     127,  3687,  -943,  1447,  -943,  -943,  3163,  -943,  -943,  1177,
     -77,  -943,   514,   514,  -943,   469,  -943,  3453,  1434,  1470,
    1470,  1452,  1328,  1548,  1402,  1335,  -943,  3495,  -943,  -943,
    -943,  1382,  -943,   710,  1382,  -943,   928,  -943,   703,   858,
    -943,  1342,  1197,  -943,  1343,  1344,  1345,  1346,   982,  -943,
    -943,  -943,   905,   -31,  3261,  2505,   127,  1600,  -943,  -943,
    -943,  -943,  1500,  1501,  -943,  1504,  -943,  -943,  2218,   226,
    1853,  3687,  1458,  3714,  -943,  -943,  -943,  -943,  -943,  1245,
    -943,  3495,  -943,  3216,  3306,  1424,  -943,  -943,  1470,  2910,
    1708,  1461,  2910,  1708,  1578,  -943,  1249,  -943,  1285,    42,
    -943,  -943,  1233,  -943,  1465,   652,  -943,  -943,  -943,  -943,
    1257,  1478,  -943,  3261,  1262,  -943,   455,  -943,  2218,  -943,
    -943,  -943,  1751,   409,  -943,  1505,   226,  1373,  1490,  2979,
    1932,  -943,  2979,    34,  1484,  -943,  -943,  3306,  -943,   694,
    -943,   748,  -943,  1362,   789,  -943,  1708,   740,    42,  1440,
     281,  2979,   652,  -943,  -943,  -943,  -943,  2557,  -943,   507,
    1372,  -943,   455,    93,  3312,   245,  -943,  1510,  -943,  -943,
    2024,  2024,  1266,  1932,  1421,  1496,  2310,  3362,  -943,  1484,
    1506,  1387,  -943,  3434,  -943,  -943,  2910,  -943,  -943,  -943,
    -943,  1460,   281,  2910,  -943,   878,  -943,  2557,  2474,  2474,
    1463,  1457,   107,  -943,   912,   507,   440,  -943,   596,  -943,
    1433,  3312,  -943,  -943,  -943,  2310,  2310,  2024,  -943,  -943,
     171,  2310,  2910,  2378,  3698,  2910,  -943,  1387,  -943,  1413,
    1495,  3434,  -943,  -943,   876,  -943,  -943,   514,   652,  -943,
    -943,   912,  1538,  -943,  -943,   107,   723,  -943,  -943,  -943,
    1418,  -943,   596,  -943,   594,  -943,  2910,   171,    33,  -943,
    2378,  2378,  2310,  -943,  -943,   514,  2378,  1425,  -943,  -943,
     514,   858,  1495,  -943,  -943,  -943,  -943,  2579,  -943,   723,
    -943,  1489,  1483,  -943,  -943,   594,  -943,   514,  -943,  1551,
    -943,  -943,  -943,  2378,  -943,  1382,  1439,  -943,  2579,  1498,
     107,  -943,  -943,  -943,  -943,  -943,   507,  -943,  1295,  -943,
    -943,  -943,  -943,  -943,   440,  -943,  -943
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_int16 yydefact[] =
{
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   275,     0,     0,     0,     0,     0,     0,     0,     0,
     276,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       5,    11,    18,    13,    14,    15,    16,    17,     0,    19,
      20,    21,    22,     0,    67,    60,    10,    68,    61,    66,
      63,    64,    62,     0,    65,    59,     0,   562,     2,     0,
       5,    11,    18,    13,    14,    15,    16,    17,     0,    19,
      20,    21,    22,     0,    67,    60,    10,    68,    61,    66,
      63,    64,    62,     0,    65,    59,     0,   562,     0,     0,
     554,   267,    37,   135,     0,   146,     0,     0,   164,     0,
       0,   172,     0,     0,     0,     0,     0,     0,     0,     0,
     552,     0,     0,     0,     0,     0,   144,     0,     0,   565,
     567,     0,    72,    90,     0,    57,    29,     0,    45,    34,
      76,     0,     0,     0,    84,     0,   513,   502,   518,   521,
       0,     0,     0,   523,     0,     0,   515,   516,     0,     0,
       0,   504,     0,   525,     0,   406,   411,   415,   416,   417,
     408,   410,   418,   409,   435,   419,   420,   421,   414,   407,
     426,   427,   507,   508,   509,   519,   510,   511,     0,    55,
       0,    42,     0,    27,     0,    25,     0,    81,    79,    89,
       1,     0,     0,     3,     0,     0,     9,     8,     0,     0,
       0,     0,     0,   291,     0,     0,   258,   553,     0,     0,
       0,   163,   169,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   140,     0,     0,   233,   234,   235,
     236,   237,   277,   551,   552,     0,     0,     0,     0,     0,
       0,     0,   145,   566,   567,     0,     0,    71,    44,     0,
      45,     0,     0,     0,     0,    70,    85,    87,    86,   405,
     406,   411,   415,   416,   417,   408,   410,   418,   409,   435,
     419,   420,   421,   414,   407,   426,   427,   507,   508,   509,
     519,   510,   511,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   430,     0,     0,     0,   429,     0,
       0,     0,     0,     0,     0,     0,   431,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
      54,    43,    26,    24,    54,    80,     0,   583,   582,     0,
       6,   121,     0,     0,   293,   299,     0,     0,     0,     0,
       0,     0,     0,   306,   307,   305,     0,     0,     0,     0,
       0,     0,     0,   555,     0,     0,   398,   401,     0,   133,
     131,     0,   204,     0,     0,     0,     0,     0,     0,     0,
     201,   200,   199,   198,     0,     0,     0,   265,   139,     0,
     232,     0,     0,     0,   285,     0,     0,   261,   262,   256,
     257,     0,   175,     0,   260,     0,   570,     0,   568,     0,
      50,    53,    52,    51,    30,    49,    48,     0,     0,    57,
      46,     0,    74,     0,   354,     0,     0,   503,   505,     0,
       0,     0,   489,   490,   491,   492,   493,   494,     0,   462,
       0,     0,     0,     0,     0,   460,   412,     0,     0,     0,
       0,   395,     0,     0,     0,   422,   413,   450,    39,   451,
       0,   442,     0,     0,     0,   432,     0,   445,   444,   446,
     447,   448,   469,   470,   471,   472,   473,   474,   475,   437,
     436,   439,   438,   440,   441,     0,     0,     0,    78,   142,
       7,     0,     0,     0,     0,   384,   385,     0,   295,   294,
     302,     0,     0,   297,     0,   298,     0,   309,   303,   372,
       0,     0,     0,     0,     0,   300,     0,   397,   398,   401,
     136,     0,   132,     0,   205,     0,     0,     0,     0,     0,
     167,     0,     0,     0,   201,   200,   199,   198,     0,   162,
       0,   195,     0,   175,     0,   363,   364,     0,   284,   285,
       0,     0,   282,     0,   152,     0,     0,     0,   174,     0,
     569,    47,    49,    48,    31,    56,    75,   353,     0,     0,
       0,     0,   466,   488,     0,     0,     0,   458,     0,     0,
       0,   394,   395,     0,   496,     0,     0,     0,   559,   404,
      40,     0,     0,   443,     0,     0,     0,     0,   433,   520,
     498,   141,   142,     0,   128,     0,   125,   278,     0,   586,
       0,     0,     0,     0,     0,   357,   293,   296,   298,     0,
       0,   308,     0,     0,   376,     0,     0,   387,   389,   391,
     388,     0,     0,   402,     0,     0,     0,   157,   562,     0,
       0,     0,     0,   208,     0,   166,     0,     0,   197,   196,
       0,   177,   178,     0,     0,     0,   288,     0,   286,   151,
     148,     0,   502,     0,     0,   150,   259,   483,     0,     0,
       0,   477,     0,     0,   463,     0,   461,     0,   467,     0,
     396,   556,   558,   557,     0,   243,     0,   246,   245,     0,
     248,   244,   252,   242,     0,   247,     0,   500,     0,     0,
     455,   453,   124,   125,     0,   122,     0,   585,   279,     0,
       0,     0,     0,     0,     0,   270,    92,   356,   357,     0,
       0,     0,   359,   292,   375,   376,     0,     0,     0,     0,
     373,     0,   382,   381,     0,   301,     0,     0,   283,   506,
       0,   203,   160,     0,   289,   562,   207,   208,     0,     0,
     156,     0,   158,   168,     0,   176,   179,     0,   182,   183,
       0,     0,   138,   287,   501,     0,   210,     0,   479,   481,
       0,     0,   487,   459,   464,   403,   241,     0,     0,     0,
       0,   424,   456,   454,     0,     0,     0,   126,   587,   271,
       0,     0,   269,    91,    92,     0,   358,   359,     0,     0,
       0,     0,   104,     0,   120,   105,     0,   377,   380,     0,
       0,   379,   392,   390,   202,     0,   155,     0,     0,     0,
       0,     0,     0,     0,     0,     0,   211,     0,   218,   212,
     209,     0,   181,     0,     0,   184,     0,   149,     0,     0,
     325,     0,     0,   478,     0,     0,     0,     0,   400,   129,
     127,   272,     0,     0,     0,     0,     0,     0,   581,   580,
     572,   578,   576,   579,   536,   574,   535,   532,     0,     0,
       0,     0,     0,     0,   119,   378,   110,   112,   111,     0,
     213,     0,   218,     0,     0,     0,   225,   222,     0,     0,
       0,     0,     0,     0,     0,   217,     0,   185,   186,     0,
     484,   321,     0,   480,     0,     0,   249,   250,   253,   251,
       0,     0,    95,     0,     0,   100,     0,   534,     0,   575,
     577,   573,     0,     0,   537,     0,     0,     0,     0,     0,
       0,   366,     0,     0,     0,   313,   161,     0,   229,     0,
     223,     0,   219,     0,     0,   221,     0,     0,     0,     0,
       0,     0,     0,   334,   332,   333,   323,     0,   273,     0,
      99,   100,     0,     0,     0,     0,   571,     0,   539,   538,
       0,     0,     0,     0,     0,     0,     0,     0,   314,     0,
       0,   315,   317,     0,   230,   227,     0,   228,   220,   159,
     188,     0,     0,     0,   170,     0,   327,     0,     0,     0,
       0,     0,     0,   336,     0,     0,     0,   108,     0,   117,
       0,     0,   101,   103,   540,     0,     0,     0,   541,   543,
       0,     0,     0,     0,     0,     0,   367,   316,   317,     0,
       0,     0,   239,   224,     0,   189,   191,   192,     0,   335,
     336,     0,     0,   344,   337,     0,     0,   328,   343,   342,
     107,   108,     0,   117,     0,    96,     0,     0,     0,   102,
       0,     0,     0,   542,   545,   546,     0,     0,   527,   369,
     370,     0,     0,   318,   238,   226,   322,     0,   345,     0,
     351,     0,     0,   352,   346,     0,   109,   115,   118,     0,
      97,   529,   530,     0,   548,     0,     0,   319,     0,     0,
       0,   339,   348,   350,   349,   114,     0,   528,     0,   320,
     338,   339,   340,   329,     0,   549,    98
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -943,  1666,  1672,     7,    14,    20,  -155,    23,    27,    29,
      32,    36,  1550,    86,    21,  -104,    39,    41,  1205,  -943,
      49,  1492,    50,    53,   204,   962,   763,    96,   112,  -350,
     870,  -214,  -939,   879,   687,  1077,   -84,    56,  1319,    60,
      66,  1466,  -376,    72,    73,  -259,    77,  1587,  1155,  1592,
    1596,  -234,  1045,   941,   867,   753,   712,  1330,  -209,   965,
     897,  -587,  -172,  -674,   889,   479,   319,  -223,   680,   337,
      78,   561,    31,    83,    68,  1008,    16,   150,    71,  -353,
    -338,   138,   -69,  -260,   -50,   142,  -225,  1214,  -102,   786,
     746,  -184,  -816,   882,  -876,   772,   -53,   628,  -942,  -303,
     648,   378,  1116,  1011,  1017,  -381,   861,   713,  -309,  1119,
    -115,  -709,  1398,    37,  -212,  1384,  -355,  -346,   -23,  -134,
     336,     6,    74,    85,   435,   451,    99,   117,   476,   148,
     177,   104,   -29,   219,  1324,   222,   347,   506,  -133,   -75,
     -91,   -55,   -30,   -58,   -19,     5,  -665,  -366,   890,   773,
     -10,   135,   252,  1055,  1164,  -567,    25,     4,  1639,   -99,
      17,  1566,  -594
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
      -1,    28,    29,    30,    31,    32,   185,    33,    34,    35,
      36,    37,   126,   414,   330,   128,    38,    39,   123,   255,
      40,   188,    41,    42,   715,   716,   914,   915,   965,  1006,
     811,  1007,  1008,   805,   196,   605,   606,    43,   370,    44,
      45,   225,   488,    46,    47,   556,    48,   102,   531,   103,
     104,   558,   654,   761,   835,   950,   994,   378,   540,   742,
     217,   642,   643,   826,   827,   828,   886,   232,  1033,   696,
      49,   239,   380,    51,   381,   712,    53,   494,   382,   393,
     394,   383,   202,   504,   345,   360,   357,   508,   204,   935,
     981,   982,   841,   842,   956,   957,  1002,  1100,  1003,  1047,
    1084,   426,   614,   721,   722,   387,   873,  1026,   361,   623,
     624,   734,   349,   515,   581,   365,   366,   451,   452,   155,
     156,   157,   158,   159,   160,   161,   162,   439,   163,   164,
     165,   671,   570,   166,   438,   167,   168,   169,   170,   171,
     172,   173,   174,   175,   176,   177,   855,   800,   867,   976,
    1023,  1068,   109,   110,   588,   589,    56,    57,   119,   120,
     868,   193,   610
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
     154,   260,   275,   390,   545,    87,   203,   404,    60,   518,
     294,   379,   552,   547,   707,    61,   298,    83,   244,   682,
     250,    62,   808,   901,    63,   911,    86,   332,    64,   333,
      65,    50,    80,    66,   769,   933,   203,    67,   548,   127,
      68,   223,    69,   948,   277,   181,   302,   187,   492,   509,
      70,    71,   746,   549,    72,   799,  1040,    73,   -36,    89,
     276,    74,    90,   427,   462,   304,  1052,    75,    52,    82,
     429,    54,    84,    76,    77,   829,   996,   280,    78,    79,
     278,   -82,   186,   450,    81,   179,   283,   395,   284,  1089,
      88,  -584,   191,   463,   385,   -93,   713,   346,  -280,   422,
     511,   405,   300,   582,  -280,   279,    -4,   191,  1045,   -73,
     121,   601,   259,   -33,    89,   798,   281,    90,  -533,   289,
     200,   -73,   121,   877,   878,   296,   492,   501,    89,   301,
     344,    90,   350,   501,   367,  1101,    93,   557,    55,    85,
     282,   262,   396,   880,  -190,   249,  1052,   408,   224,   420,
     544,   351,   949,   260,   275,   710,  1111,   446,   275,   294,
     415,   415,  1076,   631,   456,   260,   275,   912,   533,   386,
     -82,   460,   661,   461,   937,   662,   406,   467,   468,   469,
     470,   471,   472,   473,   474,   475,   476,   477,   478,   479,
     480,   481,   482,   483,   484,   620,   277,   346,   -93,   340,
     277,   331,   626,  -190,   928,  -584,   191,   334,   277,   263,
    -365,   385,   276,   658,   571,   934,   276,   -93,   713,   714,
     264,   416,   416,    50,   276,   -73,   121,   926,   879,   280,
    -533,  1090,   278,   280,   267,   430,   278,   896,   506,   680,
     898,   280,   617,  -280,   278,   489,   731,   -73,   182,   582,
     738,   183,   597,   770,   505,  1096,  1013,   279,   505,   290,
      52,   279,   403,    54,   259,   440,   566,   582,   281,   279,
     493,   486,   281,   277,   454,   428,   259,   200,  1046,   457,
     281,   459,   992,   269,   -36,   615,   386,   503,  -310,   519,
     496,   503,   282,   262,   659,  -365,   282,   262,   489,   122,
     131,   132,   133,   930,   282,   262,   280,   -82,   560,   278,
     509,   122,   270,  -365,   565,   260,   275,   192,   562,   763,
     -93,   -93,   791,   201,   458,   666,   732,   346,   593,   648,
      55,  -347,   192,   775,   279,   -73,   344,  -533,   417,   -33,
     801,   714,   507,    87,   356,   281,   490,   -73,   493,   785,
     869,   280,   733,    61,   271,    83,   790,   272,   277,    62,
     233,   263,    63,   546,    86,   263,    64,   816,    65,   282,
      80,    66,   264,   263,   276,    67,   264,   711,    68,   563,
      69,    87,   699,   993,   264,   665,   267,   151,    70,    71,
     267,   280,    72,    83,   278,    73,   602,   580,   267,    74,
     618,   718,    86,  1015,  1016,    75,   442,    82,   534,   492,
      84,    76,    77,   967,   596,   122,    78,    79,   115,   279,
     578,   579,    81,   663,    94,   506,   583,   599,   199,   848,
     281,   337,   856,   616,   184,   269,  -365,   551,   105,   269,
    -365,   385,  -193,   -93,   612,   535,   633,   269,   536,  -533,
    1062,   -73,   116,   106,   282,   262,   727,   362,   697,  -280,
    -310,   260,   275,   553,   270,  -280,  -153,   747,   270,  -383,
     639,   261,  -383,   640,   590,  -304,   270,    85,   200,   260,
     275,   364,   273,   136,   112,   138,   139,   625,   260,   275,
     628,   630,   766,   346,   500,   561,   554,   910,   311,   968,
     500,  1108,  -393,   512,   277,   251,   271,   725,  1005,   272,
     271,   662,   113,   272,   178,   537,   386,   179,   271,   703,
     276,   272,   277,   263,   252,   528,  -280,   656,   764,   507,
     638,   277,   107,   905,   264,   502,  -106,   280,   276,   667,
     278,   277,    87,  -365,   698,   260,   275,   276,   267,   627,
     513,   673,   674,   675,    83,   280,   553,   739,   278,  -153,
     856,   302,  -106,    86,   280,   279,   989,   278,   514,   534,
     265,   111,   583,   114,   280,   143,   281,   278,   465,   830,
     304,   182,  1010,   279,   183,   200,   266,   441,   277,   554,
     583,   329,   279,   905,   281,  1085,   466,   269,   662,   726,
     282,   262,   279,   281,   276,  -393,   535,   664,  -153,   536,
     640,   268,   311,   281,   807,   641,   146,   147,   282,   262,
     302,   280,   787,   261,   278,  1055,   270,   282,   262,   367,
     215,   493,   837,  -206,   273,   261,   367,   282,   273,   304,
     745,   274,   607,   771,  -393,   512,   273,  -304,   638,   279,
     201,   302,   489,   952,   774,  1050,   583,   723,   728,   190,
     281,    86,   237,   735,   637,  -263,  -365,  1054,   271,   263,
     304,   272,   260,   275,   240,   241,   537,   198,  -153,  -106,
     264,   555,  -106,   205,   282,   262,  1038,   263,   288,  -374,
     619,   875,   513,   277,   267,   226,   263,   180,   264,   525,
    -123,   194,   850,   328,  -399,   329,   625,   264,   153,   519,
     514,   833,   267,   812,   813,   277,   984,   972,  -374,   619,
     977,   267,   265,   151,  1079,   206,   280,   497,  -393,   278,
     197,   276,   526,  1116,   265,   730,   208,  -374,   266,   995,
    -365,   385,  1078,   269,   838,   -58,   194,  -393,   280,   216,
     266,   278,   641,   263,   279,  -374,  1114,   201,   636,   359,
     197,   269,   441,   268,   264,   281,  -374,   421,  -393,   772,
     269,  -153,   270,   768,   744,   268,   279,   367,   267,   260,
     275,   238,   752,   726,  -374,   261,  1080,   281,   359,   282,
     270,  1051,  -374,   274,   853,  1028,   273,  1113,   397,   270,
    1056,   567,   632,   195,   136,   274,   138,   139,  -563,   302,
     151,   282,   262,  -374,   271,   854,   386,   272,   368,   927,
     369,  -374,   277,  1057,   346,   953,  1009,   269,   304,   954,
     955,   916,   271,   834,  -187,   272,   209,   527,   276,   802,
    1086,   271,   302,  -365,   272,   676,  1073,   210,   195,   227,
     228,   229,   230,   231,   302,   280,   270,   214,   278,   839,
      16,   304,   840,   288,   260,   275,   941,   302,  -393,   944,
    -393,  1105,  1053,   304,   918,   843,  -330,   260,   275,   619,
     263,   341,   219,   279,   265,   925,   304,  1063,  1097,   553,
     962,   264,  -153,  1081,   281,   302,   143,  1082,   271,   485,
     266,   272,  1083,   220,   139,   267,   784,   277,   136,   221,
     138,   139,   538,  -374,   304,  -374,   792,   793,   282,   262,
     277,  1009,   554,   276,  1088,   268,  -123,   900,  -326,    89,
     235,   261,    90,    96,  1004,   925,   276,   146,   147,   966,
     280,   916,   273,   278,  -374,  1039,  1042,     9,   359,   261,
    -290,   352,  1053,   280,   269,   274,   278,    11,   261,   353,
     273,   737,  -563,  1034,   260,   275,  -365,    12,   279,   273,
    1037,   -58,   985,  1009,  1004,  1041,  1004,   748,   749,   281,
    -563,   279,   302,   270,  -106,   727,    98,   263,   962,   429,
     354,   302,   281,   431,   773,   245,  -165,   218,   264,  1065,
     143,   304,  1070,   282,   262,  1060,  1061,   277,   246,   961,
     304,  1064,   267,   987,    16,   261,   282,   262,   302,   302,
     539,   776,   -55,   276,   355,   271,   273,  -326,   272,   153,
     265,  -326,  -106,  1087,  -153,  -326,  -326,   304,   304,   200,
     280,   146,   147,   278,   584,   611,   266,   254,   265,   585,
    -106,  -374,  1093,  -290,  1004,  -374,  -374,   265,    91,    92,
    1012,   269,    95,   108,   266,  -106,    90,    20,   279,   253,
     352,   268,   263,   266,   129,  1041,   285,   286,   353,   281,
     443,   295,  -326,   264,  1048,   263,   297,  -106,  1049,   268,
     270,  -106,   336,   342,  -173,   101,   264,   267,   268,   444,
    1075,   274,  -374,   282,   262,   585,   445,  1059,  -106,   354,
     267,   371,   372,   487,   265,   136,   376,   363,   384,   274,
    -374,   619,   432,   433,   434,   435,   436,   437,   274,   538,
     266,   373,   271,   153,  -563,   272,   757,   389,   117,   887,
     398,   118,   261,   355,   207,   409,   269,   136,   410,   138,
     139,   124,   447,   273,   125,   268,   464,  -106,   455,   269,
     222,  -106,  -106,   234,     9,   411,   236,   491,  -374,   498,
     242,   758,   263,   499,    11,   270,  -290,  -113,   809,  -194,
     412,   759,   510,   264,    12,   274,  -374,   728,   270,   516,
     359,   760,   575,   576,   302,  1091,  1092,   267,   619,   302,
     520,  1094,   302,   938,  -106,   727,   303,   940,  -106,   521,
    -106,  -106,   444,   304,   453,  -560,   586,   271,   304,   577,
     272,   304,   541,  -374,  -560,  -113,   130,   134,  1107,   524,
     271,    16,   189,   272,   619,   677,   550,  -194,   559,  -560,
     586,   265,   302,  -113,  -374,   564,   269,   178,  -560,   261,
     179,   182,  -106,   343,   183,  -560,   983,   266,   572,  -560,
     273,   304,   391,  -560,  -560,   392,   401,   359,   413,   402,
    -106,   407,   374,   375,   118,   270,   574,   444,  -560,  -560,
    -113,  -560,   268,  -560,    20,  -560,   462,  -560,   302,  -560,
     594,  -560,   329,  -374,   399,   400,   882,  -374,  -374,  -560,
    -560,  -113,  -560,   359,  -560,  -560,   895,  -106,   598,  -560,
    -560,  -560,   274,  -560,  -560,  -560,   418,   271,  -560,   419,
     272,   302,   600,   634,  -560,  -560,   247,   635,  -106,  -560,
    -560,   646,   529,   587,   261,   530,   256,   257,   258,  -560,
     304,   647,  -560,   644,  -374,   273,  -374,   261,   265,   302,
    -113,  -194,  -560,   542,  -113,  -113,   543,   587,   273,   603,
     895,   591,   604,  -560,   266,   649,   904,   655,   304,   942,
    -374,   668,   945,   551,  -374,  -374,   810,  -106,   678,   585,
    -113,  -106,  -106,   608,   657,   683,   609,   392,  -560,   268,
     700,   672,  -560,  -560,   585,   701,  -560,   705,   585,   704,
     706,  -113,   904,  -113,  -113,   708,  -324,   728,   709,   736,
    -324,  -324,  -560,   743,   753,   740,  -560,  -560,   741,   274,
    -560,  -374,   756,   650,  -560,   988,   523,   284,  -106,   786,
    -106,   729,   604,   265,   261,  -485,   568,  -560,   765,  -560,
     750,  -560,  -560,   751,  -485,   273,   265,   783,   803,   266,
     585,   804,  -485,   849,   767,   651,   521,  -324,  -180,   777,
    -485,  -560,   266,  -560,   851,  -560,  -560,   521,  -180,   936,
    -231,   884,   751,   947,   268,  -485,   709,   778,  -180,  -485,
     652,   958,  -485,  -485,   521,   979,   963,   268,   980,   964,
    1017,   857,   779,   585,   780,  -485,  1072,  -231,  -485,   980,
    -485,  -485,   706,   781,   274,  -485,  -485,  -485,   782,  -485,
    -485,  -485,   709,   788,   795,   858,  -485,   274,  -485,  1115,
    -485,  -485,   709,   729,  -231,  -485,  -485,  -485,   815,   311,
     751,   831,   836,   265,  -485,   844,   845,  -485,  -485,   846,
     847,  -485,  -485,   791,  -485,   852,   883,   888,  -485,   266,
     859,   889,   890,  -485,   891,   860,  -485,  -485,   892,  -485,
    -485,   861,   862,  -485,  -485,  -231,   903,   906,   907,   908,
     909,   919,   920,  -231,   268,   921,   863,   932,   939,   943,
     864,   865,   946,  -231,   951,   986,   653,   347,  -231,  -386,
    -386,  -386,  -386,   959,   885,   969,  -485,   970,  -386,   964,
    1014,   857,  -485,   569,   274,   991,  1019,  -485,  -485,  -231,
     660,  -485,  -485,  -485,  1030,  1020,  -485,   325,   326,   327,
     328,  -231,   329,  -231,  1029,   858,  1035,  -386,  -386,  1043,
    -485,  -485,  -485,  1044,  -485,  1058,  1071,  -485,  -485,  -485,
    -485,  -485,  -485,  -485,  1077,  1054,  -485,  -485,  1095,  -485,
    -485,  -485,  -485,  -485,  -485,  1103,  -485,  -485,  1104,  -485,
     859,  -485,  -485,  1109,  -386,   860,  1106,    58,  -482,   669,
    1112,   861,   862,    59,   248,   794,   960,  -482,   335,   876,
     702,  -386,   874,   211,   645,  -482,   863,   522,   212,   388,
     864,   865,   213,  -482,  -231,   755,  -231,  -231,   832,  -386,
     897,   990,   754,   348,  1036,   814,   881,   532,  -482,   893,
     762,  1074,  -482,  -386,   971,  -482,  -482,   866,   789,   978,
     621,   902,  -386,  -386,   997,  1027,  1110,  1102,  -482,   717,
     796,  -482,   931,  -482,  -482,   818,   797,  1069,  -482,  -482,
    -482,   724,  -482,  -482,  -482,   495,  1018,   917,   517,  -482,
     681,  -482,   922,  -482,  -482,   573,   243,   338,  -482,  -482,
    -482,     0,   819,     0,     0,     0,     0,  -482,     0,     0,
    -482,  -482,  -386,     0,  -482,  -482,   858,  -482,     0,     0,
       0,  -482,     0,     0,     0,     0,  -482,     0,     0,  -482,
    -482,     0,  -482,  -482,     0,     0,  -482,  -482,     0,     0,
       0,  -386,  -386,   820,     0,     0,     0,     0,     0,  -386,
       0,   859,     0,     0,  -386,     0,   860,     0,     0,     0,
       0,   821,   861,   862,     0,     0,   822,   866,   423,  -482,
    -355,  -355,  -355,  -355,     0,   670,     0,   863,     0,   424,
    -482,  -482,   865,     0,  -482,  -482,  -482,     0,     0,  -482,
       0,     0,     0,  -560,   586,   870,     0,     0,     0,   824,
       0,   825,  -560,  -482,  -482,  -482,     0,  -482,  -355,  -355,
    -482,  -482,  -482,  -482,  -482,  -482,  -482,     0,  -560,  -482,
    -482,     0,  -482,  -482,  -482,  -482,  -482,  -482,     0,  -482,
    -482,   899,  -482,  -560,  -482,  -482,     0,     0,     0,     0,
       0,  -560,     0,   377,     0,  -355,     0,     0,     0,     0,
       0,   870,     0,  -560,     0,   538,  -560,     0,  -560,  -560,
       0,    96,  -355,  -560,  -560,  -560,     0,  -560,  -560,  -560,
       0,     0,  -544,   973,     0,     0,     0,     0,     9,  -560,
    -355,  -544,     0,  -560,  -560,     0,     0,     0,    11,     0,
       9,    97,     0,  -563,  -355,     0,  -560,  -544,    12,     0,
      11,     0,     0,  -355,  -355,  -563,  -560,     0,     0,     0,
      12,   587,  -544,     0,    98,     0,     0,  -560,     0,     0,
    -544,     0,     0,     0,  -165,     0,     0,     0,     0,     0,
       0,     0,  -544,    99,     0,  -544,     0,  -544,  -544,     0,
       0,     0,  -544,  -544,  -544,    16,  -544,  -544,  -544,     0,
       0,     0,     0,  -355,     0,     0,     0,    16,  -544,     0,
       0,   100,  -544,  -544,  -560,   586,     0,     0,     0,     0,
       0,     0,     0,  -560,  -560,  -544,     0,     0,  -560,     0,
       0,     0,  -355,  -355,     0,   974,     0,     0,     0,  -560,
    -355,   425,     0,     0,     0,  -355,  -544,     0,    20,     0,
       0,     0,     0,     0,  -560,     0,     0,     0,     0,     0,
      20,     0,  -560,     0,     0,     0,   929,  -560,     0,  -560,
    -560,     0,  -173,   101,  -560,     0,     0,  -560,     0,  -560,
    -560,     0,     0,     0,  -560,  -560,  -560,     0,  -560,  -560,
    -560,     0,     0,  -405,   586,     0,     0,     0,     0,     0,
    -560,     0,  -405,  -544,  -560,  -560,     0,   975,     0,     0,
       0,     0,  -254,   684,     0,  -563,     0,  -560,     0,     0,
     291,     0,   136,   137,   138,   139,     0,  -563,     0,     0,
       0,     0,   587,  -405,     0,     0,   685,  -405,  -560,  -254,
       0,  -405,   686,     0,     0,     0,  -544,     0,  -544,  -544,
     687,     0,     0,     0,  -383,   731,  -405,     0,     0,  -405,
     292,   141,     0,  -405,     0,     0,  -254,  -405,     0,  -405,
       0,     0,     0,     0,   688,     0,     0,     0,  -405,     0,
       0,  -383,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   689,   690,     0,     0,  -560,  -405,   142,     0,   302,
       0,     0,  -383,     0,     0,     0,   691,  -254,  -383,   922,
     692,   587,   923,     0,   143,  -254,     0,  -405,   304,     0,
    -383,     0,     0,   693,     0,  -254,     0,     0,     0,     0,
    -254,     0,   293,   858,     0,   732,     0,     0,  -560,     0,
    -560,  -560,     0,     0,     0,     0,   145,     0,     0,  -383,
     694,  -254,     0,     0,     0,   146,   147,  -383,     0,   695,
       0,   733,     0,  -254,     0,  -254,  -405,  -383,   859,     0,
    -405,  -405,  -383,   860,  -405,     0,     0,     0,  -383,   861,
     862,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -383,   863,     0,     0,     0,   924,   865,
    -547,  1021,     0,     0,     0,  -383,     0,  -383,     0,  -547,
       0,     0,     0,     0,  -383,  -405,     0,  -405,     0,  -405,
    -405,     0,     0,     0,     0,  -547,     0,  -383,     0,     0,
       0,  -383,  -383,     0,   150,   151,  -254,     0,  -254,  -254,
    -547,     0,   152,     0,     0,     0,     0,   153,  -547,     0,
       0,     0,     0,  -383,     0,     0,     0,  -383,     0,     0,
    -547,     0,     0,  -547,     0,  -547,  -547,     0,  -550,  1066,
    -547,  -547,  -547,     0,  -547,  -547,  -547,  -550,  -383,     0,
    -383,  -383,     0,     0,     0,     0,  -547,     0,     0,     0,
    -547,  -547,     0,  -550,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -547,     0,     0,     0,     0,  -550,     0,
       0,     0,  -362,   857,     0,     0,  -550,     0,     0,     0,
       0,  -362,     0,     0,  1022,     0,     0,     0,  -550,     0,
       0,  -550,     0,  -550,  -550,     0,     0,   858,  -550,  -550,
    -550,     0,  -550,  1067,  -550,     0,     0,     0,     0,     0,
       0,     0,  -362,     0,  -550,     0,     0,     0,  -550,  -550,
    -362,     0,     0,     0,     0,   998,     0,   136,   137,   138,
     139,  -550,   859,     0,     0,  -362,     0,   860,  -362,     0,
       0,  -547,  -362,   861,   862,     0,  -362,     0,  -362,     0,
       0,     0,  -550,     0,     0,  -526,   857,     0,   863,     0,
       0,   306,   864,   865,  -526,   140,   141,     0,     0,     0,
       0,     0,     0,     0,     0,  -362,     0,     0,     0,     0,
     858,     0,     0,     0,  -547,     0,  -547,  -547,     0,     0,
       0,     0,     0,     0,     0,  -526,  -362,     0,     0,     0,
       0,     0,   142,  -526,     0,     0,     0,     0,   998,  -550,
     136,   137,   138,   139,     0,   859,     0,     0,  -526,   143,
     860,  -526,     0,     0,   999,  -526,   861,   862,     0,  -526,
    1098,  -526,   136,   137,   138,   139,   310,   144,     0,     0,
       0,   863,   311,     0,     0,   864,   865,     0,   140,   141,
       0,   145,  -550,  -362,  -550,  -550,     0,     0,  -526,     0,
     146,   147,     0,     0,     0,     0,     0,     0,     0,     0,
     140,   141,     0,     0,     0,     0,     0,     0,   135,  -526,
     136,   137,   138,   139,     0,   142,     0,     0,     0,     0,
       0,     0,     0,     0,  1000,     0,  -362,     0,  -362,   866,
       0,     0,   143,     0,  1001,     0,     0,   142,     0,     0,
     149,     0,     0,     0,     0,     0,     0,     0,   140,   141,
     144,  -585,  -585,     0,   143,  -585,  -585,     0,   323,   324,
     325,   326,   327,   328,   145,   329,  -526,     0,     0,   150,
     151,     0,   144,   146,   147,     0,     0,   152,     0,     0,
       0,     0,   153,     0,     0,   142,   145,     0,     0,     0,
       0,     0,     0,     0,     0,   146,   147,     0,     0,     0,
       0,   287,   143,   136,   137,   138,   139,  1000,     0,  -526,
       0,  -526,   866,     0,     0,     0,     0,  1001,     0,     0,
     144,     0,   299,   149,   136,   137,   138,   139,     0,  1000,
       0,     0,     0,     0,   145,     0,     0,     0,     0,  1099,
       0,   140,   141,   146,   147,   149,     0,     0,     0,     0,
       0,     0,   150,   151,     0,     0,     0,     0,     0,     0,
     152,     0,   140,   141,     0,   153,   423,     0,  -355,  -355,
    -355,  -355,   200,     0,   150,   151,     0,   424,   142,     0,
       0,     0,   152,     0,     0,     0,     0,   153,     0,     0,
       0,   148,     0,   149,     0,   143,     0,     0,     0,   142,
       0,     0,   288,     0,     0,     0,  -355,  -355,     0,     0,
       0,     0,     0,   144,     0,     0,   143,     0,     0,     0,
       0,     0,   150,   151,     0,     0,     0,   145,     0,     0,
     152,     0,     0,     0,   144,   153,   146,   147,     0,     0,
       0,     0,     0,  -355,     0,     0,     0,   595,   145,   136,
     137,   138,   139,     0,     0,     0,     0,   146,   147,     0,
    -355,     0,     0,   135,     0,   136,   137,   138,   139,     0,
       0,     0,     0,  -374,   358,     0,     0,   684,  -355,     0,
       0,     0,   353,     0,     0,     0,   149,   140,   141,     0,
       0,   135,  -355,   136,   137,   138,   139,   200,     0,     0,
     685,  -355,  -355,   140,   141,     0,   686,   149,     0,     0,
       0,     0,     0,   354,   687,   150,   151,     0,     0,     0,
       0,  -374,     0,   152,   142,     0,     0,     0,   153,     0,
       0,   140,   141,     0,     0,     0,   150,   151,   688,  -374,
     142,   143,     0,   359,   152,     0,     0,   355,     0,   153,
       0,  -355,     0,     0,     0,   689,   690,   143,     0,   144,
     449,     0,   136,   137,   138,   139,     0,   629,   142,     0,
     691,     0,     0,   145,   692,   144,  -374,  -383,   731,     0,
    -355,  -355,   146,   147,     0,   143,     0,   693,  -355,   145,
       0,     0,     0,  -355,     0,     0,     0,  -374,   146,   147,
     140,   141,     0,   144,   613,     0,   136,   137,   138,   139,
       0,     0,     0,     0,   694,     0,     0,   145,     0,     0,
       0,     0,     0,   695,     0,  -383,   146,   147,     0,     0,
       0,     0,   149,     0,     0,     0,     0,   142,     0,     0,
       0,     0,     0,  -383,   140,   141,     0,     0,   149,     0,
       0,     0,     0,     0,   143,     0,     0,     0,   732,     0,
       0,   150,   151,     0,     0,     0,     0,     0,     0,   152,
       0,     0,   144,     0,   153,     0,   149,   150,   151,     0,
    -383,   142,     0,   302,   733,   152,   145,     0,     0,     0,
     153,     0,     0,     0,     0,   146,   147,  -374,   143,  -374,
    -254,  -383,   304,     0,     0,   150,   151,     0,     0,     0,
       0,     0,     0,   152,     0,     0,   144,   622,   153,   136,
     137,   138,   139,   679,     0,   136,   137,   138,   139,     0,
     145,     0,     0,     0,     0,     0,     0,     0,     0,   146,
     147,     0,     0,     0,   806,   149,   136,   137,   138,   139,
    -383,     0,     0,     0,  -383,  -383,     0,   140,   141,     0,
       0,     0,     0,   140,   141,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   150,   151,  -383,     0,     0,     0,
    -383,     0,   152,     0,   140,   141,     0,   153,     0,   149,
       0,     0,     0,     0,   142,     0,  -383,   731,     0,     0,
     142,  -383,     0,  -383,  -383,     0,     0,     0,     0,     0,
       0,   143,     0,     0,     0,     0,     0,   143,   150,   151,
       0,   142,     0,  -383,     0,     0,   152,     0,     0,   144,
       0,   153,     0,     0,     0,   144,     0,     0,   143,     0,
       0,     0,   913,   145,   136,   137,   138,   139,     0,   145,
    -383,     0,   146,   147,     0,     0,   144,     0,   146,   147,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     145,   291,     0,   136,   137,   138,   139,   732,     0,   146,
     147,     0,   140,   141,     0,     0,  -231,   884,     0,     0,
       0,  -383,     0,  1011,     0,   136,   137,   138,   139,  -383,
       0,     0,   149,   733,     0,     0,     0,     0,   149,  -383,
       0,     0,   141,  -231,  -383,     0,     0,     0,     0,   142,
    -383,     0,     0,     0,     0,     0,     0,     0,     0,   149,
       0,   150,   151,   140,   141,  -383,   143,   150,   151,   152,
    -231,     0,  -371,  1024,   153,   152,     0,  -383,   142,  -383,
     153,  -371,     0,     0,   144,     0,  -383,     0,   150,   151,
       0,     0,     0,     0,     0,   143,   152,     0,   145,     0,
     142,   153,     0,     0,     0,     0,     0,   146,   147,     0,
       0,  -231,  -371,   293,     0,     0,  1025,   143,     0,  -231,
    -371,     0,     0,     0,     0,     0,     0,   145,     0,  -231,
       0,     0,     0,     0,  -231,   144,   146,   147,  -371,     0,
     885,     0,  -371,     0,  -240,  1031,  -371,     0,     0,   145,
    -383,     0,  -383,  -383,     0,  -231,     0,   149,   146,   147,
       0,     0,     0,  -215,   817,     0,     0,  -231,     0,  -231,
       0,  -240,     0,     0,     0,  -371,  -231,     0,     0,     0,
       0,     0,     0,     0,     0,     0,   150,   151,     0,     0,
     818,     0,     0,     0,   152,     0,  -371,     0,  -240,   153,
       0,     0,     0,     0,     0,  -214,   893,     0,   149,     0,
       0,     0,  -365,   385,     0,   150,   151,   819,     0,     0,
       0,  -365,     0,   152,     0,     0,     0,     0,   153,     0,
       0,     0,   818,     0,     0,     0,     0,   150,   151,  -240,
    -231,     0,  -231,  -231,     0,   152,     0,  -240,     0,     0,
     153,     0,  -365,  -371,     0,     0,     0,  -240,   820,   819,
    -365,     0,  -240,     0,     0,     0,  -215,     0,     0,     0,
       0,     0,     0,     0,     0,  -365,   821,     0,  -365,     0,
       0,   822,  -365,  -240,     0,     0,  -365,     0,   386,     0,
       0,     0,     0,     0,     0,  -240,  -371,  -240,  -371,   585,
     820,     0,   823,     0,  1032,     0,     0,     0,  -214,     0,
       0,     0,     0,     0,   824,  -365,   825,     0,   821,     0,
       0,     0,     0,   822,     0,  -360,   719,     0,     0,     0,
       0,     0,     0,     0,  -360,     0,  -365,  -365,   385,     0,
       0,     0,     0,     0,   894,     0,  -365,     0,     0,     0,
       0,     0,     0,     0,     0,     0,   824,     0,   825,     0,
       0,     0,     0,     0,     0,  -360,     0,     0,  -240,     0,
    -240,  -240,     0,  -360,     0,     0,     0,  -365,     0,     0,
       0,     0,     0,     0,     0,  -365,     0,  -215,  -360,  -215,
    -215,  -360,     0,  -365,     0,  -360,     0,  -368,   871,  -360,
    -365,  -360,     0,  -365,     0,     0,  -368,  -365,  -371,  1024,
     720,  -365,     0,   386,  -365,     0,     0,  -371,     0,     0,
       0,     0,     0,     0,  -312,   933,     0,     0,  -360,  -214,
       0,  -214,  -214,  -312,     0,     0,  -365,  -368,  -365,     0,
    -365,     0,     0,     0,     0,  -368,     0,     0,  -371,  -360,
       0,     0,  1025,     0,     0,     0,  -371,     0,     0,     0,
     872,  -365,     0,  -368,  -312,     0,     0,  -368,  -311,   358,
       0,  -368,  -312,     0,  -371,     0,     0,   353,  -371,     0,
       0,     0,  -371,     0,     0,     0,     0,     0,     0,     0,
    -312,     0,     0,     0,  -312,     0,     0,     0,  -312,     0,
    -368,     0,     0,     0,     0,     0,  -360,     0,   354,     0,
       0,  -371,     0,     0,     0,     0,  -311,     0,  -365,     0,
       0,  -368,     0,     0,     0,     0,     0,  -312,     0,     0,
       0,     0,  -371,     0,  -311,     0,     0,     0,   359,     0,
    -583,   339,   355,     0,     0,     0,     0,     2,  -312,  -360,
       0,  -360,     0,     0,     0,     3,     4,     0,     0,     1,
       0,  -365,     5,  -365,     0,     2,     6,     0,     0,     0,
       0,  -311,     7,     3,     4,     8,     9,     0,  -368,     0,
       5,     0,     0,     0,     6,    10,    11,     0,     0,  -371,
       7,  -563,  -311,     8,     9,     0,    12,     0,     0,    13,
       0,     0,     0,    10,    11,   934,     0,     0,     0,  -563,
       0,     0,     0,     0,    12,     0,     0,    13,     0,     0,
       0,  -368,    14,  -368,     0,     0,     0,     0,     0,     0,
       0,     0,  -371,     0,  -371,     0,     0,    15,     0,     0,
      14,     0,     0,    16,     0,     0,     0,     0,  -312,    17,
    -312,     0,     0,     0,     0,    15,     0,     0,     0,     0,
       0,    16,     0,     0,     0,     0,     0,    17,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,    18,
      19,     0,  -311,     0,  -311,     0,    20,    21,     0,     0,
       0,    22,     0,     0,     0,     0,     0,    18,    19,     0,
       0,     0,     0,     0,    20,    21,     0,     0,     0,    22,
       0,     0,    23,    24,   339,     0,     0,     0,    25,    26,
       2,     0,     0,     0,    27,   305,     0,     0,     3,     4,
      23,    24,     0,     0,     0,     5,    25,    26,     0,     6,
       0,     0,    27,     0,     0,     7,     0,     0,     8,     9,
       0,     0,     0,  -563,     0,   306,     0,     0,    10,    11,
       0,     0,     0,     0,  -563,     0,     0,     0,     0,    12,
       0,  -563,    13,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,   306,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,    14,     0,     0,     0,     0,
     307,     0,     0,     0,     0,     0,     0,     0,     0,     0,
      15,   306,     0,     0,     0,     0,    16,     0,     0,     0,
       0,   308,    17,     0,     0,     0,     0,     0,   307,   309,
     310,     0,     0,     0,     0,     0,   311,   312,     0,     0,
       0,     0,   592,     0,     0,     0,     0,     0,     0,   448,
       0,     0,     0,   306,     0,     0,   307,     0,   310,     0,
       0,     0,    18,    19,   311,   312,     0,     0,     0,    20,
      21,     0,     0,     0,    22,     0,     0,   448,     0,     0,
       0,     0,     0,     0,     0,     0,   310,     0,     0,     0,
       0,     0,   311,   312,     0,    23,    24,     0,  -585,     0,
       0,    25,    26,   313,   314,   315,     0,    27,     0,     0,
       0,     0,   316,   317,   318,   319,   320,     0,     0,   321,
     322,     0,   323,   324,   325,   326,   327,   328,   310,   329,
       0,   313,   314,   315,   311,  -585,  -563,     0,     0,     0,
     316,   317,   318,   319,   320,     0,     0,   321,   322,     0,
     323,   324,   325,   326,   327,   328,     0,   329,     0,   313,
     314,   315,     0,     0,     0,     0,     0,     0,   316,   317,
     318,   319,   320,     0,     0,   321,   322,     0,   323,   324,
     325,   326,   327,   328,     0,   329,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,  -585,  -585,  -585,     0,     0,     0,     0,     0,     0,
    -585,  -585,  -585,   319,   320,     0,     0,   321,   322,     0,
     323,   324,   325,   326,   327,   328,     0,   329
};

static const yytype_int16 yycheck[] =
{
      23,   135,   135,   226,   385,     1,    56,   241,     1,   364,
     144,   220,   393,   389,   608,     1,   150,     1,   117,   586,
     124,     1,   731,   839,     1,    56,     1,   182,     1,   184,
       1,     0,     1,     1,     4,     1,    86,     1,   391,    18,
       1,     1,     1,     1,   135,    24,   106,    26,     1,   358,
       1,     1,   639,   391,     1,   720,   998,     1,     0,     1,
     135,     1,     4,     4,    92,   125,  1005,     1,     0,     1,
       1,     0,     1,     1,     1,   749,   952,   135,     1,     1,
     135,     0,     1,   295,     1,     4,   223,    49,   225,    56,
      26,     0,     1,   121,     1,     0,     1,   199,    51,   254,
     360,     1,   152,   449,    57,   135,     0,     1,     1,     0,
       1,   487,   135,     0,     1,     1,   135,     4,     4,   142,
      51,     0,     1,   200,   201,   148,     1,   352,     1,   152,
     199,     4,   201,   358,   209,  1077,     4,   396,     0,     1,
     135,   135,   104,   817,   102,   124,  1085,   246,   108,   253,
     384,   201,   110,   287,   287,     1,  1098,   291,   291,   293,
     251,   252,  1038,   516,   224,   299,   299,   198,   377,    76,
      89,   305,     1,   307,   883,     4,   245,   311,   312,   313,
     314,   315,   316,   317,   318,   319,   320,   321,   322,   323,
     324,   325,   326,   327,   328,   504,   287,   299,   103,   192,
     291,   180,   511,   161,   869,     0,     1,   186,   299,   135,
       0,     1,   287,   551,   426,   181,   291,     0,     1,   124,
     135,   251,   252,   192,   299,     0,     1,     1,   815,   287,
       4,   198,   287,   291,   135,   285,   291,   831,     1,   585,
     834,   299,   502,   118,   299,   336,     1,   126,     1,   595,
     631,     4,   464,   223,   356,  1071,   965,   287,   360,   142,
     192,   291,   241,   192,   287,   288,   421,   613,   287,   299,
     223,   329,   291,   364,   297,   216,   299,    51,   171,   302,
     299,   304,     1,   135,   226,   497,    76,   356,    51,   364,
     348,   360,   287,   287,   553,   202,   291,   291,   389,   190,
     191,   192,   193,   870,   299,   299,   364,   226,   407,   364,
     619,   190,   135,   103,   418,   449,   449,   226,   409,   657,
     103,   226,   227,   223,   303,   559,    81,   429,   462,   538,
     192,   224,   226,   679,   364,   226,   405,   223,   252,   226,
     721,   124,   105,   339,   202,   364,   339,   226,   223,   704,
     223,   409,   107,   339,   135,   339,   711,   135,   449,   339,
     108,   287,   339,   386,   339,   291,   339,   743,   339,   364,
     339,   339,   287,   299,   449,   339,   291,   223,   339,   409,
     339,   377,   594,   102,   299,   557,   287,   216,   339,   339,
     291,   449,   339,   377,   449,   339,   487,   447,   299,   339,
     502,   613,   377,   970,   971,   339,   289,   339,   377,     1,
     339,   339,   339,     4,   464,   190,   339,   339,    19,   449,
     443,   444,   339,   556,     4,     1,   449,   485,     1,   784,
     449,   226,   798,   502,   187,   287,   226,   227,    85,   291,
       0,     1,   161,   226,   494,   377,   521,   299,   377,   223,
    1017,   226,    53,    85,   449,   449,     1,   205,   592,    51,
     223,   595,   595,     1,   287,    57,     4,   639,   291,   224,
       1,   135,   227,     4,   453,    51,   299,   339,    51,   613,
     613,     1,   135,     3,    73,     5,     6,   510,   622,   622,
     513,   514,   664,   595,   352,   409,    34,   852,   128,    90,
     358,  1095,     0,     1,   595,   204,   287,   622,     1,   287,
     291,     4,   101,   291,     1,   377,    76,     4,   299,   603,
     595,   299,   613,   449,   223,   375,   118,   550,   661,   105,
     526,   622,   125,   842,   449,     1,    81,   595,   613,   568,
     595,   632,   538,   103,   594,   679,   679,   622,   449,   512,
      48,   574,   575,   576,   538,   613,     1,   632,   613,     4,
     926,   106,   107,   538,   622,   595,   947,   622,    66,   538,
     135,    73,   595,   162,   632,    95,   595,   632,    95,   751,
     125,     1,   963,   613,     4,    51,   135,     1,   679,    34,
     613,   221,   622,   902,   613,     1,   113,   449,     4,   622,
     595,   595,   632,   622,   679,   103,   538,     1,   146,   538,
       4,   135,   128,   632,   729,   146,   136,   137,   613,   613,
     106,   679,   706,   287,   679,  1006,   449,   622,   622,   704,
       1,   223,   765,     4,   287,   299,   711,   632,   291,   125,
     636,   135,   492,   672,     0,     1,   299,   223,   644,   679,
     223,   106,   743,     1,   677,  1005,   679,   620,   203,     0,
     679,   636,     1,   626,   526,     4,   226,   227,   449,   595,
     125,   449,   806,   806,   113,   114,   538,    89,   216,   224,
     595,   126,   227,    56,   679,   679,   995,   613,   102,     0,
       1,   806,    48,   784,   595,     1,   622,   184,   613,    85,
       0,     1,   786,   219,   224,   221,   729,   622,   228,   784,
      66,     1,   613,   736,   737,   806,   939,   929,     0,     1,
     932,   622,   287,   216,     1,     4,   784,   349,   226,   784,
      43,   806,   118,  1114,   299,   623,   225,    48,   287,   951,
       0,     1,  1045,   595,   767,     0,     1,   103,   806,   120,
     299,   806,   146,   679,   784,    66,  1106,   223,     1,    70,
      73,   613,     1,   287,   679,   784,    48,   187,   124,   224,
     622,   216,   595,   669,   636,   299,   806,   852,   679,   913,
     913,   120,   644,   806,    66,   449,    63,   806,    70,   784,
     613,  1005,   103,   287,   202,   979,   449,  1100,   237,   622,
     204,   423,     1,   103,     3,   299,     5,     6,    51,   106,
     216,   806,   806,   124,   595,   223,    76,   595,     1,   869,
       3,   103,   913,   227,   926,   173,   959,   679,   125,   177,
     178,   854,   613,   123,   124,   613,   223,   223,   913,   727,
    1054,   622,   106,   103,   622,   109,  1030,    85,   103,   155,
     156,   157,   158,   159,   106,   913,   679,    73,   913,     1,
     103,   125,     4,   102,   998,   998,   889,   106,   224,   892,
     226,  1085,  1005,   125,   857,   771,   224,  1011,  1011,     1,
     806,   194,    64,   913,   449,   868,   125,  1020,  1072,     1,
     913,   806,     4,   170,   913,   106,    95,   174,   679,     1,
     449,   679,   179,   161,     6,   806,     1,   998,     3,   162,
       5,     6,     1,   224,   125,   226,   712,   713,   913,   913,
    1011,  1054,    34,   998,  1057,   449,   226,   224,    70,     1,
     115,   595,     4,     1,   957,   918,  1011,   136,   137,   922,
     998,   964,   595,   998,   226,   998,   999,    36,    70,   613,
       0,     1,  1085,  1011,   806,   449,  1011,    46,   622,     9,
     613,    48,    51,   986,  1098,  1098,   226,    56,   998,   622,
     993,   226,   224,  1106,   997,   998,   999,   640,   641,   998,
     223,  1011,   106,   806,     0,     1,    54,   913,  1011,     1,
      40,   106,  1011,     1,   109,   118,    64,   100,   913,  1022,
      95,   125,  1025,   998,   998,  1015,  1016,  1098,   227,   913,
     125,  1021,   913,   224,   103,   679,  1011,  1011,   106,   106,
     109,   684,   225,  1098,    74,   806,   679,   169,   806,   228,
     595,   173,    48,  1056,   146,   177,   178,   125,   125,    51,
    1098,   136,   137,  1098,   222,    57,   595,   126,   613,   227,
      66,   173,  1062,   103,  1077,   177,   178,   622,     3,     4,
     964,   913,     7,     1,   613,    81,     4,   156,  1098,   225,
       1,   595,   998,   622,    19,  1098,   223,   223,     9,  1098,
      83,   221,   224,   998,   172,  1011,   223,   103,   176,   613,
     913,   107,    89,    88,   162,   163,  1011,   998,   622,   102,
     224,   595,   224,  1098,  1098,   227,   109,  1011,   124,    40,
    1011,   214,   215,     1,   679,     3,   219,     4,   221,   613,
       0,     1,   130,   131,   132,   133,   134,   135,   622,     1,
     679,   113,   913,   228,   223,   913,     1,    84,     1,   820,
      41,     4,   806,    74,    89,     1,   998,     3,     4,     5,
       6,     1,   223,   806,     4,   679,   223,   173,   224,  1011,
     105,   177,   178,   108,    36,    21,   111,   223,    48,   224,
     115,    36,  1098,   224,    46,   998,   226,     0,     1,    51,
      36,    46,   119,  1098,    56,   679,    66,   203,  1011,   115,
      70,    56,    99,    83,   106,  1060,  1061,  1098,     1,   106,
     224,  1066,   106,   884,     0,     1,   118,   888,   224,   227,
     226,   227,   102,   125,   118,     0,     1,   998,   125,   109,
     998,   125,   226,   103,     9,    48,    21,    22,  1093,    41,
    1011,   103,    27,  1011,     1,    99,   204,   109,   225,     0,
       1,   806,   106,    66,   124,   224,  1098,     1,     9,   913,
       4,     1,    48,   198,     4,    40,   937,   806,   224,    44,
     913,   125,     1,    48,    25,     4,     1,    70,   124,     4,
      66,     1,   217,   218,     4,  1098,    85,   102,    63,    40,
     103,    66,   806,    44,   156,    70,    92,    48,   106,    74,
     223,    76,   221,   173,   239,   240,   817,   177,   178,    60,
      85,   124,    63,    70,    65,    66,   827,   103,    95,    70,
      71,    72,   806,    74,    75,    76,     1,  1098,   103,     4,
    1098,   106,   222,    75,    85,    86,   121,   116,   124,    90,
      91,   225,     1,   118,   998,     4,   131,   132,   133,   124,
     125,   124,   103,   118,   224,   998,   226,  1011,   913,   106,
     173,   223,   113,     1,   177,   178,     4,   118,  1011,     1,
     881,   118,     4,   124,   913,   226,   169,    89,   125,   890,
     173,   223,   893,   227,   177,   178,   199,   173,   224,   227,
     203,   177,   178,     1,     1,     4,     4,     4,   173,   913,
     224,   224,   177,   178,   227,   224,   181,   224,   227,   223,
     227,   224,   169,   226,   227,   224,   173,   203,   227,    48,
     177,   178,   173,    84,     4,     1,   177,   178,     4,   913,
     181,   224,   123,     1,   185,   946,   371,   225,   224,     1,
     226,   227,     4,   998,  1098,     0,     1,   222,   126,   224,
     224,   226,   227,   227,     9,  1098,  1011,   224,     1,   998,
     227,     4,    17,   224,    76,    33,   227,   224,    36,   223,
      25,   222,  1011,   224,   224,   226,   227,   227,    46,   224,
       0,     1,   227,   224,   998,    40,   227,   223,    56,    44,
      58,   224,    47,    48,   227,     1,   224,  1011,     4,   227,
     224,     1,   223,   227,   223,    60,     1,    27,    63,     4,
      65,    66,   227,   224,   998,    70,    71,    72,   224,    74,
      75,    76,   227,     4,   154,    25,    81,  1011,    83,   224,
      85,    86,   227,   227,    54,    90,    91,    92,   223,   128,
     227,   223,   124,  1098,    99,     6,     6,   102,   103,     6,
       6,   106,   107,   227,   109,   223,   112,    95,   113,  1098,
      60,   223,     4,   118,   152,    65,   121,   122,   223,   124,
     125,    71,    72,   128,   129,    95,   224,   224,   224,   224,
     224,    71,    71,   103,  1098,    71,    86,   119,   154,   118,
      90,    91,     4,   113,   119,   223,   164,     1,   118,     3,
       4,     5,     6,   115,   124,    90,   161,   224,    12,   227,
      90,     1,   167,   168,  1098,   165,   185,   172,   173,   139,
     555,   176,   177,   178,   227,   119,   181,   216,   217,   218,
     219,   151,   221,   153,   118,    25,   166,    41,    42,   166,
     195,   196,   197,   176,   199,   202,   223,   202,   203,   204,
     205,   206,   207,   208,   106,   227,   211,   212,   223,   214,
     215,   216,   217,   218,   219,   166,   221,   222,   175,   224,
      60,   226,   227,   224,    78,    65,   115,     1,     0,     1,
     172,    71,    72,     1,   124,   713,   913,     9,   186,   809,
     603,    95,   803,    96,   529,    17,    86,   368,    96,   223,
      90,    91,    96,    25,   224,   650,   226,   227,   757,   113,
     833,   948,   647,   117,   992,   740,   817,   377,    40,     1,
     655,  1031,    44,   127,   224,    47,    48,   227,   710,   933,
     506,   839,   136,   137,   952,   979,  1098,  1079,    60,   613,
     719,    63,   871,    65,    66,    27,   719,  1024,    70,    71,
      72,   622,    74,    75,    76,   347,   973,   857,   364,    81,
     586,    83,     1,    85,    86,   431,   117,   191,    90,    91,
      92,    -1,    54,    -1,    -1,    -1,    -1,    99,    -1,    -1,
     102,   103,   186,    -1,   106,   107,    25,   109,    -1,    -1,
      -1,   113,    -1,    -1,    -1,    -1,   118,    -1,    -1,   121,
     122,    -1,   124,   125,    -1,    -1,   128,   129,    -1,    -1,
      -1,   215,   216,    95,    -1,    -1,    -1,    -1,    -1,   223,
      -1,    60,    -1,    -1,   228,    -1,    65,    -1,    -1,    -1,
      -1,   113,    71,    72,    -1,    -1,   118,   227,     1,   161,
       3,     4,     5,     6,    -1,   167,    -1,    86,    -1,    12,
     172,   173,    91,    -1,   176,   177,   178,    -1,    -1,   181,
      -1,    -1,    -1,     0,     1,   800,    -1,    -1,    -1,   151,
      -1,   153,     9,   195,   196,   197,    -1,   199,    41,    42,
     202,   203,   204,   205,   206,   207,   208,    -1,    25,   211,
     212,    -1,   214,   215,   216,   217,   218,   219,    -1,   221,
     222,   836,   224,    40,   226,   227,    -1,    -1,    -1,    -1,
      -1,    48,    -1,     1,    -1,    78,    -1,    -1,    -1,    -1,
      -1,   856,    -1,    60,    -1,     1,    63,    -1,    65,    66,
      -1,     1,    95,    70,    71,    72,    -1,    74,    75,    76,
      -1,    -1,     0,     1,    -1,    -1,    -1,    -1,    36,    86,
     113,     9,    -1,    90,    91,    -1,    -1,    -1,    46,    -1,
      36,    31,    -1,    51,   127,    -1,   103,    25,    56,    -1,
      46,    -1,    -1,   136,   137,    51,   113,    -1,    -1,    -1,
      56,   118,    40,    -1,    54,    -1,    -1,   124,    -1,    -1,
      48,    -1,    -1,    -1,    64,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    60,    73,    -1,    63,    -1,    65,    66,    -1,
      -1,    -1,    70,    71,    72,   103,    74,    75,    76,    -1,
      -1,    -1,    -1,   186,    -1,    -1,    -1,   103,    86,    -1,
      -1,   101,    90,    91,     0,     1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,     9,   181,   103,    -1,    -1,   185,    -1,
      -1,    -1,   215,   216,    -1,   113,    -1,    -1,    -1,    25,
     223,   224,    -1,    -1,    -1,   228,   124,    -1,   156,    -1,
      -1,    -1,    -1,    -1,    40,    -1,    -1,    -1,    -1,    -1,
     156,    -1,    48,    -1,    -1,    -1,   223,   224,    -1,   226,
     227,    -1,   162,   163,    60,    -1,    -1,    63,    -1,    65,
      66,    -1,    -1,    -1,    70,    71,    72,    -1,    74,    75,
      76,    -1,    -1,     0,     1,    -1,    -1,    -1,    -1,    -1,
      86,    -1,     9,   181,    90,    91,    -1,   185,    -1,    -1,
      -1,    -1,     0,     1,    -1,   223,    -1,   103,    -1,    -1,
       1,    -1,     3,     4,     5,     6,    -1,   223,    -1,    -1,
      -1,    -1,   118,    40,    -1,    -1,    24,    44,   124,    27,
      -1,    48,    30,    -1,    -1,    -1,   224,    -1,   226,   227,
      38,    -1,    -1,    -1,     0,     1,    63,    -1,    -1,    66,
      41,    42,    -1,    70,    -1,    -1,    54,    74,    -1,    76,
      -1,    -1,    -1,    -1,    62,    -1,    -1,    -1,    85,    -1,
      -1,    27,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    79,    80,    -1,    -1,   181,   103,    78,    -1,   106,
      -1,    -1,    48,    -1,    -1,    -1,    94,    95,    54,     1,
      98,   118,     4,    -1,    95,   103,    -1,   124,   125,    -1,
      66,    -1,    -1,   111,    -1,   113,    -1,    -1,    -1,    -1,
     118,    -1,   113,    25,    -1,    81,    -1,    -1,   224,    -1,
     226,   227,    -1,    -1,    -1,    -1,   127,    -1,    -1,    95,
     138,   139,    -1,    -1,    -1,   136,   137,   103,    -1,   147,
      -1,   107,    -1,   151,    -1,   153,   173,   113,    60,    -1,
     177,   178,   118,    65,   181,    -1,    -1,    -1,   124,    71,
      72,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   139,    86,    -1,    -1,    -1,    90,    91,
       0,     1,    -1,    -1,    -1,   151,    -1,   153,    -1,     9,
      -1,    -1,    -1,    -1,   160,   222,    -1,   224,    -1,   226,
     227,    -1,    -1,    -1,    -1,    25,    -1,   173,    -1,    -1,
      -1,   177,   178,    -1,   215,   216,   224,    -1,   226,   227,
      40,    -1,   223,    -1,    -1,    -1,    -1,   228,    48,    -1,
      -1,    -1,    -1,   199,    -1,    -1,    -1,   203,    -1,    -1,
      60,    -1,    -1,    63,    -1,    65,    66,    -1,     0,     1,
      70,    71,    72,    -1,    74,    75,    76,     9,   224,    -1,
     226,   227,    -1,    -1,    -1,    -1,    86,    -1,    -1,    -1,
      90,    91,    -1,    25,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   103,    -1,    -1,    -1,    -1,    40,    -1,
      -1,    -1,     0,     1,    -1,    -1,    48,    -1,    -1,    -1,
      -1,     9,    -1,    -1,   124,    -1,    -1,    -1,    60,    -1,
      -1,    63,    -1,    65,    66,    -1,    -1,    25,    70,    71,
      72,    -1,    74,    75,    76,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    40,    -1,    86,    -1,    -1,    -1,    90,    91,
      48,    -1,    -1,    -1,    -1,     1,    -1,     3,     4,     5,
       6,   103,    60,    -1,    -1,    63,    -1,    65,    66,    -1,
      -1,   181,    70,    71,    72,    -1,    74,    -1,    76,    -1,
      -1,    -1,   124,    -1,    -1,     0,     1,    -1,    86,    -1,
      -1,    47,    90,    91,     9,    41,    42,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   103,    -1,    -1,    -1,    -1,
      25,    -1,    -1,    -1,   224,    -1,   226,   227,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    40,   124,    -1,    -1,    -1,
      -1,    -1,    78,    48,    -1,    -1,    -1,    -1,     1,   181,
       3,     4,     5,     6,    -1,    60,    -1,    -1,    63,    95,
      65,    66,    -1,    -1,    17,    70,    71,    72,    -1,    74,
       1,    76,     3,     4,     5,     6,   122,   113,    -1,    -1,
      -1,    86,   128,    -1,    -1,    90,    91,    -1,    41,    42,
      -1,   127,   224,   181,   226,   227,    -1,    -1,   103,    -1,
     136,   137,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      41,    42,    -1,    -1,    -1,    -1,    -1,    -1,     1,   124,
       3,     4,     5,     6,    -1,    78,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   170,    -1,   224,    -1,   226,   227,
      -1,    -1,    95,    -1,   180,    -1,    -1,    78,    -1,    -1,
     186,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    41,    42,
     113,   207,   208,    -1,    95,   211,   212,    -1,   214,   215,
     216,   217,   218,   219,   127,   221,   181,    -1,    -1,   215,
     216,    -1,   113,   136,   137,    -1,    -1,   223,    -1,    -1,
      -1,    -1,   228,    -1,    -1,    78,   127,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   136,   137,    -1,    -1,    -1,
      -1,     1,    95,     3,     4,     5,     6,   170,    -1,   224,
      -1,   226,   227,    -1,    -1,    -1,    -1,   180,    -1,    -1,
     113,    -1,     1,   186,     3,     4,     5,     6,    -1,   170,
      -1,    -1,    -1,    -1,   127,    -1,    -1,    -1,    -1,   180,
      -1,    41,    42,   136,   137,   186,    -1,    -1,    -1,    -1,
      -1,    -1,   215,   216,    -1,    -1,    -1,    -1,    -1,    -1,
     223,    -1,    41,    42,    -1,   228,     1,    -1,     3,     4,
       5,     6,    51,    -1,   215,   216,    -1,    12,    78,    -1,
      -1,    -1,   223,    -1,    -1,    -1,    -1,   228,    -1,    -1,
      -1,   184,    -1,   186,    -1,    95,    -1,    -1,    -1,    78,
      -1,    -1,   102,    -1,    -1,    -1,    41,    42,    -1,    -1,
      -1,    -1,    -1,   113,    -1,    -1,    95,    -1,    -1,    -1,
      -1,    -1,   215,   216,    -1,    -1,    -1,   127,    -1,    -1,
     223,    -1,    -1,    -1,   113,   228,   136,   137,    -1,    -1,
      -1,    -1,    -1,    78,    -1,    -1,    -1,     1,   127,     3,
       4,     5,     6,    -1,    -1,    -1,    -1,   136,   137,    -1,
      95,    -1,    -1,     1,    -1,     3,     4,     5,     6,    -1,
      -1,    -1,    -1,     0,     1,    -1,    -1,     1,   113,    -1,
      -1,    -1,     9,    -1,    -1,    -1,   186,    41,    42,    -1,
      -1,     1,   127,     3,     4,     5,     6,    51,    -1,    -1,
      24,   136,   137,    41,    42,    -1,    30,   186,    -1,    -1,
      -1,    -1,    -1,    40,    38,   215,   216,    -1,    -1,    -1,
      -1,    48,    -1,   223,    78,    -1,    -1,    -1,   228,    -1,
      -1,    41,    42,    -1,    -1,    -1,   215,   216,    62,    66,
      78,    95,    -1,    70,   223,    -1,    -1,    74,    -1,   228,
      -1,   186,    -1,    -1,    -1,    79,    80,    95,    -1,   113,
       1,    -1,     3,     4,     5,     6,    -1,   105,    78,    -1,
      94,    -1,    -1,   127,    98,   113,   103,     0,     1,    -1,
     215,   216,   136,   137,    -1,    95,    -1,   111,   223,   127,
      -1,    -1,    -1,   228,    -1,    -1,    -1,   124,   136,   137,
      41,    42,    -1,   113,     1,    -1,     3,     4,     5,     6,
      -1,    -1,    -1,    -1,   138,    -1,    -1,   127,    -1,    -1,
      -1,    -1,    -1,   147,    -1,    48,   136,   137,    -1,    -1,
      -1,    -1,   186,    -1,    -1,    -1,    -1,    78,    -1,    -1,
      -1,    -1,    -1,    66,    41,    42,    -1,    -1,   186,    -1,
      -1,    -1,    -1,    -1,    95,    -1,    -1,    -1,    81,    -1,
      -1,   215,   216,    -1,    -1,    -1,    -1,    -1,    -1,   223,
      -1,    -1,   113,    -1,   228,    -1,   186,   215,   216,    -1,
     103,    78,    -1,   106,   107,   223,   127,    -1,    -1,    -1,
     228,    -1,    -1,    -1,    -1,   136,   137,   224,    95,   226,
     224,   124,   125,    -1,    -1,   215,   216,    -1,    -1,    -1,
      -1,    -1,    -1,   223,    -1,    -1,   113,     1,   228,     3,
       4,     5,     6,     1,    -1,     3,     4,     5,     6,    -1,
     127,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   136,
     137,    -1,    -1,    -1,     1,   186,     3,     4,     5,     6,
     173,    -1,    -1,    -1,   177,   178,    -1,    41,    42,    -1,
      -1,    -1,    -1,    41,    42,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   215,   216,   199,    -1,    -1,    -1,
     203,    -1,   223,    -1,    41,    42,    -1,   228,    -1,   186,
      -1,    -1,    -1,    -1,    78,    -1,     0,     1,    -1,    -1,
      78,   224,    -1,   226,   227,    -1,    -1,    -1,    -1,    -1,
      -1,    95,    -1,    -1,    -1,    -1,    -1,    95,   215,   216,
      -1,    78,    -1,    27,    -1,    -1,   223,    -1,    -1,   113,
      -1,   228,    -1,    -1,    -1,   113,    -1,    -1,    95,    -1,
      -1,    -1,     1,   127,     3,     4,     5,     6,    -1,   127,
      54,    -1,   136,   137,    -1,    -1,   113,    -1,   136,   137,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     127,     1,    -1,     3,     4,     5,     6,    81,    -1,   136,
     137,    -1,    41,    42,    -1,    -1,     0,     1,    -1,    -1,
      -1,    95,    -1,     1,    -1,     3,     4,     5,     6,   103,
      -1,    -1,   186,   107,    -1,    -1,    -1,    -1,   186,   113,
      -1,    -1,    42,    27,   118,    -1,    -1,    -1,    -1,    78,
     124,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   186,
      -1,   215,   216,    41,    42,   139,    95,   215,   216,   223,
      54,    -1,     0,     1,   228,   223,    -1,   151,    78,   153,
     228,     9,    -1,    -1,   113,    -1,   160,    -1,   215,   216,
      -1,    -1,    -1,    -1,    -1,    95,   223,    -1,   127,    -1,
      78,   228,    -1,    -1,    -1,    -1,    -1,   136,   137,    -1,
      -1,    95,    40,   113,    -1,    -1,    44,    95,    -1,   103,
      48,    -1,    -1,    -1,    -1,    -1,    -1,   127,    -1,   113,
      -1,    -1,    -1,    -1,   118,   113,   136,   137,    66,    -1,
     124,    -1,    70,    -1,     0,     1,    74,    -1,    -1,   127,
     224,    -1,   226,   227,    -1,   139,    -1,   186,   136,   137,
      -1,    -1,    -1,     0,     1,    -1,    -1,   151,    -1,   153,
      -1,    27,    -1,    -1,    -1,   103,   160,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   215,   216,    -1,    -1,
      27,    -1,    -1,    -1,   223,    -1,   124,    -1,    54,   228,
      -1,    -1,    -1,    -1,    -1,     0,     1,    -1,   186,    -1,
      -1,    -1,     0,     1,    -1,   215,   216,    54,    -1,    -1,
      -1,     9,    -1,   223,    -1,    -1,    -1,    -1,   228,    -1,
      -1,    -1,    27,    -1,    -1,    -1,    -1,   215,   216,    95,
     224,    -1,   226,   227,    -1,   223,    -1,   103,    -1,    -1,
     228,    -1,    40,   181,    -1,    -1,    -1,   113,    95,    54,
      48,    -1,   118,    -1,    -1,    -1,   103,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    63,   113,    -1,    66,    -1,
      -1,   118,    70,   139,    -1,    -1,    74,    -1,    76,    -1,
      -1,    -1,    -1,    -1,    -1,   151,   224,   153,   226,   227,
      95,    -1,   139,    -1,   160,    -1,    -1,    -1,   103,    -1,
      -1,    -1,    -1,    -1,   151,   103,   153,    -1,   113,    -1,
      -1,    -1,    -1,   118,    -1,     0,     1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,     9,    -1,   124,     0,     1,    -1,
      -1,    -1,    -1,    -1,   139,    -1,     9,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   151,    -1,   153,    -1,
      -1,    -1,    -1,    -1,    -1,    40,    -1,    -1,   224,    -1,
     226,   227,    -1,    48,    -1,    -1,    -1,    40,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    48,    -1,   224,    63,   226,
     227,    66,    -1,   181,    -1,    70,    -1,     0,     1,    74,
      63,    76,    -1,    66,    -1,    -1,     9,    70,     0,     1,
      85,    74,    -1,    76,   202,    -1,    -1,     9,    -1,    -1,
      -1,    -1,    -1,    -1,     0,     1,    -1,    -1,   103,   224,
      -1,   226,   227,     9,    -1,    -1,   224,    40,   226,    -1,
     103,    -1,    -1,    -1,    -1,    48,    -1,    -1,    40,   124,
      -1,    -1,    44,    -1,    -1,    -1,    48,    -1,    -1,    -1,
      63,   124,    -1,    66,    40,    -1,    -1,    70,     0,     1,
      -1,    74,    48,    -1,    66,    -1,    -1,     9,    70,    -1,
      -1,    -1,    74,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      66,    -1,    -1,    -1,    70,    -1,    -1,    -1,    74,    -1,
     103,    -1,    -1,    -1,    -1,    -1,   181,    -1,    40,    -1,
      -1,   103,    -1,    -1,    -1,    -1,    48,    -1,   181,    -1,
      -1,   124,    -1,    -1,    -1,    -1,    -1,   103,    -1,    -1,
      -1,    -1,   124,    -1,    66,    -1,    -1,    -1,    70,    -1,
       0,     1,    74,    -1,    -1,    -1,    -1,     7,   124,   224,
      -1,   226,    -1,    -1,    -1,    15,    16,    -1,    -1,     1,
      -1,   224,    22,   226,    -1,     7,    26,    -1,    -1,    -1,
      -1,   103,    32,    15,    16,    35,    36,    -1,   181,    -1,
      22,    -1,    -1,    -1,    26,    45,    46,    -1,    -1,   181,
      32,    51,   124,    35,    36,    -1,    56,    -1,    -1,    59,
      -1,    -1,    -1,    45,    46,   181,    -1,    -1,    -1,    51,
      -1,    -1,    -1,    -1,    56,    -1,    -1,    59,    -1,    -1,
      -1,   224,    82,   226,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   224,    -1,   226,    -1,    -1,    97,    -1,    -1,
      82,    -1,    -1,   103,    -1,    -1,    -1,    -1,   224,   109,
     226,    -1,    -1,    -1,    -1,    97,    -1,    -1,    -1,    -1,
      -1,   103,    -1,    -1,    -1,    -1,    -1,   109,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   149,
     150,    -1,   224,    -1,   226,    -1,   156,   157,    -1,    -1,
      -1,   161,    -1,    -1,    -1,    -1,    -1,   149,   150,    -1,
      -1,    -1,    -1,    -1,   156,   157,    -1,    -1,    -1,   161,
      -1,    -1,   182,   183,     1,    -1,    -1,    -1,   188,   189,
       7,    -1,    -1,    -1,   194,    17,    -1,    -1,    15,    16,
     182,   183,    -1,    -1,    -1,    22,   188,   189,    -1,    26,
      -1,    -1,   194,    -1,    -1,    32,    -1,    -1,    35,    36,
      -1,    -1,    -1,   223,    -1,    47,    -1,    -1,    45,    46,
      -1,    -1,    -1,    -1,    51,    -1,    -1,    -1,    -1,    56,
      -1,   223,    59,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    47,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    82,    -1,    -1,    -1,    -1,
      92,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      97,    47,    -1,    -1,    -1,    -1,   103,    -1,    -1,    -1,
      -1,   113,   109,    -1,    -1,    -1,    -1,    -1,    92,   121,
     122,    -1,    -1,    -1,    -1,    -1,   128,   129,    -1,    -1,
      -1,    -1,   106,    -1,    -1,    -1,    -1,    -1,    -1,   113,
      -1,    -1,    -1,    47,    -1,    -1,    92,    -1,   122,    -1,
      -1,    -1,   149,   150,   128,   129,    -1,    -1,    -1,   156,
     157,    -1,    -1,    -1,   161,    -1,    -1,   113,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   122,    -1,    -1,    -1,
      -1,    -1,   128,   129,    -1,   182,   183,    -1,    92,    -1,
      -1,   188,   189,   195,   196,   197,    -1,   194,    -1,    -1,
      -1,    -1,   204,   205,   206,   207,   208,    -1,    -1,   211,
     212,    -1,   214,   215,   216,   217,   218,   219,   122,   221,
      -1,   195,   196,   197,   128,   129,   223,    -1,    -1,    -1,
     204,   205,   206,   207,   208,    -1,    -1,   211,   212,    -1,
     214,   215,   216,   217,   218,   219,    -1,   221,    -1,   195,
     196,   197,    -1,    -1,    -1,    -1,    -1,    -1,   204,   205,
     206,   207,   208,    -1,    -1,   211,   212,    -1,   214,   215,
     216,   217,   218,   219,    -1,   221,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   195,   196,   197,    -1,    -1,    -1,    -1,    -1,    -1,
     204,   205,   206,   207,   208,    -1,    -1,   211,   212,    -1,
     214,   215,   216,   217,   218,   219,    -1,   221
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     1,     7,    15,    16,    22,    26,    32,    35,    36,
      45,    46,    56,    59,    82,    97,   103,   109,   149,   150,
     156,   157,   161,   182,   183,   188,   189,   194,   230,   231,
     232,   233,   234,   236,   237,   238,   239,   240,   245,   246,
     249,   251,   252,   266,   268,   269,   272,   273,   275,   299,
     301,   302,   303,   305,   307,   310,   385,   386,   230,   231,
     232,   233,   234,   236,   237,   238,   239,   240,   245,   246,
     249,   251,   252,   266,   268,   269,   272,   273,   275,   299,
     301,   302,   303,   305,   307,   310,   385,   386,    26,     1,
       4,   382,   382,     4,     4,   382,     1,    31,    54,    73,
     101,   163,   276,   278,   279,    85,    85,   125,     1,   381,
     382,    73,    73,   101,   162,    19,    53,     1,     4,   387,
     388,     1,   190,   247,     1,     4,   241,   243,   244,   382,
     247,   191,   192,   193,   247,     1,     3,     4,     5,     6,
      41,    42,    78,    95,   113,   127,   136,   137,   184,   186,
     215,   216,   223,   228,   347,   348,   349,   350,   351,   352,
     353,   354,   355,   357,   358,   359,   362,   364,   365,   366,
     367,   368,   369,   370,   371,   372,   373,   374,     1,     4,
     184,   243,     1,     4,   187,   235,     1,   243,   250,   247,
       0,     1,   226,   390,     1,   103,   263,   263,    89,     1,
      51,   223,   311,   313,   317,    56,     4,   382,   225,   223,
      85,   276,   278,   279,    73,     1,   120,   289,   289,    64,
     161,   162,   382,     1,   108,   270,     1,   155,   156,   157,
     158,   159,   296,   381,   382,   115,   382,     1,   120,   300,
     300,   300,   382,   387,   388,   118,   227,   247,   241,   243,
     244,   204,   223,   225,   126,   248,   247,   247,   247,   347,
     348,   349,   350,   351,   352,   353,   354,   355,   357,   358,
     359,   362,   364,   365,   366,   367,   368,   369,   370,   371,
     372,   373,   374,   223,   225,   223,   223,     1,   102,   347,
     356,     1,    41,   113,   348,   221,   347,   223,   348,     1,
     313,   347,   106,   118,   125,    17,    47,    92,   113,   121,
     122,   128,   129,   195,   196,   197,   204,   205,   206,   207,
     208,   211,   212,   214,   215,   216,   217,   218,   219,   221,
     243,   243,   235,   235,   243,   250,    89,   226,   390,     1,
     232,   263,    88,   382,   311,   313,   317,     1,   117,   341,
     311,   313,     1,     9,    40,    74,   314,   315,     1,    70,
     314,   337,   381,     4,     1,   344,   345,   368,     1,     3,
     267,   289,   289,   113,   382,   382,   289,     1,   286,   287,
     301,   303,   307,   310,   289,     1,    76,   334,   270,    84,
     296,     1,     4,   308,   309,    49,   104,   300,    41,   382,
     382,     1,     4,   243,   280,     1,   311,     1,   388,     1,
       4,    21,    36,   124,   242,   369,   371,   242,     1,     4,
     244,   187,   235,     1,    12,   224,   330,     4,   216,     1,
     313,     1,   130,   131,   132,   133,   134,   135,   363,   356,
     347,     1,   356,    83,   102,   109,   348,   223,   113,     1,
     343,   346,   347,   118,   347,   224,   224,   347,   243,   347,
     348,   348,    92,   121,   223,    95,   113,   348,   348,   348,
     348,   348,   348,   348,   348,   348,   348,   348,   348,   348,
     348,   348,   348,   348,   348,     1,   372,     1,   271,   369,
     232,   223,     1,   223,   306,   341,   372,   330,   224,   224,
     314,   315,     1,   311,   312,   317,     1,   105,   316,   337,
     119,   312,     1,    48,    66,   342,   115,   344,   345,   368,
     224,   227,   267,   382,    41,    85,   118,   223,   306,     1,
       4,   277,   286,   287,   301,   303,   307,   310,     1,   109,
     287,   226,     1,     4,   280,   334,   347,   271,   308,   309,
     204,   227,   334,     1,    34,   126,   274,   274,   280,   225,
     388,   242,   369,   371,   224,   244,   235,   330,     1,   168,
     361,   343,   224,   363,    85,    99,    83,   109,   347,   347,
     313,   343,   346,   347,   222,   227,     1,   118,   383,   384,
     243,   118,   106,   348,   223,     1,   313,   343,    95,   372,
     222,   271,   369,     1,     4,   264,   265,   306,     1,     4,
     391,    57,   313,     1,   331,   343,   311,   312,   317,     1,
     337,   316,     1,   338,   339,   347,   337,   342,   347,   105,
     347,   308,     1,   368,    75,   116,     1,   310,   386,     1,
       4,   146,   290,   291,   118,   277,   225,   124,   287,   226,
       1,    33,    58,   164,   281,    89,   347,     1,   309,   274,
     382,     1,     4,   367,     1,   291,   280,   361,   223,     1,
     167,   360,   224,   347,   347,   347,   109,    99,   224,     1,
     346,   383,   384,     4,     1,    24,    30,    38,    62,    79,
      80,    94,    98,   111,   138,   147,   298,   348,   313,   343,
     224,   224,   264,   265,   223,   224,   227,   391,   224,   227,
       1,   223,   304,     1,   124,   253,   254,   331,   343,     1,
      85,   332,   333,   342,   338,   339,   347,     1,   203,   227,
     257,     1,    81,   107,   340,   342,    48,    48,   334,   368,
       1,     4,   288,    84,   310,   386,   290,   291,   298,   298,
     224,   227,   310,     4,   382,   281,   123,     1,    36,    46,
      56,   282,   382,   309,   367,   126,   291,    76,   360,     4,
     223,   361,   224,   109,   347,   346,   298,   223,   223,   223,
     223,   224,   224,   224,     1,   345,     1,   265,     4,   304,
     345,   227,   253,   253,   254,   154,   332,   333,     1,   375,
     376,   334,   257,     1,     4,   262,     1,   339,   340,     1,
     199,   259,   347,   347,   288,   223,   271,     1,    27,    54,
      95,   113,   118,   139,   151,   153,   292,   293,   294,   292,
     291,   223,   282,     1,   123,   283,   124,   367,   347,     1,
       4,   321,   322,   360,     6,     6,     6,     6,   345,   224,
     265,   224,   223,   202,   223,   375,   376,     1,    25,    60,
      65,    71,    72,    86,    90,    91,   227,   377,   389,   223,
     382,     1,    63,   335,   262,   339,   259,   200,   201,   290,
     292,   293,   294,   112,     1,   124,   295,   295,    95,   223,
       4,   152,   223,     1,   139,   294,   391,   283,   391,   382,
     224,   321,   322,   224,   169,   337,   224,   224,   224,   224,
     345,    56,   198,     1,   255,   256,   347,   377,   389,    71,
      71,    71,     1,     4,    90,   389,     1,   313,   375,   223,
     384,   335,   119,     1,   181,   318,   224,   340,   295,   154,
     295,   347,   294,   118,   347,   294,     4,   224,     1,   110,
     284,   119,     1,   173,   177,   178,   323,   324,   224,   115,
     255,   256,   347,   224,   227,   257,   389,     4,    90,    90,
     224,   224,   343,     1,   113,   185,   378,   343,   318,     1,
       4,   319,   320,   295,   296,   224,   223,   224,   294,   334,
     284,   165,     1,   102,   285,   343,   323,   324,     1,    17,
     170,   180,   325,   327,   347,     1,   258,   260,   261,   367,
     334,     1,   256,   340,    90,   384,   384,   224,   378,   185,
     119,     1,   124,   379,     1,    44,   336,   319,   320,   118,
     227,     1,   160,   297,   347,   166,   285,   347,   337,   325,
     327,   347,   325,   166,   176,     1,   171,   328,   172,   176,
     258,   260,   261,   367,   227,   334,   204,   227,   202,   256,
     379,   379,   384,   367,   379,   347,     1,    75,   380,   336,
     347,   223,     1,   320,   297,   224,   323,   106,   328,     1,
      63,   170,   174,   179,   329,     1,   260,   347,   367,    56,
     198,   380,   380,   379,   380,   223,   321,   320,     1,   180,
     326,   327,   329,   166,   175,   260,   115,   380,   391,   224,
     326,   327,   172,   328,   258,   224,   334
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
     275,   275,   275,   276,   276,   276,   277,   277,   277,   278,
     278,   279,   279,   279,   280,   280,   281,   281,   281,   281,
     281,   282,   282,   282,   282,   283,   283,   283,   284,   284,
     284,   285,   285,   285,   286,   286,   286,   287,   287,   287,
     287,   287,   288,   288,   289,   289,   289,   290,   290,   290,
     291,   291,   291,   292,   292,   292,   293,   293,   293,   293,
     293,   294,   294,   294,   294,   294,   294,   294,   294,   295,
     295,   295,   296,   296,   296,   296,   296,   296,   297,   297,
     297,   298,   298,   298,   298,   298,   298,   298,   298,   298,
     298,   298,   298,   298,   298,   299,   299,   299,   299,   299,
     299,   300,   300,   300,   301,   301,   302,   302,   303,   303,
     303,   304,   304,   304,   305,   305,   305,   305,   306,   306,
     306,   307,   307,   307,   308,   308,   308,   309,   309,   310,
     310,   310,   310,   311,   311,   311,   312,   312,   312,   313,
     313,   313,   314,   314,   315,   315,   315,   315,   316,   316,
     316,   317,   317,   317,   318,   318,   319,   319,   319,   320,
     320,   321,   321,   321,   322,   322,   322,   323,   323,   323,
     323,   324,   324,   324,   324,   325,   325,   325,   326,   326,
     326,   327,   327,   327,   327,   328,   328,   328,   329,   329,
     329,   329,   329,   330,   330,   330,   331,   331,   332,   332,
     332,   333,   333,   334,   334,   334,   335,   335,   335,   336,
     336,   336,   337,   337,   337,   338,   338,   338,   339,   339,
     340,   340,   340,   340,   341,   341,   341,   342,   342,   342,
     342,   342,   342,   342,   343,   343,   343,   344,   344,   344,
     345,   345,   345,   346,   346,   347,   347,   347,   347,   347,
     347,   347,   348,   348,   348,   348,   348,   348,   348,   348,
     348,   348,   348,   349,   349,   350,   350,   350,   351,   351,
     351,   351,   351,   351,   352,   352,   352,   352,   352,   352,
     352,   352,   352,   352,   352,   352,   352,   352,   352,   353,
     353,   353,   354,   354,   354,   354,   354,   355,   355,   355,
     355,   355,   356,   356,   356,   357,   357,   357,   358,   358,
     358,   358,   358,   358,   358,   358,   359,   359,   359,   360,
     360,   360,   360,   361,   361,   361,   362,   362,   363,   363,
     363,   363,   363,   363,   363,   364,   364,   365,   365,   366,
     366,   367,   367,   367,   367,   367,   368,   368,   368,   368,
     368,   368,   369,   369,   370,   370,   370,   371,   371,   371,
     372,   372,   373,   373,   374,   374,   375,   375,   375,   375,
     375,   376,   376,   376,   377,   377,   377,   377,   377,   377,
     377,   378,   378,   378,   378,   379,   379,   379,   380,   380,
     380,   381,   381,   382,   382,   382,   383,   383,   384,   384,
     384,   385,   385,   385,   386,   386,   387,   387,   387,   388,
     388,   389,   389,   389,   389,   389,   389,   389,   389,   389,
     389,   389,   390,   390,   390,   391,   391,   391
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
       6,     2,     1,     0,     2,     8,     7,     6,     7,    11,
       7,    10,     5,     2,     1,     0,     2,     1,     3,     2,
      10,     2,     1,     0,     2,     1,     2,     1,     1,     2,
       0,     2,     1,     1,     2,     2,     2,     0,     2,     3,
       0,     2,     2,     0,     2,     2,     3,     2,     1,     1,
       1,     1,     2,     1,     2,     3,     0,     2,     1,     3,
       2,     3,     3,     2,     1,     0,     2,     2,     1,     3,
       4,     2,     2,     3,     5,     2,     6,     4,     4,     2,
       3,     0,     2,     1,     1,     1,     1,     1,     2,     1,
       0,     2,     1,     1,     1,     1,     1,     1,     1,     4,
       4,     4,     1,     4,     0,     2,     4,     4,     3,     6,
       4,     2,     2,     0,     2,     4,     2,     2,     2,     7,
       6,     2,     3,     5,     2,     1,     1,     3,     2,     3,
       0,     2,     5,     6,     2,     1,     3,     2,     3,     2,
       2,     2,     6,     2,     3,     3,     2,     1,     1,     2,
       3,     5,     2,     2,     2,     1,     1,     1,     2,     1,
       0,     2,     7,     8,     2,     2,     2,     1,     3,     2,
       5,     2,     6,     3,     2,     1,     0,     2,     3,     6,
       0,     2,     1,     1,     1,     2,     1,     2,     2,     1,
       2,     2,     2,     2,     2,     2,     2,     0,     2,     2,
       2,     1,     1,     2,     1,     0,     2,     1,     2,     1,
       0,     2,     2,     2,     2,     0,     2,     4,     0,     2,
       2,     0,     2,     4,     0,     2,     1,     3,     2,     3,
       2,     1,     1,     0,     2,     2,     0,     2,     2,     2,
       4,     2,     4,     0,     2,     1,     3,     2,     1,     0,
       2,     1,     3,     2,     2,     2,     1,     1,     1,     1,
       1,     1,     2,     3,     1,     1,     1,     1,     1,     1,
       1,     1,     3,     2,     6,     2,     1,     1,     2,     2,
       2,     2,     3,     4,     2,     1,     3,     3,     3,     3,
       3,     3,     3,     4,     3,     3,     3,     3,     3,     2,
       3,     3,     2,     5,     6,     5,     6,     2,     4,     6,
       3,     5,     2,     4,     5,     2,     4,     5,     2,     3,
       3,     3,     3,     3,     3,     3,     2,     5,     7,     2,
       4,     2,     0,     2,     5,     0,     2,     6,     2,     1,
       1,     1,     1,     1,     1,     2,     4,     2,     4,     2,
       5,     2,     1,     3,     1,     3,     2,     1,     1,     1,
       1,     1,     2,     1,     2,     1,     1,     2,     1,     1,
       2,     1,     2,     1,     2,     1,     2,     6,     8,     7,
       7,     2,     2,     0,     2,     1,     1,     2,     3,     3,
       4,     2,     3,     2,     0,     2,     2,     0,     2,     4,
       0,     2,     1,     2,     1,     3,     2,     2,     2,     1,
       0,     2,     1,     0,     2,     2,     2,     1,     3,     2,
       3,     2,     1,     2,     1,     2,     1,     2,     1,     1,
       1,     1,     2,     1,     0,     2,     1,     3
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
#line 503 "bison_parser.y"
            { free( (((*yyvaluep).sval)) ); }
#line 3107 "bison_parser.cpp"
        break;

    case 4: /* IDENTIFIER  */
#line 503 "bison_parser.y"
            { free( (((*yyvaluep).sval)) ); }
#line 3113 "bison_parser.cpp"
        break;

    case 5: /* FLOATVAL  */
#line 502 "bison_parser.y"
            { }
#line 3119 "bison_parser.cpp"
        break;

    case 6: /* INTVAL  */
#line 502 "bison_parser.y"
            { }
#line 3125 "bison_parser.cpp"
        break;

    case 230: /* input  */
#line 502 "bison_parser.y"
            { }
#line 3131 "bison_parser.cpp"
        break;

    case 231: /* statement_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).statement_list_t)!=NULL)((*yyvaluep).statement_list_t)->deep_delete(); 
}
#line 3140 "bison_parser.cpp"
        break;

    case 232: /* statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).statement_t)!=NULL)((*yyvaluep).statement_t)->deep_delete(); 
}
#line 3149 "bison_parser.cpp"
        break;

    case 233: /* cmd  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_t)!=NULL)((*yyvaluep).cmd_t)->deep_delete(); 
}
#line 3158 "bison_parser.cpp"
        break;

    case 234: /* cmd_release  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_release_t)!=NULL)((*yyvaluep).cmd_release_t)->deep_delete(); 
}
#line 3167 "bison_parser.cpp"
        break;

    case 235: /* savepoint_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).savepoint_name_t)!=NULL)((*yyvaluep).savepoint_name_t)->deep_delete(); 
}
#line 3176 "bison_parser.cpp"
        break;

    case 236: /* cmd_pragma  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_pragma_t)!=NULL)((*yyvaluep).cmd_pragma_t)->deep_delete(); 
}
#line 3185 "bison_parser.cpp"
        break;

    case 237: /* cmd_reindex  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_reindex_t)!=NULL)((*yyvaluep).cmd_reindex_t)->deep_delete(); 
}
#line 3194 "bison_parser.cpp"
        break;

    case 238: /* cmd_analyze  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_analyze_t)!=NULL)((*yyvaluep).cmd_analyze_t)->deep_delete(); 
}
#line 3203 "bison_parser.cpp"
        break;

    case 239: /* cmd_attach  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_attach_t)!=NULL)((*yyvaluep).cmd_attach_t)->deep_delete(); 
}
#line 3212 "bison_parser.cpp"
        break;

    case 240: /* cmd_detach  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cmd_detach_t)!=NULL)((*yyvaluep).cmd_detach_t)->deep_delete(); 
}
#line 3221 "bison_parser.cpp"
        break;

    case 241: /* pragma_key  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).pragma_key_t)!=NULL)((*yyvaluep).pragma_key_t)->deep_delete(); 
}
#line 3230 "bison_parser.cpp"
        break;

    case 242: /* pragma_value  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).pragma_value_t)!=NULL)((*yyvaluep).pragma_value_t)->deep_delete(); 
}
#line 3239 "bison_parser.cpp"
        break;

    case 243: /* schema_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).schema_name_t)!=NULL)((*yyvaluep).schema_name_t)->deep_delete(); 
}
#line 3248 "bison_parser.cpp"
        break;

    case 244: /* pragma_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).pragma_name_t)!=NULL)((*yyvaluep).pragma_name_t)->deep_delete(); 
}
#line 3257 "bison_parser.cpp"
        break;

    case 245: /* preparable_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).preparable_statement_t)!=NULL)((*yyvaluep).preparable_statement_t)->deep_delete(); 
}
#line 3266 "bison_parser.cpp"
        break;

    case 246: /* rollback_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).rollback_statement_t)!=NULL)((*yyvaluep).rollback_statement_t)->deep_delete(); 
}
#line 3275 "bison_parser.cpp"
        break;

    case 247: /* opt_transaction  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_transaction_t)!=NULL)((*yyvaluep).opt_transaction_t)->deep_delete(); 
}
#line 3284 "bison_parser.cpp"
        break;

    case 248: /* opt_to_savepoint  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_to_savepoint_t)!=NULL)((*yyvaluep).opt_to_savepoint_t)->deep_delete(); 
}
#line 3293 "bison_parser.cpp"
        break;

    case 249: /* vacuum_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).vacuum_statement_t)!=NULL)((*yyvaluep).vacuum_statement_t)->deep_delete(); 
}
#line 3302 "bison_parser.cpp"
        break;

    case 250: /* opt_schema_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_schema_name_t)!=NULL)((*yyvaluep).opt_schema_name_t)->deep_delete(); 
}
#line 3311 "bison_parser.cpp"
        break;

    case 251: /* begin_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).begin_statement_t)!=NULL)((*yyvaluep).begin_statement_t)->deep_delete(); 
}
#line 3320 "bison_parser.cpp"
        break;

    case 252: /* commit_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).commit_statement_t)!=NULL)((*yyvaluep).commit_statement_t)->deep_delete(); 
}
#line 3329 "bison_parser.cpp"
        break;

    case 253: /* opt_upsert_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_upsert_clause_t)!=NULL)((*yyvaluep).opt_upsert_clause_t)->deep_delete(); 
}
#line 3338 "bison_parser.cpp"
        break;

    case 254: /* upsert_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).upsert_clause_t)!=NULL)((*yyvaluep).upsert_clause_t)->deep_delete(); 
}
#line 3347 "bison_parser.cpp"
        break;

    case 255: /* indexed_column_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).indexed_column_list_t)!=NULL)((*yyvaluep).indexed_column_list_t)->deep_delete(); 
}
#line 3356 "bison_parser.cpp"
        break;

    case 256: /* indexed_column  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).indexed_column_t)!=NULL)((*yyvaluep).indexed_column_t)->deep_delete(); 
}
#line 3365 "bison_parser.cpp"
        break;

    case 257: /* opt_collate  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_collate_t)!=NULL)((*yyvaluep).opt_collate_t)->deep_delete(); 
}
#line 3374 "bison_parser.cpp"
        break;

    case 258: /* assign_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).assign_list_t)!=NULL)((*yyvaluep).assign_list_t)->deep_delete(); 
}
#line 3383 "bison_parser.cpp"
        break;

    case 259: /* opt_null  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_null_t)!=NULL)((*yyvaluep).opt_null_t)->deep_delete(); 
}
#line 3392 "bison_parser.cpp"
        break;

    case 260: /* assign_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).assign_clause_t)!=NULL)((*yyvaluep).assign_clause_t)->deep_delete(); 
}
#line 3401 "bison_parser.cpp"
        break;

    case 261: /* column_name_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_name_list_t)!=NULL)((*yyvaluep).column_name_list_t)->deep_delete(); 
}
#line 3410 "bison_parser.cpp"
        break;

    case 262: /* collation_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).collation_name_t)!=NULL)((*yyvaluep).collation_name_t)->deep_delete(); 
}
#line 3419 "bison_parser.cpp"
        break;

    case 263: /* opt_hints  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).optional_hints_t)!=NULL)((*yyvaluep).optional_hints_t)->deep_delete(); 
}
#line 3428 "bison_parser.cpp"
        break;

    case 264: /* hint_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).hint_list_t)!=NULL)((*yyvaluep).hint_list_t)->deep_delete(); 
}
#line 3437 "bison_parser.cpp"
        break;

    case 265: /* hint  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).hint_t)!=NULL)((*yyvaluep).hint_t)->deep_delete(); 
}
#line 3446 "bison_parser.cpp"
        break;

    case 266: /* prepare_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).prepare_statement_t)!=NULL)((*yyvaluep).prepare_statement_t)->deep_delete(); 
}
#line 3455 "bison_parser.cpp"
        break;

    case 267: /* prepare_target_query  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).prepare_target_query_t)!=NULL)((*yyvaluep).prepare_target_query_t)->deep_delete(); 
}
#line 3464 "bison_parser.cpp"
        break;

    case 268: /* execute_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).execute_statement_t)!=NULL)((*yyvaluep).execute_statement_t)->deep_delete(); 
}
#line 3473 "bison_parser.cpp"
        break;

    case 269: /* import_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).import_statement_t)!=NULL)((*yyvaluep).import_statement_t)->deep_delete(); 
}
#line 3482 "bison_parser.cpp"
        break;

    case 270: /* import_file_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).import_file_type_t)!=NULL)((*yyvaluep).import_file_type_t)->deep_delete(); 
}
#line 3491 "bison_parser.cpp"
        break;

    case 271: /* file_path  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).file_path_t)!=NULL)((*yyvaluep).file_path_t)->deep_delete(); 
}
#line 3500 "bison_parser.cpp"
        break;

    case 272: /* show_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).show_statement_t)!=NULL)((*yyvaluep).show_statement_t)->deep_delete(); 
}
#line 3509 "bison_parser.cpp"
        break;

    case 273: /* alter_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).alter_statement_t)!=NULL)((*yyvaluep).alter_statement_t)->deep_delete(); 
}
#line 3518 "bison_parser.cpp"
        break;

    case 274: /* opt_column  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_column_t)!=NULL)((*yyvaluep).opt_column_t)->deep_delete(); 
}
#line 3527 "bison_parser.cpp"
        break;

    case 275: /* create_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).create_statement_t)!=NULL)((*yyvaluep).create_statement_t)->deep_delete(); 
}
#line 3536 "bison_parser.cpp"
        break;

    case 276: /* opt_unique  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_unique_t)!=NULL)((*yyvaluep).opt_unique_t)->deep_delete(); 
}
#line 3545 "bison_parser.cpp"
        break;

    case 277: /* index_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).index_name_t)!=NULL)((*yyvaluep).index_name_t)->deep_delete(); 
}
#line 3554 "bison_parser.cpp"
        break;

    case 278: /* trigger_declare  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).trigger_declare_t)!=NULL)((*yyvaluep).trigger_declare_t)->deep_delete(); 
}
#line 3563 "bison_parser.cpp"
        break;

    case 279: /* opt_tmp  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_tmp_t)!=NULL)((*yyvaluep).opt_tmp_t)->deep_delete(); 
}
#line 3572 "bison_parser.cpp"
        break;

    case 280: /* trigger_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).trigger_name_t)!=NULL)((*yyvaluep).trigger_name_t)->deep_delete(); 
}
#line 3581 "bison_parser.cpp"
        break;

    case 281: /* opt_trigger_time  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_trigger_time_t)!=NULL)((*yyvaluep).opt_trigger_time_t)->deep_delete(); 
}
#line 3590 "bison_parser.cpp"
        break;

    case 282: /* trigger_event  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).trigger_event_t)!=NULL)((*yyvaluep).trigger_event_t)->deep_delete(); 
}
#line 3599 "bison_parser.cpp"
        break;

    case 283: /* opt_of_column_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_of_column_list_t)!=NULL)((*yyvaluep).opt_of_column_list_t)->deep_delete(); 
}
#line 3608 "bison_parser.cpp"
        break;

    case 284: /* opt_for_each  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_for_each_t)!=NULL)((*yyvaluep).opt_for_each_t)->deep_delete(); 
}
#line 3617 "bison_parser.cpp"
        break;

    case 285: /* opt_when  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_when_t)!=NULL)((*yyvaluep).opt_when_t)->deep_delete(); 
}
#line 3626 "bison_parser.cpp"
        break;

    case 286: /* trigger_cmd_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).trigger_cmd_list_t)!=NULL)((*yyvaluep).trigger_cmd_list_t)->deep_delete(); 
}
#line 3635 "bison_parser.cpp"
        break;

    case 287: /* trigger_cmd  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).trigger_cmd_t)!=NULL)((*yyvaluep).trigger_cmd_t)->deep_delete(); 
}
#line 3644 "bison_parser.cpp"
        break;

    case 288: /* module_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).module_name_t)!=NULL)((*yyvaluep).module_name_t)->deep_delete(); 
}
#line 3653 "bison_parser.cpp"
        break;

    case 289: /* opt_not_exists  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_not_exists_t)!=NULL)((*yyvaluep).opt_not_exists_t)->deep_delete(); 
}
#line 3662 "bison_parser.cpp"
        break;

    case 290: /* column_def_commalist  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_def_comma_list_t)!=NULL)((*yyvaluep).column_def_comma_list_t)->deep_delete(); 
}
#line 3671 "bison_parser.cpp"
        break;

    case 291: /* column_def  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_def_t)!=NULL)((*yyvaluep).column_def_t)->deep_delete(); 
}
#line 3680 "bison_parser.cpp"
        break;

    case 292: /* opt_column_arglist  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_column_arglist_t)!=NULL)((*yyvaluep).opt_column_arglist_t)->deep_delete(); 
}
#line 3689 "bison_parser.cpp"
        break;

    case 293: /* column_arglist  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_arglist_t)!=NULL)((*yyvaluep).column_arglist_t)->deep_delete(); 
}
#line 3698 "bison_parser.cpp"
        break;

    case 294: /* column_arg  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_arg_t)!=NULL)((*yyvaluep).column_arg_t)->deep_delete(); 
}
#line 3707 "bison_parser.cpp"
        break;

    case 295: /* opt_on_conflict  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_on_conflict_t)!=NULL)((*yyvaluep).opt_on_conflict_t)->deep_delete(); 
}
#line 3716 "bison_parser.cpp"
        break;

    case 296: /* resolve_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).resolve_type_t)!=NULL)((*yyvaluep).resolve_type_t)->deep_delete(); 
}
#line 3725 "bison_parser.cpp"
        break;

    case 297: /* opt_autoinc  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_autoinc_t)!=NULL)((*yyvaluep).opt_autoinc_t)->deep_delete(); 
}
#line 3734 "bison_parser.cpp"
        break;

    case 298: /* column_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_type_t)!=NULL)((*yyvaluep).column_type_t)->deep_delete(); 
}
#line 3743 "bison_parser.cpp"
        break;

    case 299: /* drop_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).drop_statement_t)!=NULL)((*yyvaluep).drop_statement_t)->deep_delete(); 
}
#line 3752 "bison_parser.cpp"
        break;

    case 300: /* opt_exists  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_exists_t)!=NULL)((*yyvaluep).opt_exists_t)->deep_delete(); 
}
#line 3761 "bison_parser.cpp"
        break;

    case 301: /* delete_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); 
}
#line 3770 "bison_parser.cpp"
        break;

    case 302: /* truncate_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).delete_statement_t)!=NULL)((*yyvaluep).delete_statement_t)->deep_delete(); 
}
#line 3779 "bison_parser.cpp"
        break;

    case 303: /* insert_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).insert_statement_t)!=NULL)((*yyvaluep).insert_statement_t)->deep_delete(); 
}
#line 3788 "bison_parser.cpp"
        break;

    case 304: /* super_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).super_list_t)!=NULL)((*yyvaluep).super_list_t)->deep_delete(); 
}
#line 3797 "bison_parser.cpp"
        break;

    case 305: /* insert_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).insert_type_t)!=NULL)((*yyvaluep).insert_type_t)->deep_delete(); 
}
#line 3806 "bison_parser.cpp"
        break;

    case 306: /* opt_column_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_column_list_t)!=NULL)((*yyvaluep).opt_column_list_t)->deep_delete(); 
}
#line 3815 "bison_parser.cpp"
        break;

    case 307: /* update_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).update_statement_t)!=NULL)((*yyvaluep).update_statement_t)->deep_delete(); 
}
#line 3824 "bison_parser.cpp"
        break;

    case 308: /* update_clause_commalist  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).update_clause_commalist_t)!=NULL)((*yyvaluep).update_clause_commalist_t)->deep_delete(); 
}
#line 3833 "bison_parser.cpp"
        break;

    case 309: /* update_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).update_clause_t)!=NULL)((*yyvaluep).update_clause_t)->deep_delete(); 
}
#line 3842 "bison_parser.cpp"
        break;

    case 310: /* select_statement  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_statement_t)!=NULL)((*yyvaluep).select_statement_t)->deep_delete(); 
}
#line 3851 "bison_parser.cpp"
        break;

    case 311: /* select_with_paren  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_with_paren_t)!=NULL)((*yyvaluep).select_with_paren_t)->deep_delete(); 
}
#line 3860 "bison_parser.cpp"
        break;

    case 312: /* select_paren_or_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_paren_or_clause_t)!=NULL)((*yyvaluep).select_paren_or_clause_t)->deep_delete(); 
}
#line 3869 "bison_parser.cpp"
        break;

    case 313: /* select_no_paren  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_no_paren_t)!=NULL)((*yyvaluep).select_no_paren_t)->deep_delete(); 
}
#line 3878 "bison_parser.cpp"
        break;

    case 314: /* set_operator  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).set_operator_t)!=NULL)((*yyvaluep).set_operator_t)->deep_delete(); 
}
#line 3887 "bison_parser.cpp"
        break;

    case 315: /* set_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).set_type_t)!=NULL)((*yyvaluep).set_type_t)->deep_delete(); 
}
#line 3896 "bison_parser.cpp"
        break;

    case 316: /* opt_all  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_all_t)!=NULL)((*yyvaluep).opt_all_t)->deep_delete(); 
}
#line 3905 "bison_parser.cpp"
        break;

    case 317: /* select_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_clause_t)!=NULL)((*yyvaluep).select_clause_t)->deep_delete(); 
}
#line 3914 "bison_parser.cpp"
        break;

    case 318: /* window_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).window_clause_t)!=NULL)((*yyvaluep).window_clause_t)->deep_delete(); 
}
#line 3923 "bison_parser.cpp"
        break;

    case 319: /* windowdefn_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).window_defn_list_t)!=NULL)((*yyvaluep).window_defn_list_t)->deep_delete(); 
}
#line 3932 "bison_parser.cpp"
        break;

    case 320: /* windowdefn  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).window_defn_t)!=NULL)((*yyvaluep).window_defn_t)->deep_delete(); 
}
#line 3941 "bison_parser.cpp"
        break;

    case 321: /* window  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).window_t)!=NULL)((*yyvaluep).window_t)->deep_delete(); 
}
#line 3950 "bison_parser.cpp"
        break;

    case 322: /* opt_base_window_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_base_window_name_t)!=NULL)((*yyvaluep).opt_base_window_name_t)->deep_delete(); 
}
#line 3959 "bison_parser.cpp"
        break;

    case 323: /* opt_frame  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_frame_t)!=NULL)((*yyvaluep).opt_frame_t)->deep_delete(); 
}
#line 3968 "bison_parser.cpp"
        break;

    case 324: /* range_or_rows  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).range_or_rows_t)!=NULL)((*yyvaluep).range_or_rows_t)->deep_delete(); 
}
#line 3977 "bison_parser.cpp"
        break;

    case 325: /* frame_bound_s  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).frame_bound_s_t)!=NULL)((*yyvaluep).frame_bound_s_t)->deep_delete(); 
}
#line 3986 "bison_parser.cpp"
        break;

    case 326: /* frame_bound_e  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).frame_bound_e_t)!=NULL)((*yyvaluep).frame_bound_e_t)->deep_delete(); 
}
#line 3995 "bison_parser.cpp"
        break;

    case 327: /* frame_bound  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).frame_bound_t)!=NULL)((*yyvaluep).frame_bound_t)->deep_delete(); 
}
#line 4004 "bison_parser.cpp"
        break;

    case 328: /* opt_frame_exclude  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_frame_exclude_t)!=NULL)((*yyvaluep).opt_frame_exclude_t)->deep_delete(); 
}
#line 4013 "bison_parser.cpp"
        break;

    case 329: /* frame_exclude  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).frame_exclude_t)!=NULL)((*yyvaluep).frame_exclude_t)->deep_delete(); 
}
#line 4022 "bison_parser.cpp"
        break;

    case 330: /* opt_distinct  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_distinct_t)!=NULL)((*yyvaluep).opt_distinct_t)->deep_delete(); 
}
#line 4031 "bison_parser.cpp"
        break;

    case 331: /* select_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).select_list_t)!=NULL)((*yyvaluep).select_list_t)->deep_delete(); 
}
#line 4040 "bison_parser.cpp"
        break;

    case 332: /* opt_from_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_from_clause_t)!=NULL)((*yyvaluep).opt_from_clause_t)->deep_delete(); 
}
#line 4049 "bison_parser.cpp"
        break;

    case 333: /* from_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).from_clause_t)!=NULL)((*yyvaluep).from_clause_t)->deep_delete(); 
}
#line 4058 "bison_parser.cpp"
        break;

    case 334: /* opt_where  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_where_t)!=NULL)((*yyvaluep).opt_where_t)->deep_delete(); 
}
#line 4067 "bison_parser.cpp"
        break;

    case 335: /* opt_group  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_group_t)!=NULL)((*yyvaluep).opt_group_t)->deep_delete(); 
}
#line 4076 "bison_parser.cpp"
        break;

    case 336: /* opt_having  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_having_t)!=NULL)((*yyvaluep).opt_having_t)->deep_delete(); 
}
#line 4085 "bison_parser.cpp"
        break;

    case 337: /* opt_order  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_order_t)!=NULL)((*yyvaluep).opt_order_t)->deep_delete(); 
}
#line 4094 "bison_parser.cpp"
        break;

    case 338: /* order_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).order_list_t)!=NULL)((*yyvaluep).order_list_t)->deep_delete(); 
}
#line 4103 "bison_parser.cpp"
        break;

    case 339: /* order_desc  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).order_desc_t)!=NULL)((*yyvaluep).order_desc_t)->deep_delete(); 
}
#line 4112 "bison_parser.cpp"
        break;

    case 340: /* opt_order_type  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_order_type_t)!=NULL)((*yyvaluep).opt_order_type_t)->deep_delete(); 
}
#line 4121 "bison_parser.cpp"
        break;

    case 341: /* opt_top  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_top_t)!=NULL)((*yyvaluep).opt_top_t)->deep_delete(); 
}
#line 4130 "bison_parser.cpp"
        break;

    case 342: /* opt_limit  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_limit_t)!=NULL)((*yyvaluep).opt_limit_t)->deep_delete(); 
}
#line 4139 "bison_parser.cpp"
        break;

    case 343: /* expr_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).expr_list_t)!=NULL)((*yyvaluep).expr_list_t)->deep_delete(); 
}
#line 4148 "bison_parser.cpp"
        break;

    case 344: /* opt_literal_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_literal_list_t)!=NULL)((*yyvaluep).opt_literal_list_t)->deep_delete(); 
}
#line 4157 "bison_parser.cpp"
        break;

    case 345: /* literal_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).literal_list_t)!=NULL)((*yyvaluep).literal_list_t)->deep_delete(); 
}
#line 4166 "bison_parser.cpp"
        break;

    case 346: /* expr_alias  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).expr_alias_t)!=NULL)((*yyvaluep).expr_alias_t)->deep_delete(); 
}
#line 4175 "bison_parser.cpp"
        break;

    case 347: /* expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).expr_t)!=NULL)((*yyvaluep).expr_t)->deep_delete(); 
}
#line 4184 "bison_parser.cpp"
        break;

    case 348: /* operand  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).operand_t)!=NULL)((*yyvaluep).operand_t)->deep_delete(); 
}
#line 4193 "bison_parser.cpp"
        break;

    case 349: /* cast_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).cast_expr_t)!=NULL)((*yyvaluep).cast_expr_t)->deep_delete(); 
}
#line 4202 "bison_parser.cpp"
        break;

    case 350: /* scalar_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).scalar_expr_t)!=NULL)((*yyvaluep).scalar_expr_t)->deep_delete(); 
}
#line 4211 "bison_parser.cpp"
        break;

    case 351: /* unary_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).unary_expr_t)!=NULL)((*yyvaluep).unary_expr_t)->deep_delete(); 
}
#line 4220 "bison_parser.cpp"
        break;

    case 352: /* binary_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).binary_expr_t)!=NULL)((*yyvaluep).binary_expr_t)->deep_delete(); 
}
#line 4229 "bison_parser.cpp"
        break;

    case 353: /* logic_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).logic_expr_t)!=NULL)((*yyvaluep).logic_expr_t)->deep_delete(); 
}
#line 4238 "bison_parser.cpp"
        break;

    case 354: /* in_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).in_expr_t)!=NULL)((*yyvaluep).in_expr_t)->deep_delete(); 
}
#line 4247 "bison_parser.cpp"
        break;

    case 355: /* case_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).case_expr_t)!=NULL)((*yyvaluep).case_expr_t)->deep_delete(); 
}
#line 4256 "bison_parser.cpp"
        break;

    case 356: /* case_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).case_list_t)!=NULL)((*yyvaluep).case_list_t)->deep_delete(); 
}
#line 4265 "bison_parser.cpp"
        break;

    case 357: /* exists_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).exists_expr_t)!=NULL)((*yyvaluep).exists_expr_t)->deep_delete(); 
}
#line 4274 "bison_parser.cpp"
        break;

    case 358: /* comp_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).comp_expr_t)!=NULL)((*yyvaluep).comp_expr_t)->deep_delete(); 
}
#line 4283 "bison_parser.cpp"
        break;

    case 359: /* function_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).function_expr_t)!=NULL)((*yyvaluep).function_expr_t)->deep_delete(); 
}
#line 4292 "bison_parser.cpp"
        break;

    case 360: /* opt_over_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_over_clause_t)!=NULL)((*yyvaluep).opt_over_clause_t)->deep_delete(); 
}
#line 4301 "bison_parser.cpp"
        break;

    case 361: /* opt_filter_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_filter_clause_t)!=NULL)((*yyvaluep).opt_filter_clause_t)->deep_delete(); 
}
#line 4310 "bison_parser.cpp"
        break;

    case 362: /* extract_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).extract_expr_t)!=NULL)((*yyvaluep).extract_expr_t)->deep_delete(); 
}
#line 4319 "bison_parser.cpp"
        break;

    case 363: /* datetime_field  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).datetime_field_t)!=NULL)((*yyvaluep).datetime_field_t)->deep_delete(); 
}
#line 4328 "bison_parser.cpp"
        break;

    case 364: /* array_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).array_expr_t)!=NULL)((*yyvaluep).array_expr_t)->deep_delete(); 
}
#line 4337 "bison_parser.cpp"
        break;

    case 365: /* array_index  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).array_index_t)!=NULL)((*yyvaluep).array_index_t)->deep_delete(); 
}
#line 4346 "bison_parser.cpp"
        break;

    case 366: /* between_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).between_expr_t)!=NULL)((*yyvaluep).between_expr_t)->deep_delete(); 
}
#line 4355 "bison_parser.cpp"
        break;

    case 367: /* column_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).column_name_t)!=NULL)((*yyvaluep).column_name_t)->deep_delete(); 
}
#line 4364 "bison_parser.cpp"
        break;

    case 368: /* literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).literal_t)!=NULL)((*yyvaluep).literal_t)->deep_delete(); 
}
#line 4373 "bison_parser.cpp"
        break;

    case 369: /* string_literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).string_literal_t)!=NULL)((*yyvaluep).string_literal_t)->deep_delete(); 
}
#line 4382 "bison_parser.cpp"
        break;

    case 370: /* bool_literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).bool_literal_t)!=NULL)((*yyvaluep).bool_literal_t)->deep_delete(); 
}
#line 4391 "bison_parser.cpp"
        break;

    case 371: /* num_literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).num_literal_t)!=NULL)((*yyvaluep).num_literal_t)->deep_delete(); 
}
#line 4400 "bison_parser.cpp"
        break;

    case 372: /* int_literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).int_literal_t)!=NULL)((*yyvaluep).int_literal_t)->deep_delete(); 
}
#line 4409 "bison_parser.cpp"
        break;

    case 373: /* null_literal  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).null_literal_t)!=NULL)((*yyvaluep).null_literal_t)->deep_delete(); 
}
#line 4418 "bison_parser.cpp"
        break;

    case 374: /* param_expr  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).param_expr_t)!=NULL)((*yyvaluep).param_expr_t)->deep_delete(); 
}
#line 4427 "bison_parser.cpp"
        break;

    case 375: /* table_ref  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).table_ref_t)!=NULL)((*yyvaluep).table_ref_t)->deep_delete(); 
}
#line 4436 "bison_parser.cpp"
        break;

    case 376: /* table_prefix  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).table_prefix_t)!=NULL)((*yyvaluep).table_prefix_t)->deep_delete(); 
}
#line 4445 "bison_parser.cpp"
        break;

    case 377: /* join_op  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).join_op_t)!=NULL)((*yyvaluep).join_op_t)->deep_delete(); 
}
#line 4454 "bison_parser.cpp"
        break;

    case 378: /* opt_index  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_index_t)!=NULL)((*yyvaluep).opt_index_t)->deep_delete(); 
}
#line 4463 "bison_parser.cpp"
        break;

    case 379: /* opt_on  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_on_t)!=NULL)((*yyvaluep).opt_on_t)->deep_delete(); 
}
#line 4472 "bison_parser.cpp"
        break;

    case 380: /* opt_using  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_using_t)!=NULL)((*yyvaluep).opt_using_t)->deep_delete(); 
}
#line 4481 "bison_parser.cpp"
        break;

    case 381: /* table_ref_name_no_alias  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).table_ref_name_no_alias_t)!=NULL)((*yyvaluep).table_ref_name_no_alias_t)->deep_delete(); 
}
#line 4490 "bison_parser.cpp"
        break;

    case 382: /* table_name  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).table_name_t)!=NULL)((*yyvaluep).table_name_t)->deep_delete(); 
}
#line 4499 "bison_parser.cpp"
        break;

    case 383: /* alias  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).alias_t)!=NULL)((*yyvaluep).alias_t)->deep_delete(); 
}
#line 4508 "bison_parser.cpp"
        break;

    case 384: /* opt_alias  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_alias_t)!=NULL)((*yyvaluep).opt_alias_t)->deep_delete(); 
}
#line 4517 "bison_parser.cpp"
        break;

    case 385: /* opt_with_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_with_clause_t)!=NULL)((*yyvaluep).opt_with_clause_t)->deep_delete(); 
}
#line 4526 "bison_parser.cpp"
        break;

    case 386: /* with_clause  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).with_clause_t)!=NULL)((*yyvaluep).with_clause_t)->deep_delete(); 
}
#line 4535 "bison_parser.cpp"
        break;

    case 387: /* with_description_list  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).with_description_list_t)!=NULL)((*yyvaluep).with_description_list_t)->deep_delete(); 
}
#line 4544 "bison_parser.cpp"
        break;

    case 388: /* with_description  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).with_description_t)!=NULL)((*yyvaluep).with_description_t)->deep_delete(); 
}
#line 4553 "bison_parser.cpp"
        break;

    case 389: /* join_kw  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).join_kw_t)!=NULL)((*yyvaluep).join_kw_t)->deep_delete(); 
}
#line 4562 "bison_parser.cpp"
        break;

    case 390: /* opt_semicolon  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).opt_semicolon_t)!=NULL)((*yyvaluep).opt_semicolon_t)->deep_delete(); 
}
#line 4571 "bison_parser.cpp"
        break;

    case 391: /* ident_commalist  */
#line 504 "bison_parser.y"
            { 
    cout << "FUCK * destructor" << endl;
    if(((*yyvaluep).ident_commalist_t)!=NULL)((*yyvaluep).ident_commalist_t)->deep_delete(); 
}
#line 4580 "bison_parser.cpp"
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
#line 76 "bison_parser.y"
{
    // Initialize
    yylloc.first_column = 0;
    yylloc.last_column = 0;
    yylloc.first_line = 0;
    yylloc.last_line = 0;
    yylloc.total_column = 0;
    yylloc.string_length = 0;
}

#line 4698 "bison_parser.cpp"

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
#line 544 "bison_parser.y"
                { my_yyclearin; yyerrok; (yyval.program_t) = (yyvsp[0].program_t);  }
#line 4897 "bison_parser.cpp"
    break;

  case 3:
#line 545 "bison_parser.y"
                                     {
            (yyval.program_t) = NULL;
            result->statement_list_ = (yyvsp[-1].statement_list_t);
            result->opt_semicolon_ = (yyvsp[0].opt_semicolon_t);
        }
#line 4907 "bison_parser.cpp"
    break;

  case 4:
#line 554 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.statement_list_t) = (yyvsp[0].statement_list_t);  }
#line 4913 "bison_parser.cpp"
    break;

  case 5:
#line 555 "bison_parser.y"
                  {
            (yyval.statement_list_t) = new StatementList();
            if ((yyvsp[0].statement_t) != NULL) (yyval.statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
        }
#line 4922 "bison_parser.cpp"
    break;

  case 6:
#line 559 "bison_parser.y"
                                     {
            if ((yyvsp[0].statement_t) != NULL) (yyvsp[-2].statement_list_t)->v_statement_list_.push_back((yyvsp[0].statement_t));
            (yyval.statement_list_t) = (yyvsp[-2].statement_list_t);
        }
#line 4931 "bison_parser.cpp"
    break;

  case 7:
#line 566 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.statement_t) = (yyvsp[0].statement_t);  }
#line 4937 "bison_parser.cpp"
    break;

  case 8:
#line 567 "bison_parser.y"
                                    {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE1;
            (yyval.statement_t)->prepare_statement_ = (yyvsp[-1].prepare_statement_t);
            (yyval.statement_t)->optional_hints_ = (yyvsp[0].optional_hints_t);
        }
#line 4948 "bison_parser.cpp"
    break;

  case 9:
#line 573 "bison_parser.y"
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
#line 4963 "bison_parser.cpp"
    break;

  case 10:
#line 583 "bison_parser.y"
                       {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE2;
            (yyval.statement_t)->show_statement_ = (yyvsp[0].show_statement_t);
        }
#line 4973 "bison_parser.cpp"
    break;

  case 11:
#line 589 "bison_parser.y"
            {
    	if ((yyvsp[0].cmd_t) == NULL) {
    	    (yyval.statement_t) = NULL;
    	} else {
            (yyval.statement_t) = new Statement();
            (yyval.statement_t)->sub_type_ = CASE3;
            (yyval.statement_t)->cmd_ = (yyvsp[0].cmd_t);
        }
    }
#line 4987 "bison_parser.cpp"
    break;

  case 12:
#line 602 "bison_parser.y"
              { my_yyclearin; yyerrok; (yyval.cmd_t) = (yyvsp[0].cmd_t);  }
#line 4993 "bison_parser.cpp"
    break;

  case 13:
#line 603 "bison_parser.y"
                   {(yyval.cmd_t) = (yyvsp[0].cmd_pragma_t);}
#line 4999 "bison_parser.cpp"
    break;

  case 14:
#line 604 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_reindex_t);}
#line 5005 "bison_parser.cpp"
    break;

  case 15:
#line 605 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_analyze_t);}
#line 5011 "bison_parser.cpp"
    break;

  case 16:
#line 606 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_attach_t);}
#line 5017 "bison_parser.cpp"
    break;

  case 17:
#line 607 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_detach_t);}
#line 5023 "bison_parser.cpp"
    break;

  case 18:
#line 608 "bison_parser.y"
                    {(yyval.cmd_t) = (yyvsp[0].cmd_release_t);}
#line 5029 "bison_parser.cpp"
    break;

  case 19:
#line 609 "bison_parser.y"
                           {(yyval.cmd_t) = (yyvsp[0].rollback_statement_t);}
#line 5035 "bison_parser.cpp"
    break;

  case 20:
#line 610 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].vacuum_statement_t);}
#line 5041 "bison_parser.cpp"
    break;

  case 21:
#line 611 "bison_parser.y"
                        {(yyval.cmd_t) = (yyvsp[0].begin_statement_t);}
#line 5047 "bison_parser.cpp"
    break;

  case 22:
#line 612 "bison_parser.y"
                         {(yyval.cmd_t) = (yyvsp[0].commit_statement_t);}
#line 5053 "bison_parser.cpp"
    break;

  case 23:
#line 616 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.cmd_release_t) = (yyvsp[0].cmd_release_t);  }
#line 5059 "bison_parser.cpp"
    break;

  case 24:
#line 617 "bison_parser.y"
                                         {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE0;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5069 "bison_parser.cpp"
    break;

  case 25:
#line 622 "bison_parser.y"
                               {
            (yyval.cmd_release_t) = new CmdRelease();
            (yyval.cmd_release_t)->sub_type_ = CASE1;
            (yyval.cmd_release_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5079 "bison_parser.cpp"
    break;

  case 26:
#line 630 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.savepoint_name_t) = (yyvsp[0].savepoint_name_t);  }
#line 5085 "bison_parser.cpp"
    break;

  case 27:
#line 631 "bison_parser.y"
                   {
            (yyval.savepoint_name_t) = new SavepointName();
            (yyval.savepoint_name_t)->id_ = new Identifier((yyvsp[0].sval), id_savepoint_name);
            free((yyvsp[0].sval));
        }
#line 5095 "bison_parser.cpp"
    break;

  case 28:
#line 639 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.cmd_pragma_t) = (yyvsp[0].cmd_pragma_t);  }
#line 5101 "bison_parser.cpp"
    break;

  case 29:
#line 640 "bison_parser.y"
                         {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE0;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[0].pragma_key_t);
        }
#line 5111 "bison_parser.cpp"
    break;

  case 30:
#line 645 "bison_parser.y"
                                           {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE1;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-2].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[0].pragma_value_t);
    }
#line 5122 "bison_parser.cpp"
    break;

  case 31:
#line 651 "bison_parser.y"
                                               {
            (yyval.cmd_pragma_t) = new CmdPragma();
            (yyval.cmd_pragma_t)->sub_type_ = CASE2;
            (yyval.cmd_pragma_t)->pragma_key_ = (yyvsp[-3].pragma_key_t);
            (yyval.cmd_pragma_t)->pragma_value_ = (yyvsp[-1].pragma_value_t);
    }
#line 5133 "bison_parser.cpp"
    break;

  case 32:
#line 660 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.cmd_reindex_t) = (yyvsp[0].cmd_reindex_t);  }
#line 5139 "bison_parser.cpp"
    break;

  case 33:
#line 661 "bison_parser.y"
               {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE0;}
#line 5145 "bison_parser.cpp"
    break;

  case 34:
#line 662 "bison_parser.y"
                           {(yyval.cmd_reindex_t) = new CmdReindex(); (yyval.cmd_reindex_t)->sub_type_ = CASE1; (yyval.cmd_reindex_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_reindex_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 5151 "bison_parser.cpp"
    break;

  case 35:
#line 666 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.cmd_analyze_t) = (yyvsp[0].cmd_analyze_t);  }
#line 5157 "bison_parser.cpp"
    break;

  case 36:
#line 667 "bison_parser.y"
               {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE0;}
#line 5163 "bison_parser.cpp"
    break;

  case 37:
#line 668 "bison_parser.y"
                           {(yyval.cmd_analyze_t) = new CmdAnalyze(); (yyval.cmd_analyze_t)->sub_type_ = CASE1; (yyval.cmd_analyze_t)->table_name_ = (yyvsp[0].table_name_t); (yyval.cmd_analyze_t)->table_name_->table_name_->id_type_ = id_top_table_name;}
#line 5169 "bison_parser.cpp"
    break;

  case 38:
#line 672 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.cmd_attach_t) = (yyvsp[0].cmd_attach_t);  }
#line 5175 "bison_parser.cpp"
    break;

  case 39:
#line 673 "bison_parser.y"
                                  {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE0;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 5186 "bison_parser.cpp"
    break;

  case 40:
#line 679 "bison_parser.y"
                                           {
            (yyval.cmd_attach_t) = new CmdAttach();
            (yyval.cmd_attach_t)->sub_type_ = CASE1;
            (yyval.cmd_attach_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.cmd_attach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 5197 "bison_parser.cpp"
    break;

  case 41:
#line 688 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.cmd_detach_t) = (yyvsp[0].cmd_detach_t);  }
#line 5203 "bison_parser.cpp"
    break;

  case 42:
#line 689 "bison_parser.y"
                           {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE0;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 5213 "bison_parser.cpp"
    break;

  case 43:
#line 694 "bison_parser.y"
                                   {
            (yyval.cmd_detach_t) = new CmdDetach();
            (yyval.cmd_detach_t)->sub_type_ = CASE1;
            (yyval.cmd_detach_t)->schema_name_ = (yyvsp[0].schema_name_t);
    }
#line 5223 "bison_parser.cpp"
    break;

  case 44:
#line 702 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.pragma_key_t) = (yyvsp[0].pragma_key_t);  }
#line 5229 "bison_parser.cpp"
    break;

  case 45:
#line 703 "bison_parser.y"
                    {(yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE0; (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 5235 "bison_parser.cpp"
    break;

  case 46:
#line 704 "bison_parser.y"
                                    { (yyval.pragma_key_t) = new PragmaKey(); (yyval.pragma_key_t)->sub_type_ = CASE1; (yyval.pragma_key_t)->schema_name_ = (yyvsp[-2].schema_name_t); (yyval.pragma_key_t)->pragma_name_ = (yyvsp[0].pragma_name_t);}
#line 5241 "bison_parser.cpp"
    break;

  case 47:
#line 708 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.pragma_value_t) = (yyvsp[0].pragma_value_t);  }
#line 5247 "bison_parser.cpp"
    break;

  case 48:
#line 709 "bison_parser.y"
                    {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE0; (yyval.pragma_value_t)->num_literal_ = (yyvsp[0].num_literal_t);}
#line 5253 "bison_parser.cpp"
    break;

  case 49:
#line 710 "bison_parser.y"
                       {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE1; (yyval.pragma_value_t)->string_literal_ = (yyvsp[0].string_literal_t);}
#line 5259 "bison_parser.cpp"
    break;

  case 50:
#line 711 "bison_parser.y"
                   {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_value); free((yyvsp[0].sval));}
#line 5265 "bison_parser.cpp"
    break;

  case 51:
#line 712 "bison_parser.y"
           {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("ON", id_pragma_value); }
#line 5271 "bison_parser.cpp"
    break;

  case 52:
#line 713 "bison_parser.y"
               {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DELETE", id_pragma_value); }
#line 5277 "bison_parser.cpp"
    break;

  case 53:
#line 714 "bison_parser.y"
                {(yyval.pragma_value_t) = new PragmaValue(); (yyval.pragma_value_t)->sub_type_ = CASE2; (yyval.pragma_value_t)->id_ = new Identifier("DEFAULT", id_pragma_value); }
#line 5283 "bison_parser.cpp"
    break;

  case 54:
#line 718 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.schema_name_t) = (yyvsp[0].schema_name_t);  }
#line 5289 "bison_parser.cpp"
    break;

  case 55:
#line 719 "bison_parser.y"
                   {
            (yyval.schema_name_t) = new SchemaName(); (yyval.schema_name_t)->id_ = new Identifier((yyvsp[0].sval), id_schema_name); free((yyvsp[0].sval));
            }
#line 5297 "bison_parser.cpp"
    break;

  case 56:
#line 725 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.pragma_name_t) = (yyvsp[0].pragma_name_t);  }
#line 5303 "bison_parser.cpp"
    break;

  case 57:
#line 726 "bison_parser.y"
                   {(yyval.pragma_name_t) = new PragmaName(); (yyval.pragma_name_t)->id_ = new Identifier((yyvsp[0].sval), id_pragma_name); free((yyvsp[0].sval));}
#line 5309 "bison_parser.cpp"
    break;

  case 58:
#line 732 "bison_parser.y"
                               { my_yyclearin; yyerrok; (yyval.preparable_statement_t) = (yyvsp[0].preparable_statement_t);  }
#line 5315 "bison_parser.cpp"
    break;

  case 59:
#line 733 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].select_statement_t); }
#line 5321 "bison_parser.cpp"
    break;

  case 60:
#line 734 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].import_statement_t); }
#line 5327 "bison_parser.cpp"
    break;

  case 61:
#line 735 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].create_statement_t); }
#line 5333 "bison_parser.cpp"
    break;

  case 62:
#line 736 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].insert_statement_t); }
#line 5339 "bison_parser.cpp"
    break;

  case 63:
#line 737 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 5345 "bison_parser.cpp"
    break;

  case 64:
#line 738 "bison_parser.y"
                           { (yyval.preparable_statement_t) = (yyvsp[0].delete_statement_t); }
#line 5351 "bison_parser.cpp"
    break;

  case 65:
#line 739 "bison_parser.y"
                         { (yyval.preparable_statement_t) = (yyvsp[0].update_statement_t); }
#line 5357 "bison_parser.cpp"
    break;

  case 66:
#line 740 "bison_parser.y"
                       { (yyval.preparable_statement_t) = (yyvsp[0].drop_statement_t); }
#line 5363 "bison_parser.cpp"
    break;

  case 67:
#line 741 "bison_parser.y"
                          { (yyval.preparable_statement_t) = (yyvsp[0].execute_statement_t); }
#line 5369 "bison_parser.cpp"
    break;

  case 68:
#line 742 "bison_parser.y"
                        {(yyval.preparable_statement_t) = (yyvsp[0].alter_statement_t);}
#line 5375 "bison_parser.cpp"
    break;

  case 69:
#line 746 "bison_parser.y"
                             { my_yyclearin; yyerrok; (yyval.rollback_statement_t) = (yyvsp[0].rollback_statement_t);  }
#line 5381 "bison_parser.cpp"
    break;

  case 70:
#line 747 "bison_parser.y"
                                                  {
            (yyval.rollback_statement_t) = new RollbackStatement();
            (yyval.rollback_statement_t)->opt_transaction_ = (yyvsp[-1].opt_transaction_t);
            (yyval.rollback_statement_t)->opt_to_savepoint_ = (yyvsp[0].opt_to_savepoint_t);
        }
#line 5391 "bison_parser.cpp"
    break;

  case 71:
#line 755 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_transaction_t) = (yyvsp[0].opt_transaction_t);  }
#line 5397 "bison_parser.cpp"
    break;

  case 72:
#line 756 "bison_parser.y"
                    {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE0;
            (yyval.opt_transaction_t)->str_val_ = string("TRANSACTION");
        }
#line 5407 "bison_parser.cpp"
    break;

  case 73:
#line 761 "bison_parser.y"
                   {
            (yyval.opt_transaction_t) = new OptTransaction();
            (yyval.opt_transaction_t)->sub_type_ = CASE1;
            (yyval.opt_transaction_t)->str_val_ = string("");
        }
#line 5417 "bison_parser.cpp"
    break;

  case 74:
#line 769 "bison_parser.y"
                          {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE0;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5427 "bison_parser.cpp"
    break;

  case 75:
#line 774 "bison_parser.y"
                                    {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE1;
            (yyval.opt_to_savepoint_t)->savepoint_name_ = (yyvsp[0].savepoint_name_t);
        }
#line 5437 "bison_parser.cpp"
    break;

  case 76:
#line 779 "bison_parser.y"
                   {
            (yyval.opt_to_savepoint_t) = new OptToSavepoint();
            (yyval.opt_to_savepoint_t)->sub_type_ = CASE2;
        }
#line 5446 "bison_parser.cpp"
    break;

  case 77:
#line 787 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.vacuum_statement_t) = (yyvsp[0].vacuum_statement_t);  }
#line 5452 "bison_parser.cpp"
    break;

  case 78:
#line 788 "bison_parser.y"
                                             {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE0;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[-2].opt_schema_name_t);
            (yyval.vacuum_statement_t)->file_path_ = (yyvsp[0].file_path_t);
        }
#line 5463 "bison_parser.cpp"
    break;

  case 79:
#line 794 "bison_parser.y"
                              {
            (yyval.vacuum_statement_t) = new VacuumStatement();
            (yyval.vacuum_statement_t)->sub_type_ = CASE1;
            (yyval.vacuum_statement_t)->opt_schema_name_ = (yyvsp[0].opt_schema_name_t);
        }
#line 5473 "bison_parser.cpp"
    break;

  case 80:
#line 802 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_schema_name_t) = (yyvsp[0].opt_schema_name_t);  }
#line 5479 "bison_parser.cpp"
    break;

  case 81:
#line 803 "bison_parser.y"
                    {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE0;
            (yyval.opt_schema_name_t)->schema_name_ = (yyvsp[0].schema_name_t);
        }
#line 5489 "bison_parser.cpp"
    break;

  case 82:
#line 808 "bison_parser.y"
                  {
            (yyval.opt_schema_name_t) = new OptSchemaName();
            (yyval.opt_schema_name_t)->sub_type_ = CASE1;
        }
#line 5498 "bison_parser.cpp"
    break;

  case 83:
#line 815 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.begin_statement_t) = (yyvsp[0].begin_statement_t);  }
#line 5504 "bison_parser.cpp"
    break;

  case 84:
#line 816 "bison_parser.y"
                              {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE0;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5514 "bison_parser.cpp"
    break;

  case 85:
#line 821 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE1;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5524 "bison_parser.cpp"
    break;

  case 86:
#line 826 "bison_parser.y"
                                       {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE2;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5534 "bison_parser.cpp"
    break;

  case 87:
#line 831 "bison_parser.y"
                                        {
            (yyval.begin_statement_t) = new BeginStatement();
            (yyval.begin_statement_t)->sub_type_ = CASE3;
            (yyval.begin_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5544 "bison_parser.cpp"
    break;

  case 88:
#line 839 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.commit_statement_t) = (yyvsp[0].commit_statement_t);  }
#line 5550 "bison_parser.cpp"
    break;

  case 89:
#line 840 "bison_parser.y"
                               {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE0;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5560 "bison_parser.cpp"
    break;

  case 90:
#line 845 "bison_parser.y"
                            {
            (yyval.commit_statement_t) = new CommitStatement();
            (yyval.commit_statement_t)->sub_type_ = CASE1;
            (yyval.commit_statement_t)->opt_transaction_ = (yyvsp[0].opt_transaction_t);
        }
#line 5570 "bison_parser.cpp"
    break;

  case 91:
#line 854 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.opt_upsert_clause_t) = (yyvsp[0].opt_upsert_clause_t);  }
#line 5576 "bison_parser.cpp"
    break;

  case 92:
#line 855 "bison_parser.y"
                      {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE0; (yyval.opt_upsert_clause_t)->upsert_clause_ = (yyvsp[0].upsert_clause_t);}
#line 5582 "bison_parser.cpp"
    break;

  case 93:
#line 856 "bison_parser.y"
                    {(yyval.opt_upsert_clause_t) = new OptUpsertClause(); (yyval.opt_upsert_clause_t)->sub_type_ = CASE1;}
#line 5588 "bison_parser.cpp"
    break;

  case 94:
#line 859 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.upsert_clause_t) = (yyvsp[0].upsert_clause_t);  }
#line 5594 "bison_parser.cpp"
    break;

  case 95:
#line 860 "bison_parser.y"
                               {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE0;
        }
#line 5603 "bison_parser.cpp"
    break;

  case 96:
#line 864 "bison_parser.y"
                                                        {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE1;
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[0].opt_where_t);
        }
#line 5614 "bison_parser.cpp"
    break;

  case 97:
#line 870 "bison_parser.y"
                                                                     {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE2;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-4].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-2].opt_where_t);
        }
#line 5625 "bison_parser.cpp"
    break;

  case 98:
#line 876 "bison_parser.y"
                                                                                              {
            (yyval.upsert_clause_t) = new UpsertClause();
            (yyval.upsert_clause_t)->sub_type_ = CASE3;
            (yyval.upsert_clause_t)->indexed_column_list_ = (yyvsp[-7].indexed_column_list_t);
            (yyval.upsert_clause_t)->opt_where1_ = (yyvsp[-5].opt_where_t);
            (yyval.upsert_clause_t)->assign_list_ = (yyvsp[-1].assign_list_t);
            (yyval.upsert_clause_t)->opt_where2_ = (yyvsp[0].opt_where_t);
        }
#line 5638 "bison_parser.cpp"
    break;

  case 99:
#line 888 "bison_parser.y"
                              { my_yyclearin; yyerrok; (yyval.indexed_column_list_t) = (yyvsp[0].indexed_column_list_t);  }
#line 5644 "bison_parser.cpp"
    break;

  case 100:
#line 889 "bison_parser.y"
                       {
            (yyval.indexed_column_list_t) = new IndexedColumnList();
            (yyval.indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
        }
#line 5653 "bison_parser.cpp"
    break;

  case 101:
#line 893 "bison_parser.y"
                                               {
            (yyvsp[-2].indexed_column_list_t)->v_indexed_column_list_.push_back((yyvsp[0].indexed_column_t));
            (yyval.indexed_column_list_t) = (yyvsp[-2].indexed_column_list_t);
        }
#line 5662 "bison_parser.cpp"
    break;

  case 102:
#line 900 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.indexed_column_t) = (yyvsp[0].indexed_column_t);  }
#line 5668 "bison_parser.cpp"
    break;

  case 103:
#line 901 "bison_parser.y"
                                        {
            (yyval.indexed_column_t) = new IndexedColumn();
            (yyval.indexed_column_t)->expr_ = (yyvsp[-2].expr_t);
            (yyval.indexed_column_t)->opt_collate_ = (yyvsp[-1].opt_collate_t);
            (yyval.indexed_column_t)->opt_order_type_ = (yyvsp[0].opt_order_type_t);
        }
#line 5679 "bison_parser.cpp"
    break;

  case 104:
#line 910 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.opt_collate_t) = (yyvsp[0].opt_collate_t);  }
#line 5685 "bison_parser.cpp"
    break;

  case 105:
#line 911 "bison_parser.y"
                               {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE0;
            (yyval.opt_collate_t)->collation_name_ = (yyvsp[0].collation_name_t);
        }
#line 5695 "bison_parser.cpp"
    break;

  case 106:
#line 916 "bison_parser.y"
                   {
            (yyval.opt_collate_t) = new OptCollate();
            (yyval.opt_collate_t)->sub_type_ = CASE1;
            (yyval.opt_collate_t)->str_val_ = string("");
        }
#line 5705 "bison_parser.cpp"
    break;

  case 107:
#line 925 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.assign_list_t) = (yyvsp[0].assign_list_t);  }
#line 5711 "bison_parser.cpp"
    break;

  case 108:
#line 926 "bison_parser.y"
                      {
            (yyval.assign_list_t) = new AssignList();
            (yyval.assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));

        }
#line 5721 "bison_parser.cpp"
    break;

  case 109:
#line 931 "bison_parser.y"
                                      {
            (yyvsp[-2].assign_list_t)->v_assign_list_.push_back((yyvsp[0].assign_clause_t));
            (yyval.assign_list_t) = (yyvsp[-2].assign_list_t);
        }
#line 5730 "bison_parser.cpp"
    break;

  case 110:
#line 939 "bison_parser.y"
                   { my_yyclearin; yyerrok; (yyval.opt_null_t) = (yyvsp[0].opt_null_t);  }
#line 5736 "bison_parser.cpp"
    break;

  case 111:
#line 940 "bison_parser.y"
                    {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS FIRST");
        }
#line 5745 "bison_parser.cpp"
    break;

  case 112:
#line 944 "bison_parser.y"
                   {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("NULLS LAST");
        }
#line 5754 "bison_parser.cpp"
    break;

  case 113:
#line 948 "bison_parser.y"
        {
            (yyval.opt_null_t) = new OptNull();
            (yyval.opt_null_t)->str_val_ = string("");
        }
#line 5763 "bison_parser.cpp"
    break;

  case 114:
#line 955 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.assign_clause_t) = (yyvsp[0].assign_clause_t);  }
#line 5769 "bison_parser.cpp"
    break;

  case 115:
#line 956 "bison_parser.y"
                                  {
            (yyval.assign_clause_t) = new AssignClause();
            (yyval.assign_clause_t)->column_name_list_ = (yyvsp[-2].column_name_list_t);
            (yyval.assign_clause_t)->expr_ = (yyvsp[0].expr_t);
        }
#line 5779 "bison_parser.cpp"
    break;

  case 116:
#line 964 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.column_name_list_t) = (yyvsp[0].column_name_list_t);  }
#line 5785 "bison_parser.cpp"
    break;

  case 117:
#line 965 "bison_parser.y"
                    {
            (yyval.column_name_list_t) = new ColumnNameList();
            (yyval.column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
        }
#line 5794 "bison_parser.cpp"
    break;

  case 118:
#line 969 "bison_parser.y"
                                         {
            (yyvsp[-2].column_name_list_t)->v_column_name_list_.push_back((yyvsp[0].column_name_t));
            (yyval.column_name_list_t) = (yyvsp[-2].column_name_list_t);
        }
#line 5803 "bison_parser.cpp"
    break;

  case 119:
#line 976 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.collation_name_t) = (yyvsp[0].collation_name_t);  }
#line 5809 "bison_parser.cpp"
    break;

  case 120:
#line 977 "bison_parser.y"
                   {
            (yyval.collation_name_t) = new CollationName(); 
            (yyval.collation_name_t)->id_ = new Identifier((yyvsp[0].sval), id_collation_name); 
            free((yyvsp[0].sval));
        }
#line 5819 "bison_parser.cpp"
    break;

  case 121:
#line 989 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.optional_hints_t) = (yyvsp[0].optional_hints_t);  }
#line 5825 "bison_parser.cpp"
    break;

  case 122:
#line 990 "bison_parser.y"
                                { 
        (yyval.optional_hints_t) = new OptionalHints();
        (yyval.optional_hints_t)->sub_type_ = CASE0;
        (yyval.optional_hints_t)->hint_list_ = (yyvsp[-1].hint_list_t); 
        }
#line 5835 "bison_parser.cpp"
    break;

  case 123:
#line 995 "bison_parser.y"
                { (yyval.optional_hints_t) = new OptionalHints(); (yyval.optional_hints_t)->sub_type_ = CASE1;}
#line 5841 "bison_parser.cpp"
    break;

  case 124:
#line 1000 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.hint_list_t) = (yyvsp[0].hint_list_t);  }
#line 5847 "bison_parser.cpp"
    break;

  case 125:
#line 1001 "bison_parser.y"
           { 
          (yyval.hint_list_t) = new HintList();
          (yyval.hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); 
          }
#line 5856 "bison_parser.cpp"
    break;

  case 126:
#line 1005 "bison_parser.y"
                         { (yyvsp[-2].hint_list_t)->v_hint_list_.push_back((yyvsp[0].hint_t)); (yyval.hint_list_t) = (yyvsp[-2].hint_list_t); }
#line 5862 "bison_parser.cpp"
    break;

  case 127:
#line 1009 "bison_parser.y"
               { my_yyclearin; yyerrok; (yyval.hint_t) = (yyvsp[0].hint_t);  }
#line 5868 "bison_parser.cpp"
    break;

  case 128:
#line 1010 "bison_parser.y"
                   {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE1;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 5879 "bison_parser.cpp"
    break;

  case 129:
#line 1016 "bison_parser.y"
                                      {
            (yyval.hint_t) = new Hint();
            (yyval.hint_t)->sub_type_ = CASE0;
            (yyval.hint_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.hint_t)->literal_list_ = (yyvsp[-1].literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 5891 "bison_parser.cpp"
    break;

  case 130:
#line 1030 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.prepare_statement_t) = (yyvsp[0].prepare_statement_t);  }
#line 5897 "bison_parser.cpp"
    break;

  case 131:
#line 1031 "bison_parser.y"
                                                     {
            (yyval.prepare_statement_t) = new PrepareStatement();
            (yyval.prepare_statement_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.prepare_statement_t)->prep_target_que_ = (yyvsp[0].prepare_target_query_t);
            free((yyvsp[-2].sval));
        }
#line 5908 "bison_parser.cpp"
    break;

  case 132:
#line 1040 "bison_parser.y"
                               { my_yyclearin; yyerrok; (yyval.prepare_target_query_t) = (yyvsp[0].prepare_target_query_t);  }
#line 5914 "bison_parser.cpp"
    break;

  case 133:
#line 1041 "bison_parser.y"
        {
            (yyval.prepare_target_query_t) = new PrepareTargetQuery();
            (yyval.prepare_target_query_t)->prep_target_que_ = "'" + string((yyvsp[0].sval)) + "'";
            free((yyvsp[0].sval));
        }
#line 5924 "bison_parser.cpp"
    break;

  case 134:
#line 1049 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.execute_statement_t) = (yyvsp[0].execute_statement_t);  }
#line 5930 "bison_parser.cpp"
    break;

  case 135:
#line 1050 "bison_parser.y"
                           {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE0;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 5941 "bison_parser.cpp"
    break;

  case 136:
#line 1056 "bison_parser.y"
                                                    {
            (yyval.execute_statement_t) = new ExecuteStatement();
            (yyval.execute_statement_t)->sub_type_ = CASE1;
            (yyval.execute_statement_t)->id_ = new Identifier((yyvsp[-3].sval));
            (yyval.execute_statement_t)->opt_literal_list_ = (yyvsp[-1].opt_literal_list_t);
            free((yyvsp[-3].sval));
        }
#line 5953 "bison_parser.cpp"
    break;

  case 137:
#line 1070 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.import_statement_t) = (yyvsp[0].import_statement_t);  }
#line 5959 "bison_parser.cpp"
    break;

  case 138:
#line 1071 "bison_parser.y"
                                                                    {
            (yyval.import_statement_t) = new ImportStatement();
            (yyval.import_statement_t)->import_file_type_ = (yyvsp[-4].import_file_type_t);
            (yyval.import_statement_t)->file_path_ = (yyvsp[-2].file_path_t);
            (yyval.import_statement_t)->table_name_ = (yyvsp[0].table_name_t);
        }
#line 5970 "bison_parser.cpp"
    break;

  case 139:
#line 1080 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.import_file_type_t) = (yyvsp[0].import_file_type_t);  }
#line 5976 "bison_parser.cpp"
    break;

  case 140:
#line 1081 "bison_parser.y"
            { (yyval.import_file_type_t) = new ImportFileType(); (yyval.import_file_type_t)->str_val_ = "CSV"; }
#line 5982 "bison_parser.cpp"
    break;

  case 141:
#line 1085 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.file_path_t) = (yyvsp[0].file_path_t);  }
#line 5988 "bison_parser.cpp"
    break;

  case 142:
#line 1086 "bison_parser.y"
                       { 
            (yyval.file_path_t) = new FilePath();
            (yyval.file_path_t)->str_val_ = (yyvsp[0].string_literal_t)->str_val_;
            delete((yyvsp[0].string_literal_t));
         }
#line 5998 "bison_parser.cpp"
    break;

  case 143:
#line 1100 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.show_statement_t) = (yyvsp[0].show_statement_t);  }
#line 6004 "bison_parser.cpp"
    break;

  case 144:
#line 1101 "bison_parser.y"
                    {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE0;
        }
#line 6013 "bison_parser.cpp"
    break;

  case 145:
#line 1105 "bison_parser.y"
                                {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE1;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 6024 "bison_parser.cpp"
    break;

  case 146:
#line 1111 "bison_parser.y"
                            {
            (yyval.show_statement_t) = new ShowStatement();
            (yyval.show_statement_t)->sub_type_ = CASE2;
            (yyval.show_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.show_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 6035 "bison_parser.cpp"
    break;

  case 147:
#line 1126 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.alter_statement_t) = (yyvsp[0].alter_statement_t);  }
#line 6041 "bison_parser.cpp"
    break;

  case 148:
#line 1127 "bison_parser.y"
                                                    {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE0;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->table_name2_ = (yyvsp[0].table_name_t);
	}
#line 6052 "bison_parser.cpp"
    break;

  case 149:
#line 1133 "bison_parser.y"
                                                                            {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE1;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-5].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-3].opt_column_t);
        (yyval.alter_statement_t)->column_name1_ = (yyvsp[-2].column_name_t);
        (yyval.alter_statement_t)->column_name2_ = (yyvsp[0].column_name_t);
	}
#line 6065 "bison_parser.cpp"
    break;

  case 150:
#line 1141 "bison_parser.y"
                                                         {
		(yyval.alter_statement_t) = new AlterStatement();
		(yyval.alter_statement_t)->sub_type_ = CASE2;
        (yyval.alter_statement_t)->table_name1_ = (yyvsp[-3].table_name_t);
        (yyval.alter_statement_t)->opt_column_ = (yyvsp[-1].opt_column_t);
        (yyval.alter_statement_t)->column_def_ = (yyvsp[0].column_def_t);
	}
#line 6077 "bison_parser.cpp"
    break;

  case 151:
#line 1151 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.opt_column_t) = (yyvsp[0].opt_column_t);  }
#line 6083 "bison_parser.cpp"
    break;

  case 152:
#line 1152 "bison_parser.y"
               {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE0;
        (yyval.opt_column_t)->str_val_ = string("COLUMN");
	}
#line 6093 "bison_parser.cpp"
    break;

  case 153:
#line 1157 "bison_parser.y"
                   {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->sub_type_ = CASE1;
        (yyval.opt_column_t)->str_val_ = string("");
	}
#line 6103 "bison_parser.cpp"
    break;

  case 154:
#line 1171 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.create_statement_t) = (yyvsp[0].create_statement_t);  }
#line 6109 "bison_parser.cpp"
    break;

  case 155:
#line 1172 "bison_parser.y"
                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE0;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-5].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.create_statement_t)->file_path_ = (yyvsp[0].file_path_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 6122 "bison_parser.cpp"
    break;

  case 156:
#line 1180 "bison_parser.y"
                                                                            {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE1;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-4].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-3].table_name_t);
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-1].column_def_comma_list_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 6135 "bison_parser.cpp"
    break;

  case 157:
#line 1188 "bison_parser.y"
                                                                   {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE2;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->select_statement_ = (yyvsp[0].select_statement_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 6148 "bison_parser.cpp"
    break;

  case 158:
#line 1196 "bison_parser.y"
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
#line 6167 "bison_parser.cpp"
    break;

  case 159:
#line 1211 "bison_parser.y"
                                                                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE4;
            (yyval.create_statement_t)->opt_unique_ = (yyvsp[-9].opt_unique_t);
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-7].opt_not_exists_t);
            (yyval.create_statement_t)->index_name_ = (yyvsp[-6].index_name_t);   
            (yyval.create_statement_t)->table_name_ = (yyvsp[-4].table_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.create_statement_t)->ident_commalist_ = (yyvsp[-2].ident_commalist_t);
            for(auto &i: (yyval.create_statement_t)->ident_commalist_->v_iden_comma_list_){
                i->id_type_ = id_column_name;
            }
            (yyval.create_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
        }
#line 6186 "bison_parser.cpp"
    break;

  case 160:
#line 1225 "bison_parser.y"
                                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE5;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-3].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-2].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[0].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
        }
#line 6199 "bison_parser.cpp"
    break;

  case 161:
#line 1233 "bison_parser.y"
                                                                                                       {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE6;
            (yyval.create_statement_t)->opt_not_exists_ = (yyvsp[-6].opt_not_exists_t);
            (yyval.create_statement_t)->table_name_ = (yyvsp[-5].table_name_t);
            (yyval.create_statement_t)->module_name_ = (yyvsp[-3].module_name_t);
            (yyval.create_statement_t)->table_name_->table_name_->id_type_ = id_create_table_name;
            (yyval.create_statement_t)->column_def_comma_list_ = (yyvsp[-1].column_def_comma_list_t);
        }
#line 6213 "bison_parser.cpp"
    break;

  case 162:
#line 1242 "bison_parser.y"
                                                          {
            (yyval.create_statement_t) = new CreateStatement();
            (yyval.create_statement_t)->sub_type_ = CASE7;
            (yyval.create_statement_t)->trigger_declare_ = (yyvsp[-3].trigger_declare_t);
            (yyval.create_statement_t)->trigger_cmd_list_ = (yyvsp[-1].trigger_cmd_list_t);
        }
#line 6224 "bison_parser.cpp"
    break;

  case 163:
#line 1251 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.opt_unique_t) = (yyvsp[0].opt_unique_t);  }
#line 6230 "bison_parser.cpp"
    break;

  case 164:
#line 1252 "bison_parser.y"
               {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("UNIQUE");}
#line 6236 "bison_parser.cpp"
    break;

  case 165:
#line 1253 "bison_parser.y"
                  {(yyval.opt_unique_t) = new OptUnique(); (yyval.opt_unique_t)->str_val_ = string("");}
#line 6242 "bison_parser.cpp"
    break;

  case 166:
#line 1257 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.index_name_t) = (yyvsp[0].index_name_t);  }
#line 6248 "bison_parser.cpp"
    break;

  case 167:
#line 1258 "bison_parser.y"
                   {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 6254 "bison_parser.cpp"
    break;

  case 168:
#line 1259 "bison_parser.y"
                                    {(yyval.index_name_t) = new IndexName(); (yyval.index_name_t)->id_ = new Identifier((yyvsp[0].sval), id_index_name); free((yyvsp[0].sval));}
#line 6260 "bison_parser.cpp"
    break;

  case 169:
#line 1263 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.trigger_declare_t) = (yyvsp[0].trigger_declare_t);  }
#line 6266 "bison_parser.cpp"
    break;

  case 170:
#line 1264 "bison_parser.y"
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
#line 6282 "bison_parser.cpp"
    break;

  case 171:
#line 1278 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.opt_tmp_t) = (yyvsp[0].opt_tmp_t);  }
#line 6288 "bison_parser.cpp"
    break;

  case 172:
#line 1279 "bison_parser.y"
             {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("TEMP");}
#line 6294 "bison_parser.cpp"
    break;

  case 173:
#line 1280 "bison_parser.y"
                     {(yyval.opt_tmp_t) = new OptTmp(); (yyval.opt_tmp_t)->str_val_ = string("");}
#line 6300 "bison_parser.cpp"
    break;

  case 174:
#line 1284 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.trigger_name_t) = (yyvsp[0].trigger_name_t);  }
#line 6306 "bison_parser.cpp"
    break;

  case 175:
#line 1285 "bison_parser.y"
                   {(yyval.trigger_name_t) = new TriggerName(); (yyval.trigger_name_t)->id_ = new Identifier((yyvsp[0].sval), id_trigger_name); free((yyvsp[0].sval));}
#line 6312 "bison_parser.cpp"
    break;

  case 176:
#line 1289 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.opt_trigger_time_t) = (yyvsp[0].opt_trigger_time_t);  }
#line 6318 "bison_parser.cpp"
    break;

  case 177:
#line 1290 "bison_parser.y"
               {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("BEFORE");}
#line 6324 "bison_parser.cpp"
    break;

  case 178:
#line 1291 "bison_parser.y"
              {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("AFTER");}
#line 6330 "bison_parser.cpp"
    break;

  case 179:
#line 1292 "bison_parser.y"
                   {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("INSTEAD OF");}
#line 6336 "bison_parser.cpp"
    break;

  case 180:
#line 1293 "bison_parser.y"
                    {(yyval.opt_trigger_time_t) = new OptTriggerTime(); (yyval.opt_trigger_time_t)->str_val_ = string("");}
#line 6342 "bison_parser.cpp"
    break;

  case 181:
#line 1297 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.trigger_event_t) = (yyvsp[0].trigger_event_t);  }
#line 6348 "bison_parser.cpp"
    break;

  case 182:
#line 1298 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE0;}
#line 6354 "bison_parser.cpp"
    break;

  case 183:
#line 1299 "bison_parser.y"
               {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE1;}
#line 6360 "bison_parser.cpp"
    break;

  case 184:
#line 1300 "bison_parser.y"
                                  {(yyval.trigger_event_t) = new TriggerEvent(); (yyval.trigger_event_t)->sub_type_ = CASE2; (yyval.trigger_event_t)->opt_of_column_list_ = (yyvsp[0].opt_of_column_list_t);}
#line 6366 "bison_parser.cpp"
    break;

  case 185:
#line 1304 "bison_parser.y"
                             { my_yyclearin; yyerrok; (yyval.opt_of_column_list_t) = (yyvsp[0].opt_of_column_list_t);  }
#line 6372 "bison_parser.cpp"
    break;

  case 186:
#line 1305 "bison_parser.y"
                           {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE0; (yyval.opt_of_column_list_t)->ident_commalist_ = (yyvsp[0].ident_commalist_t);}
#line 6378 "bison_parser.cpp"
    break;

  case 187:
#line 1306 "bison_parser.y"
                    {(yyval.opt_of_column_list_t) = new OptOfColumnList(); (yyval.opt_of_column_list_t)->sub_type_ = CASE1;}
#line 6384 "bison_parser.cpp"
    break;

  case 188:
#line 1310 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.opt_for_each_t) = (yyvsp[0].opt_for_each_t);  }
#line 6390 "bison_parser.cpp"
    break;

  case 189:
#line 1311 "bison_parser.y"
                     {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("FOR EACH ROW");}
#line 6396 "bison_parser.cpp"
    break;

  case 190:
#line 1312 "bison_parser.y"
                    {(yyval.opt_for_each_t) = new OptForEach(); (yyval.opt_for_each_t)->str_val_ = string("");}
#line 6402 "bison_parser.cpp"
    break;

  case 191:
#line 1316 "bison_parser.y"
                   { my_yyclearin; yyerrok; (yyval.opt_when_t) = (yyvsp[0].opt_when_t);  }
#line 6408 "bison_parser.cpp"
    break;

  case 192:
#line 1317 "bison_parser.y"
                  {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE0; (yyval.opt_when_t)->expr_ = (yyvsp[0].expr_t);}
#line 6414 "bison_parser.cpp"
    break;

  case 193:
#line 1318 "bison_parser.y"
                    {(yyval.opt_when_t) = new OptWhen(); (yyval.opt_when_t)->sub_type_ = CASE1;}
#line 6420 "bison_parser.cpp"
    break;

  case 194:
#line 1322 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.trigger_cmd_list_t) = (yyvsp[0].trigger_cmd_list_t);  }
#line 6426 "bison_parser.cpp"
    break;

  case 195:
#line 1323 "bison_parser.y"
                        {(yyval.trigger_cmd_list_t) = new TriggerCmdList(); if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyval.trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t));}
#line 6432 "bison_parser.cpp"
    break;

  case 196:
#line 1324 "bison_parser.y"
                                         { if ((yyvsp[-1].trigger_cmd_t) != NULL) (yyvsp[-2].trigger_cmd_list_t)->v_trigger_cmd_list_.push_back((yyvsp[-1].trigger_cmd_t)); (yyval.trigger_cmd_list_t) = (yyvsp[-2].trigger_cmd_list_t);}
#line 6438 "bison_parser.cpp"
    break;

  case 197:
#line 1328 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.trigger_cmd_t) = (yyvsp[0].trigger_cmd_t);  }
#line 6444 "bison_parser.cpp"
    break;

  case 198:
#line 1329 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].select_statement_t);}
#line 6450 "bison_parser.cpp"
    break;

  case 199:
#line 1330 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].update_statement_t);}
#line 6456 "bison_parser.cpp"
    break;

  case 200:
#line 1331 "bison_parser.y"
                         { if ((yyvsp[0].insert_statement_t) == NULL) (yyval.trigger_cmd_t) = NULL; else { (yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].insert_statement_t); } }
#line 6462 "bison_parser.cpp"
    break;

  case 201:
#line 1332 "bison_parser.y"
                         {(yyval.trigger_cmd_t) = new TriggerCmd(); (yyval.trigger_cmd_t)->stmt_ = (yyvsp[0].delete_statement_t);}
#line 6468 "bison_parser.cpp"
    break;

  case 202:
#line 1336 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.module_name_t) = (yyvsp[0].module_name_t);  }
#line 6474 "bison_parser.cpp"
    break;

  case 203:
#line 1337 "bison_parser.y"
                   {(yyval.module_name_t) = new ModuleName(); (yyval.module_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 6480 "bison_parser.cpp"
    break;

  case 204:
#line 1342 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.opt_not_exists_t) = (yyvsp[0].opt_not_exists_t);  }
#line 6486 "bison_parser.cpp"
    break;

  case 205:
#line 1343 "bison_parser.y"
                      { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE0; }
#line 6492 "bison_parser.cpp"
    break;

  case 206:
#line 1344 "bison_parser.y"
                    { (yyval.opt_not_exists_t) = new OptNotExists(); (yyval.opt_not_exists_t)->sub_type_ = CASE1; }
#line 6498 "bison_parser.cpp"
    break;

  case 207:
#line 1348 "bison_parser.y"
                               { my_yyclearin; yyerrok; (yyval.column_def_comma_list_t) = (yyvsp[0].column_def_comma_list_t);  }
#line 6504 "bison_parser.cpp"
    break;

  case 208:
#line 1349 "bison_parser.y"
                   { 
            (yyval.column_def_comma_list_t) = new ColumnDefCommaList(); 
            (yyval.column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
            }
#line 6513 "bison_parser.cpp"
    break;

  case 209:
#line 1353 "bison_parser.y"
                                            { 
        (yyvsp[-2].column_def_comma_list_t)->v_column_def_comma_list_.push_back((yyvsp[0].column_def_t)); 
        (yyval.column_def_comma_list_t) = (yyvsp[-2].column_def_comma_list_t); 
        }
#line 6522 "bison_parser.cpp"
    break;

  case 210:
#line 1360 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.column_def_t) = (yyvsp[0].column_def_t);  }
#line 6528 "bison_parser.cpp"
    break;

  case 211:
#line 1361 "bison_parser.y"
                                                  {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier((yyvsp[-2].sval), id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
            free((yyvsp[-2].sval)); 
        }
#line 6540 "bison_parser.cpp"
    break;

  case 212:
#line 1368 "bison_parser.y"
                                               {
            (yyval.column_def_t) = new ColumnDef();
			(yyval.column_def_t)->id_ = new Identifier("rowid", id_create_column_name);
            (yyval.column_def_t)->column_type_ = (yyvsp[-1].column_type_t);
            (yyval.column_def_t)->opt_column_arglist_ = (yyvsp[0].opt_column_arglist_t);
        }
#line 6551 "bison_parser.cpp"
    break;

  case 213:
#line 1377 "bison_parser.y"
                             { my_yyclearin; yyerrok; (yyval.opt_column_arglist_t) = (yyvsp[0].opt_column_arglist_t);  }
#line 6557 "bison_parser.cpp"
    break;

  case 214:
#line 1378 "bison_parser.y"
                       {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE0; (yyval.opt_column_arglist_t)->column_arglist_ = (yyvsp[0].column_arglist_t);}
#line 6563 "bison_parser.cpp"
    break;

  case 215:
#line 1379 "bison_parser.y"
                    {(yyval.opt_column_arglist_t) = new OptColumnArglist(); (yyval.opt_column_arglist_t)->sub_type_ = CASE1;}
#line 6569 "bison_parser.cpp"
    break;

  case 216:
#line 1383 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.column_arglist_t) = (yyvsp[0].column_arglist_t);  }
#line 6575 "bison_parser.cpp"
    break;

  case 217:
#line 1384 "bison_parser.y"
                                  {
            if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-1].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-1].column_arglist_t);
            }
#line 6584 "bison_parser.cpp"
    break;

  case 218:
#line 1388 "bison_parser.y"
                   {
        (yyval.column_arglist_t) = new ColumnArglist(); 
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
        }
#line 6593 "bison_parser.cpp"
    break;

  case 219:
#line 1392 "bison_parser.y"
                                       {
        (yyval.column_arglist_t) = new ColumnArglist();
        if((yyvsp[0].column_arg_t) != NULL) (yyval.column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
    }
#line 6602 "bison_parser.cpp"
    break;

  case 220:
#line 1396 "bison_parser.y"
                                                      {
	    if ((yyvsp[0].column_arg_t) != NULL) (yyvsp[-3].column_arglist_t)->v_column_arg_.push_back((yyvsp[0].column_arg_t));
            (yyval.column_arglist_t) = (yyvsp[-3].column_arglist_t);
    }
#line 6611 "bison_parser.cpp"
    break;

  case 221:
#line 1403 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.column_arg_t) = (yyvsp[0].column_arg_t);  }
#line 6617 "bison_parser.cpp"
    break;

  case 222:
#line 1404 "bison_parser.y"
                             {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE0; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6623 "bison_parser.cpp"
    break;

  case 223:
#line 1405 "bison_parser.y"
                                 {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE1; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6629 "bison_parser.cpp"
    break;

  case 224:
#line 1406 "bison_parser.y"
                                                               {
                (yyval.column_arg_t) = new ColumnArg(); 
                (yyval.column_arg_t)->sub_type_ = CASE2; 
                (yyval.column_arg_t)->opt_order_type_ = (yyvsp[-2].opt_order_type_t);
                (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[-1].opt_on_conflict_t);
                (yyval.column_arg_t)->opt_autoinc_ = (yyvsp[0].opt_autoinc_t);
        }
#line 6641 "bison_parser.cpp"
    break;

  case 225:
#line 1413 "bison_parser.y"
                               {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE3; (yyval.column_arg_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);}
#line 6647 "bison_parser.cpp"
    break;

  case 226:
#line 1414 "bison_parser.y"
                                         {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE4; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6653 "bison_parser.cpp"
    break;

  case 227:
#line 1415 "bison_parser.y"
                        {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE5; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6659 "bison_parser.cpp"
    break;

  case 228:
#line 1416 "bison_parser.y"
                           {(yyval.column_arg_t) = new ColumnArg(); (yyval.column_arg_t)->sub_type_ = CASE6; (yyval.column_arg_t)->expr_ = (yyvsp[-1].expr_t);}
#line 6665 "bison_parser.cpp"
    break;

  case 229:
#line 1419 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_on_conflict_t) = (yyvsp[0].opt_on_conflict_t);  }
#line 6671 "bison_parser.cpp"
    break;

  case 230:
#line 1420 "bison_parser.y"
                                 {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE0; (yyval.opt_on_conflict_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 6677 "bison_parser.cpp"
    break;

  case 231:
#line 1421 "bison_parser.y"
                    {(yyval.opt_on_conflict_t) = new OptOnConflict(); (yyval.opt_on_conflict_t)->sub_type_ = CASE1;}
#line 6683 "bison_parser.cpp"
    break;

  case 232:
#line 1425 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.resolve_type_t) = (yyvsp[0].resolve_type_t);  }
#line 6689 "bison_parser.cpp"
    break;

  case 233:
#line 1426 "bison_parser.y"
               {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("IGNORE");}
#line 6695 "bison_parser.cpp"
    break;

  case 234:
#line 1427 "bison_parser.y"
                {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("REPLACE");}
#line 6701 "bison_parser.cpp"
    break;

  case 235:
#line 1428 "bison_parser.y"
                 {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ROLLBACK");}
#line 6707 "bison_parser.cpp"
    break;

  case 236:
#line 1429 "bison_parser.y"
              {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("ABORT");}
#line 6713 "bison_parser.cpp"
    break;

  case 237:
#line 1430 "bison_parser.y"
             {(yyval.resolve_type_t) = new ResolveType(); (yyval.resolve_type_t)->str_val_ = string("FAIL");}
#line 6719 "bison_parser.cpp"
    break;

  case 238:
#line 1434 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.opt_autoinc_t) = (yyvsp[0].opt_autoinc_t);  }
#line 6725 "bison_parser.cpp"
    break;

  case 239:
#line 1435 "bison_parser.y"
                 {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("AUTOINCR");}
#line 6731 "bison_parser.cpp"
    break;

  case 240:
#line 1436 "bison_parser.y"
                    {(yyval.opt_autoinc_t) = new OptAutoinc(); (yyval.opt_autoinc_t)->str_val_ = string("");}
#line 6737 "bison_parser.cpp"
    break;

  case 241:
#line 1441 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.column_type_t) = (yyvsp[0].column_type_t);  }
#line 6743 "bison_parser.cpp"
    break;

  case 242:
#line 1442 "bison_parser.y"
            { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INT"); }
#line 6749 "bison_parser.cpp"
    break;

  case 243:
#line 1443 "bison_parser.y"
                { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("INTEGER"); }
#line 6755 "bison_parser.cpp"
    break;

  case 244:
#line 1444 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("LONG"); }
#line 6761 "bison_parser.cpp"
    break;

  case 245:
#line 1445 "bison_parser.y"
              { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("FLOAT"); }
#line 6767 "bison_parser.cpp"
    break;

  case 246:
#line 1446 "bison_parser.y"
               { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DOUBLE"); }
#line 6773 "bison_parser.cpp"
    break;

  case 247:
#line 1447 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("REAL"); }
#line 6779 "bison_parser.cpp"
    break;

  case 248:
#line 1448 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("DATE"); }
#line 6785 "bison_parser.cpp"
    break;

  case 249:
#line 1449 "bison_parser.y"
                               { 
            (yyval.column_type_t) = new ColumnType();
            (yyval.column_type_t)->str_val_ = string("VARCHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 6794 "bison_parser.cpp"
    break;

  case 250:
#line 1453 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType(); 
            (yyval.column_type_t)->str_val_ = string("CHAR(") + to_string((yyvsp[-1].ival)) + ")"; 
            }
#line 6802 "bison_parser.cpp"
    break;

  case 251:
#line 1456 "bison_parser.y"
                            { (yyval.column_type_t) = new ColumnType();
	    (yyval.column_type_t)->str_val_ = string("REAL(") + to_string((yyvsp[-1].ival)) + ")";
	    }
#line 6810 "bison_parser.cpp"
    break;

  case 252:
#line 1459 "bison_parser.y"
             { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string("TEXT"); }
#line 6816 "bison_parser.cpp"
    break;

  case 253:
#line 1460 "bison_parser.y"
                                { (yyval.column_type_t) = new ColumnType();
    	(yyval.column_type_t)->str_val_ = string("DATETIME(") + to_string((yyvsp[-1].ival)) + ")";
    	}
#line 6824 "bison_parser.cpp"
    break;

  case 254:
#line 1463 "bison_parser.y"
                   { (yyval.column_type_t) = new ColumnType(); (yyval.column_type_t)->str_val_ = string(""); }
#line 6830 "bison_parser.cpp"
    break;

  case 255:
#line 1473 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.drop_statement_t) = (yyvsp[0].drop_statement_t);  }
#line 6836 "bison_parser.cpp"
    break;

  case 256:
#line 1474 "bison_parser.y"
                                         {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE0;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 6849 "bison_parser.cpp"
    break;

  case 257:
#line 1482 "bison_parser.y"
                                        {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE1;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.drop_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.drop_statement_t)->id_ = NULL;
        }
#line 6862 "bison_parser.cpp"
    break;

  case 258:
#line 1490 "bison_parser.y"
                                      {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE2;
            (yyval.drop_statement_t)->id_ = new Identifier((yyvsp[0].sval));
            free((yyvsp[0].sval));
        }
#line 6873 "bison_parser.cpp"
    break;

  case 259:
#line 1496 "bison_parser.y"
                                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE3;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-3].opt_exists_t);
            (yyval.drop_statement_t)->schema_name_ = (yyvsp[-2].schema_name_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 6885 "bison_parser.cpp"
    break;

  case 260:
#line 1504 "bison_parser.y"
                                           {
            (yyval.drop_statement_t) = new DropStatement();
            (yyval.drop_statement_t)->sub_type_ = CASE4;
            (yyval.drop_statement_t)->opt_exists_ = (yyvsp[-1].opt_exists_t);
            (yyval.drop_statement_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
    }
#line 6896 "bison_parser.cpp"
    break;

  case 261:
#line 1513 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.opt_exists_t) = (yyvsp[0].opt_exists_t);  }
#line 6902 "bison_parser.cpp"
    break;

  case 262:
#line 1514 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string("IF EXISTS"); }
#line 6908 "bison_parser.cpp"
    break;

  case 263:
#line 1515 "bison_parser.y"
                    { (yyval.opt_exists_t) = new OptExists(); (yyval.opt_exists_t)->str_val_=string(""); }
#line 6914 "bison_parser.cpp"
    break;

  case 264:
#line 1524 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.delete_statement_t) = (yyvsp[0].delete_statement_t);  }
#line 6920 "bison_parser.cpp"
    break;

  case 265:
#line 1525 "bison_parser.y"
                                         {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE0;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[-1].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;
            (yyval.delete_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
        }
#line 6932 "bison_parser.cpp"
    break;

  case 266:
#line 1535 "bison_parser.y"
                             { my_yyclearin; yyerrok; (yyval.delete_statement_t) = (yyvsp[0].delete_statement_t);  }
#line 6938 "bison_parser.cpp"
    break;

  case 267:
#line 1536 "bison_parser.y"
                            {
            (yyval.delete_statement_t) = new DeleteStatement();
            (yyval.delete_statement_t)->sub_type_ = CASE1;
            (yyval.delete_statement_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.delete_statement_t)->table_name_->table_name_->id_type_ = id_top_table_name;

        }
#line 6950 "bison_parser.cpp"
    break;

  case 268:
#line 1551 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.insert_statement_t) = (yyvsp[0].insert_statement_t);  }
#line 6956 "bison_parser.cpp"
    break;

  case 269:
#line 1552 "bison_parser.y"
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
#line 6976 "bison_parser.cpp"
    break;

  case 270:
#line 1567 "bison_parser.y"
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
#line 6996 "bison_parser.cpp"
    break;

  case 271:
#line 1587 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.super_list_t) = (yyvsp[0].super_list_t);  }
#line 7002 "bison_parser.cpp"
    break;

  case 272:
#line 1588 "bison_parser.y"
                            {
            (yyval.super_list_t) = new SuperList(); (yyval.super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
        }
#line 7010 "bison_parser.cpp"
    break;

  case 273:
#line 1591 "bison_parser.y"
                                           {
            (yyvsp[-4].super_list_t)->v_super_list_.push_back((yyvsp[-1].literal_list_t));
            (yyval.super_list_t) = (yyvsp[-4].super_list_t);
        }
#line 7019 "bison_parser.cpp"
    break;

  case 274:
#line 1598 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.insert_type_t) = (yyvsp[0].insert_type_t);  }
#line 7025 "bison_parser.cpp"
    break;

  case 275:
#line 1599 "bison_parser.y"
               { (yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE0; (yyval.insert_type_t)->str_val_ = string("INSERT"); }
#line 7031 "bison_parser.cpp"
    break;

  case 276:
#line 1600 "bison_parser.y"
                  {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE1; (yyval.insert_type_t)->str_val_  = string("REPLACE");}
#line 7037 "bison_parser.cpp"
    break;

  case 277:
#line 1601 "bison_parser.y"
                                 {(yyval.insert_type_t) = new InsertType(); (yyval.insert_type_t)->sub_type_ = CASE2; (yyval.insert_type_t)->resolve_type_ = (yyvsp[0].resolve_type_t);}
#line 7043 "bison_parser.cpp"
    break;

  case 278:
#line 1605 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_column_list_t) = (yyvsp[0].opt_column_list_t);  }
#line 7049 "bison_parser.cpp"
    break;

  case 279:
#line 1606 "bison_parser.y"
                                { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE0; (yyval.opt_column_list_t)->ident_comma_list_ = (yyvsp[-1].ident_commalist_t); }
#line 7055 "bison_parser.cpp"
    break;

  case 280:
#line 1607 "bison_parser.y"
                    { (yyval.opt_column_list_t) = new OptColumnList(); (yyval.opt_column_list_t)->sub_type_ = CASE1; }
#line 7061 "bison_parser.cpp"
    break;

  case 281:
#line 1617 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.update_statement_t) = (yyvsp[0].update_statement_t);  }
#line 7067 "bison_parser.cpp"
    break;

  case 282:
#line 1618 "bison_parser.y"
                                                                         {
        (yyval.update_statement_t) = new UpdateStatement();
        (yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
        (yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
        (yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 7078 "bison_parser.cpp"
    break;

  case 283:
#line 1624 "bison_parser.y"
                                                                                       {
    	(yyval.update_statement_t) = new UpdateStatement();
	(yyval.update_statement_t)->table_ref_name_no_alias_ = (yyvsp[-3].table_ref_name_no_alias_t); //had set id_top_table_name in table_ref_name_no_alias
	(yyval.update_statement_t)->update_clause_comma_list_ = (yyvsp[-1].update_clause_commalist_t);
	(yyval.update_statement_t)->opt_where_ = (yyvsp[0].opt_where_t);
    }
#line 7089 "bison_parser.cpp"
    break;

  case 284:
#line 1633 "bison_parser.y"
                                  { my_yyclearin; yyerrok; (yyval.update_clause_commalist_t) = (yyvsp[0].update_clause_commalist_t);  }
#line 7095 "bison_parser.cpp"
    break;

  case 285:
#line 1634 "bison_parser.y"
                      { 
            (yyval.update_clause_commalist_t) = new UpdateClauseCommalist(); 
            (yyval.update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
            }
#line 7104 "bison_parser.cpp"
    break;

  case 286:
#line 1638 "bison_parser.y"
                                                  { 
        (yyvsp[-2].update_clause_commalist_t)->v_update_clause_list_.push_back((yyvsp[0].update_clause_t)); 
        (yyval.update_clause_commalist_t) = (yyvsp[-2].update_clause_commalist_t); }
#line 7112 "bison_parser.cpp"
    break;

  case 287:
#line 1644 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.update_clause_t) = (yyvsp[0].update_clause_t);  }
#line 7118 "bison_parser.cpp"
    break;

  case 288:
#line 1645 "bison_parser.y"
                            {
            (yyval.update_clause_t) = new UpdateClause();
            (yyval.update_clause_t)->id_ = new Identifier((yyvsp[-2].sval), id_column_name);
            (yyval.update_clause_t)->expr_ = (yyvsp[0].expr_t);
            free((yyvsp[-2].sval));
        }
#line 7129 "bison_parser.cpp"
    break;

  case 289:
#line 1659 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.select_statement_t) = (yyvsp[0].select_statement_t);  }
#line 7135 "bison_parser.cpp"
    break;

  case 290:
#line 1660 "bison_parser.y"
                                          {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE0;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
        }
#line 7146 "bison_parser.cpp"
    break;

  case 291:
#line 1666 "bison_parser.y"
                                        {
            (yyval.select_statement_t) = new SelectStatement();
            (yyval.select_statement_t)->sub_type_ = CASE1;
            (yyval.select_statement_t)->opt_with_clause_ = (yyvsp[-1].opt_with_clause_t);
            (yyval.select_statement_t)->select_no_paren_ = (yyvsp[0].select_no_paren_t);
        }
#line 7157 "bison_parser.cpp"
    break;

  case 292:
#line 1672 "bison_parser.y"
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
#line 7173 "bison_parser.cpp"
    break;

  case 293:
#line 1686 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.select_with_paren_t) = (yyvsp[0].select_with_paren_t);  }
#line 7179 "bison_parser.cpp"
    break;

  case 294:
#line 1687 "bison_parser.y"
                                { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE0; (yyval.select_with_paren_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 7185 "bison_parser.cpp"
    break;

  case 295:
#line 1688 "bison_parser.y"
                                  { (yyval.select_with_paren_t) = new SelectWithParen(); (yyval.select_with_paren_t)->sub_type_ = CASE1; (yyval.select_with_paren_t)->select_with_paren_=(yyvsp[-1].select_with_paren_t);}
#line 7191 "bison_parser.cpp"
    break;

  case 296:
#line 1692 "bison_parser.y"
                                 { my_yyclearin; yyerrok; (yyval.select_paren_or_clause_t) = (yyvsp[0].select_paren_or_clause_t);  }
#line 7197 "bison_parser.cpp"
    break;

  case 297:
#line 1693 "bison_parser.y"
                          {(yyval.select_paren_or_clause_t) = new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE0; (yyval.select_paren_or_clause_t)->select_with_paren_=(yyvsp[0].select_with_paren_t);}
#line 7203 "bison_parser.cpp"
    break;

  case 298:
#line 1694 "bison_parser.y"
                      {(yyval.select_paren_or_clause_t)=new SelectParenOrClause(); (yyval.select_paren_or_clause_t)->sub_type_=CASE1; (yyval.select_paren_or_clause_t)->select_clause_=(yyvsp[0].select_clause_t);}
#line 7209 "bison_parser.cpp"
    break;

  case 299:
#line 1698 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.select_no_paren_t) = (yyvsp[0].select_no_paren_t);  }
#line 7215 "bison_parser.cpp"
    break;

  case 300:
#line 1699 "bison_parser.y"
                                          {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE0;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-2].select_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);
        }
#line 7227 "bison_parser.cpp"
    break;

  case 301:
#line 1706 "bison_parser.y"
                                                                              {
            (yyval.select_no_paren_t) = new SelectNoParen();
            (yyval.select_no_paren_t)->sub_type_ = CASE1;
            (yyval.select_no_paren_t)->select_clause_ = (yyvsp[-4].select_clause_t);
            (yyval.select_no_paren_t)->set_operator_ = (yyvsp[-3].set_operator_t);
            (yyval.select_no_paren_t)->select_paren_or_clause_ = (yyvsp[-2].select_paren_or_clause_t);
            (yyval.select_no_paren_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.select_no_paren_t)->opt_limit_ = (yyvsp[0].opt_limit_t);    
        }
#line 7241 "bison_parser.cpp"
    break;

  case 302:
#line 1718 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.set_operator_t) = (yyvsp[0].set_operator_t);  }
#line 7247 "bison_parser.cpp"
    break;

  case 303:
#line 1719 "bison_parser.y"
                         {
            (yyval.set_operator_t) = new SetOperator();
            (yyval.set_operator_t)->set_type_ = (yyvsp[-1].set_type_t);
            (yyval.set_operator_t)->opt_all_ = (yyvsp[0].opt_all_t);
            }
#line 7257 "bison_parser.cpp"
    break;

  case 304:
#line 1727 "bison_parser.y"
                   { my_yyclearin; yyerrok; (yyval.set_type_t) = (yyvsp[0].set_type_t);  }
#line 7263 "bison_parser.cpp"
    break;

  case 305:
#line 1728 "bison_parser.y"
              {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("UNION");}
#line 7269 "bison_parser.cpp"
    break;

  case 306:
#line 1729 "bison_parser.y"
                  {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("INTERSECT");}
#line 7275 "bison_parser.cpp"
    break;

  case 307:
#line 1730 "bison_parser.y"
                {(yyval.set_type_t) = new SetType(); (yyval.set_type_t)->str_val_ = string("EXCEPT");}
#line 7281 "bison_parser.cpp"
    break;

  case 308:
#line 1734 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.opt_all_t) = (yyvsp[0].opt_all_t);  }
#line 7287 "bison_parser.cpp"
    break;

  case 309:
#line 1735 "bison_parser.y"
            {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("ALL");}
#line 7293 "bison_parser.cpp"
    break;

  case 310:
#line 1736 "bison_parser.y"
                    {(yyval.opt_all_t) = new OptAll(); (yyval.opt_all_t)->str_val_ = string("");}
#line 7299 "bison_parser.cpp"
    break;

  case 311:
#line 1740 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.select_clause_t) = (yyvsp[0].select_clause_t);  }
#line 7305 "bison_parser.cpp"
    break;

  case 312:
#line 1741 "bison_parser.y"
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
#line 7320 "bison_parser.cpp"
    break;

  case 313:
#line 1752 "bison_parser.y"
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
#line 7336 "bison_parser.cpp"
    break;

  case 314:
#line 1766 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.window_clause_t) = (yyvsp[0].window_clause_t);  }
#line 7342 "bison_parser.cpp"
    break;

  case 315:
#line 1767 "bison_parser.y"
                               {(yyval.window_clause_t) = new WindowClause(); (yyval.window_clause_t)->windowdefn_list_ = (yyvsp[0].window_defn_list_t);}
#line 7348 "bison_parser.cpp"
    break;

  case 316:
#line 1771 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.window_defn_list_t) = (yyvsp[0].window_defn_list_t);  }
#line 7354 "bison_parser.cpp"
    break;

  case 317:
#line 1772 "bison_parser.y"
                   {(yyval.window_defn_list_t) = new WindowDefnList(); (yyval.window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t));}
#line 7360 "bison_parser.cpp"
    break;

  case 318:
#line 1773 "bison_parser.y"
                                       {(yyvsp[-2].window_defn_list_t)->v_windowdefn_list_.push_back((yyvsp[0].window_defn_t)); (yyval.window_defn_list_t) = (yyvsp[-2].window_defn_list_t);}
#line 7366 "bison_parser.cpp"
    break;

  case 319:
#line 1777 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.window_defn_t) = (yyvsp[0].window_defn_t);  }
#line 7372 "bison_parser.cpp"
    break;

  case 320:
#line 1778 "bison_parser.y"
                                     {(yyval.window_defn_t) = new WindowDefn(); (yyval.window_defn_t)->id_ = new Identifier((yyvsp[-4].sval)); (yyval.window_defn_t)->window_ = (yyvsp[-1].window_t); free((yyvsp[-4].sval));}
#line 7378 "bison_parser.cpp"
    break;

  case 321:
#line 1782 "bison_parser.y"
                 { my_yyclearin; yyerrok; (yyval.window_t) = (yyvsp[0].window_t);  }
#line 7384 "bison_parser.cpp"
    break;

  case 322:
#line 1783 "bison_parser.y"
                                                                        {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE0;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-5].opt_base_window_name_t);
            (yyval.window_t)->expr_list_ = (yyvsp[-2].expr_list_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 7397 "bison_parser.cpp"
    break;

  case 323:
#line 1791 "bison_parser.y"
                                                 {
            (yyval.window_t) = new Window();
            (yyval.window_t)->sub_type_ = CASE1;
            (yyval.window_t)->opt_base_window_name_ = (yyvsp[-2].opt_base_window_name_t);
            (yyval.window_t)->opt_order_ = (yyvsp[-1].opt_order_t);
            (yyval.window_t)->opt_frame_ = (yyvsp[0].opt_frame_t);
        }
#line 7409 "bison_parser.cpp"
    break;

  case 324:
#line 1801 "bison_parser.y"
                               { my_yyclearin; yyerrok; (yyval.opt_base_window_name_t) = (yyvsp[0].opt_base_window_name_t);  }
#line 7415 "bison_parser.cpp"
    break;

  case 325:
#line 1802 "bison_parser.y"
                   {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE0; (yyval.opt_base_window_name_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval));}
#line 7421 "bison_parser.cpp"
    break;

  case 326:
#line 1803 "bison_parser.y"
                  {(yyval.opt_base_window_name_t) = new OptBaseWindowName(); (yyval.opt_base_window_name_t)->sub_type_ = CASE1;}
#line 7427 "bison_parser.cpp"
    break;

  case 327:
#line 1807 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_frame_t) = (yyvsp[0].opt_frame_t);  }
#line 7433 "bison_parser.cpp"
    break;

  case 328:
#line 1808 "bison_parser.y"
                                                      {
            (yyval.opt_frame_t) = new OptFrame(); 
            (yyval.opt_frame_t)->sub_type_ = CASE0; 
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-2].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-1].frame_bound_s_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 7445 "bison_parser.cpp"
    break;

  case 329:
#line 1815 "bison_parser.y"
                                                                                {
            (yyval.opt_frame_t) = new OptFrame();
            (yyval.opt_frame_t)->sub_type_ = CASE1;
            (yyval.opt_frame_t)->range_or_rows_ = (yyvsp[-5].range_or_rows_t);
            (yyval.opt_frame_t)->frame_bound_s_ = (yyvsp[-3].frame_bound_s_t);
            (yyval.opt_frame_t)->frame_bound_e_ = (yyvsp[-1].frame_bound_e_t);
            (yyval.opt_frame_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
        }
#line 7458 "bison_parser.cpp"
    break;

  case 330:
#line 1823 "bison_parser.y"
                  {(yyval.opt_frame_t) = new OptFrame(); (yyval.opt_frame_t)->sub_type_ = CASE2;}
#line 7464 "bison_parser.cpp"
    break;

  case 331:
#line 1827 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.range_or_rows_t) = (yyvsp[0].range_or_rows_t);  }
#line 7470 "bison_parser.cpp"
    break;

  case 332:
#line 1828 "bison_parser.y"
              {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("RANGE");}
#line 7476 "bison_parser.cpp"
    break;

  case 333:
#line 1829 "bison_parser.y"
             {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("ROWS");}
#line 7482 "bison_parser.cpp"
    break;

  case 334:
#line 1830 "bison_parser.y"
               {(yyval.range_or_rows_t) = new RangeOrRows(); (yyval.range_or_rows_t)->str_val_ = string("GROUPS");}
#line 7488 "bison_parser.cpp"
    break;

  case 335:
#line 1834 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.frame_bound_s_t) = (yyvsp[0].frame_bound_s_t);  }
#line 7494 "bison_parser.cpp"
    break;

  case 336:
#line 1835 "bison_parser.y"
                    {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE0; (yyval.frame_bound_s_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 7500 "bison_parser.cpp"
    break;

  case 337:
#line 1836 "bison_parser.y"
                            {(yyval.frame_bound_s_t) = new FrameBoundS(); (yyval.frame_bound_s_t)->sub_type_ = CASE1;}
#line 7506 "bison_parser.cpp"
    break;

  case 338:
#line 1840 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.frame_bound_e_t) = (yyvsp[0].frame_bound_e_t);  }
#line 7512 "bison_parser.cpp"
    break;

  case 339:
#line 1841 "bison_parser.y"
                    {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE0; (yyval.frame_bound_e_t)->frame_bound_ = (yyvsp[0].frame_bound_t);}
#line 7518 "bison_parser.cpp"
    break;

  case 340:
#line 1842 "bison_parser.y"
                            {(yyval.frame_bound_e_t) = new FrameBoundE(); (yyval.frame_bound_e_t)->sub_type_ = CASE1;}
#line 7524 "bison_parser.cpp"
    break;

  case 341:
#line 1846 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.frame_bound_t) = (yyvsp[0].frame_bound_t);  }
#line 7530 "bison_parser.cpp"
    break;

  case 342:
#line 1847 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE0; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 7536 "bison_parser.cpp"
    break;

  case 343:
#line 1848 "bison_parser.y"
                       {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE1; (yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);}
#line 7542 "bison_parser.cpp"
    break;

  case 344:
#line 1849 "bison_parser.y"
                    {(yyval.frame_bound_t) = new FrameBound(); (yyval.frame_bound_t)->sub_type_ = CASE2;}
#line 7548 "bison_parser.cpp"
    break;

  case 345:
#line 1853 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.opt_frame_exclude_t) = (yyvsp[0].opt_frame_exclude_t);  }
#line 7554 "bison_parser.cpp"
    break;

  case 346:
#line 1854 "bison_parser.y"
                              {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE0; (yyval.opt_frame_exclude_t)->frame_exclude_ = (yyvsp[0].frame_exclude_t);}
#line 7560 "bison_parser.cpp"
    break;

  case 347:
#line 1855 "bison_parser.y"
                    {(yyval.opt_frame_exclude_t) = new OptFrameExclude(); (yyval.opt_frame_exclude_t)->sub_type_ = CASE1; }
#line 7566 "bison_parser.cpp"
    break;

  case 348:
#line 1859 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.frame_exclude_t) = (yyvsp[0].frame_exclude_t);  }
#line 7572 "bison_parser.cpp"
    break;

  case 349:
#line 1860 "bison_parser.y"
                  {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("NO OTHERS");}
#line 7578 "bison_parser.cpp"
    break;

  case 350:
#line 1861 "bison_parser.y"
                    {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("CURRENT ROW");}
#line 7584 "bison_parser.cpp"
    break;

  case 351:
#line 1862 "bison_parser.y"
              {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("GROUP");}
#line 7590 "bison_parser.cpp"
    break;

  case 352:
#line 1863 "bison_parser.y"
             {(yyval.frame_exclude_t) = new FrameExclude(); (yyval.frame_exclude_t)->str_val_ = string("TIES");}
#line 7596 "bison_parser.cpp"
    break;

  case 353:
#line 1868 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.opt_distinct_t) = (yyvsp[0].opt_distinct_t);  }
#line 7602 "bison_parser.cpp"
    break;

  case 354:
#line 1869 "bison_parser.y"
                 { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("DISTINCT");}
#line 7608 "bison_parser.cpp"
    break;

  case 355:
#line 1870 "bison_parser.y"
                    { (yyval.opt_distinct_t) = new OptDistinct();  (yyval.opt_distinct_t)->str_val_ = string("");}
#line 7614 "bison_parser.cpp"
    break;

  case 356:
#line 1874 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.select_list_t) = (yyvsp[0].select_list_t);  }
#line 7620 "bison_parser.cpp"
    break;

  case 357:
#line 1875 "bison_parser.y"
                  {
            (yyval.select_list_t) = new SelectList();
            (yyval.select_list_t)->expr_list_ = (yyvsp[0].expr_list_t);
        }
#line 7629 "bison_parser.cpp"
    break;

  case 358:
#line 1882 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_from_clause_t) = (yyvsp[0].opt_from_clause_t);  }
#line 7635 "bison_parser.cpp"
    break;

  case 359:
#line 1883 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE0; (yyval.opt_from_clause_t)->from_clause_ = (yyvsp[0].from_clause_t);}
#line 7641 "bison_parser.cpp"
    break;

  case 360:
#line 1884 "bison_parser.y"
                     { (yyval.opt_from_clause_t) = new OptFromClause(); (yyval.opt_from_clause_t)->sub_type_ = CASE1;}
#line 7647 "bison_parser.cpp"
    break;

  case 361:
#line 1888 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.from_clause_t) = (yyvsp[0].from_clause_t);  }
#line 7653 "bison_parser.cpp"
    break;

  case 362:
#line 1889 "bison_parser.y"
                       { (yyval.from_clause_t) = new FromClause(); (yyval.from_clause_t)->table_ref_ = (yyvsp[0].table_ref_t);}
#line 7659 "bison_parser.cpp"
    break;

  case 363:
#line 1894 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_where_t) = (yyvsp[0].opt_where_t);  }
#line 7665 "bison_parser.cpp"
    break;

  case 364:
#line 1895 "bison_parser.y"
                   { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE0; (yyval.opt_where_t)->expr_ = (yyvsp[0].expr_t); }
#line 7671 "bison_parser.cpp"
    break;

  case 365:
#line 1896 "bison_parser.y"
                    { (yyval.opt_where_t) = new OptWhere(); (yyval.opt_where_t)->sub_type_ = CASE1;}
#line 7677 "bison_parser.cpp"
    break;

  case 366:
#line 1900 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_group_t) = (yyvsp[0].opt_group_t);  }
#line 7683 "bison_parser.cpp"
    break;

  case 367:
#line 1901 "bison_parser.y"
                                      {
            (yyval.opt_group_t) = new OptGroup();
            (yyval.opt_group_t)->sub_type_ = CASE0;
            (yyval.opt_group_t)->expr_list_ = (yyvsp[-1].expr_list_t);
            (yyval.opt_group_t)->opt_having_ = (yyvsp[0].opt_having_t);
        }
#line 7694 "bison_parser.cpp"
    break;

  case 368:
#line 1907 "bison_parser.y"
                    { (yyval.opt_group_t) = new OptGroup(); (yyval.opt_group_t)->sub_type_ = CASE1;}
#line 7700 "bison_parser.cpp"
    break;

  case 369:
#line 1911 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.opt_having_t) = (yyvsp[0].opt_having_t);  }
#line 7706 "bison_parser.cpp"
    break;

  case 370:
#line 1912 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE0; (yyval.opt_having_t)->expr_ = (yyvsp[0].expr_t); }
#line 7712 "bison_parser.cpp"
    break;

  case 371:
#line 1913 "bison_parser.y"
                    { (yyval.opt_having_t) = new OptHaving(); (yyval.opt_having_t)->sub_type_ = CASE1;}
#line 7718 "bison_parser.cpp"
    break;

  case 372:
#line 1916 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_order_t) = (yyvsp[0].opt_order_t);  }
#line 7724 "bison_parser.cpp"
    break;

  case 373:
#line 1917 "bison_parser.y"
                                        { (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE0; (yyval.opt_order_t)->order_list_ = (yyvsp[-1].order_list_t); }
#line 7730 "bison_parser.cpp"
    break;

  case 374:
#line 1918 "bison_parser.y"
                    {  (yyval.opt_order_t) = new OptOrder(); (yyval.opt_order_t)->sub_type_ = CASE1;}
#line 7736 "bison_parser.cpp"
    break;

  case 375:
#line 1922 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.order_list_t) = (yyvsp[0].order_list_t);  }
#line 7742 "bison_parser.cpp"
    break;

  case 376:
#line 1923 "bison_parser.y"
                   { (yyval.order_list_t) = new OrderList(); (yyval.order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); }
#line 7748 "bison_parser.cpp"
    break;

  case 377:
#line 1924 "bison_parser.y"
                                  { (yyvsp[-2].order_list_t)->v_order_desc_.push_back((yyvsp[0].order_desc_t)); (yyval.order_list_t) = (yyvsp[-2].order_list_t); }
#line 7754 "bison_parser.cpp"
    break;

  case 378:
#line 1928 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.order_desc_t) = (yyvsp[0].order_desc_t);  }
#line 7760 "bison_parser.cpp"
    break;

  case 379:
#line 1929 "bison_parser.y"
                                    { (yyval.order_desc_t) = new OrderDesc(); (yyval.order_desc_t)->expr_ = (yyvsp[-2].expr_t); (yyval.order_desc_t)->opt_order_type_ = (yyvsp[-1].opt_order_type_t); (yyval.order_desc_t)->opt_null_ = (yyvsp[0].opt_null_t);}
#line 7766 "bison_parser.cpp"
    break;

  case 380:
#line 1933 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.opt_order_type_t) = (yyvsp[0].opt_order_type_t);  }
#line 7772 "bison_parser.cpp"
    break;

  case 381:
#line 1934 "bison_parser.y"
            { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("ASC"); }
#line 7778 "bison_parser.cpp"
    break;

  case 382:
#line 1935 "bison_parser.y"
             { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string("DESC"); }
#line 7784 "bison_parser.cpp"
    break;

  case 383:
#line 1936 "bison_parser.y"
                    { (yyval.opt_order_type_t) = new OptOrderType(); (yyval.opt_order_type_t)->str_val_ = string(""); }
#line 7790 "bison_parser.cpp"
    break;

  case 384:
#line 1941 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.opt_top_t) = (yyvsp[0].opt_top_t);  }
#line 7796 "bison_parser.cpp"
    break;

  case 385:
#line 1942 "bison_parser.y"
                        { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE0;
            (yyval.opt_top_t)->int_literal_ = (yyvsp[0].int_literal_t);
            }
#line 7806 "bison_parser.cpp"
    break;

  case 386:
#line 1947 "bison_parser.y"
                    { 
            (yyval.opt_top_t) = new OptTop(); 
            (yyval.opt_top_t)->sub_type_ = CASE1;
            }
#line 7815 "bison_parser.cpp"
    break;

  case 387:
#line 1954 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_limit_t) = (yyvsp[0].opt_limit_t);  }
#line 7821 "bison_parser.cpp"
    break;

  case 388:
#line 1955 "bison_parser.y"
                   { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE0; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7827 "bison_parser.cpp"
    break;

  case 389:
#line 1956 "bison_parser.y"
                    { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE1; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7833 "bison_parser.cpp"
    break;

  case 390:
#line 1957 "bison_parser.y"
                               { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE2; (yyval.opt_limit_t)->expr1_ = (yyvsp[-2].expr_t); (yyval.opt_limit_t)->expr2_ = (yyvsp[0].expr_t);}
#line 7839 "bison_parser.cpp"
    break;

  case 391:
#line 1958 "bison_parser.y"
                  { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE3;}
#line 7845 "bison_parser.cpp"
    break;

  case 392:
#line 1959 "bison_parser.y"
                              { (yyval.opt_limit_t) = new OptLimit(); (yyval.opt_limit_t)->sub_type_ = CASE4; (yyval.opt_limit_t)->expr1_ = (yyvsp[0].expr_t);}
#line 7851 "bison_parser.cpp"
    break;

  case 393:
#line 1960 "bison_parser.y"
                    { (yyval.opt_limit_t) = nullptr; }
#line 7857 "bison_parser.cpp"
    break;

  case 394:
#line 1967 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.expr_list_t) = (yyvsp[0].expr_list_t);  }
#line 7863 "bison_parser.cpp"
    break;

  case 395:
#line 1968 "bison_parser.y"
                   { 
            (yyval.expr_list_t) = new ExprList(); 
            (yyval.expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
            }
#line 7872 "bison_parser.cpp"
    break;

  case 396:
#line 1972 "bison_parser.y"
                                 { 
        (yyvsp[-2].expr_list_t)->v_expr_list_.push_back((yyvsp[0].expr_alias_t)); 
        (yyval.expr_list_t) = (yyvsp[-2].expr_list_t); }
#line 7880 "bison_parser.cpp"
    break;

  case 397:
#line 1978 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.opt_literal_list_t) = (yyvsp[0].opt_literal_list_t);  }
#line 7886 "bison_parser.cpp"
    break;

  case 398:
#line 1979 "bison_parser.y"
                     { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE0;
            (yyval.opt_literal_list_t)->literal_list_ = (yyvsp[0].literal_list_t);
            }
#line 7896 "bison_parser.cpp"
    break;

  case 399:
#line 1984 "bison_parser.y"
                    { 
            (yyval.opt_literal_list_t) = new OptLiteralList();
            (yyval.opt_literal_list_t)->sub_type_ = CASE1; }
#line 7904 "bison_parser.cpp"
    break;

  case 400:
#line 1990 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.literal_list_t) = (yyvsp[0].literal_list_t);  }
#line 7910 "bison_parser.cpp"
    break;

  case 401:
#line 1991 "bison_parser.y"
                { 
            (yyval.literal_list_t) = new LiteralList(); 
            (yyval.literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
            }
#line 7919 "bison_parser.cpp"
    break;

  case 402:
#line 1995 "bison_parser.y"
                                 { 
        (yyvsp[-2].literal_list_t)->v_literal_list_.push_back((yyvsp[0].literal_t)); 
        (yyval.literal_list_t) = (yyvsp[-2].literal_list_t); 
        }
#line 7928 "bison_parser.cpp"
    break;

  case 403:
#line 2002 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.expr_alias_t) = (yyvsp[0].expr_alias_t);  }
#line 7934 "bison_parser.cpp"
    break;

  case 404:
#line 2003 "bison_parser.y"
                       {
            (yyval.expr_alias_t) = new ExprAlias();
            (yyval.expr_alias_t)->expr_ = (yyvsp[-1].expr_t);
            (yyval.expr_alias_t)->opt_alias_ = (yyvsp[0].opt_alias_t);
        }
#line 7944 "bison_parser.cpp"
    break;

  case 405:
#line 2011 "bison_parser.y"
               { my_yyclearin; yyerrok; (yyval.expr_t) = (yyvsp[0].expr_t);  }
#line 7950 "bison_parser.cpp"
    break;

  case 406:
#line 2012 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].operand_t);}
#line 7956 "bison_parser.cpp"
    break;

  case 407:
#line 2013 "bison_parser.y"
                     {(yyval.expr_t) = (yyvsp[0].between_expr_t);}
#line 7962 "bison_parser.cpp"
    break;

  case 408:
#line 2014 "bison_parser.y"
                   {(yyval.expr_t) = (yyvsp[0].logic_expr_t);}
#line 7968 "bison_parser.cpp"
    break;

  case 409:
#line 2015 "bison_parser.y"
                    {(yyval.expr_t) = (yyvsp[0].exists_expr_t);}
#line 7974 "bison_parser.cpp"
    break;

  case 410:
#line 2016 "bison_parser.y"
                {(yyval.expr_t) = (yyvsp[0].in_expr_t);}
#line 7980 "bison_parser.cpp"
    break;

  case 411:
#line 2017 "bison_parser.y"
                  {(yyval.expr_t) = (yyvsp[0].cast_expr_t);}
#line 7986 "bison_parser.cpp"
    break;

  case 412:
#line 2021 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.operand_t) = (yyvsp[0].operand_t);  }
#line 7992 "bison_parser.cpp"
    break;

  case 413:
#line 2022 "bison_parser.y"
                     { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE0; (yyval.operand_t)->expr_ = (yyvsp[-1].expr_t); }
#line 7998 "bison_parser.cpp"
    break;

  case 414:
#line 2023 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_index_t); }
#line 8004 "bison_parser.cpp"
    break;

  case 415:
#line 2024 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].scalar_expr_t); }
#line 8010 "bison_parser.cpp"
    break;

  case 416:
#line 2025 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].unary_expr_t); }
#line 8016 "bison_parser.cpp"
    break;

  case 417:
#line 2026 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].binary_expr_t); }
#line 8022 "bison_parser.cpp"
    break;

  case 418:
#line 2027 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].case_expr_t); }
#line 8028 "bison_parser.cpp"
    break;

  case 419:
#line 2028 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].function_expr_t); }
#line 8034 "bison_parser.cpp"
    break;

  case 420:
#line 2029 "bison_parser.y"
                        { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].extract_expr_t); }
#line 8040 "bison_parser.cpp"
    break;

  case 421:
#line 2030 "bison_parser.y"
                    { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE1; (yyval.operand_t)->expr_ = (yyvsp[0].array_expr_t); }
#line 8046 "bison_parser.cpp"
    break;

  case 422:
#line 2031 "bison_parser.y"
                                { (yyval.operand_t) = new Operand(); (yyval.operand_t)->sub_type_ = CASE2; (yyval.operand_t)->select_no_paren_ = (yyvsp[-1].select_no_paren_t); }
#line 8052 "bison_parser.cpp"
    break;

  case 423:
#line 2035 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.cast_expr_t) = (yyvsp[0].cast_expr_t);  }
#line 8058 "bison_parser.cpp"
    break;

  case 424:
#line 2036 "bison_parser.y"
                                             {
		    (yyval.cast_expr_t) = new CastExpr();
		    (yyval.cast_expr_t)->expr_ = (yyvsp[-3].expr_t);
            (yyval.cast_expr_t)->column_type_ = (yyvsp[-1].column_type_t);
	    }
#line 8068 "bison_parser.cpp"
    break;

  case 425:
#line 2044 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.scalar_expr_t) = (yyvsp[0].scalar_expr_t);  }
#line 8074 "bison_parser.cpp"
    break;

  case 426:
#line 2045 "bison_parser.y"
                    {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE0; (yyval.scalar_expr_t)->column_name_ = (yyvsp[0].column_name_t);}
#line 8080 "bison_parser.cpp"
    break;

  case 427:
#line 2046 "bison_parser.y"
                {(yyval.scalar_expr_t) = new ScalarExpr(); (yyval.scalar_expr_t)->sub_type_=CASE1; (yyval.scalar_expr_t)->literal_ = (yyvsp[0].literal_t);}
#line 8086 "bison_parser.cpp"
    break;

  case 428:
#line 2050 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.unary_expr_t) = (yyvsp[0].unary_expr_t);  }
#line 8092 "bison_parser.cpp"
    break;

  case 429:
#line 2051 "bison_parser.y"
                    { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE0;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("-");
            }
#line 8103 "bison_parser.cpp"
    break;

  case 430:
#line 2057 "bison_parser.y"
                    { 
        (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE1;
            (yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
            (yyval.unary_expr_t)->operator_ = string("NOT");
        }
#line 8114 "bison_parser.cpp"
    break;

  case 431:
#line 2063 "bison_parser.y"
                       { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE2;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-1].operand_t);
            (yyval.unary_expr_t)->operator_ = string("ISNULL");
        }
#line 8125 "bison_parser.cpp"
    break;

  case 432:
#line 2069 "bison_parser.y"
                        { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE3;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-2].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NULL");
        }
#line 8136 "bison_parser.cpp"
    break;

  case 433:
#line 2075 "bison_parser.y"
                            { 
            (yyval.unary_expr_t) =new UnaryExpr(); 
            (yyval.unary_expr_t)->sub_type_ = CASE4;
            (yyval.unary_expr_t)->operand_ = (yyvsp[-3].operand_t);
            (yyval.unary_expr_t)->operator_ = string("IS NOT NULL");
        }
#line 8147 "bison_parser.cpp"
    break;

  case 434:
#line 2084 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.binary_expr_t) = (yyvsp[0].binary_expr_t);  }
#line 8153 "bison_parser.cpp"
    break;

  case 435:
#line 2085 "bison_parser.y"
                  {(yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE0; (yyval.binary_expr_t)->comp_expr_ = (yyvsp[0].comp_expr_t);}
#line 8159 "bison_parser.cpp"
    break;

  case 436:
#line 2086 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("-");}
#line 8165 "bison_parser.cpp"
    break;

  case 437:
#line 2087 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("+");}
#line 8171 "bison_parser.cpp"
    break;

  case 438:
#line 2088 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("/");}
#line 8177 "bison_parser.cpp"
    break;

  case 439:
#line 2089 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("*");}
#line 8183 "bison_parser.cpp"
    break;

  case 440:
#line 2090 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("%");}
#line 8189 "bison_parser.cpp"
    break;

  case 441:
#line 2091 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("^");}
#line 8195 "bison_parser.cpp"
    break;

  case 442:
#line 2092 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("LIKE");}
#line 8201 "bison_parser.cpp"
    break;

  case 443:
#line 2093 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-3].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("NOT LIKE");}
#line 8207 "bison_parser.cpp"
    break;

  case 444:
#line 2094 "bison_parser.y"
                                    { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("ILIKE");}
#line 8213 "bison_parser.cpp"
    break;

  case 445:
#line 2095 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("CONCAT");}
#line 8219 "bison_parser.cpp"
    break;

  case 446:
#line 2096 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("GLOB");}
#line 8225 "bison_parser.cpp"
    break;

  case 447:
#line 2097 "bison_parser.y"
                                { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("MATCH");}
#line 8231 "bison_parser.cpp"
    break;

  case 448:
#line 2098 "bison_parser.y"
                               { (yyval.binary_expr_t) = new BinaryExpr(); (yyval.binary_expr_t)->sub_type_ = CASE1; (yyval.binary_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.binary_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.binary_expr_t)->operator_ = string("REGEX");}
#line 8237 "bison_parser.cpp"
    break;

  case 449:
#line 2102 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.logic_expr_t) = (yyvsp[0].logic_expr_t);  }
#line 8243 "bison_parser.cpp"
    break;

  case 450:
#line 2103 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("AND"); }
#line 8249 "bison_parser.cpp"
    break;

  case 451:
#line 2104 "bison_parser.y"
                        { (yyval.logic_expr_t) = new LogicExpr(); (yyval.logic_expr_t)->expr1_=(yyvsp[-2].expr_t); (yyval.logic_expr_t)->expr2_=(yyvsp[0].expr_t); (yyval.logic_expr_t)->operator_=string("OR"); }
#line 8255 "bison_parser.cpp"
    break;

  case 452:
#line 2108 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.in_expr_t) = (yyvsp[0].in_expr_t);  }
#line 8261 "bison_parser.cpp"
    break;

  case 453:
#line 2109 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE0; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 8267 "bison_parser.cpp"
    break;

  case 454:
#line 2110 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE1; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->expr_list_=(yyvsp[-1].expr_list_t);}
#line 8273 "bison_parser.cpp"
    break;

  case 455:
#line 2111 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE2; (yyval.in_expr_t)->operand_=(yyvsp[-4].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8279 "bison_parser.cpp"
    break;

  case 456:
#line 2112 "bison_parser.y"
                                                { (yyval.in_expr_t) = new InExpr(); (yyval.in_expr_t)->sub_type_=CASE3; (yyval.in_expr_t)->operand_=(yyvsp[-5].operand_t); (yyval.in_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8285 "bison_parser.cpp"
    break;

  case 457:
#line 2118 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.case_expr_t) = (yyvsp[0].case_expr_t);  }
#line 8291 "bison_parser.cpp"
    break;

  case 458:
#line 2119 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE0; (yyval.case_expr_t)->case_expr_=(yyvsp[-2].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 8297 "bison_parser.cpp"
    break;

  case 459:
#line 2120 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE1; (yyval.case_expr_t)->case_expr_=(yyvsp[-4].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t);}
#line 8303 "bison_parser.cpp"
    break;

  case 460:
#line 2121 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE2; (yyval.case_expr_t)->case_list_=(yyvsp[-1].case_list_t); }
#line 8309 "bison_parser.cpp"
    break;

  case 461:
#line 2122 "bison_parser.y"
                                            { (yyval.case_expr_t) = new CaseExpr(); (yyval.case_expr_t)->sub_type_=CASE3; (yyval.case_expr_t)->else_expr_=(yyvsp[-1].expr_t); (yyval.case_expr_t)->case_list_=(yyvsp[-3].case_list_t); }
#line 8315 "bison_parser.cpp"
    break;

  case 462:
#line 2126 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.case_list_t) = (yyvsp[0].case_list_t);  }
#line 8321 "bison_parser.cpp"
    break;

  case 463:
#line 2127 "bison_parser.y"
                                         { (yyval.case_list_t) = new CaseList(); (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t),(yyvsp[0].expr_t))); }
#line 8327 "bison_parser.cpp"
    break;

  case 464:
#line 2128 "bison_parser.y"
                                         { (yyval.case_list_t)->v_case_list_.push_back(new CaseClause((yyvsp[-2].expr_t), (yyvsp[0].expr_t))); (yyval.case_list_t) = (yyvsp[-4].case_list_t); }
#line 8333 "bison_parser.cpp"
    break;

  case 465:
#line 2132 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.exists_expr_t) = (yyvsp[0].exists_expr_t);  }
#line 8339 "bison_parser.cpp"
    break;

  case 466:
#line 2133 "bison_parser.y"
                                       { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE0; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8345 "bison_parser.cpp"
    break;

  case 467:
#line 2134 "bison_parser.y"
                                           { (yyval.exists_expr_t) = new ExistsExpr(); (yyval.exists_expr_t)->sub_type_=CASE1; (yyval.exists_expr_t)->select_no_paren_=(yyvsp[-1].select_no_paren_t);}
#line 8351 "bison_parser.cpp"
    break;

  case 468:
#line 2138 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.comp_expr_t) = (yyvsp[0].comp_expr_t);  }
#line 8357 "bison_parser.cpp"
    break;

  case 469:
#line 2139 "bison_parser.y"
                                    {(yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("="); }
#line 8363 "bison_parser.cpp"
    break;

  case 470:
#line 2140 "bison_parser.y"
                                        { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("=="); }
#line 8369 "bison_parser.cpp"
    break;

  case 471:
#line 2141 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("!="); }
#line 8375 "bison_parser.cpp"
    break;

  case 472:
#line 2142 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<"); }
#line 8381 "bison_parser.cpp"
    break;

  case 473:
#line 2143 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">"); }
#line 8387 "bison_parser.cpp"
    break;

  case 474:
#line 2144 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string("<="); }
#line 8393 "bison_parser.cpp"
    break;

  case 475:
#line 2145 "bison_parser.y"
                                    { (yyval.comp_expr_t) = new CompExpr(); (yyval.comp_expr_t)->operand1_ = (yyvsp[-2].operand_t); (yyval.comp_expr_t)->operand2_ = (yyvsp[0].operand_t); (yyval.comp_expr_t)->operator_ = string(">="); }
#line 8399 "bison_parser.cpp"
    break;

  case 476:
#line 2149 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.function_expr_t) = (yyvsp[0].function_expr_t);  }
#line 8405 "bison_parser.cpp"
    break;

  case 477:
#line 2150 "bison_parser.y"
                                                                   { 
                   (yyval.function_expr_t) = new FunctionExpr(); 
                   (yyval.function_expr_t)->sub_type_ = CASE0; 
                   (yyval.function_expr_t)->id_ = new Identifier((yyvsp[-4].sval)); 
                   (yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
                   (yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
                   free((yyvsp[-4].sval));
                   }
#line 8418 "bison_parser.cpp"
    break;

  case 478:
#line 2158 "bison_parser.y"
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
#line 8433 "bison_parser.cpp"
    break;

  case 479:
#line 2171 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_over_clause_t) = (yyvsp[0].opt_over_clause_t);  }
#line 8439 "bison_parser.cpp"
    break;

  case 480:
#line 2172 "bison_parser.y"
                            {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE0; (yyval.opt_over_clause_t)->window_ = (yyvsp[-1].window_t);}
#line 8445 "bison_parser.cpp"
    break;

  case 481:
#line 2173 "bison_parser.y"
                                                {
        (yyval.opt_over_clause_t) = new OptOverClause(); 
        (yyval.opt_over_clause_t)->sub_type_ = CASE1; 
        (yyval.opt_over_clause_t)->id_ = new Identifier((yyvsp[0].sval), id_window_name);
        free((yyvsp[0].sval));
    }
#line 8456 "bison_parser.cpp"
    break;

  case 482:
#line 2179 "bison_parser.y"
                  {(yyval.opt_over_clause_t) = new OptOverClause(); (yyval.opt_over_clause_t)->sub_type_ = CASE2;}
#line 8462 "bison_parser.cpp"
    break;

  case 483:
#line 2183 "bison_parser.y"
                            { my_yyclearin; yyerrok; (yyval.opt_filter_clause_t) = (yyvsp[0].opt_filter_clause_t);  }
#line 8468 "bison_parser.cpp"
    break;

  case 484:
#line 2184 "bison_parser.y"
                                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE0; (yyval.opt_filter_clause_t)->expr_ = (yyvsp[-1].expr_t);}
#line 8474 "bison_parser.cpp"
    break;

  case 485:
#line 2185 "bison_parser.y"
                  {(yyval.opt_filter_clause_t) = new OptFilterClause(); (yyval.opt_filter_clause_t)->sub_type_ = CASE1;}
#line 8480 "bison_parser.cpp"
    break;

  case 486:
#line 2190 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.extract_expr_t) = (yyvsp[0].extract_expr_t);  }
#line 8486 "bison_parser.cpp"
    break;

  case 487:
#line 2191 "bison_parser.y"
                                                     { 
             (yyval.extract_expr_t) = new ExtractExpr();
             (yyval.extract_expr_t)->datetime_field_ = (yyvsp[-3].datetime_field_t);
             (yyval.extract_expr_t)->expr_ = (yyvsp[-1].expr_t); 
             (yyval.extract_expr_t)->sub_type_ = CASE0;
             }
#line 8497 "bison_parser.cpp"
    break;

  case 488:
#line 2200 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.datetime_field_t) = (yyvsp[0].datetime_field_t);  }
#line 8503 "bison_parser.cpp"
    break;

  case 489:
#line 2201 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("SECOND"); }
#line 8509 "bison_parser.cpp"
    break;

  case 490:
#line 2202 "bison_parser.y"
               { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MINUTE"); }
#line 8515 "bison_parser.cpp"
    break;

  case 491:
#line 2203 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("HOUR"); }
#line 8521 "bison_parser.cpp"
    break;

  case 492:
#line 2204 "bison_parser.y"
            { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("DAY"); }
#line 8527 "bison_parser.cpp"
    break;

  case 493:
#line 2205 "bison_parser.y"
              { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("MONTH"); }
#line 8533 "bison_parser.cpp"
    break;

  case 494:
#line 2206 "bison_parser.y"
             { (yyval.datetime_field_t) = new DatetimeField(); (yyval.datetime_field_t)->str_val_ = string("YEAR"); }
#line 8539 "bison_parser.cpp"
    break;

  case 495:
#line 2210 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.array_expr_t) = (yyvsp[0].array_expr_t);  }
#line 8545 "bison_parser.cpp"
    break;

  case 496:
#line 2211 "bison_parser.y"
                                { (yyval.array_expr_t) = new ArrayExpr(); (yyval.array_expr_t)->expr_list_=(yyvsp[-1].expr_list_t); }
#line 8551 "bison_parser.cpp"
    break;

  case 497:
#line 2215 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.array_index_t) = (yyvsp[0].array_index_t);  }
#line 8557 "bison_parser.cpp"
    break;

  case 498:
#line 2216 "bison_parser.y"
                                    { (yyval.array_index_t) = new ArrayIndex(); (yyval.array_index_t)->operand_ = (yyvsp[-3].operand_t); (yyval.array_index_t)->int_literal_ = (yyvsp[-1].int_literal_t);}
#line 8563 "bison_parser.cpp"
    break;

  case 499:
#line 2220 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.between_expr_t) = (yyvsp[0].between_expr_t);  }
#line 8569 "bison_parser.cpp"
    break;

  case 500:
#line 2221 "bison_parser.y"
                                            { (yyval.between_expr_t) = new BetweenExpr(); (yyval.between_expr_t)->operand1_=(yyvsp[-4].operand_t); (yyval.between_expr_t)->operand2_=(yyvsp[-2].operand_t); (yyval.between_expr_t)->operand3_=(yyvsp[0].operand_t);}
#line 8575 "bison_parser.cpp"
    break;

  case 501:
#line 2225 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.column_name_t) = (yyvsp[0].column_name_t);  }
#line 8581 "bison_parser.cpp"
    break;

  case 502:
#line 2226 "bison_parser.y"
                   { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE0; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[0].sval));}
#line 8587 "bison_parser.cpp"
    break;

  case 503:
#line 2227 "bison_parser.y"
                                  { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE1; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); (yyval.column_name_t)->identifier2_=new Identifier((yyvsp[0].sval), id_column_name); free((yyvsp[-2].sval)); free((yyvsp[0].sval));}
#line 8593 "bison_parser.cpp"
    break;

  case 504:
#line 2228 "bison_parser.y"
            { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE2; }
#line 8599 "bison_parser.cpp"
    break;

  case 505:
#line 2229 "bison_parser.y"
                           { (yyval.column_name_t) = new ColumnName(); (yyval.column_name_t)->sub_type_=CASE3; (yyval.column_name_t)->identifier1_=new Identifier((yyvsp[-2].sval), id_table_name); free((yyvsp[-2].sval));}
#line 8605 "bison_parser.cpp"
    break;

  case 506:
#line 2233 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.literal_t) = (yyvsp[0].literal_t);  }
#line 8611 "bison_parser.cpp"
    break;

  case 507:
#line 2234 "bison_parser.y"
                        {(yyval.literal_t)=(yyvsp[0].string_literal_t);}
#line 8617 "bison_parser.cpp"
    break;

  case 508:
#line 2235 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].bool_literal_t);}
#line 8623 "bison_parser.cpp"
    break;

  case 509:
#line 2236 "bison_parser.y"
                     {(yyval.literal_t)=(yyvsp[0].num_literal_t);}
#line 8629 "bison_parser.cpp"
    break;

  case 510:
#line 2237 "bison_parser.y"
                      {(yyval.literal_t)=(yyvsp[0].null_literal_t);}
#line 8635 "bison_parser.cpp"
    break;

  case 511:
#line 2238 "bison_parser.y"
                    {(yyval.literal_t)=(yyvsp[0].param_expr_t);}
#line 8641 "bison_parser.cpp"
    break;

  case 512:
#line 2242 "bison_parser.y"
                         { my_yyclearin; yyerrok; (yyval.string_literal_t) = (yyvsp[0].string_literal_t);  }
#line 8647 "bison_parser.cpp"
    break;

  case 513:
#line 2243 "bison_parser.y"
               { (yyval.string_literal_t) = new StringLiteral(); (yyval.string_literal_t)->str_val_ = (yyvsp[0].sval); free((yyvsp[0].sval));}
#line 8653 "bison_parser.cpp"
    break;

  case 514:
#line 2247 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.bool_literal_t) = (yyvsp[0].bool_literal_t);  }
#line 8659 "bison_parser.cpp"
    break;

  case 515:
#line 2248 "bison_parser.y"
             { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=true; }
#line 8665 "bison_parser.cpp"
    break;

  case 516:
#line 2249 "bison_parser.y"
              { (yyval.bool_literal_t) = new BoolLiteral(); (yyval.bool_literal_t)->b_val_=false; }
#line 8671 "bison_parser.cpp"
    break;

  case 517:
#line 2253 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.num_literal_t) = (yyvsp[0].num_literal_t);  }
#line 8677 "bison_parser.cpp"
    break;

  case 518:
#line 2254 "bison_parser.y"
                 { (yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE0; (yyval.num_literal_t)->f_val_ = (yyvsp[0].fval); }
#line 8683 "bison_parser.cpp"
    break;

  case 519:
#line 2255 "bison_parser.y"
                    {(yyval.num_literal_t) = new NumLiteral(); (yyval.num_literal_t)->sub_type_=CASE1; (yyval.num_literal_t)->int_literal_ = (yyvsp[0].int_literal_t);}
#line 8689 "bison_parser.cpp"
    break;

  case 520:
#line 2259 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.int_literal_t) = (yyvsp[0].int_literal_t);  }
#line 8695 "bison_parser.cpp"
    break;

  case 521:
#line 2260 "bison_parser.y"
               {(yyval.int_literal_t) = new IntLiteral(); (yyval.int_literal_t)->int_val_=(yyvsp[0].ival); }
#line 8701 "bison_parser.cpp"
    break;

  case 522:
#line 2264 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.null_literal_t) = (yyvsp[0].null_literal_t);  }
#line 8707 "bison_parser.cpp"
    break;

  case 523:
#line 2265 "bison_parser.y"
                 { (yyval.null_literal_t) = new NullLiteral(); }
#line 8713 "bison_parser.cpp"
    break;

  case 524:
#line 2269 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.param_expr_t) = (yyvsp[0].param_expr_t);  }
#line 8719 "bison_parser.cpp"
    break;

  case 525:
#line 2270 "bison_parser.y"
            {
            (yyval.param_expr_t) = new ParamExpr();
        }
#line 8727 "bison_parser.cpp"
    break;

  case 526:
#line 2282 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.table_ref_t) = (yyvsp[0].table_ref_t);  }
#line 8733 "bison_parser.cpp"
    break;

  case 527:
#line 2283 "bison_parser.y"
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
#line 8749 "bison_parser.cpp"
    break;

  case 528:
#line 2294 "bison_parser.y"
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
#line 8765 "bison_parser.cpp"
    break;

  case 529:
#line 2305 "bison_parser.y"
                                                                        {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE2;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->select_no_paren_ = (yyvsp[-4].select_no_paren_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 8779 "bison_parser.cpp"
    break;

  case 530:
#line 2314 "bison_parser.y"
                                                                 {
            (yyval.table_ref_t) = new TableRef();
            (yyval.table_ref_t)->sub_type_ = CASE3;
            (yyval.table_ref_t)->table_prefix_ = (yyvsp[-6].table_prefix_t);
            (yyval.table_ref_t)->table_ref_ = (yyvsp[-4].table_ref_t);
            (yyval.table_ref_t)->opt_alias_ = (yyvsp[-2].opt_alias_t);
            (yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
            (yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
    }
#line 8793 "bison_parser.cpp"
    break;

  case 531:
#line 2326 "bison_parser.y"
                       { my_yyclearin; yyerrok; (yyval.table_prefix_t) = (yyvsp[0].table_prefix_t);  }
#line 8799 "bison_parser.cpp"
    break;

  case 532:
#line 2327 "bison_parser.y"
                         {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE0;
            (yyval.table_prefix_t)->table_ref_ = (yyvsp[-1].table_ref_t);
            (yyval.table_prefix_t)->join_op_ = (yyvsp[0].join_op_t);
        }
#line 8810 "bison_parser.cpp"
    break;

  case 533:
#line 2333 "bison_parser.y"
                  {
            (yyval.table_prefix_t) = new TablePrefix();
            (yyval.table_prefix_t)->sub_type_ = CASE1;
        }
#line 8819 "bison_parser.cpp"
    break;

  case 534:
#line 2339 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.join_op_t) = (yyvsp[0].join_op_t);  }
#line 8825 "bison_parser.cpp"
    break;

  case 535:
#line 2340 "bison_parser.y"
            {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE0; }
#line 8831 "bison_parser.cpp"
    break;

  case 536:
#line 2341 "bison_parser.y"
             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE1; }
#line 8837 "bison_parser.cpp"
    break;

  case 537:
#line 2342 "bison_parser.y"
                     {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-1].join_kw_t);}
#line 8843 "bison_parser.cpp"
    break;

  case 538:
#line 2343 "bison_parser.y"
                             {(yyval.join_op_t) = new JoinOp(); (yyval.join_op_t)->sub_type_ = CASE2; (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t);}
#line 8849 "bison_parser.cpp"
    break;

  case 539:
#line 2344 "bison_parser.y"
                                {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE3; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-1].sval), id_top_table_name); 
            (yyval.join_op_t)->join_kw_ = (yyvsp[-2].join_kw_t); 
            free((yyvsp[-1].sval));}
#line 8860 "bison_parser.cpp"
    break;

  case 540:
#line 2350 "bison_parser.y"
                                           {
            (yyval.join_op_t) = new JoinOp(); 
            (yyval.join_op_t)->sub_type_ = CASE4; 
            (yyval.join_op_t)->id1_ = new Identifier((yyvsp[-2].sval));
            (yyval.join_op_t)->id2_ = new Identifier((yyvsp[-1].sval));
            (yyval.join_op_t)->join_kw_ = (yyvsp[-3].join_kw_t);
            free((yyvsp[-2].sval));
            free((yyvsp[-1].sval));
        }
#line 8874 "bison_parser.cpp"
    break;

  case 541:
#line 2362 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_index_t) = (yyvsp[0].opt_index_t);  }
#line 8880 "bison_parser.cpp"
    break;

  case 542:
#line 2363 "bison_parser.y"
                               {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE0; (yyval.opt_index_t)->column_name_ = (yyvsp[0].column_name_t); }
#line 8886 "bison_parser.cpp"
    break;

  case 543:
#line 2364 "bison_parser.y"
                    {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE1; }
#line 8892 "bison_parser.cpp"
    break;

  case 544:
#line 2365 "bison_parser.y"
                  {(yyval.opt_index_t) = new OptIndex(); (yyval.opt_index_t)->sub_type_ = CASE2; }
#line 8898 "bison_parser.cpp"
    break;

  case 545:
#line 2369 "bison_parser.y"
                 { my_yyclearin; yyerrok; (yyval.opt_on_t) = (yyvsp[0].opt_on_t);  }
#line 8904 "bison_parser.cpp"
    break;

  case 546:
#line 2370 "bison_parser.y"
               {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE0; (yyval.opt_on_t)->expr_ = (yyvsp[0].expr_t); }
#line 8910 "bison_parser.cpp"
    break;

  case 547:
#line 2371 "bison_parser.y"
                  {(yyval.opt_on_t) = new OptOn(); (yyval.opt_on_t)->sub_type_ = CASE1; }
#line 8916 "bison_parser.cpp"
    break;

  case 548:
#line 2375 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_using_t) = (yyvsp[0].opt_using_t);  }
#line 8922 "bison_parser.cpp"
    break;

  case 549:
#line 2376 "bison_parser.y"
                                      {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE0; (yyval.opt_using_t)->ident_commalist_ = (yyvsp[-1].ident_commalist_t); }
#line 8928 "bison_parser.cpp"
    break;

  case 550:
#line 2377 "bison_parser.y"
                  {(yyval.opt_using_t) = new OptUsing(); (yyval.opt_using_t)->sub_type_ = CASE1; }
#line 8934 "bison_parser.cpp"
    break;

  case 551:
#line 2382 "bison_parser.y"
                                  { my_yyclearin; yyerrok; (yyval.table_ref_name_no_alias_t) = (yyvsp[0].table_ref_name_no_alias_t);  }
#line 8940 "bison_parser.cpp"
    break;

  case 552:
#line 2383 "bison_parser.y"
                   {
            (yyval.table_ref_name_no_alias_t) = new TableRefNameNoAlias();
            (yyval.table_ref_name_no_alias_t)->table_name_ = (yyvsp[0].table_name_t);
            (yyval.table_ref_name_no_alias_t)->table_name_->table_name_->id_type_ = id_top_table_name;
        }
#line 8950 "bison_parser.cpp"
    break;

  case 553:
#line 2390 "bison_parser.y"
                     { my_yyclearin; yyerrok; (yyval.table_name_t) = (yyvsp[0].table_name_t);  }
#line 8956 "bison_parser.cpp"
    break;

  case 554:
#line 2391 "bison_parser.y"
                                  { (yyval.table_name_t) = new TableName(); (yyval.table_name_t)->sub_type_ = CASE0; (yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name); (yyval.table_name_t)->database_name_ = NULL; free((yyvsp[0].sval));}
#line 8962 "bison_parser.cpp"
    break;

  case 555:
#line 2392 "bison_parser.y"
                                  { 
			(yyval.table_name_t) = new TableName(); 
			(yyval.table_name_t)->sub_type_ = CASE1; 
			(yyval.table_name_t)->database_name_ = new Identifier((yyvsp[-2].sval),id_database_name); 
			(yyval.table_name_t)->table_name_ = new Identifier((yyvsp[0].sval), id_table_name);
            free((yyvsp[-2].sval));
            free((yyvsp[0].sval));
		}
#line 8975 "bison_parser.cpp"
    break;

  case 556:
#line 2403 "bison_parser.y"
                { my_yyclearin; yyerrok; (yyval.alias_t) = (yyvsp[0].alias_t);  }
#line 8981 "bison_parser.cpp"
    break;

  case 557:
#line 2404 "bison_parser.y"
                      { (yyval.alias_t) = new Alias(); (yyval.alias_t)->sub_type_ = CASE0; (yyval.alias_t)->id_ = new Identifier((yyvsp[0].sval)); free((yyvsp[0].sval)); }
#line 8987 "bison_parser.cpp"
    break;

  case 558:
#line 2409 "bison_parser.y"
                    { my_yyclearin; yyerrok; (yyval.opt_alias_t) = (yyvsp[0].opt_alias_t);  }
#line 8993 "bison_parser.cpp"
    break;

  case 559:
#line 2410 "bison_parser.y"
              { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE0; (yyval.opt_alias_t)->alias_=(yyvsp[0].alias_t);}
#line 8999 "bison_parser.cpp"
    break;

  case 560:
#line 2411 "bison_parser.y"
                    { (yyval.opt_alias_t) = new OptAlias(); (yyval.opt_alias_t)->sub_type_ = CASE1; }
#line 9005 "bison_parser.cpp"
    break;

  case 561:
#line 2419 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.opt_with_clause_t) = (yyvsp[0].opt_with_clause_t);  }
#line 9011 "bison_parser.cpp"
    break;

  case 562:
#line 2420 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE0; (yyval.opt_with_clause_t)->with_clause_=(yyvsp[0].with_clause_t);}
#line 9017 "bison_parser.cpp"
    break;

  case 563:
#line 2421 "bison_parser.y"
                    { (yyval.opt_with_clause_t) = new OptWithClause(); (yyval.opt_with_clause_t)->sub_type_ = CASE1; }
#line 9023 "bison_parser.cpp"
    break;

  case 564:
#line 2425 "bison_parser.y"
                      { my_yyclearin; yyerrok; (yyval.with_clause_t) = (yyvsp[0].with_clause_t);  }
#line 9029 "bison_parser.cpp"
    break;

  case 565:
#line 2426 "bison_parser.y"
                                   { (yyval.with_clause_t) = new WithClause(); (yyval.with_clause_t)->with_description_list_ = (yyvsp[0].with_description_list_t); }
#line 9035 "bison_parser.cpp"
    break;

  case 566:
#line 2430 "bison_parser.y"
                                { my_yyclearin; yyerrok; (yyval.with_description_list_t) = (yyvsp[0].with_description_list_t);  }
#line 9041 "bison_parser.cpp"
    break;

  case 567:
#line 2431 "bison_parser.y"
                         {
            (yyval.with_description_list_t) = new WithDescriptionList();
            (yyval.with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
        }
#line 9050 "bison_parser.cpp"
    break;

  case 568:
#line 2435 "bison_parser.y"
                                                   {
            (yyvsp[-2].with_description_list_t)->v_with_description_list_.push_back((yyvsp[0].with_description_t));
            (yyval.with_description_list_t) = (yyvsp[-2].with_description_list_t);
        }
#line 9059 "bison_parser.cpp"
    break;

  case 569:
#line 2442 "bison_parser.y"
                           { my_yyclearin; yyerrok; (yyval.with_description_t) = (yyvsp[0].with_description_t);  }
#line 9065 "bison_parser.cpp"
    break;

  case 570:
#line 2443 "bison_parser.y"
                                        {
            (yyval.with_description_t) = new WithDescription();
            (yyval.with_description_t)->id_ = new Identifier((yyvsp[-2].sval));
            (yyval.with_description_t)->select_with_paren_ = (yyvsp[0].select_with_paren_t);
            free((yyvsp[-2].sval));
        }
#line 9076 "bison_parser.cpp"
    break;

  case 571:
#line 2457 "bison_parser.y"
                  { my_yyclearin; yyerrok; (yyval.join_kw_t) = (yyvsp[0].join_kw_t);  }
#line 9082 "bison_parser.cpp"
    break;

  case 572:
#line 2458 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("INNER"); }
#line 9088 "bison_parser.cpp"
    break;

  case 573:
#line 2459 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT OUTER"); }
#line 9094 "bison_parser.cpp"
    break;

  case 574:
#line 2460 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("LEFT"); }
#line 9100 "bison_parser.cpp"
    break;

  case 575:
#line 2461 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT OUTER"); }
#line 9106 "bison_parser.cpp"
    break;

  case 576:
#line 2462 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("RIGHT"); }
#line 9112 "bison_parser.cpp"
    break;

  case 577:
#line 2463 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL OUTER"); }
#line 9118 "bison_parser.cpp"
    break;

  case 578:
#line 2464 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("OUTER"); }
#line 9124 "bison_parser.cpp"
    break;

  case 579:
#line 2465 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("FULL"); }
#line 9130 "bison_parser.cpp"
    break;

  case 580:
#line 2466 "bison_parser.y"
                    { (yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("CROSS"); }
#line 9136 "bison_parser.cpp"
    break;

  case 581:
#line 2467 "bison_parser.y"
                    {(yyval.join_kw_t) = new JoinKw(); (yyval.join_kw_t)->str_val_ = string("NATURAL");}
#line 9142 "bison_parser.cpp"
    break;

  case 582:
#line 2483 "bison_parser.y"
                        { my_yyclearin; yyerrok; (yyval.opt_semicolon_t) = (yyvsp[0].opt_semicolon_t);  }
#line 9148 "bison_parser.cpp"
    break;

  case 583:
#line 2484 "bison_parser.y"
            {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string(";");}
#line 9154 "bison_parser.cpp"
    break;

  case 584:
#line 2485 "bison_parser.y"
                   {(yyval.opt_semicolon_t) = new OptSemicolon(); (yyval.opt_semicolon_t)->str_val_ = string("");}
#line 9160 "bison_parser.cpp"
    break;

  case 585:
#line 2490 "bison_parser.y"
                          { my_yyclearin; yyerrok; (yyval.ident_commalist_t) = (yyvsp[0].ident_commalist_t);  }
#line 9166 "bison_parser.cpp"
    break;

  case 586:
#line 2491 "bison_parser.y"
                   { (yyval.ident_commalist_t) = new IdentCommaList(); (yyval.ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); free((yyvsp[0].sval));}
#line 9172 "bison_parser.cpp"
    break;

  case 587:
#line 2492 "bison_parser.y"
                                       { (yyvsp[-2].ident_commalist_t)->v_iden_comma_list_.push_back(new Identifier((yyvsp[0].sval))); (yyval.ident_commalist_t) = (yyvsp[-2].ident_commalist_t); free((yyvsp[0].sval));}
#line 9178 "bison_parser.cpp"
    break;


#line 9182 "bison_parser.cpp"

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
#line 2495 "bison_parser.y"

/*********************************
 ** Section 4: Additional C code
 *********************************/

/* empty */
