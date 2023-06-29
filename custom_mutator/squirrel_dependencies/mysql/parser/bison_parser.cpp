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
#line 1 "bison.y"

#include "bison_parser.h"
#include "flex_lexer.h"
#include <stdio.h>
#include <string.h>
int yyerror(YYLTYPE* llocp, Program * result, yyscan_t scanner, const char *msg) { return 0; }

#line 85 "bison_parser.cpp"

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
#line 8 "bison.y"

#include "../include/ast.h"
#include "parser_typedef.h"

#line 141 "bison_parser.cpp"

/* Token type.  */
#ifndef FF_TOKENTYPE
# define FF_TOKENTYPE
  enum ff_tokentype
  {
    SQL_OP_NOTEQUAL = 258,
    SQL_ENABLE = 259,
    SQL_SIMPLE = 260,
    SQL_TEXT = 261,
    SQL_OVER = 262,
    SQL_YEAR = 263,
    SQL_INSERT_METHOD = 264,
    SQL_OP_SEMI = 265,
    SQL_BIGINT = 266,
    SQL_LIMIT = 267,
    SQL_OP_GREATERTHAN = 268,
    SQL_WITH = 269,
    SQL_ORDER = 270,
    SQL_OPTION = 271,
    SQL_LAST = 272,
    SQL_UNBOUNDED = 273,
    SQL_PRECEDING = 274,
    SQL_EXCEPT = 275,
    SQL_NUMERIC = 276,
    SQL_OP_LESSTHAN = 277,
    SQL_ACTION = 278,
    SQL_BEFORE = 279,
    SQL_OP_GREATEREQ = 280,
    SQL_CHECK = 281,
    SQL_COMPACT = 282,
    SQL_FULL = 283,
    SQL_NATURAL = 284,
    SQL_BINARY = 285,
    SQL_NATIONAL = 286,
    SQL_ENUM = 287,
    SQL_REDUNDANT = 288,
    SQL_OP_ADD = 289,
    SQL_CURRENT = 290,
    SQL_MERGE = 291,
    SQL_TRIGGER = 292,
    SQL_COMPRESSED = 293,
    SQL_OP_SUB = 294,
    SQL_FALSE = 295,
    SQL_UNIQUE = 296,
    SQL_WHERE = 297,
    SQL_MINUTE = 298,
    SQL_FIRST = 299,
    SQL_ON = 300,
    SQL_PARTIAL = 301,
    SQL_DOUBLE = 302,
    SQL_AFTER = 303,
    SQL_PRIMARY = 304,
    SQL_MONTH = 305,
    SQL_DEFERRED = 306,
    SQL_VALUES = 307,
    SQL_LONGTEXT = 308,
    SQL_SQL = 309,
    SQL_SHARED = 310,
    SQL_VALIDATION = 311,
    SQL_OR = 312,
    SQL_VIEW = 313,
    SQL_INDEX = 314,
    SQL_GROUP = 315,
    SQL_OP_MUL = 316,
    SQL_INPLACE = 317,
    SQL_FOREIGN = 318,
    SQL_RESTRICT = 319,
    SQL_SPATIAL = 320,
    SQL_FOLLOWING = 321,
    SQL_DEC = 322,
    SQL_SELECT = 323,
    SQL_NONE = 324,
    SQL_DISTINCT = 325,
    SQL_TRUE = 326,
    SQL_DYNAMIC = 327,
    SQL_BY = 328,
    SQL_OP_MOD = 329,
    SQL_INTEGER = 330,
    SQL_SECURITY = 331,
    SQL_IS = 332,
    SQL_DEFINER = 333,
    SQL_ROW = 334,
    SQL_ENFORCED = 335,
    SQL_END = 336,
    SQL_RECURSIVE = 337,
    SQL_FOR = 338,
    SQL_TEMPTABLE = 339,
    SQL_UNION = 340,
    SQL_NULLS = 341,
    SQL_UPDATE = 342,
    SQL_ELSE = 343,
    SQL_RANGE = 344,
    SQL_SET = 345,
    SQL_INVOKER = 346,
    SQL_OFFSET = 347,
    SQL_INDEXED = 348,
    SQL_FORCE = 349,
    SQL_NCHAR = 350,
    SQL_AND = 351,
    SQL_INITIALLY = 352,
    SQL_PRECISION = 353,
    SQL_FILTER = 354,
    SQL_WITHOUT = 355,
    SQL_NOT = 356,
    SQL_DELETE = 357,
    SQL_DEFFERRABLE = 358,
    SQL_REAL = 359,
    SQL_THEN = 360,
    SQL_UNDEFINED = 361,
    SQL_DEFAULT = 362,
    SQL_CROSS = 363,
    SQL_CHAR = 364,
    SQL_REFERENCES = 365,
    SQL_OP_XOR = 366,
    SQL_CASE = 367,
    SQL_FIXED = 368,
    SQL_HOUR = 369,
    SQL_NO = 370,
    SQL_COLUMN = 371,
    SQL_LOCAL = 372,
    SQL_DROP = 373,
    SQL_REPLACE = 374,
    SQL_ASC = 375,
    SQL_OP_COMMA = 376,
    SQL_DISABLE = 377,
    SQL_TABLE = 378,
    SQL_ARRAY = 379,
    SQL_IF = 380,
    SQL_EXTRACT = 381,
    SQL_LEFT = 382,
    SQL_FULLTEXT = 383,
    SQL_HASH = 384,
    SQL_ALGORITHM = 385,
    SQL_LOCK = 386,
    SQL_DECIMAL = 387,
    SQL_PARTITION = 388,
    SQL_CASCADE = 389,
    SQL_ADD = 390,
    SQL_BETWEEN = 391,
    SQL_OP_LESSEQ = 392,
    SQL_MATCH = 393,
    SQL_ALL = 394,
    SQL_ROWS = 395,
    SQL_JOIN = 396,
    SQL_LIKE = 397,
    SQL_OP_RP = 398,
    SQL_IGNORE = 399,
    SQL_INT = 400,
    SQL_MEDIUMTEXT = 401,
    SQL_BOOLEAN = 402,
    SQL_KEY = 403,
    SQL_EACH = 404,
    SQL_USING = 405,
    SQL_RENAME = 406,
    SQL_DO = 407,
    SQL_OP_LP = 408,
    SQL_CHARACTER = 409,
    SQL_UMINUS = 410,
    SQL_CAST = 411,
    SQL_GROUPS = 412,
    SQL_OUTER = 413,
    SQL_NULL = 414,
    SQL_SMALLINT = 415,
    SQL_EXCLUSIVE = 416,
    SQL_TEMPORARY = 417,
    SQL_CONSTRAINT = 418,
    SQL_CREATE = 419,
    SQL_OP_LBRACKET = 420,
    SQL_WHEN = 421,
    SQL_IMMEDIATE = 422,
    SQL_TO = 423,
    SQL_BTREE = 424,
    SQL_DAY = 425,
    SQL_CONFLICT = 426,
    SQL_ROW_FORMAT = 427,
    SQL_OP_RBRACKET = 428,
    SQL_EXISTS = 429,
    SQL_INSERT = 430,
    SQL_KEYS = 431,
    SQL_INTO = 432,
    SQL_OP_DIVIDE = 433,
    SQL_CASCADED = 434,
    SQL_ISNULL = 435,
    SQL_AS = 436,
    SQL_INNER = 437,
    SQL_INTERSECT = 438,
    SQL_IN = 439,
    SQL_OP_EQUAL = 440,
    SQL_VARCHAR = 441,
    SQL_COPY = 442,
    SQL_ALTER = 443,
    SQL_DESC = 444,
    SQL_FROM = 445,
    SQL_TINYTEXT = 446,
    SQL_FLOAT = 447,
    SQL_SECOND = 448,
    SQL_WINDOW = 449,
    SQL_NOTHING = 450,
    SQL_HAVING = 451,
    SQL_INTLITERAL = 452,
    SQL_FLOATLITERAL = 453,
    SQL_IDENTIFIER = 454,
    SQL_STRINGLITERAL = 455
  };
#endif

/* Value type.  */
#if ! defined FF_STYPE && ! defined FF_STYPE_IS_DECLARED
#line 30 "bison.y"
union FF_STYPE
{
#line 30 "bison.y"

	long	ival;
	char*	sval;
	double	fval;
	Program *	program_t;
	Stmtlist *	stmtlist_t;
	Stmt *	stmt_t;
	CreateStmt *	create_stmt_t;
	DropStmt *	drop_stmt_t;
	AlterStmt *	alter_stmt_t;
	SelectStmt *	select_stmt_t;
	SelectWithParens *	select_with_parens_t;
	SelectNoParens *	select_no_parens_t;
	SelectClauseList *	select_clause_list_t;
	SelectClause *	select_clause_t;
	CombineClause *	combine_clause_t;
	OptFromClause *	opt_from_clause_t;
	SelectTarget *	select_target_t;
	OptWindowClause *	opt_window_clause_t;
	WindowClause *	window_clause_t;
	WindowDefList *	window_def_list_t;
	WindowDef *	window_def_t;
	WindowName *	window_name_t;
	Window *	window_t;
	OptPartition *	opt_partition_t;
	OptFrameClause *	opt_frame_clause_t;
	RangeOrRows *	range_or_rows_t;
	FrameBoundStart *	frame_bound_start_t;
	FrameBoundEnd *	frame_bound_end_t;
	FrameBound *	frame_bound_t;
	OptExistWindowName *	opt_exist_window_name_t;
	OptGroupClause *	opt_group_clause_t;
	OptHavingClause *	opt_having_clause_t;
	OptWhereClause *	opt_where_clause_t;
	WhereClause *	where_clause_t;
	FromClause *	from_clause_t;
	TableRef *	table_ref_t;
	OptIndex *	opt_index_t;
	OptOn *	opt_on_t;
	OptUsing *	opt_using_t;
	ColumnNameList *	column_name_list_t;
	OptTablePrefix *	opt_table_prefix_t;
	JoinOp *	join_op_t;
	OptJoinType *	opt_join_type_t;
	ExprList *	expr_list_t;
	OptLimitClause *	opt_limit_clause_t;
	LimitClause *	limit_clause_t;
	OptLimitRowCount *	opt_limit_row_count_t;
	OptOrderClause *	opt_order_clause_t;
	OptOrderNulls *	opt_order_nulls_t;
	OrderItemList *	order_item_list_t;
	OrderItem *	order_item_t;
	OptOrderBehavior *	opt_order_behavior_t;
	OptWithClause *	opt_with_clause_t;
	CteTableList *	cte_table_list_t;
	CteTable *	cte_table_t;
	CteTableName *	cte_table_name_t;
	OptAllOrDistinct *	opt_all_or_distinct_t;
	CreateTableStmt *	create_table_stmt_t;
	CreateIndexStmt *	create_index_stmt_t;
	CreateTriggerStmt *	create_trigger_stmt_t;
	CreateViewStmt *	create_view_stmt_t;
	OptTableOptionList *	opt_table_option_list_t;
	TableOptionList *	table_option_list_t;
	TableOption *	table_option_t;
	OptOpComma *	opt_op_comma_t;
	OptIgnoreOrReplace *	opt_ignore_or_replace_t;
	OptViewAlgorithm *	opt_view_algorithm_t;
	OptSqlSecurity *	opt_sql_security_t;
	OptIndexOption *	opt_index_option_t;
	OptExtraOption *	opt_extra_option_t;
	IndexAlgorithmOption *	index_algorithm_option_t;
	LockOption *	lock_option_t;
	OptOpEqual *	opt_op_equal_t;
	TriggerEvents *	trigger_events_t;
	TriggerName *	trigger_name_t;
	TriggerActionTime *	trigger_action_time_t;
	DropIndexStmt *	drop_index_stmt_t;
	DropTableStmt *	drop_table_stmt_t;
	OptRestrictOrCascade *	opt_restrict_or_cascade_t;
	DropTriggerStmt *	drop_trigger_stmt_t;
	DropViewStmt *	drop_view_stmt_t;
	InsertStmt *	insert_stmt_t;
	InsertRest *	insert_rest_t;
	SuperValuesList *	super_values_list_t;
	ValuesList *	values_list_t;
	OptOnConflict *	opt_on_conflict_t;
	OptConflictExpr *	opt_conflict_expr_t;
	IndexedColumnList *	indexed_column_list_t;
	IndexedColumn *	indexed_column_t;
	UpdateStmt *	update_stmt_t;
	AlterAction *	alter_action_t;
	AlterConstantAction *	alter_constant_action_t;
	ColumnDefList *	column_def_list_t;
	ColumnDef *	column_def_t;
	OptColumnConstraintList *	opt_column_constraint_list_t;
	ColumnConstraintList *	column_constraint_list_t;
	ColumnConstraint *	column_constraint_t;
	OptReferenceClause *	opt_reference_clause_t;
	OptCheck *	opt_check_t;
	ConstraintType *	constraint_type_t;
	ReferenceClause *	reference_clause_t;
	OptForeignKey *	opt_foreign_key_t;
	OptForeignKeyActions *	opt_foreign_key_actions_t;
	ForeignKeyActions *	foreign_key_actions_t;
	KeyActions *	key_actions_t;
	OptConstraintAttributeSpec *	opt_constraint_attribute_spec_t;
	OptInitialTime *	opt_initial_time_t;
	ConstraintName *	constraint_name_t;
	OptTemp *	opt_temp_t;
	OptCheckOption *	opt_check_option_t;
	OptColumnNameListP *	opt_column_name_list_p_t;
	SetClauseList *	set_clause_list_t;
	SetClause *	set_clause_t;
	OptAsAlias *	opt_as_alias_t;
	Expr *	expr_t;
	Operand *	operand_t;
	CastExpr *	cast_expr_t;
	ScalarExpr *	scalar_expr_t;
	UnaryExpr *	unary_expr_t;
	BinaryExpr *	binary_expr_t;
	LogicExpr *	logic_expr_t;
	InExpr *	in_expr_t;
	CaseExpr *	case_expr_t;
	BetweenExpr *	between_expr_t;
	ExistsExpr *	exists_expr_t;
	FunctionExpr *	function_expr_t;
	OptDistinct *	opt_distinct_t;
	OptFilterClause *	opt_filter_clause_t;
	OptOverClause *	opt_over_clause_t;
	CaseList *	case_list_t;
	CaseClause *	case_clause_t;
	CompExpr *	comp_expr_t;
	ExtractExpr *	extract_expr_t;
	DatetimeField *	datetime_field_t;
	ArrayExpr *	array_expr_t;
	ArrayIndex *	array_index_t;
	Literal *	literal_t;
	StringLiteral *	string_literal_t;
	BoolLiteral *	bool_literal_t;
	NumLiteral *	num_literal_t;
	IntLiteral *	int_literal_t;
	FloatLiteral *	float_literal_t;
	OptColumn *	opt_column_t;
	TriggerBody *	trigger_body_t;
	OptIfNotExist *	opt_if_not_exist_t;
	OptIfExist *	opt_if_exist_t;
	Identifier *	identifier_t;
	AsAlias *	as_alias_t;
	TableName *	table_name_t;
	ColumnName *	column_name_t;
	OptIndexKeyword *	opt_index_keyword_t;
	ViewName *	view_name_t;
	FunctionName *	function_name_t;
	BinaryOp *	binary_op_t;
	OptNot *	opt_not_t;
	Name *	name_t;
	TypeName *	type_name_t;
	CharacterType *	character_type_t;
	CharacterWithLength *	character_with_length_t;
	CharacterWithoutLength *	character_without_length_t;
	CharacterConflicta *	character_conflicta_t;
	NumericType *	numeric_type_t;
	OptTableConstraintList *	opt_table_constraint_list_t;
	TableConstraintList *	table_constraint_list_t;
	TableConstraint *	table_constraint_t;
	OptEnforced *	opt_enforced_t;

#line 523 "bison_parser.cpp"

};
#line 30 "bison.y"
typedef union FF_STYPE FF_STYPE;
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



int ff_parse (Program* result, yyscan_t scanner);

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
#define YYFINAL  80
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   5621

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  201
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  164
/* YYNRULES -- Number of rules.  */
#define YYNRULES  572
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  1027

#define YYUNDEFTOK  2
#define YYMAXUTOK   455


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
     195,   196,   197,   198,   199,   200
};

#if FF_DEBUG
  /* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,   425,   425,   426,   436,   437,   444,   453,   454,   460,
     466,   472,   478,   484,   493,   494,   500,   506,   512,   521,
     522,   528,   534,   540,   549,   550,   560,   561,   567,   576,
     577,   583,   592,   593,   605,   606,   612,   623,   624,   638,
     639,   644,   649,   657,   658,   664,   672,   673,   682,   683,
     689,   697,   698,   707,   708,   714,   724,   725,   747,   748,
     757,   758,   770,   771,   777,   785,   786,   793,   801,   809,
     810,   815,   820,   828,   829,   835,   843,   844,   850,   858,
     859,   865,   871,   879,   880,   895,   903,   904,   911,   919,
     920,   926,   934,   935,   941,   949,   950,   959,   960,   969,
     970,   981,   992,  1002,  1015,  1016,  1022,  1027,  1035,  1036,
    1042,  1050,  1051,  1057,  1065,  1066,  1072,  1082,  1083,  1090,
    1098,  1099,  1104,  1109,  1118,  1119,  1124,  1129,  1134,  1139,
    1147,  1148,  1156,  1166,  1167,  1173,  1181,  1182,  1188,  1195,
    1205,  1206,  1212,  1220,  1221,  1227,  1235,  1236,  1241,  1246,
    1254,  1255,  1261,  1271,  1272,  1283,  1284,  1289,  1294,  1302,
    1303,  1309,  1315,  1323,  1324,  1330,  1340,  1341,  1351,  1352,
    1362,  1363,  1368,  1373,  1381,  1382,  1405,  1447,  1448,  1486,
    1487,  1524,  1525,  1567,  1612,  1613,  1619,  1627,  1628,  1634,
    1645,  1646,  1652,  1658,  1664,  1670,  1676,  1682,  1688,  1694,
    1703,  1704,  1709,  1717,  1718,  1723,  1728,  1736,  1737,  1742,
    1747,  1752,  1760,  1761,  1766,  1771,  1779,  1780,  1785,  1790,
    1798,  1799,  1805,  1811,  1819,  1820,  1826,  1832,  1841,  1842,
    1848,  1854,  1860,  1869,  1870,  1875,  1883,  1884,  1889,  1894,
    1902,  1903,  1912,  1913,  1918,  1926,  1927,  1949,  1950,  1974,
    1975,  1980,  1985,  1993,  1994,  2016,  2017,  2040,  2041,  2054,
    2055,  2062,  2068,  2078,  2079,  2085,  2095,  2096,  2105,  2106,
    2112,  2120,  2128,  2129,  2136,  2144,  2145,  2151,  2161,  2162,
    2172,  2173,  2184,  2198,  2199,  2217,  2249,  2268,  2287,  2296,
    2297,  2302,  2307,  2312,  2317,  2323,  2328,  2336,  2337,  2343,
    2353,  2354,  2374,  2375,  2383,  2391,  2392,  2398,  2408,  2409,
    2418,  2419,  2426,  2434,  2435,  2442,  2450,  2451,  2456,  2461,
    2469,  2470,  2513,  2514,  2519,  2527,  2528,  2534,  2542,  2543,
    2548,  2553,  2558,  2564,  2573,  2574,  2579,  2584,  2589,  2594,
    2602,  2603,  2609,  2615,  2623,  2624,  2629,  2634,  2642,  2643,
    2652,  2653,  2658,  2666,  2667,  2672,  2677,  2682,  2690,  2691,
    2697,  2705,  2706,  2712,  2722,  2723,  2730,  2740,  2741,  2747,
    2755,  2756,  2762,  2768,  2774,  2780,  2786,  2795,  2796,  2802,
    2808,  2814,  2820,  2826,  2832,  2838,  2844,  2850,  2859,  2860,
    2870,  2871,  2877,  2886,  2887,  2893,  2899,  2905,  2911,  2917,
    2922,  2930,  2931,  2937,  2945,  2952,  2962,  2963,  2970,  2980,
    2981,  2989,  2997,  3008,  3009,  3016,  3022,  3030,  3040,  3041,
    3049,  3060,  3061,  3071,  3072,  3080,  3093,  3094,  3099,  3107,
    3108,  3114,  3122,  3123,  3129,  3135,  3143,  3144,  3150,  3160,
    3161,  3171,  3172,  3179,  3186,  3193,  3200,  3207,  3217,  3218,
    3228,  3229,  3234,  3239,  3244,  3249,  3254,  3262,  3263,  3272,
    3273,  3283,  3284,  3290,  3296,  3305,  3306,  3315,  3316,  3321,
    3329,  3330,  3336,  3345,  3346,  3354,  3355,  3363,  3364,  3369,
    3377,  3378,  3384,  3390,  3396,  3405,  3406,  3411,  3419,  3420,
    3425,  3433,  3434,  3443,  3444,  3462,  3463,  3481,  3482,  3500,
    3501,  3506,  3511,  3516,  3524,  3525,  3534,  3535,  3553,  3554,
    3559,  3564,  3569,  3574,  3579,  3587,  3588,  3593,  3601,  3602,
    3611,  3612,  3618,  3627,  3628,  3634,  3643,  3644,  3654,  3655,
    3661,  3666,  3671,  3679,  3680,  3685,  3690,  3695,  3700,  3705,
    3710,  3715,  3720,  3725,  3733,  3734,  3739,  3744,  3749,  3754,
    3759,  3764,  3769,  3774,  3779,  3784,  3789,  3794,  3802,  3803,
    3809,  3817,  3818,  3824,  3834,  3835,  3842,  3849,  3857,  3884,
    3885,  3890,  3895
};
#endif

#if FF_DEBUG || YYERROR_VERBOSE || 1
/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "$end", "error", "$undefined", "OP_NOTEQUAL", "ENABLE", "SIMPLE",
  "TEXT", "OVER", "YEAR", "INSERT_METHOD", "OP_SEMI", "BIGINT", "LIMIT",
  "OP_GREATERTHAN", "WITH", "ORDER", "OPTION", "LAST", "UNBOUNDED",
  "PRECEDING", "EXCEPT", "NUMERIC", "OP_LESSTHAN", "ACTION", "BEFORE",
  "OP_GREATEREQ", "CHECK", "COMPACT", "FULL", "NATURAL", "BINARY",
  "NATIONAL", "ENUM", "REDUNDANT", "OP_ADD", "CURRENT", "MERGE", "TRIGGER",
  "COMPRESSED", "OP_SUB", "FALSE", "UNIQUE", "WHERE", "MINUTE", "FIRST",
  "ON", "PARTIAL", "DOUBLE", "AFTER", "PRIMARY", "MONTH", "DEFERRED",
  "VALUES", "LONGTEXT", "SQL", "SHARED", "VALIDATION", "OR", "VIEW",
  "INDEX", "GROUP", "OP_MUL", "INPLACE", "FOREIGN", "RESTRICT", "SPATIAL",
  "FOLLOWING", "DEC", "SELECT", "NONE", "DISTINCT", "TRUE", "DYNAMIC",
  "BY", "OP_MOD", "INTEGER", "SECURITY", "IS", "DEFINER", "ROW",
  "ENFORCED", "END", "RECURSIVE", "FOR", "TEMPTABLE", "UNION", "NULLS",
  "UPDATE", "ELSE", "RANGE", "SET", "INVOKER", "OFFSET", "INDEXED",
  "FORCE", "NCHAR", "AND", "INITIALLY", "PRECISION", "FILTER", "WITHOUT",
  "NOT", "DELETE", "DEFFERRABLE", "REAL", "THEN", "UNDEFINED", "DEFAULT",
  "CROSS", "CHAR", "REFERENCES", "OP_XOR", "CASE", "FIXED", "HOUR", "NO",
  "COLUMN", "LOCAL", "DROP", "REPLACE", "ASC", "OP_COMMA", "DISABLE",
  "TABLE", "ARRAY", "IF", "EXTRACT", "LEFT", "FULLTEXT", "HASH",
  "ALGORITHM", "LOCK", "DECIMAL", "PARTITION", "CASCADE", "ADD", "BETWEEN",
  "OP_LESSEQ", "MATCH", "ALL", "ROWS", "JOIN", "LIKE", "OP_RP", "IGNORE",
  "INT", "MEDIUMTEXT", "BOOLEAN", "KEY", "EACH", "USING", "RENAME", "DO",
  "OP_LP", "CHARACTER", "UMINUS", "CAST", "GROUPS", "OUTER", "NULL",
  "SMALLINT", "EXCLUSIVE", "TEMPORARY", "CONSTRAINT", "CREATE",
  "OP_LBRACKET", "WHEN", "IMMEDIATE", "TO", "BTREE", "DAY", "CONFLICT",
  "ROW_FORMAT", "OP_RBRACKET", "EXISTS", "INSERT", "KEYS", "INTO",
  "OP_DIVIDE", "CASCADED", "ISNULL", "AS", "INNER", "INTERSECT", "IN",
  "OP_EQUAL", "VARCHAR", "COPY", "ALTER", "DESC", "FROM", "TINYTEXT",
  "FLOAT", "SECOND", "WINDOW", "NOTHING", "HAVING", "INTLITERAL",
  "FLOATLITERAL", "IDENTIFIER", "STRINGLITERAL", "$accept", "program",
  "stmtlist", "stmt", "create_stmt", "drop_stmt", "alter_stmt",
  "select_stmt", "select_with_parens", "select_no_parens",
  "select_clause_list", "select_clause", "combine_clause",
  "opt_from_clause", "select_target", "opt_window_clause", "window_clause",
  "window_def_list", "window_def", "window_name", "window",
  "opt_partition", "opt_frame_clause", "range_or_rows",
  "frame_bound_start", "frame_bound_end", "frame_bound",
  "opt_exist_window_name", "opt_group_clause", "opt_having_clause",
  "opt_where_clause", "where_clause", "from_clause", "table_ref",
  "opt_index", "opt_on", "opt_using", "column_name_list",
  "opt_table_prefix", "join_op", "opt_join_type", "expr_list",
  "opt_limit_clause", "limit_clause", "opt_limit_row_count",
  "opt_order_clause", "opt_order_nulls", "order_item_list", "order_item",
  "opt_order_behavior", "opt_with_clause", "cte_table_list", "cte_table",
  "cte_table_name", "opt_all_or_distinct", "create_table_stmt",
  "create_index_stmt", "create_trigger_stmt", "create_view_stmt",
  "opt_table_option_list", "table_option_list", "table_option",
  "opt_op_comma", "opt_ignore_or_replace", "opt_view_algorithm",
  "opt_sql_security", "opt_index_option", "opt_extra_option",
  "index_algorithm_option", "lock_option", "opt_op_equal",
  "trigger_events", "trigger_name", "trigger_action_time",
  "drop_index_stmt", "drop_table_stmt", "opt_restrict_or_cascade",
  "drop_trigger_stmt", "drop_view_stmt", "insert_stmt", "insert_rest",
  "super_values_list", "values_list", "opt_on_conflict",
  "opt_conflict_expr", "indexed_column_list", "indexed_column",
  "update_stmt", "alter_action", "alter_constant_action",
  "column_def_list", "column_def", "opt_column_constraint_list",
  "column_constraint_list", "column_constraint", "opt_reference_clause",
  "opt_check", "constraint_type", "reference_clause", "opt_foreign_key",
  "opt_foreign_key_actions", "foreign_key_actions", "key_actions",
  "opt_constraint_attribute_spec", "opt_initial_time", "constraint_name",
  "opt_temp", "opt_check_option", "opt_column_name_list_p",
  "set_clause_list", "set_clause", "opt_as_alias", "expr", "operand",
  "cast_expr", "scalar_expr", "unary_expr", "binary_expr", "logic_expr",
  "in_expr", "case_expr", "between_expr", "exists_expr", "function_expr",
  "opt_distinct", "opt_filter_clause", "opt_over_clause", "case_list",
  "case_clause", "comp_expr", "extract_expr", "datetime_field",
  "array_expr", "array_index", "literal", "string_literal", "bool_literal",
  "num_literal", "int_literal", "float_literal", "opt_column",
  "trigger_body", "opt_if_not_exist", "opt_if_exist", "identifier",
  "as_alias", "table_name", "column_name", "opt_index_keyword",
  "view_name", "function_name", "binary_op", "opt_not", "name",
  "type_name", "character_type", "character_with_length",
  "character_without_length", "character_conflicta", "numeric_type",
  "opt_table_constraint_list", "table_constraint_list", "table_constraint",
  "opt_enforced", YY_NULLPTR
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
     455
};
# endif

#define YYPACT_NINF (-904)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-573)

#define yytable_value_is_error(Yyn) \
  0

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int16 yypact[] =
{
     696,   696,    35,   126,  1252,   829,  2156,   -33,   109,  -904,
     108,  -904,  -904,  -904,  -904,  -904,  -904,   335,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
     108,  -904,  -904,  -904,  -904,  -904,  -904,   335,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,    38,    38,
    -904,  -904,   219,   291,  -904,   120,    44,    44,    63,    41,
      30,    30,    44,  -904,   399,   829,   443,   488,   378,  2240,
      77,  -904,   514,  -904,  -904,   474,   926,   568,   650,    44,
    -904,   686,   378,  1078,   539,  1838,  2100,  -904,   219,   291,
    -904,   120,  -904,    38,   574,  1119,   113,  -904,  -904,    63,
    5128,   125,   639,  -904,  -904,    30,   577,    77,   127,  1182,
      30,  -904,  -904,   378,  -904,  -904,  -904,  -904,    77,  1011,
    -904,   698,  1017,   926,   692,   727,    72,    44,  2372,  1161,
    -904,  -904,  2100,  1078,  -904,  -904,  1497,    44,  2334,   753,
    1352,   429,  -904,  -904,  -904,   378,  -904,   941,  -904,   113,
     715,  -904,   672,   739,  -904,  -904,   125,  -904,   158,  -904,
    -904,  -904,   127,  -904,   703,  1182,   333,   670,  -904,  -904,
    -904,    44,  -904,  -904,  1011,  -904,  -904,   148,   698,   926,
    -904,  -904,  -904,  -904,   691,   127,    72,   758,    44,   865,
    2372,   707,   870,  -904,   880,    25,   785,    80,    78,  -904,
    -904,  -904,  -904,  -904,  1497,  1664,  -904,  -904,  -904,  1681,
    1367,   776,   793,  1142,   813,  -904,  -904,  -904,  -904,  1602,
    -904,  5230,  2251,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
    -904,  -904,  -904,   815,  -904,   825,   827,   895,  -904,  1514,
    1352,  1533,  -904,  -904,  -904,  -904,   941,   862,  -904,  -904,
     672,  -904,   113,   158,  -904,   158,   113,  1444,   900,   839,
    -904,  -904,   703,  -904,  -904,  -904,  -904,  -904,  -904,  5338,
    -904,   -12,   948,   703,  -904,   148,  -904,  -904,  -904,   983,
     989,  -904,  -904,   120,  -904,   869,  1283,    44,  -904,  -904,
    -904,  -904,  -904,  -904,    80,   903,  -904,   138,  -904,   147,
      44,   138,  -904,  -904,  5230,  2436,  -904,  -904,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,   825,   827,
    1664,  1664,  2621,  2806,  1367,  1533,   469,    27,   495,  1638,
     426,  1142,   913,   923,  1533,  1602,   160,  1714,  -904,  1533,
    1533,   957,  1150,  1664,  1664,  1664,  1664,  -904,  -904,  -904,
    -904,   249,   770,  -904,  1664,  1664,  1664,   100,  -904,  -904,
    1664,  1664,   884,  1220,   933,  1428,  1514,  -904,   972,  2039,
    -904,  -904,  1533,   721,  -904,  -904,  -904,  1444,  -904,   900,
     839,   953,  1714,  1533,  1438,  -904,   158,  1533,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,    44,
     127,   922,  -904,  1328,   498,   157,   720,   363,  -904,   779,
     955,  -904,  -904,   138,  -904,   147,  -904,  5282,  -904,   964,
    2991,  1350,   968,   509,  -904,   495,  1134,    29,   431,  -904,
    1533,  -904,  1638,   967,   426,  -904,  -904,  -904,  -904,  -904,
    -904,   954,  -904,  -904,  -904,   484,  -904,  -904,   160,   622,
     198,  1769,  1041,  -904,  1638,  -904,  -904,  -904,  3731,  4471,
    4656,  4841,   988,  -904,  1664,  1664,  5320,  5026,  3916,   100,
     986,  4101,  3176,   199,  1431,  -904,  1881,  1638,   558,  1428,
     765,   888,  -904,   972,  2039,  1514,   876,  -904,  -904,  2224,
    1533,  1533,  1438,   991,  -904,  -904,   509,  1145,  -904,   509,
    1097,   120,   941,  -904,  -904,  1186,   646,   157,   302,  1065,
    1484,   363,  -904,  -904,  1007,   629,  -904,   183,  1645,  -904,
    -904,  5282,  5282,  -904,  -904,  -904,  -904,   307,  -904,  1096,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,  -904,  -904,  1659,  -904,  -904,
    -904,  1045,  -904,   138,  1533,  -904,  1533,  1077,  -904,  -904,
    1533,  5282,  1915,   198,   916,   614,  -904,  -904,  -904,   164,
     305,   815,  3395,  1046,  1769,  1127,   978,  -904,  -904,  5436,
    4286,  1664,  -904,  -904,  1142,  -904,  -904,  1881,  1052,  2066,
    1066,   558,  1071,  -904,   888,   765,  1037,  -904,    48,  1164,
    -904,  -904,  -904,  2224,   553,  -904,   509,   509,  1145,  1533,
    1145,  1533,  -904,  1074,  1047,    97,  -904,  -904,  -904,  -904,
    1065,   302,   176,  1152,  1083,  -904,  1106,   157,  -904,  -904,
    -904,  -904,  -904,  -904,  -904,   941,  -904,   183,  -904,  1645,
    1092,  1123,   856,  -904,  -904,  -904,  -904,  1045,  -904,  -904,
    -904,  -904,  1659,  -904,  1094,  1086,  -904,  1450,  1498,  -904,
     100,  -904,   509,  1175,  -904,   638,  1103,  -904,   614,  -904,
    1109,  -904,  1114,  -904,  -904,   305,  1126,   413,  3580,  1638,
    -904,  1638,   978,   188,  -904,  -904,  1664,  3361,  1130,  1131,
    -904,  1244,  2066,   284,  -904,  1881,  -904,  -904,   438,    48,
    1638,  -904,  1166,  -904,  -904,  -904,  -904,  -904,   509,  -904,
     509,  1209,   941,    97,   430,  -904,  1152,  -904,  -904,  1106,
     176,  -904,  -904,  1140,  1144,  1151,  1158,   675,    43,  -904,
    -904,  -904,  -904,  1123,   856,  1088,  1645,  -904,  -904,  2029,
    1498,  -904,  -904,  -904,  1450,  1155,  1240,  1051,  -904,  1177,
    -904,  -904,  -904,  -904,  -904,  -904,  4588,  4588,  3580,  1236,
    1229,  4773,  1183,  1121,  -904,  -904,   188,  -904,  1210,  1154,
    -904,  3546,  -904,  -904,  1533,  -904,   207,   459,  -904,  2066,
     438,  1645,  1181,  -904,  1166,  1200,    48,   560,    97,  -904,
    1331,  1322,  1330,  -904,  -904,  1533,  1645,  1201,  1204,  -904,
      43,  -904,  1088,   290,  1182,  -904,  -904,  1533,  1240,  1211,
    -904,    57,  -904,  -904,  4773,  4773,  -904,   138,  -904,  4773,
    1533,  4958,  4588,  1121,  1533,  -904,  -904,  1210,  1154,  -904,
     188,  1207,   796,  -904,   459,  1227,   942,  -904,  -904,  -904,
    1228,   243,  -904,  -904,   560,  -904,  -904,  1197,  -904,  -904,
    -904,  -904,  -904,  1361,  1362,   838,  1237,  1645,   113,  -904,
    -904,  -904,  -904,  -904,   934,  -904,    57,  -904,    57,    44,
    -904,  4958,  4958,  -904,  -904,   509,  4958,  1242,  -904,  4773,
    -904,   509,  -904,   459,  -904,  -904,   942,  -904,  -904,   942,
    1308,   985,   344,   158,  -904,  -904,  -904,  1197,  -904,  -904,
    -904,  -904,  -904,   928,  -904,  1239,  1250,   669,  -904,  1665,
    -904,  -904,  -904,   113,  4958,  1255,  -904,  1638,   947,   344,
    -904,   344,   669,  -904,  1319,  -904,  -904,    57,  -904,  2003,
    1257,  -904,  -904,  -904,   947,  -904,  -904,  -904,  -904,   914,
    -904,  -904,  -904,  -904,  -904,  2003,     0,  1034,   761,  -904,
    -904,  -904,   971,  1284,  1382,  1325,  1284,  -904,  -904,   637,
    -904,  -904,  1448,  1448,  -904,  -904,  -904,   761,  1302,   963,
    -904,  -904,  -904,   637,  -904,  -904,  1313,  -904,  -904,  1448,
    -904,   491,  1390,  -904,  -904,  -904,  -904,   963,   963,   277,
    -904,  1351,  -904,  -904,  -904,  -904,  -904,  -904,  -904,  -904,
    1351,  1349,  -904,  -904,  -904,  -904,  -904
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_int16 yydefact[] =
{
       0,     0,     0,     0,     0,     0,     0,     0,     0,     3,
       0,     8,     9,    13,    10,    28,    27,     0,    15,    16,
      17,    18,    20,    21,    22,    23,    12,    11,     2,     3,
       0,     8,     9,    13,    10,    28,    27,     0,    15,    16,
      17,    18,    20,    21,    22,    23,    12,    11,     0,     0,
     492,   160,   164,     0,   496,     0,     0,     0,     0,     0,
       0,     0,     0,   351,     0,     0,     0,     0,     0,     0,
       0,   500,     0,   502,   501,     0,     0,     0,     0,     0,
       1,     0,     0,     0,     0,     0,     0,   163,   164,     0,
     491,     0,   161,     0,     0,     0,     0,   169,   495,     0,
       0,     0,     0,   368,   350,     0,     0,     0,     0,     0,
       0,    29,    32,     0,    31,    30,   207,   499,     0,     0,
     241,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       5,    34,     0,     0,   172,   171,     0,     0,     0,     0,
       0,     0,    42,    40,    41,     0,   165,     0,   358,     0,
       0,   498,   115,     0,   367,   368,     0,   494,     0,   488,
     489,   254,     0,   505,     0,     0,     0,     0,   246,   221,
     222,     0,   240,   241,     0,   243,   244,     0,     0,     0,
     209,   210,   208,   212,     0,     0,     0,     0,     0,     0,
       0,     0,     0,   291,     0,     0,     0,     0,     0,   294,
      25,   288,     4,   170,     0,     0,   469,   400,   468,     0,
       0,     0,     0,     0,     0,   399,   474,   476,   466,     0,
      47,     0,     0,   375,   380,   381,   382,   376,   374,   383,
     372,   373,   386,   402,   384,   385,   379,   392,   462,   463,
     464,   471,   472,   498,   391,     0,     0,     0,   143,     0,
       0,     0,    33,   134,    39,    36,     0,     0,   114,   491,
     115,   359,     0,     0,   491,     0,     0,     0,   362,     0,
     491,   504,     0,   250,   251,   256,   220,   221,   222,     0,
     234,     0,     0,     0,   242,     0,   239,   237,   238,     0,
       0,   213,   214,     0,   485,     0,     0,     0,   228,   283,
     288,   293,   295,   296,     0,     0,   478,     0,   292,     0,
       0,     0,    46,    47,     0,     0,   375,   380,   381,   382,
     376,   374,   383,   372,   373,   386,   402,   384,   385,   379,
     392,   462,   463,   464,   471,   472,   491,   391,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,    44,     0,
       0,   132,     0,     0,     0,     0,     0,   509,   510,   513,
     512,     0,   516,   514,     0,     0,     0,     0,   511,   396,
       0,     0,     0,     0,     0,     0,     0,   144,   151,     0,
     133,   134,     0,   137,    26,   167,   116,     0,   361,   362,
       0,     0,     0,     0,     0,    93,     0,     0,   249,   233,
     226,   225,   227,   231,   230,   229,   232,   248,   236,     0,
       0,     0,   486,     0,     0,     0,     0,     0,   185,     0,
       0,   477,   290,     0,   287,     0,   286,     0,   284,     0,
       0,     0,     0,   370,   436,     0,     0,     0,     0,   415,
       0,   438,     0,     0,     0,   456,   452,   455,   453,   454,
     451,     0,   130,   387,   378,     0,    43,    44,     0,     0,
       0,     0,   408,   407,     0,   516,   508,   515,     0,     0,
       0,     0,     0,   397,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   427,     0,     0,     0,     0,
       0,     0,   150,   151,     0,     0,     0,   156,   157,     0,
       0,     0,     0,     0,    92,    93,    96,     0,   363,   365,
       0,     0,     0,   184,   185,     0,     0,     0,     0,   298,
       0,     0,   205,   204,     0,     0,   201,     0,     0,   497,
     300,     0,     0,   537,   548,   556,   532,     0,   531,   552,
     540,   555,   546,   530,   543,   549,   535,   551,   554,   545,
     539,   557,   534,   547,   536,   538,   550,     0,   522,   524,
     525,   529,   521,     0,     0,   414,     0,     0,   458,   450,
       0,     0,     0,     0,     0,     0,   121,   122,   118,     0,
       0,   496,     0,     0,     0,     0,     0,   131,   398,     0,
       0,     0,   473,   460,     0,   412,   426,     0,     0,     0,
       0,     0,     0,   259,     0,     0,     0,   258,     0,     0,
     260,   152,   155,     0,     0,   154,   138,   139,     0,     0,
       0,     0,   282,     0,     0,     0,   193,   192,   191,   297,
     298,     0,     0,     0,     0,   559,   562,     0,   199,   198,
     197,   195,   194,   196,   203,     0,   200,     0,   189,     0,
       0,   276,     0,   520,   522,   524,   525,   529,   521,   542,
     541,   553,     0,   319,     0,     0,   301,     0,     0,   309,
       0,   285,   440,     0,   417,     0,     0,   120,     0,   128,
     125,   127,     0,   491,   506,     0,     0,     0,     0,     0,
      86,     0,     0,     0,    38,    49,     0,     0,     0,     0,
     429,     0,     0,     0,   424,     0,   422,   268,     0,     0,
       0,   262,   264,   261,   146,   148,   147,   281,   366,   140,
     141,     0,     0,     0,     0,   182,     0,   558,   559,   562,
       0,   519,   349,     0,     0,     0,     0,     0,     0,   299,
     175,   187,   275,   276,     0,     0,     0,   279,   302,     0,
       0,   309,   317,   318,     0,     0,     0,     0,   307,     0,
     416,   449,   389,   124,   126,   123,     0,     0,     0,     0,
       0,     0,     0,     0,    48,    49,     0,    52,    54,     0,
      59,     0,   410,   411,     0,   432,     0,     0,   434,     0,
       0,     0,     0,   263,   264,     0,     0,     0,     0,   353,
       0,     0,     0,   491,   518,     0,     0,     0,     0,   176,
       0,   563,     0,     0,     0,   277,   313,     0,     0,     0,
     303,     0,   305,   527,     0,     0,   104,     0,   106,     0,
       0,     0,     0,     0,     0,    87,    53,    54,     0,    59,
       0,     0,     0,    58,     0,     0,     0,    84,   425,   272,
       0,     0,   267,   265,     0,   481,   484,     0,   483,   482,
     180,   183,   354,     0,     0,     0,     0,     0,     0,   561,
     216,   218,   217,   178,     0,   310,     0,   323,     0,     0,
     311,     0,     0,   105,   108,   109,     0,     0,   100,     0,
      89,    90,    55,     0,   430,    60,     0,    84,   433,     0,
       0,     0,     0,     0,   269,    19,    24,     0,   257,   280,
     480,   356,   355,     0,   566,     0,     0,     0,   320,     0,
     102,   103,   111,     0,     0,     0,    62,     0,     0,     0,
     273,     0,     0,   570,     0,   567,   565,     0,   314,     0,
       0,   101,    57,    63,     0,    70,    71,    72,    61,     0,
      95,   270,   569,   571,   568,     0,     0,     0,     0,   326,
     112,    65,     0,     0,     0,     0,     0,    66,    74,     0,
     325,   326,     0,     0,   331,   329,   330,     0,     0,     0,
     321,    73,    74,     0,    75,    82,     0,    80,    81,     0,
     338,     0,     0,   337,   332,   333,   340,     0,     0,     0,
     341,     0,   334,   336,   335,   339,   342,   344,   345,   346,
       0,     0,    67,    77,    76,    77,    78
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -904,  1415,   741,    39,   112,     1,     2,   102,    28,   563,
     339,  1339,  1282,  1070,  1222,   729,   731,  -721,   648,   -72,
    -302,   526,   487,   490,  -888,   437,  -901,   592,   871,   619,
     868,  -379,  1111,  -324,   689,   -36,   496,  -142,  -441,   885,
     786,   326,  1223,  1235,  -176,  -124,   855,   -96,  1101,  -482,
      11,   625,  1440,  1441,  1357,   189,   366,   379,   382,  -403,
    -401,  -389,   959,   966,   371,   197,   681,  -152,  1340,   728,
     -97,  1221,   -21,  1342,     9,    14,   405,    15,    16,     4,
    1015,  -660,   799,   904,   730,  -584,   872,     8,  1337,  1354,
    -192,  -272,   849,  -549,  -301,   701,   778,  -182,  -245,   712,
     580,   581,  -903,   565,  -163,  -613,   604,  -365,   -89,  -244,
    1294,   -17,   143,  -153,  -166,   -82,   -53,    21,   274,   276,
      34,   345,   354,    49,  1068,  -264,  -310,  -167,  -281,    61,
      71,  1115,    85,   165,   177,   187,   192,   260,  -135,   263,
     710,   706,  1388,   864,    -2,  1476,     5,   -92,  1508,  -137,
    -104,  -291,   -70,   840,    40,  1036,  1044,  1050,  1053,  1054,
     938,  -320,  -606,  -838
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
      -1,     8,     9,    10,    11,    12,    13,    14,    15,    16,
      85,    86,   145,   357,   219,   704,   705,   787,   788,   789,
     855,   911,   958,   959,   977,  1022,   978,   856,   596,   845,
     404,   405,   358,   582,   781,   841,   898,   150,   470,   588,
     692,   462,   252,   253,   632,   140,   625,   387,   388,   509,
      68,    51,    52,    53,   136,    18,    19,    20,    21,   427,
     428,   429,   537,   534,   116,   125,   824,   168,   169,   170,
     281,   289,   119,   177,    22,    23,   275,    24,    25,    26,
     500,   721,   722,   617,   802,   660,   661,    27,   200,   201,
     528,   529,   676,   768,   678,   830,   766,   679,   890,   831,
     968,   969,  1004,   990,  1010,   643,   104,   735,    97,   267,
     268,   361,   221,   222,   223,   224,   225,   226,   227,   228,
     229,   230,   231,   232,   497,   609,   714,   444,   348,   233,
     234,   461,   235,   236,   237,   238,   239,   240,   241,   242,
     307,   870,   188,   107,   243,   103,    55,   244,    78,   164,
     245,   381,   246,   742,   567,   568,   569,   570,   571,   572,
     644,   645,   646,   945
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
      54,    54,    32,    33,   152,    46,   148,   258,    58,    47,
      42,    17,    37,   276,   248,    43,    44,    45,   677,   397,
     523,   398,   524,   515,   622,   271,   304,   583,   736,    35,
     447,   105,   469,    66,   525,   739,    48,   436,   316,    48,
      30,   102,    59,   347,   820,    56,    90,    54,   293,   719,
     410,   315,   342,    91,    90,    54,   343,   260,   888,   803,
      54,    98,    99,   445,   100,   846,   269,   109,   120,   334,
     282,   476,   992,   186,   305,   752,   113,    54,   118,   304,
    1005,   304,   153,   154,   128,   991,   161,   982,   996,   948,
      79,    54,    17,   111,   151,   411,  1012,   172,   733,   157,
     338,   489,   983,    34,   962,   120,   163,  -357,   449,    80,
    1023,   734,   337,    31,   149,   450,   173,    49,    81,  1025,
     396,    95,   317,   759,   401,    54,   156,    56,   162,   902,
      32,    33,   189,    46,   339,    54,   658,    47,    42,   433,
      37,   306,   247,    43,    44,    45,   863,   259,   435,   285,
     476,   318,   382,  -369,   264,   106,   151,    35,   527,   265,
     270,   468,   518,   540,  -352,   589,   445,   889,    30,    54,
     152,   269,   825,   400,   152,   412,   283,   740,   316,   448,
     757,   451,   409,   163,   657,   316,    54,   440,   343,   786,
      38,   315,   424,   296,   306,   345,   306,   187,   315,   589,
      56,   720,   336,    63,   421,   334,   642,   736,   796,   334,
     478,   479,   480,   481,   739,   434,   334,   860,   832,   439,
     316,   486,   487,   488,  -479,   319,   316,   491,   492,  -490,
     385,    34,   876,   315,    50,   286,   338,    50,   322,   315,
     338,    31,   490,    50,   101,   382,   310,   338,   337,   257,
     287,   334,   337,   325,   583,   640,   751,   334,   317,   337,
     151,   151,   317,   259,   151,   326,   697,   113,   525,   317,
      57,  -487,   757,    96,   339,   327,    50,  -479,   451,  -479,
     517,   339,   338,   521,    35,   796,   316,   318,   338,   328,
     502,   318,   477,   925,   337,    54,   501,   216,   318,   315,
     337,  -360,   430,   641,   317,   151,   695,   437,    54,   151,
     317,   266,    50,  -119,   269,   438,   339,   334,    38,     2,
     183,   738,   339,   288,    50,    50,    50,   526,  1018,   530,
     913,   599,   600,   318,   279,   639,    82,    50,   336,   318,
      93,   539,   336,   710,   819,   939,    50,   314,   338,   336,
     482,   590,   604,   346,   602,   426,    50,    50,   394,  -119,
     337,   319,   113,    50,   531,   319,   593,    39,   809,   329,
     317,   760,   319,  -162,   322,    50,   290,    76,   322,    82,
      40,   330,   339,    41,   336,   322,   403,    50,   628,   325,
     336,   331,   389,   325,   393,  -235,   332,    50,    50,   318,
     325,   326,   795,    83,   151,   326,    50,   319,   483,   621,
     614,   327,   326,   319,   584,   327,   669,    54,   163,   881,
     322,   131,   327,   437,   520,   328,   322,   454,   821,   328,
     141,   259,   634,   541,   455,   325,   328,   797,   914,   800,
    -235,   325,   585,   871,  1019,  -560,    83,   326,   707,   142,
     336,   799,   727,   326,   729,   749,   810,   327,  -119,   882,
     854,   670,   220,   327,   333,   642,   760,   335,   591,   456,
     447,   328,    94,   319,   -85,   592,   457,   328,   320,   593,
     321,   681,   532,    50,   255,   694,   322,   443,   446,   858,
     761,    54,   179,   316,   314,    39,   447,   465,   605,   279,
     879,   325,   472,   473,  -119,   329,   315,   533,    40,   329,
      84,    41,   575,   326,   143,  -235,   329,   330,   280,   576,
    -235,   330,   110,   327,   334,   541,   359,   331,   330,   504,
     313,   331,   332,   940,   586,   443,   332,   328,   331,   353,
     458,   359,  -235,   332,  -206,   769,   516,   811,   -85,   323,
     519,   329,   905,   791,   587,   338,   777,   329,   324,   611,
     960,   864,   961,   330,    36,   360,   359,   337,    67,   330,
     725,   151,     2,   331,     2,   698,  -437,   317,   332,   331,
     360,   591,   663,  -437,   332,   761,   114,   693,   592,   339,
    -274,   801,   -85,   577,    98,   314,   459,   726,  1013,   -85,
     333,   935,   -85,   335,   333,   360,   318,   335,    64,   812,
      77,   333,   144,  -235,   335,   688,   -85,   329,   320,   460,
     321,   686,   113,   584,   635,   320,  -162,   321,   112,   330,
     535,   115,   -98,   121,   -98,   345,   -98,   -98,  -202,   331,
     741,   798,   -98,   928,   332,   437,   333,     3,   389,   335,
    1014,   585,   333,   626,   627,   335,   997,   336,    50,   122,
     320,   345,   321,   636,   -98,   581,   320,   -98,   321,   941,
     942,   279,   883,    87,    92,   453,   423,   408,     4,  -572,
     319,   662,   -98,   280,   424,  -186,    -6,   129,   417,   323,
     637,   126,    36,   322,   359,   359,   323,     1,   324,   178,
       2,   790,   964,   998,   272,   324,   113,   -98,   325,   127,
       2,   790,   333,  -252,   848,   335,   137,   682,   146,   683,
     326,   279,   689,   685,   853,  -235,   320,   147,   321,   158,
     327,   323,  -572,   360,   360,  -162,   926,   323,   813,  -235,
     324,   690,    29,   586,   328,   893,   324,  -235,     7,   943,
     536,   160,  -211,  -235,  -162,  -129,  -211,   750,  -235,   834,
     835,   638,   987,   587,  -162,   -98,   615,   273,   184,   291,
     944,  -343,   728,     3,   730,  -271,   352,  -235,   359,  -572,
     535,   771,   292,     3,   849,   185,   152,   938,  -202,  -188,
    -572,   950,  -235,   262,   849,   857,   691,   323,   891,   892,
     597,  -202,   754,   894,     4,   -98,   324,   316,   865,   866,
     616,   868,  -572,   510,     4,   869,   -98,   360,   867,    36,
     315,   269,   130,   610,   329,   899,   249,  -235,    75,   263,
      65,  -235,  -572,  -235,   808,   151,   330,   274,   334,     5,
     949,   152,   511,     2,  1016,  1017,   331,   426,   790,     5,
       6,   332,   907,   359,   316,   280,   199,   506,   261,   295,
       6,  -162,   988,   934,   989,   915,   916,   315,   918,   338,
     202,  -162,   919,    42,     7,   917,   151,   506,    43,    44,
      45,   337,  -343,   301,     7,   334,  -158,    54,  -158,   611,
    -158,   317,   360,   278,   929,   359,   100,  -162,  -188,   662,
     536,   857,     2,   339,  -343,   280,   484,   309,   311,  -369,
     297,   151,   485,   359,   112,   973,   338,   584,   298,   333,
     318,  -158,   335,  -188,  -343,   108,   302,   123,   337,   942,
     709,   151,   974,   320,   360,   321,   303,   852,   317,   904,
     618,   349,   256,   909,   662,   585,   350,  -369,   954,   975,
     339,  -202,   360,   205,   206,     2,  -162,   -64,   875,   662,
    -188,   308,  -158,  -369,  1008,  -158,   354,   318,  -507,   159,
     884,   336,   973,  -347,   171,   207,   507,  -158,   383,   702,
     124,   923,     5,   895,  -215,   208,   138,   901,   -50,   974,
     -50,   359,   -50,   -50,   319,   619,   507,  -158,   -50,  -158,
     139,   384,  -369,   413,   323,   395,   975,   322,   943,  -162,
     205,   206,   174,   324,   431,   209,  -158,   414,   336,  -158,
     662,   406,   325,   -50,   407,   782,   210,   783,   419,   944,
     360,   -64,   207,  -158,   326,   175,   955,   586,   211,   984,
     212,   319,   208,   422,   327,   508,   805,   420,  -369,  -572,
     976,   432,   767,   180,   322,   415,   463,   587,   328,   176,
    1009,   612,   985,   -50,   620,   508,   464,   213,   493,   325,
     214,  -572,   209,   215,  -145,   910,   101,   927,   474,   133,
     986,   326,   -64,   210,  -347,   -64,   498,   956,  -517,   822,
     -68,   327,   673,   505,     5,   211,   513,   212,  -219,   -64,
     674,   181,   979,   522,   957,   328,  -347,   976,   538,   416,
     485,   216,   217,    50,   218,   979,   993,  -173,  -173,   979,
      95,   -50,   843,   182,   213,  -145,  -347,   214,  -145,  -360,
     215,   -91,   573,   -91,   359,   -91,   -91,   360,   329,  -173,
     578,   -91,  -145,   351,   580,   -69,   630,   598,   134,  -173,
     330,   362,   675,   696,   979,  -142,     2,   631,   684,   603,
     331,   -50,   129,   993,  -360,   332,   -91,   708,   216,   217,
      50,   218,   703,   360,   112,     2,   629,   620,   743,  -173,
     633,   205,   206,   165,   367,   329,   647,   535,   655,   368,
    -173,   359,  -223,   744,   671,  -190,  -188,   330,   680,   699,
     701,   745,  -173,   207,  -173,   711,   -91,   331,   718,   715,
    -162,   369,   332,   208,   716,   746,   723,   135,  -219,  -219,
    -360,   494,  -360,   731,   370,   471,   747,   748,   732,  -162,
     360,  -173,   359,   333,  -173,   755,   335,  -173,   823,   574,
    -360,   828,   762,   209,   756,   763,   772,   320,     3,   321,
    -312,   475,  -173,    59,   210,   775,   770,  -360,   112,  -428,
    -428,   373,  -360,   953,   -91,   512,   211,   774,   212,   776,
     514,   360,    96,   792,   793,  -173,  -173,  -173,  -173,     4,
     333,  -428,  -360,   335,   423,   973,   794,   806,   807,    60,
     495,  -428,   424,   815,   320,   213,   321,   816,   214,   817,
    -360,   215,   974,   829,   -91,  -188,   818,   536,   827,   837,
      61,    62,   166,   167,     5,   -91,  -517,   844,   323,   975,
     833,  -428,   838,   205,   206,     6,   842,   324,   378,   423,
    -188,   850,  -428,   861,  -517,   851,  -162,   424,  -186,   216,
     217,    50,   218,   862,  -428,   207,  -428,   872,   873,     7,
    -324,   441,  1020,   250,   877,   208,   874,   878,  -190,   887,
     903,  -312,  -135,   496,   251,   323,  -135,  -188,   344,  1021,
     908,   912,    84,  -428,   324,  -352,  -428,   921,   922,  -428,
     924,   937,   946,  -312,   367,   209,   975,   930,   931,   368,
     205,   206,   932,   947,  -428,   933,   210,  -135,   952,   963,
     970,   994,  -186,  -312,   995,  1007,   205,   206,   211,  1011,
     212,   369,   207,  1015,    63,  1026,    28,  -428,  -428,  -428,
    -428,   132,   208,   254,   370,   466,   312,  -186,   207,   499,
     951,   784,   494,   785,   847,   936,   425,   213,   208,   138,
     214,   971,  -360,   215,   972,   402,   906,  -186,  -145,   999,
    -145,   764,   209,   139,   -94,   426,   -94,  1024,  -517,   -94,
    -315,   373,   900,   210,  -186,   700,   467,   836,   209,   687,
    -428,  -428,  -186,   390,   773,   211,   765,   212,   724,   210,
    -360,   216,   217,    50,   218,   391,   403,   503,    88,    89,
     203,   211,  -428,   212,   656,  -135,  -360,   654,   204,   767,
     426,   495,  -428,   880,   213,   277,   418,   214,  -306,  -186,
     215,   648,  1000,  -315,   613,   386,   284,   649,   804,   717,
     213,   758,   650,   214,  -306,  -517,   215,   299,   378,   885,
     859,   753,  -428,   345,   392,  -360,   205,   206,  1001,   673,
     886,  -517,   826,  -428,   300,   980,   981,   674,   216,   217,
      50,   218,  1006,   205,   206,  -428,   651,  -428,   207,   399,
    -315,  -306,   606,  1002,   216,   217,    50,   218,   208,   579,
     920,  -315,   205,   206,   294,   207,   155,   117,   664,   737,
     814,    96,  1003,     0,  -428,   208,   665,  -428,     0,     0,
    -428,   652,   666,  -315,   207,   667,   668,   653,   209,   675,
       0,     0,     0,   355,   208,  -428,     0,     0,  -306,   210,
       0,     0,   -45,  -315,   -45,   209,   -45,   -45,     0,  -306,
       0,   211,   -45,   212,     0,     0,   210,     0,  -428,  -428,
    -428,  -428,     0,     0,   209,     0,     0,     0,   211,   452,
     212,  -306,     0,     0,   -45,   210,   659,   -45,     0,     0,
     213,     0,     0,   214,     0,     0,   215,   211,     0,   212,
     672,  -306,   -45,     0,     0,   340,    95,   213,     0,  -304,
     214,  -517,     0,   215,     0,  -360,     0,   205,   206,     0,
       0,     0,   340,     0,   205,   206,   213,   -45,  -517,   214,
       0,     0,   215,     0,   216,   217,    50,   218,     0,   207,
     673,     0,     0,   205,   206,     0,   207,  -517,   674,   208,
    -360,   216,   217,    50,   218,   402,   208,     0,     0,     0,
     205,   206,     0,     0,   -94,   207,   -94,     0,   -94,   -94,
     216,   217,    50,   218,   -94,   208,     0,     0,     0,   209,
       0,     0,   207,     0,     0,   -45,   209,     0,     0,     0,
     210,     0,   208,     0,     0,     0,   403,   210,     0,   -94,
     675,     0,   211,     0,   212,   341,  -360,     0,  -360,   211,
     594,   212,     0,     0,   -94,     0,   210,     0,     0,   -88,
    -304,   -88,   341,   -88,   -88,   -45,  -360,     0,   211,   -88,
     212,   213,   356,   210,   214,     0,   -45,   215,   213,   -94,
       0,   214,  -304,  -360,   215,   211,     0,   212,  -360,     0,
       0,     0,  -517,     0,   -88,     0,     0,   213,    96,  -517,
       0,     0,  -304,   215,     0,     0,     0,     0,  -360,   595,
       0,     0,     0,     0,   213,   216,   217,    50,   218,   138,
     215,     0,   216,   217,    50,   218,     0,     0,  -145,     0,
    -145,     0,  -145,   139,   -88,  -516,     0,   -94,     0,     0,
       0,   216,   217,    50,   218,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   216,   217,
      50,   218,   607,  -145,  -431,     0,     0,     0,  -431,     0,
       0,  -431,     0,  -431,  -431,  -431,  -431,   -94,     0,     0,
    -431,  -431,     0,  -431,     0,     0,  -431,     0,   -94,     0,
    -431,     0,   -88,     0,     0,  -431,   584,     0,     0,     0,
    -431,     0,     0,  -431,     0,   -99,  -431,   -99,     0,   -99,
     -99,     0,     0,     0,     0,   -99,     0,     0,  -431,     0,
       0,  -431,  -431,     0,   585,     0,     0,  -431,     0,     0,
       0,     0,   -88,     0,     0,  -431,     0,   -99,  -431,     0,
     -99,     0,  -431,   -88,     0,     0,  -431,  -431,     0,  -431,
    -431,     0,     0,  -431,     0,   -99,     0,  -431,     0,     0,
     608,  -145,  -431,     0,     0,     0,  -431,     0,     0,     0,
       0,     0,  -431,     0,     0,     0,     0,     0,     0,     0,
     -99,  -431,  -431,     0,   965,     0,     0,     0,     0,     0,
       0,     0,     0,  -327,     0,     0,     0,  -431,  -431,     0,
       0,  -431,  -431,  -431,  -431,     0,     0,     0,     0,     0,
     764,  -431,     0,  -431,     0,     0,   586,     0,  -431,  -305,
     506,     0,     0,     0,     0,     0,  -431,  -431,   966,  -158,
       0,  -158,     0,  -158,  -431,   765,   587,     0,   -99,  -431,
       0,  -431,  -431,     0,  -431,  -431,  -431,   712,     0,  -435,
    -431,  -431,     0,   713,     0,  -431,  -435,  -431,  -435,  -435,
    -435,  -435,     0,     0,  -158,  -435,  -435,     0,  -435,     0,
       0,  -435,  -305,     0,     0,  -435,   359,     0,   -99,     0,
    -435,   141,     0,     0,  -327,  -435,  -327,     0,  -435,   -99,
     -35,  -435,   -35,     0,   -35,   -35,     0,     0,     0,     0,
     142,     0,     0,  -435,  -327,  -158,  -435,  -435,  -158,     0,
       0,     0,  -435,     0,     0,   360,     0,     0,     0,  -305,
    -435,   967,     0,  -435,     0,   -35,  -327,  -435,     0,     0,
    -305,  -435,  -435,     0,  -435,  -435,     0,    69,  -435,   507,
    -158,     0,  -435,     0,     0,     0,  -327,  -435,     0,     0,
       0,  -435,  -305,     0,     0,     0,     0,  -435,     0,  -158,
       0,     0,  -158,     0,     0,   143,  -435,  -435,     0,     0,
       0,     0,  -305,    70,     0,     0,  -158,    71,     0,     0,
       0,     0,  -435,  -435,     0,     0,  -435,  -435,  -435,  -435,
    -211,     0,     0,    72,  -211,  -503,  -435,     0,  -435,     0,
       0,    73,     0,  -435,     0,   623,     0,     0,   508,     0,
       0,  -435,  -435,     0,  -149,     0,  -149,     0,  -149,  -435,
       0,    69,     0,   -35,  -435,     0,  -435,  -435,     0,  -435,
    -435,  -435,   362,     0,   363,  -435,  -435,     0,     0,     0,
    -435,  -371,  -435,  -371,   364,  -371,  -371,     0,     0,  -149,
    -371,  -371,     0,   365,     0,     0,   366,     0,     0,  -352,
    -371,    71,     0,   144,    74,   367,    75,     0,     0,     0,
     368,     0,     0,  -371,  -211,     0,  -371,     0,  -211,  -503,
       0,     0,     0,     0,     0,    73,     0,     0,  -371,     0,
     624,  -371,   369,  -149,     0,     0,     0,  -371,    63,     0,
       0,     0,     0,     0,     0,   370,     0,     0,   371,     0,
       0,     0,  -371,     0,     0,   138,  -371,  -371,     0,  -371,
    -371,     0,     0,  -371,  -145,  -149,  -145,  -371,  -145,   139,
       0,     0,   372,     0,     0,     0,  -371,     0,     0,     0,
       0,     0,   373,  -352,  -149,     0,     0,  -149,    74,     0,
      75,  -371,  -371,   190,     0,     0,   191,     0,     0,  -145,
       0,  -149,     0,     0,     0,     0,   192,   374,   375,     0,
       0,  -371,  -371,   376,  -371,     0,     0,     0,     0,     0,
       0,  -371,    63,  -371,     0,     0,     0,     0,  -371,     0,
       0,     0,     0,     0,     0,     0,   377,  -371,     0,     0,
       0,     0,     0,  -145,  -371,     0,     0,     0,     0,   378,
       0,   379,  -371,     0,  -371,  -517,   380,   362,     0,   363,
    -371,  -371,     0,     0,     0,  -371,  -371,  -371,  -371,   364,
    -371,  -371,     0,     0,     0,  -371,  -371,     0,   365,     0,
       0,   366,     0,     0,     0,  -371,   193,     0,     0,     0,
     367,     0,   194,     0,  -145,   368,     0,  -145,  -371,     0,
       0,  -371,     0,     0,     0,     0,     0,     0,     0,     0,
     195,  -145,     0,  -371,   196,     0,  -371,   369,     0,     0,
       0,     0,  -371,   167,     0,     0,     0,   197,     0,     0,
     370,     0,     0,   371,     0,     0,     0,  -371,     0,     0,
       0,  -371,  -371,   198,  -371,  -371,     0,     0,  -371,     0,
       0,     0,  -371,     0,     0,     0,     0,   372,     0,     0,
       0,  -371,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,  -371,  -371,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,   374,   375,     0,     0,  -371,  -371,   376,  -371,
       0,     0,     0,     0,     0,     0,  -371,     0,  -371,     0,
       0,     0,     0,  -371,     0,     0,     0,     0,     0,     0,
       0,   377,  -371,     0,     0,     0,     0,     0,     0,  -371,
       0,     0,     0,     0,   378,     0,   379,  -371,     0,  -371,
    -377,   380,   441,     0,  -394,  -371,  -371,     0,     0,     0,
    -371,  -394,  -371,  -394,  -394,  -394,  -394,     0,     0,     0,
    -394,  -394,     0,  -394,     0,     0,  -394,     0,     0,     0,
    -394,     0,     0,     0,     0,  -394,     0,     0,     0,     0,
    -394,     0,     0,  -394,     0,     0,  -394,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -394,     0,
       0,  -394,   369,     0,     0,     0,     0,  -394,     0,     0,
       0,     0,     0,     0,     0,   370,     0,     0,  -394,     0,
       0,     0,  -394,     0,     0,     0,  -394,  -394,     0,  -394,
    -394,     0,     0,  -394,     0,     0,     0,  -394,     0,     0,
       0,     0,  -394,     0,     0,     0,  -394,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,     0,
       0,  -394,  -394,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,  -394,  -394,     0,
       0,  -394,  -394,  -394,  -394,     0,     0,     0,     0,     0,
       0,  -394,     0,  -394,     0,     0,     0,     0,  -394,     0,
       0,     0,     0,     0,     0,     0,   377,  -394,     0,     0,
       0,     0,     0,     0,  -394,     0,     0,     0,     0,   378,
       0,  -394,  -394,     0,  -394,  -394,  -394,   441,     0,   363,
    -394,  -394,     0,     0,     0,  -394,  -395,  -394,  -395,   364,
    -395,  -395,     0,     0,     0,  -395,  -395,     0,   365,     0,
       0,   366,     0,     0,     0,  -395,     0,     0,     0,     0,
     367,     0,     0,     0,     0,   368,     0,     0,  -395,     0,
       0,  -395,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -395,     0,     0,  -395,   369,     0,     0,
       0,     0,  -395,     0,     0,     0,     0,     0,     0,     0,
     370,     0,     0,   371,     0,     0,     0,  -395,     0,     0,
       0,  -395,  -395,     0,  -395,  -395,     0,     0,  -395,     0,
       0,     0,  -395,     0,     0,     0,     0,  -395,     0,     0,
       0,  -395,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,  -395,  -395,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,  -395,   375,     0,     0,  -395,  -395,   376,  -395,
       0,     0,     0,     0,     0,     0,  -395,     0,  -395,     0,
       0,     0,     0,  -395,     0,     0,     0,     0,     0,     0,
       0,   377,  -395,     0,     0,     0,     0,     0,     0,  -395,
       0,     0,     0,     0,   378,     0,   379,  -395,     0,  -395,
    -395,   380,   441,     0,   363,  -395,  -395,     0,     0,     0,
    -395,  -377,  -395,  -377,   364,  -377,  -377,     0,     0,     0,
    -377,  -377,     0,   365,     0,     0,   366,     0,     0,     0,
    -377,     0,     0,     0,     0,   367,     0,     0,     0,     0,
     368,     0,     0,  -377,     0,     0,  -377,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -377,     0,
       0,  -377,   369,     0,     0,     0,     0,  -377,     0,     0,
       0,     0,     0,     0,     0,   370,     0,     0,   371,     0,
       0,     0,  -377,     0,     0,     0,  -377,  -377,     0,  -377,
    -377,     0,     0,  -377,     0,     0,     0,  -377,     0,     0,
       0,     0,   442,     0,     0,     0,  -377,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,     0,
       0,  -377,  -377,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,  -377,   375,     0,
       0,  -377,  -377,   376,  -377,     0,     0,     0,     0,     0,
       0,  -377,     0,  -377,     0,     0,     0,     0,  -377,     0,
       0,     0,     0,     0,     0,     0,   377,  -377,     0,     0,
       0,     0,     0,     0,  -377,     0,     0,     0,     0,   378,
       0,   379,  -377,     0,  -377,  -377,   380,   441,     0,  -403,
    -377,  -377,     0,     0,     0,  -377,  -403,  -377,  -403,  -403,
    -403,  -403,     0,     0,     0,  -403,  -403,     0,  -403,     0,
       0,  -403,     0,     0,     0,  -403,     0,     0,     0,     0,
    -403,     0,     0,     0,     0,  -403,     0,     0,  -403,     0,
       0,  -403,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -403,     0,     0,  -403,   369,     0,     0,
       0,     0,  -403,     0,     0,     0,     0,     0,     0,     0,
     370,     0,     0,  -403,     0,     0,     0,  -403,     0,     0,
       0,  -403,  -403,     0,  -403,  -403,     0,     0,  -403,     0,
       0,     0,  -403,     0,     0,     0,     0,  -403,     0,     0,
       0,  -403,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,  -403,  -403,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,  -403,  -403,     0,     0,  -403,  -403,  -403,  -403,
       0,     0,     0,     0,     0,     0,  -403,     0,  -403,     0,
       0,     0,     0,  -403,     0,     0,     0,     0,     0,     0,
       0,   377,  -403,     0,     0,     0,     0,     0,     0,  -403,
       0,     0,     0,     0,   378,     0,  -403,  -403,     0,  -403,
    -403,  -403,   441,     0,   363,  -403,  -403,     0,     0,     0,
    -403,  -419,  -403,  -419,   364,  -419,  -419,     0,     0,     0,
    -419,  -419,     0,   365,     0,     0,   366,     0,     0,     0,
    -419,     0,     0,     0,     0,   367,   100,     0,     0,     0,
     368,     0,     0,  -419,     0,  -369,  -419,  -369,     0,  -369,
    -369,     0,     0,     0,     0,  -369,     0,     0,  -419,     0,
       0,  -419,   369,     0,  -369,     0,     0,  -419,     0,     0,
       0,     0,     0,     0,     0,   370,     0,  -369,   371,     0,
    -369,     0,  -419,     0,     0,     0,  -419,  -419,     0,  -419,
    -419,     0,     0,  -419,     0,  -369,     0,  -419,     0,     0,
       0,     0,   442,     0,     0,     0,  -419,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,     0,
    -369,  -419,  -419,     0,     0,     0,     0,     0,  -369,     0,
       0,     0,     0,     0,     0,     0,  -369,     0,   375,     0,
       0,  -419,  -419,   376,  -419,     0,     0,     0,     0,     0,
       0,  -419,     0,  -419,     0,     0,  -369,     0,  -419,     0,
       0,     0,     0,     0,     0,     0,   377,  -419,     0,     0,
       0,     0,     0,     0,  -419,     0,  -369,     0,  -369,   378,
       0,   379,  -419,     0,  -419,  -369,   380,   441,     0,   363,
    -419,  -419,     0,     0,     0,  -419,  -420,  -419,  -420,   364,
    -420,  -420,     0,     0,     0,  -420,  -420,     0,   365,     0,
       0,   366,     0,     0,     0,  -420,   101,     0,  -369,     0,
     367,   778,     0,     0,     0,   368,     0,     0,  -420,  -369,
    -107,  -420,  -107,     0,  -107,  -107,     0,     0,     0,     0,
    -107,     0,     0,  -420,     0,     0,  -420,   369,     0,  -107,
       0,     0,  -420,     0,     0,     0,     0,     0,     0,     0,
     370,     0,  -107,   371,     0,  -107,     0,  -420,     0,     0,
       0,  -420,  -420,     0,  -420,  -420,     0,     0,  -420,     0,
    -107,     0,  -420,     0,     0,     0,     0,   442,     0,     0,
       0,  -420,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,  -107,  -420,  -420,     0,     0,
       0,     0,     0,   779,     0,     0,     0,     0,     0,     0,
       0,   780,     0,   375,     0,     0,  -420,  -420,   376,  -420,
       0,     0,     0,     0,     0,     0,  -420,     0,  -420,     0,
       0,  -107,     0,  -420,     0,     0,     0,     0,     0,     0,
       0,   377,  -420,     0,     0,     0,     0,     0,     0,  -420,
       0,  -107,     0,  -107,   378,     0,   379,  -420,     0,  -420,
    -107,   380,   441,     0,     0,  -420,  -420,     0,     0,     0,
    -420,  -443,  -420,  -443,   364,  -443,  -443,     0,     0,     0,
    -443,  -443,     0,   365,     0,     0,   366,     0,     0,     0,
    -443,     0,     0,  -107,     0,   367,     0,     0,     0,     0,
     368,     0,     0,  -443,  -107,     0,  -443,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -443,     0,
       0,  -443,   369,     0,     0,     0,     0,  -443,     0,     0,
       0,     0,     0,     0,     0,   370,     0,     0,   371,     0,
       0,     0,  -443,     0,     0,     0,  -443,  -443,     0,  -443,
    -443,     0,     0,  -443,     0,     0,     0,  -443,     0,     0,
       0,     0,  -443,     0,     0,     0,  -443,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,     0,
       0,  -443,  -443,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,  -443,   375,     0,
       0,  -443,  -443,     0,  -443,     0,     0,     0,     0,     0,
       0,  -443,     0,  -443,     0,     0,     0,     0,  -443,     0,
       0,     0,     0,     0,     0,     0,   377,  -443,     0,     0,
       0,     0,     0,     0,  -443,     0,     0,     0,     0,   378,
       0,   379,  -443,     0,  -443,  -443,     0,   441,     0,     0,
    -443,  -443,     0,     0,     0,  -443,  -404,  -443,  -404,   364,
    -404,  -404,     0,     0,     0,  -404,  -404,     0,   365,     0,
       0,   366,     0,     0,     0,  -404,     0,     0,     0,     0,
     367,     0,     0,     0,     0,   368,     0,     0,  -404,     0,
       0,  -404,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -404,     0,     0,  -404,   369,     0,     0,
       0,     0,  -404,     0,     0,     0,     0,     0,     0,     0,
     370,     0,     0,   371,     0,     0,     0,  -404,     0,     0,
       0,  -404,  -404,     0,  -404,  -404,     0,     0,  -404,     0,
       0,     0,  -404,     0,     0,     0,     0,  -404,     0,     0,
       0,  -404,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,  -404,  -404,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,  -404,   375,     0,     0,  -404,  -404,     0,  -404,
       0,     0,     0,     0,     0,     0,  -404,     0,  -404,     0,
       0,     0,     0,  -404,     0,     0,     0,     0,     0,     0,
       0,   377,  -404,     0,     0,     0,     0,     0,     0,  -404,
       0,     0,     0,     0,   378,     0,   379,  -404,     0,  -404,
    -404,     0,   441,     0,     0,  -404,  -404,     0,     0,     0,
    -404,  -442,  -404,  -442,   364,  -442,  -442,     0,     0,     0,
    -442,  -442,     0,   365,     0,     0,   366,     0,     0,     0,
    -442,     0,     0,     0,     0,   367,     0,     0,     0,     0,
     368,     0,     0,  -442,     0,     0,  -442,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -442,     0,
       0,  -442,   369,     0,     0,     0,     0,  -442,     0,     0,
       0,     0,     0,     0,     0,   370,     0,     0,   371,     0,
       0,     0,  -442,     0,     0,     0,  -442,  -442,     0,  -442,
    -442,     0,     0,  -442,     0,     0,     0,  -442,     0,     0,
       0,     0,  -442,     0,     0,     0,  -442,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,     0,
       0,  -442,  -442,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,  -442,   375,     0,
       0,  -442,  -442,     0,  -442,     0,     0,     0,     0,     0,
       0,  -442,     0,  -442,     0,     0,     0,     0,  -442,     0,
       0,     0,     0,     0,     0,     0,   377,  -442,     0,     0,
       0,     0,     0,     0,  -442,     0,     0,     0,     0,   378,
       0,   379,  -442,     0,  -442,  -442,     0,   441,     0,     0,
    -442,  -442,     0,     0,     0,  -442,  -405,  -442,  -405,   364,
    -405,  -405,     0,     0,     0,  -405,  -405,     0,   365,     0,
       0,   366,     0,     0,     0,  -405,     0,     0,     0,     0,
     367,     0,     0,     0,     0,   368,     0,     0,  -405,     0,
       0,  -405,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -405,     0,     0,  -405,   369,     0,     0,
       0,     0,  -405,     0,     0,     0,     0,     0,     0,     0,
     370,     0,     0,   371,     0,     0,     0,  -405,     0,     0,
       0,  -405,  -405,     0,  -405,  -405,     0,     0,  -405,     0,
       0,     0,  -405,     0,     0,     0,     0,  -405,     0,     0,
       0,  -405,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,  -405,  -405,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,  -405,   375,     0,     0,  -405,  -405,     0,  -405,
       0,     0,     0,     0,     0,     0,  -405,     0,  -405,     0,
       0,     0,     0,  -405,     0,     0,     0,     0,     0,     0,
       0,   377,  -405,     0,     0,     0,     0,     0,     0,  -405,
       0,     0,     0,     0,   378,     0,   379,  -405,     0,  -405,
    -405,     0,   441,     0,  -444,  -405,  -405,     0,     0,     0,
    -405,  -444,  -405,  -444,     0,  -444,  -444,     0,     0,     0,
    -444,  -444,     0,     0,     0,     0,     0,     0,     0,     0,
    -444,     0,     0,     0,     0,   367,     0,     0,     0,     0,
     368,     0,     0,  -444,     0,     0,  -444,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -444,     0,
       0,  -444,   369,     0,     0,     0,     0,  -444,     0,     0,
       0,     0,     0,     0,     0,   370,     0,     0,   371,     0,
       0,     0,  -444,     0,     0,     0,  -444,  -444,     0,  -444,
    -444,     0,     0,  -444,     0,     0,     0,  -444,     0,     0,
       0,     0,  -444,     0,     0,     0,  -444,     0,     0,     0,
       0,     0,   373,     0,     0,     0,     0,     0,     0,   100,
       0,  -444,  -444,     0,     0,     0,     0,     0,  -369,     0,
    -369,     0,  -369,  -369,     0,     0,     0,  -444,  -369,     0,
       0,  -444,  -444,  -444,  -444,     0,     0,  -369,     0,     0,
       0,  -444,     0,  -444,     0,     0,     0,     0,  -444,     0,
    -369,     0,     0,  -369,     0,     0,   377,  -444,     0,     0,
       0,     0,     0,     0,  -444,     0,     0,     0,  -369,   378,
       0,   379,  -444,     0,  -444,  -444,  -444,   441,     0,  -445,
    -444,  -444,     0,     0,     0,  -444,  -445,  -444,  -445,     0,
    -445,  -445,     0,  -369,     0,  -445,  -445,     0,     0,     0,
       0,     0,     0,     0,     0,  -445,     0,     0,     0,     0,
     367,     0,     0,     0,     0,   368,     0,     0,  -445,     0,
       0,  -445,     0,     0,     0,     0,     0,     0,     0,  -369,
       0,     0,     0,  -445,     0,     0,  -445,   369,     0,     0,
       0,     0,  -445,     0,     0,     0,     0,     0,     0,  -369,
     370,  -369,     0,   371,     0,     0,     0,  -445,  -369,     0,
       0,  -445,  -445,     0,  -445,  -445,     0,     0,  -445,     0,
       0,     0,  -445,     0,     0,     0,     0,  -445,     0,     0,
       0,  -445,     0,     0,     0,     0,     0,   373,     0,   101,
       0,  -369,     0,     0,   839,     0,  -445,  -445,     0,     0,
       0,     0,  -369,  -110,     0,  -110,     0,  -110,  -110,     0,
       0,     0,  -445,  -110,     0,     0,  -445,  -445,  -445,  -445,
       0,     0,  -110,     0,     0,     0,  -445,     0,  -445,     0,
       0,     0,     0,  -445,     0,  -110,     0,     0,   840,     0,
       0,   377,  -445,     0,     0,     0,     0,     0,     0,  -445,
       0,     0,     0,  -110,   378,     0,   379,  -445,     0,  -445,
    -445,  -445,   441,     0,  -447,  -445,  -445,     0,     0,     0,
    -445,  -447,  -445,  -447,     0,  -447,  -447,     0,  -110,     0,
    -447,  -447,     0,     0,     0,     0,     0,     0,     0,     0,
    -447,     0,     0,     0,     0,   367,     0,     0,     0,     0,
     368,     0,     0,  -447,     0,     0,  -447,     0,     0,     0,
       0,     0,     0,     0,  -110,     0,     0,     0,  -447,     0,
       0,  -447,   369,     0,     0,     0,     0,  -447,     0,     0,
       0,     0,     0,     0,  -110,   370,  -110,     0,   371,     0,
       0,     0,  -447,  -110,     0,     0,  -447,  -447,     0,  -447,
    -447,     0,     0,  -447,     0,     0,     0,  -447,     0,     0,
       0,     0,  -447,     0,     0,     0,  -447,     0,     0,     0,
       0,     0,   373,     0,     0,     0,  -110,     0,     0,   896,
       0,  -447,  -447,     0,     0,     0,     0,  -110,  -113,     0,
    -113,     0,  -113,  -113,     0,     0,     0,  -447,  -113,     0,
       0,  -447,  -447,  -447,  -447,     0,     0,  -113,     0,     0,
       0,  -447,     0,  -447,     0,     0,     0,     0,  -447,     0,
    -113,     0,     0,  -113,     0,     0,   377,  -447,     0,     0,
       0,     0,     0,     0,  -447,     0,     0,     0,  -113,   378,
       0,   379,  -447,     0,  -447,  -447,  -447,   441,     0,  -446,
    -447,  -447,     0,     0,     0,  -447,  -446,  -447,  -446,     0,
    -446,  -446,     0,  -113,     0,  -446,  -446,     0,     0,     0,
       0,     0,     0,     0,     0,  -446,     0,     0,     0,     0,
     367,     0,     0,     0,     0,   368,     0,     0,  -446,     0,
       0,  -446,     0,     0,     0,     0,     0,     0,     0,  -113,
       0,     0,     0,  -446,     0,     0,  -446,   369,     0,     0,
       0,     0,  -446,     0,     0,     0,     0,     0,     0,  -113,
     370,  -113,     0,   371,     0,     0,     0,  -446,   897,     0,
       0,  -446,  -446,     0,  -446,  -446,     0,     0,  -446,     0,
       0,     0,  -446,     0,     0,     0,     0,  -446,     0,   100,
       0,  -446,     0,     0,     0,     0,     0,   373,  -369,     0,
    -369,  -113,  -369,  -369,     0,     0,  -446,  -446,  -369,     0,
       0,     0,  -113,     0,     0,     0,     0,  -369,     0,     0,
       0,     0,  -446,     0,     0,     0,  -446,  -446,  -446,  -446,
    -369,     0,     0,  -369,     0,     0,  -446,     0,  -446,     0,
    -369,     0,     0,  -446,     0,     0,     0,     0,  -369,     0,
       0,   377,  -446,     0,     0,     0,  -369,     0,     0,  -446,
       0,     0,     0,     0,   378,     0,   379,  -446,     0,  -446,
    -446,  -446,     0,  -369,     0,  -446,  -446,  -369,  -369,     0,
    -446,  -369,  -446,     0,     0,     0,     0,     0,     0,  -369,
       0,   100,     0,     0,     0,  -369,     0,     0,     0,     0,
    -369,     0,  -369,     0,  -369,  -369,     0,     0,     0,  -369,
    -369,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,  -369,  -369,
       0,  -369,  -369,     0,     0,  -369,     0,     0,  -369,     0,
       0,  -369,     0,   542,     0,  -369,     0,   359,   543,     0,
    -369,     0,     0,   544,     0,     0,     0,     0,     0,     0,
       0,  -369,     0,   545,     0,     0,     0,     0,     0,   101,
       0,  -369,   546,   547,   548,  -369,     0,     0,  -369,  -369,
       0,   441,  -369,   363,  -369,     0,   360,     0,     0,   549,
       0,     0,     0,   364,     0,   550,     0,     0,     0,   279,
       0,     0,   365,     0,     0,   366,     0,     0,     0,   551,
       0,  -369,     0,     0,   367,  -235,     0,   552,     0,   368,
       0,     0,     0,     0,     0,  -235,     0,     0,     0,     0,
    -369,  -235,   553,  -369,     0,     0,  -235,   554,     0,     0,
       0,   369,  -235,     0,     0,     0,   555,  -369,     0,     0,
       0,   556,     0,  -235,   370,   557,     0,   371,     0,     0,
    -235,     0,     0,  -369,     0,     0,     0,  -235,     0,     0,
    -235,   101,     0,  -369,   558,     0,   601,     0,     0,     0,
    -369,   442,     0,     0,  -369,     0,  -369,   559,   560,   561,
       0,   373,     0,     0,     0,     0,   562,   441,     0,   363,
       0,     0,   563,     0,     0,  -235,     0,     0,     0,   364,
       0,  -235,     0,  -235,     0,     0,     0,   375,   365,     0,
       0,   366,   376,     0,     0,     0,     0,     0,   564,     0,
     367,     0,     0,   565,   566,   368,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   377,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,   369,   378,  -235,
     379,     0,     0,     0,     0,   380,     0,     0,     0,     0,
     370,     0,     0,   371,     0,     0,     0,     0,     0,     0,
       0,     0,     0,   280,     0,  -235,     0,     0,     0,     0,
       0,     0,   706,     0,     0,     0,     0,   442,     0,     0,
       0,     0,     0,     0,     0,     0,     0,   373,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,   375,     0,     0,     0,     0,   376,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,   377,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   378,     0,   379,     0,     0,     0,
       0,   380
};

static const yytype_int16 yycheck[] =
{
       2,     3,     1,     1,    96,     1,    95,   149,     3,     1,
       1,     0,     1,   165,   138,     1,     1,     1,   567,   263,
     423,   265,   423,   402,   506,   162,     1,   468,   641,     1,
       1,     1,   356,     5,   423,   641,     1,   309,   204,     1,
       1,    58,     1,   210,     1,     1,    48,    49,   185,     1,
      62,   204,   205,    48,    56,    57,   209,   149,     1,   719,
      62,    56,    57,   344,     1,   786,   158,    62,    70,   204,
     167,   362,   973,     1,    49,   659,    65,    79,     1,     1,
     983,     1,    99,   100,    79,   973,   107,    87,   976,   927,
     123,    93,    81,    65,    96,   107,   999,   118,     1,   101,
     204,     1,   102,     1,   942,   107,   108,    10,    81,     0,
    1011,    14,   204,     1,     1,    88,   118,    82,    10,  1020,
     262,     1,   204,   672,   266,   127,     1,     1,     1,   850,
     129,   129,   127,   129,   204,   137,   537,   129,   129,     1,
     129,   116,   137,   129,   129,   129,   806,   149,     1,     1,
     441,   204,   222,    90,   156,   125,   158,   129,     1,     1,
     162,     1,   406,   435,   123,     1,   447,   110,   129,   171,
     262,   263,   756,   265,   266,   187,   171,     1,   344,   346,
     662,   348,   279,   185,     1,   351,   188,   340,   341,     1,
       1,   344,     9,   188,   116,   166,   116,   125,   351,     1,
       1,   153,   204,   162,   293,   340,   163,   820,     1,   344,
     363,   364,   365,   366,   820,   307,   351,   801,   767,   311,
     386,   374,   375,   376,   199,   204,   392,   380,   381,   199,
     247,   129,   816,   386,   199,    87,   340,   199,   204,   392,
     344,   129,   377,   199,   181,   315,   168,   351,   340,   147,
     102,   386,   344,   204,   695,   527,   657,   392,   340,   351,
     262,   263,   344,   265,   266,   204,   590,   256,   657,   351,
     144,   199,   754,   153,   344,   204,   199,   199,   445,   199,
     404,   351,   386,   420,   256,     1,   452,   340,   392,   204,
     386,   344,   362,   877,   386,   297,   385,   197,   351,   452,
     392,   181,   297,     1,   386,   307,     1,   309,   310,   311,
     392,   153,   199,   153,   406,   310,   386,   452,   129,    14,
     123,   641,   392,   175,   199,   199,   199,   424,    51,   426,
      87,   484,   485,   386,     1,   527,     1,   199,   340,   392,
     121,   433,   344,   607,   747,     1,   199,   204,   452,   351,
     101,   153,   153,   210,   489,   172,   199,   199,   256,   199,
     452,   340,   351,   199,     1,   344,   470,     1,   733,   204,
     452,   672,   351,    68,   340,   199,   179,     6,   344,     1,
       1,   204,   452,     1,   386,   351,    42,   199,   512,   340,
     392,   204,   249,   344,   251,    62,   204,   199,   199,   452,
     351,   340,   712,    68,   406,   344,   199,   386,   159,   505,
     499,   340,   351,   392,     1,   344,   109,   419,   420,   129,
     386,    82,   351,   425,   419,   340,   392,     1,   748,   344,
       1,   433,   521,   435,     8,   386,   351,   153,   195,     1,
     107,   392,    29,   808,   167,   143,    68,   386,   601,    20,
     452,   715,   628,   392,   630,   647,    26,   386,   153,   169,
       1,   154,   136,   392,   204,   163,   767,   204,   470,    43,
       1,   386,   181,   452,    15,   470,    50,   392,   204,   583,
     204,   573,   119,   199,   145,   589,   452,   344,   345,   799,
     672,   493,   121,   659,   351,   129,     1,   354,   493,     1,
     820,   452,   359,   360,   199,   340,   659,   144,   129,   344,
     175,   129,    81,   452,    85,    17,   351,   340,   185,    88,
     187,   344,   123,   452,   659,   527,    57,   340,   351,   386,
     204,   344,   340,   912,   121,   392,   344,   452,   351,   213,
     114,    57,    44,   351,   181,   680,   403,   117,    89,   204,
     407,   386,   854,   706,   141,   659,   143,   392,   204,     1,
     939,     1,   941,   386,     1,    96,    57,   659,     5,   392,
      17,   573,    14,   386,    14,   592,    81,   659,   386,   392,
      96,   583,   542,    88,   392,   767,   143,   589,   583,   659,
     152,   153,   133,   450,   589,   452,   170,    44,   107,   140,
     340,   903,   143,   340,   344,    96,   659,   344,     4,   179,
       6,   351,   183,   115,   351,     1,   157,   452,   344,   193,
     344,   581,   611,     1,   522,   351,    68,   351,    65,   452,
       1,   143,    10,   119,    12,   166,    14,    15,     9,   452,
     642,   713,    20,   888,   452,   647,   386,    87,   505,   386,
     159,    29,   392,   510,   511,   392,    19,   659,   199,   185,
     386,   166,   386,    17,    42,   181,   392,    45,   392,   913,
       1,     1,   824,    48,    49,   349,     1,   272,   118,    10,
     659,   538,    60,   185,     9,    10,     0,     1,   283,   344,
      44,   123,   129,   659,    57,    57,   351,     1,   344,     1,
      14,   703,   947,    66,     1,   351,   695,    85,   659,    59,
      14,   713,   452,    10,   786,   452,   177,   574,    93,   576,
     659,     1,   108,   580,   796,    55,   452,   153,   452,    90,
     659,   386,    63,    96,    96,   175,   878,   392,   740,    69,
     386,   127,     1,   121,   659,   837,   392,    27,   188,    80,
     121,   174,    54,    33,    68,   141,    58,   655,    38,   776,
     777,   115,     1,   141,    68,   143,     1,    64,    76,    78,
     101,    10,   629,    87,   631,    10,   213,   107,    57,   110,
       1,   143,    91,    87,   786,    58,   878,   911,     9,    10,
     121,   933,    72,   121,   796,   797,   182,   452,   834,   835,
     474,   172,   659,   839,   118,   183,   452,   973,   807,   807,
      45,   807,   143,    92,   118,   807,   194,    96,   807,   256,
     973,   913,    81,   497,   659,   842,    73,   107,   130,    90,
       1,   161,   163,   113,   732,   837,   659,   134,   973,   153,
     929,   933,   121,    14,  1007,  1008,   659,   172,   850,   153,
     164,   659,   854,    57,  1020,   185,   128,     1,   143,   101,
     164,   175,   101,   899,   103,   864,   864,  1020,   864,   973,
     129,   175,   864,   864,   188,   864,   878,     1,   864,   864,
     864,   973,   121,   176,   188,  1020,    10,   889,    12,     1,
      14,   973,    96,   165,   889,    57,     1,    68,   119,   756,
     121,   903,    14,   973,   143,   185,   136,   197,   198,    14,
      45,   913,   142,    57,   351,     1,  1020,     1,   190,   659,
     973,    45,   659,   144,   163,    61,    56,     1,  1020,     1,
     604,   933,    18,   659,    96,   659,    56,   794,  1020,   143,
      52,   165,     1,     1,   801,    29,   153,    52,     1,    35,
    1020,   172,    96,    39,    40,    14,    68,    15,   815,   816,
     181,   176,    86,    68,     1,    89,   153,  1020,   153,   105,
     827,   973,     1,    10,   110,    61,   120,   121,   153,     1,
      54,   143,   153,   840,    58,    71,     1,   844,    10,    18,
      12,    57,    14,    15,   973,   107,   120,   121,    20,   143,
      15,   174,   107,    55,   659,   143,    35,   973,    80,    68,
      39,    40,     1,   659,   304,   101,   140,    69,  1020,   143,
     877,   121,   973,    45,   185,   699,   112,   701,    45,   101,
      96,    89,    61,   157,   973,    24,    89,   121,   124,     5,
     126,  1020,    71,   174,   973,   189,   720,    58,   153,   121,
     136,   148,     1,    36,  1020,   107,   143,   141,   973,    48,
      97,   498,    28,    85,   501,   189,   143,   153,   184,  1020,
     156,   143,   101,   159,    89,   133,   181,   143,   121,     1,
      46,  1020,   140,   112,   121,   143,   153,   140,   174,     1,
     143,  1020,    41,   121,   153,   124,   143,   126,    10,   157,
      49,    84,   959,   181,   157,  1020,   143,   136,   153,   161,
     142,   197,   198,   199,   200,   972,   973,    39,    40,   976,
       1,   143,     1,   106,   153,   140,   163,   156,   143,    10,
     159,    10,   168,    12,    57,    14,    15,    96,   973,    61,
     173,    20,   157,     1,   190,   174,     1,   159,    70,    71,
     973,     1,   101,   590,  1011,    10,    14,    12,    81,   173,
     973,   183,     1,  1020,    45,   973,    45,   604,   197,   198,
     199,   200,   194,    96,   611,    14,   185,   614,    26,   101,
      83,    39,    40,     1,    34,  1020,   121,     1,   181,    39,
     112,    57,    10,    41,    98,     9,    10,  1020,   153,   153,
      73,    49,   124,    61,   126,   153,    85,  1020,   171,   143,
      68,    61,  1020,    71,   143,    63,    52,   139,   130,   131,
     101,     1,   103,   149,    74,   357,   143,   121,   181,    68,
      96,   153,    57,   973,   156,   143,   973,   159,   150,   105,
     121,     1,   148,   101,   121,   159,   143,   973,    87,   973,
      10,   101,   174,     1,   112,   141,    81,   138,   695,    39,
      40,   111,   143,   937,   143,   397,   124,   158,   126,   143,
     402,    96,   153,   143,   143,   197,   198,   199,   200,   118,
    1020,    61,   163,  1020,     1,     1,    42,   121,    79,    37,
      70,    71,     9,   153,  1020,   153,  1020,   153,   156,   148,
     181,   159,    18,    63,   183,   119,   148,   121,   153,    73,
      58,    59,   130,   131,   153,   194,   174,   196,   973,    35,
     143,   101,    93,    39,    40,   164,   143,   973,   178,     1,
     144,   121,   112,   152,   184,   181,   175,     9,    10,   197,
     198,   199,   200,   143,   124,    61,   126,    16,    26,   188,
     110,     1,     1,     1,   153,    71,    26,   153,   172,   148,
     153,   121,    10,   143,    12,  1020,    14,   181,     1,    18,
     143,   143,   175,   153,  1020,   123,   156,    16,    16,   159,
     143,    73,   143,   143,    34,   101,    35,   891,   892,    39,
      39,    40,   896,   143,   174,   153,   112,    45,   143,    80,
     143,    19,   119,   163,    79,   103,    39,    40,   124,    96,
     126,    61,    61,    23,   162,    66,     1,   197,   198,   199,
     200,    82,    71,   141,    74,   355,   204,   144,    61,     1,
     934,   702,     1,   702,   786,   909,   153,   153,    71,     1,
     156,   954,    14,   159,   954,     1,   854,   119,    10,     1,
      12,     1,   101,    15,    10,   172,    12,  1020,   174,    15,
      10,   111,   843,   112,   181,   594,   355,   778,   101,   584,
      39,    40,   144,   250,   688,   124,    26,   126,   623,   112,
      52,   197,   198,   199,   200,   250,    42,   386,    48,    48,
     133,   124,    61,   126,   535,   143,    68,   531,     1,     1,
     172,    70,    71,   822,   153,   165,   285,   156,    10,   181,
     159,    27,    64,    63,   499,     1,   174,    33,   719,   615,
     153,   672,    38,   156,    26,   174,   159,   190,   178,   828,
     800,   659,   101,   166,     1,   107,    39,    40,    90,    41,
     828,   174,   764,   112,   190,   965,   965,    49,   197,   198,
     199,   200,   987,    39,    40,   124,    72,   126,    61,   265,
     110,    63,   494,   115,   197,   198,   199,   200,    71,   454,
     864,   121,    39,    40,   186,    61,   100,    69,   542,   641,
     740,   153,   134,    -1,   153,    71,   542,   156,    -1,    -1,
     159,   107,   542,   143,    61,   542,   542,   113,   101,   101,
      -1,    -1,    -1,     1,    71,   174,    -1,    -1,   110,   112,
      -1,    -1,    10,   163,    12,   101,    14,    15,    -1,   121,
      -1,   124,    20,   126,    -1,    -1,   112,    -1,   197,   198,
     199,   200,    -1,    -1,   101,    -1,    -1,    -1,   124,     1,
     126,   143,    -1,    -1,    42,   112,     1,    45,    -1,    -1,
     153,    -1,    -1,   156,    -1,    -1,   159,   124,    -1,   126,
       1,   163,    60,    -1,    -1,     1,     1,   153,    -1,    10,
     156,   174,    -1,   159,    -1,    10,    -1,    39,    40,    -1,
      -1,    -1,     1,    -1,    39,    40,   153,    85,   174,   156,
      -1,    -1,   159,    -1,   197,   198,   199,   200,    -1,    61,
      41,    -1,    -1,    39,    40,    -1,    61,   174,    49,    71,
      45,   197,   198,   199,   200,     1,    71,    -1,    -1,    -1,
      39,    40,    -1,    -1,    10,    61,    12,    -1,    14,    15,
     197,   198,   199,   200,    20,    71,    -1,    -1,    -1,   101,
      -1,    -1,    61,    -1,    -1,   143,   101,    -1,    -1,    -1,
     112,    -1,    71,    -1,    -1,    -1,    42,   112,    -1,    45,
     101,    -1,   124,    -1,   126,   101,   101,    -1,   103,   124,
       1,   126,    -1,    -1,    60,    -1,   112,    -1,    -1,    10,
     121,    12,   101,    14,    15,   183,   121,    -1,   124,    20,
     126,   153,   190,   112,   156,    -1,   194,   159,   153,    85,
      -1,   156,   143,   138,   159,   124,    -1,   126,   143,    -1,
      -1,    -1,   174,    -1,    45,    -1,    -1,   153,   153,   174,
      -1,    -1,   163,   159,    -1,    -1,    -1,    -1,   163,    60,
      -1,    -1,    -1,    -1,   153,   197,   198,   199,   200,     1,
     159,    -1,   197,   198,   199,   200,    -1,    -1,    10,    -1,
      12,    -1,    14,    15,    85,   174,    -1,   143,    -1,    -1,
      -1,   197,   198,   199,   200,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   197,   198,
     199,   200,     1,    45,     3,    -1,    -1,    -1,     7,    -1,
      -1,    10,    -1,    12,    13,    14,    15,   183,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,   194,    -1,
      29,    -1,   143,    -1,    -1,    34,     1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    10,    45,    12,    -1,    14,
      15,    -1,    -1,    -1,    -1,    20,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    29,    -1,    -1,    66,    -1,    -1,
      -1,    -1,   183,    -1,    -1,    74,    -1,    42,    77,    -1,
      45,    -1,    81,   194,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    60,    -1,    96,    -1,    -1,
      99,   143,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      85,   120,   121,    -1,     1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    10,    -1,    -1,    -1,   136,   137,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    -1,    -1,    -1,
       1,   150,    -1,   152,    -1,    -1,   121,    -1,   157,    10,
       1,    -1,    -1,    -1,    -1,    -1,   165,   166,    45,    10,
      -1,    12,    -1,    14,   173,    26,   141,    -1,   143,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,     7,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    45,    19,    20,    -1,    22,    -1,
      -1,    25,    63,    -1,    -1,    29,    57,    -1,   183,    -1,
      34,     1,    -1,    -1,   101,    39,   103,    -1,    42,   194,
      10,    45,    12,    -1,    14,    15,    -1,    -1,    -1,    -1,
      20,    -1,    -1,    57,   121,    86,    60,    61,    89,    -1,
      -1,    -1,    66,    -1,    -1,    96,    -1,    -1,    -1,   110,
      74,   138,    -1,    77,    -1,    45,   143,    81,    -1,    -1,
     121,    85,    86,    -1,    88,    89,    -1,     1,    92,   120,
     121,    -1,    96,    -1,    -1,    -1,   163,   101,    -1,    -1,
      -1,   105,   143,    -1,    -1,    -1,    -1,   111,    -1,   140,
      -1,    -1,   143,    -1,    -1,    85,   120,   121,    -1,    -1,
      -1,    -1,   163,    37,    -1,    -1,   157,    41,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,   142,   143,
      54,    -1,    -1,    57,    58,    59,   150,    -1,   152,    -1,
      -1,    65,    -1,   157,    -1,     1,    -1,    -1,   189,    -1,
      -1,   165,   166,    -1,    10,    -1,    12,    -1,    14,   173,
      -1,     1,    -1,   143,   178,    -1,   180,   181,    -1,   183,
     184,   185,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    45,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,   123,
      29,    41,    -1,   183,   128,    34,   130,    -1,    -1,    -1,
      39,    -1,    -1,    42,    54,    -1,    45,    -1,    58,    59,
      -1,    -1,    -1,    -1,    -1,    65,    -1,    -1,    57,    -1,
      86,    60,    61,    89,    -1,    -1,    -1,    66,   162,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,     1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    10,   121,    12,    96,    14,    15,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,   123,   140,    -1,    -1,   143,   128,    -1,
     130,   120,   121,     1,    -1,    -1,     4,    -1,    -1,    45,
      -1,   157,    -1,    -1,    -1,    -1,    14,   136,   137,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,   162,   152,    -1,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    89,   173,    -1,    -1,    -1,    -1,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,    94,    -1,    -1,    -1,
      34,    -1,   100,    -1,   140,    39,    -1,   143,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     118,   157,    -1,    57,   122,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,   131,    -1,    -1,    -1,   135,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    81,    -1,    -1,
      -1,    85,    86,   151,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   120,   121,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,   142,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,   185,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   120,   121,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   136,   137,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    -1,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    81,    -1,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   120,   121,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,   142,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,   185,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   120,   121,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   136,   137,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    -1,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    81,    -1,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   120,   121,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,   142,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,   185,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,     1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    10,    45,    12,    -1,    14,
      15,    -1,    -1,    -1,    -1,    20,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    29,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    42,    77,    -1,
      45,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    60,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      85,   120,   121,    -1,    -1,    -1,    -1,    -1,    93,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   101,    -1,   137,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,   121,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,   141,    -1,   143,   178,
      -1,   180,   181,    -1,   183,   150,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,   181,    -1,   183,    -1,
      34,     1,    -1,    -1,    -1,    39,    -1,    -1,    42,   194,
      10,    45,    12,    -1,    14,    15,    -1,    -1,    -1,    -1,
      20,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    29,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      74,    -1,    42,    77,    -1,    45,    -1,    81,    -1,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      60,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    85,   120,   121,    -1,    -1,
      -1,    -1,    -1,    93,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   101,    -1,   137,    -1,    -1,   140,   141,   142,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,   121,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,   141,    -1,   143,   178,    -1,   180,   181,    -1,   183,
     150,   185,     1,    -1,    -1,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,
      29,    -1,    -1,   183,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,   194,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   120,   121,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   136,   137,    -1,
      -1,   140,   141,    -1,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    -1,   178,
      -1,   180,   181,    -1,   183,   184,    -1,     1,    -1,    -1,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    81,    -1,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   120,   121,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,    -1,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,    -1,     1,    -1,    -1,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    13,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   120,   121,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   136,   137,    -1,
      -1,   140,   141,    -1,   143,    -1,    -1,    -1,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    -1,   178,
      -1,   180,   181,    -1,   183,   184,    -1,     1,    -1,    -1,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    13,
      14,    15,    -1,    -1,    -1,    19,    20,    -1,    22,    -1,
      -1,    25,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    81,    -1,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   120,   121,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   136,   137,    -1,    -1,   140,   141,    -1,   143,
      -1,    -1,    -1,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,    -1,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    -1,    14,    15,    -1,    -1,    -1,
      19,    20,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    77,    -1,
      -1,    -1,    81,    -1,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,    -1,    -1,    -1,     1,
      -1,   120,   121,    -1,    -1,    -1,    -1,    -1,    10,    -1,
      12,    -1,    14,    15,    -1,    -1,    -1,   136,    20,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    29,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      42,    -1,    -1,    45,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    60,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    -1,
      14,    15,    -1,    85,    -1,    19,    20,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   121,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,   141,
      74,   143,    -1,    77,    -1,    -1,    -1,    81,   150,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    -1,   181,
      -1,   183,    -1,    -1,     1,    -1,   120,   121,    -1,    -1,
      -1,    -1,   194,    10,    -1,    12,    -1,    14,    15,    -1,
      -1,    -1,   136,    20,    -1,    -1,   140,   141,   142,   143,
      -1,    -1,    29,    -1,    -1,    -1,   150,    -1,   152,    -1,
      -1,    -1,    -1,   157,    -1,    42,    -1,    -1,    45,    -1,
      -1,   165,   166,    -1,    -1,    -1,    -1,    -1,    -1,   173,
      -1,    -1,    -1,    60,   178,    -1,   180,   181,    -1,   183,
     184,   185,     1,    -1,     3,   189,   190,    -1,    -1,    -1,
     194,    10,   196,    12,    -1,    14,    15,    -1,    85,    -1,
      19,    20,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      29,    -1,    -1,    -1,    -1,    34,    -1,    -1,    -1,    -1,
      39,    -1,    -1,    42,    -1,    -1,    45,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   121,    -1,    -1,    -1,    57,    -1,
      -1,    60,    61,    -1,    -1,    -1,    -1,    66,    -1,    -1,
      -1,    -1,    -1,    -1,   141,    74,   143,    -1,    77,    -1,
      -1,    -1,    81,   150,    -1,    -1,    85,    86,    -1,    88,
      89,    -1,    -1,    92,    -1,    -1,    -1,    96,    -1,    -1,
      -1,    -1,   101,    -1,    -1,    -1,   105,    -1,    -1,    -1,
      -1,    -1,   111,    -1,    -1,    -1,   183,    -1,    -1,     1,
      -1,   120,   121,    -1,    -1,    -1,    -1,   194,    10,    -1,
      12,    -1,    14,    15,    -1,    -1,    -1,   136,    20,    -1,
      -1,   140,   141,   142,   143,    -1,    -1,    29,    -1,    -1,
      -1,   150,    -1,   152,    -1,    -1,    -1,    -1,   157,    -1,
      42,    -1,    -1,    45,    -1,    -1,   165,   166,    -1,    -1,
      -1,    -1,    -1,    -1,   173,    -1,    -1,    -1,    60,   178,
      -1,   180,   181,    -1,   183,   184,   185,     1,    -1,     3,
     189,   190,    -1,    -1,    -1,   194,    10,   196,    12,    -1,
      14,    15,    -1,    85,    -1,    19,    20,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    29,    -1,    -1,    -1,    -1,
      34,    -1,    -1,    -1,    -1,    39,    -1,    -1,    42,    -1,
      -1,    45,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   121,
      -1,    -1,    -1,    57,    -1,    -1,    60,    61,    -1,    -1,
      -1,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,   141,
      74,   143,    -1,    77,    -1,    -1,    -1,    81,   150,    -1,
      -1,    85,    86,    -1,    88,    89,    -1,    -1,    92,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,     1,
      -1,   105,    -1,    -1,    -1,    -1,    -1,   111,    10,    -1,
      12,   183,    14,    15,    -1,    -1,   120,   121,    20,    -1,
      -1,    -1,   194,    -1,    -1,    -1,    -1,    29,    -1,    -1,
      -1,    -1,   136,    -1,    -1,    -1,   140,   141,   142,   143,
      42,    -1,    -1,    45,    -1,    -1,   150,    -1,   152,    -1,
      52,    -1,    -1,   157,    -1,    -1,    -1,    -1,    60,    -1,
      -1,   165,   166,    -1,    -1,    -1,    68,    -1,    -1,   173,
      -1,    -1,    -1,    -1,   178,    -1,   180,   181,    -1,   183,
     184,   185,    -1,    85,    -1,   189,   190,    89,    90,    -1,
     194,    93,   196,    -1,    -1,    -1,    -1,    -1,    -1,   101,
      -1,     1,    -1,    -1,    -1,   107,    -1,    -1,    -1,    -1,
      10,    -1,    12,    -1,    14,    15,    -1,    -1,    -1,   121,
      20,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   140,   141,
      -1,   143,    42,    -1,    -1,    45,    -1,    -1,   150,    -1,
      -1,   153,    -1,     1,    -1,   157,    -1,    57,     6,    -1,
      60,    -1,    -1,    11,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   173,    -1,    21,    -1,    -1,    -1,    -1,    -1,   181,
      -1,   183,    30,    31,    32,    85,    -1,    -1,   190,    89,
      -1,     1,   194,     3,   196,    -1,    96,    -1,    -1,    47,
      -1,    -1,    -1,    13,    -1,    53,    -1,    -1,    -1,     1,
      -1,    -1,    22,    -1,    -1,    25,    -1,    -1,    -1,    67,
      -1,   121,    -1,    -1,    34,    17,    -1,    75,    -1,    39,
      -1,    -1,    -1,    -1,    -1,    27,    -1,    -1,    -1,    -1,
     140,    33,    90,   143,    -1,    -1,    38,    95,    -1,    -1,
      -1,    61,    44,    -1,    -1,    -1,   104,   157,    -1,    -1,
      -1,   109,    -1,    55,    74,   113,    -1,    77,    -1,    -1,
      62,    -1,    -1,   173,    -1,    -1,    -1,    69,    -1,    -1,
      72,   181,    -1,   183,   132,    -1,    96,    -1,    -1,    -1,
     190,   101,    -1,    -1,   194,    -1,   196,   145,   146,   147,
      -1,   111,    -1,    -1,    -1,    -1,   154,     1,    -1,     3,
      -1,    -1,   160,    -1,    -1,   107,    -1,    -1,    -1,    13,
      -1,   113,    -1,   115,    -1,    -1,    -1,   137,    22,    -1,
      -1,    25,   142,    -1,    -1,    -1,    -1,    -1,   186,    -1,
      34,    -1,    -1,   191,   192,    39,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,   165,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    61,   178,   161,
     180,    -1,    -1,    -1,    -1,   185,    -1,    -1,    -1,    -1,
      74,    -1,    -1,    77,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   185,    -1,   187,    -1,    -1,    -1,    -1,
      -1,    -1,    96,    -1,    -1,    -1,    -1,   101,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   111,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   137,    -1,    -1,    -1,    -1,   142,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,   165,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   178,    -1,   180,    -1,    -1,    -1,
      -1,   185
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     1,    14,    87,   118,   153,   164,   188,   202,   203,
     204,   205,   206,   207,   208,   209,   210,   251,   256,   257,
     258,   259,   275,   276,   278,   279,   280,   288,   202,   203,
     204,   205,   206,   207,   208,   209,   210,   251,   256,   257,
     258,   259,   275,   276,   278,   279,   280,   288,     1,    82,
     199,   252,   253,   254,   345,   347,     1,   144,   347,     1,
      37,    58,    59,   162,   307,     1,   209,   210,   251,     1,
      37,    41,    57,    65,   128,   130,   265,   307,   349,   123,
       0,    10,     1,    68,   175,   211,   212,   252,   253,   254,
     345,   347,   252,   121,   181,     1,   153,   309,   347,   347,
       1,   181,   312,   346,   307,     1,   125,   344,   344,   347,
     123,   209,   210,   251,   143,   143,   265,   349,     1,   273,
     345,   119,   185,     1,    54,   266,   123,    59,   347,     1,
     203,   211,   212,     1,    70,   139,   255,   177,     1,    15,
     246,     1,    20,    85,   183,   213,   252,   153,   309,     1,
     238,   345,   348,   312,   312,   346,     1,   345,    90,   344,
     174,   273,     1,   345,   350,     1,   130,   131,   268,   269,
     270,   344,   273,   345,     1,    24,    48,   274,     1,   265,
      36,    84,   106,   266,    76,    58,     1,   125,   343,   347,
       1,     4,    14,    94,   100,   118,   122,   135,   151,   270,
     289,   290,   203,   255,     1,    39,    40,    61,    71,   101,
     112,   124,   126,   153,   156,   159,   197,   198,   200,   215,
     242,   313,   314,   315,   316,   317,   318,   319,   320,   321,
     322,   323,   324,   330,   331,   333,   334,   335,   336,   337,
     338,   339,   340,   345,   348,   351,   353,   347,   246,    73,
       1,    12,   243,   244,   213,   211,     1,   208,   238,   345,
     348,   143,   121,    90,   345,     1,   153,   310,   311,   348,
     345,   350,     1,    64,   134,   277,   268,   269,   270,     1,
     185,   271,   271,   347,   274,     1,    87,   102,   175,   272,
     266,    78,    91,   350,   343,   101,   347,    45,   270,   289,
     290,   176,    56,    56,     1,    49,   116,   341,   176,   341,
     168,   341,   215,   242,   313,   314,   315,   316,   317,   318,
     319,   320,   321,   322,   323,   324,   330,   331,   333,   334,
     335,   336,   337,   338,   339,   340,   345,   348,   351,   353,
       1,   101,   314,   314,     1,   166,   313,   328,   329,   165,
     153,     1,   210,   242,   153,     1,   190,   214,   233,    57,
      96,   312,     1,     3,    13,    22,    25,    34,    39,    61,
      74,    77,   101,   111,   136,   137,   142,   165,   178,   180,
     185,   352,   353,   153,   174,   312,     1,   248,   249,   313,
     243,   244,     1,   313,   208,   143,   238,   310,   310,   311,
     348,   238,     1,    42,   231,   232,   121,   185,   277,   271,
      62,   107,   187,    55,    69,   107,   161,   277,   272,    45,
      58,   309,   174,     1,     9,   153,   172,   260,   261,   262,
     347,   341,   148,     1,   348,     1,   292,   345,   347,   348,
     314,     1,   101,   313,   328,   329,   313,     1,   328,    81,
      88,   328,     1,   242,     1,     8,    43,    50,   114,   170,
     193,   332,   242,   143,   143,   313,   214,   233,     1,   234,
     239,   231,   313,   313,   121,   101,   352,   353,   314,   314,
     314,   314,   101,   159,   136,   142,   314,   314,   314,     1,
     339,   314,   314,   184,     1,    70,   143,   325,   153,     1,
     281,   309,   248,   249,   313,   121,     1,   120,   189,   250,
      92,   121,   231,   143,   231,   232,   313,   246,   310,   313,
     347,   350,   181,   260,   261,   262,   271,     1,   291,   292,
     271,     1,   119,   144,   264,     1,   121,   263,   153,   348,
     292,   345,     1,     6,    11,    21,    30,    31,    32,    47,
      53,    67,    75,    90,    95,   104,   109,   113,   132,   145,
     146,   147,   154,   160,   186,   191,   192,   355,   356,   357,
     358,   359,   360,   168,   105,    81,    88,   313,   173,   332,
     190,   181,   234,   239,     1,    29,   121,   141,   240,     1,
     153,   345,   347,   351,     1,    60,   229,   242,   159,   314,
     314,    96,   339,   173,   153,   347,   325,     1,    99,   326,
     242,     1,   210,   281,   309,     1,    45,   284,    52,   107,
     210,   248,   250,     1,    86,   247,   313,   313,   246,   185,
       1,    12,   245,    83,   309,   208,    17,    44,   115,   291,
     292,     1,   163,   306,   361,   362,   363,   121,    27,    33,
      38,    72,   107,   113,   264,   181,   263,     1,   261,     1,
     286,   287,   313,   355,   356,   357,   358,   359,   360,   109,
     154,    98,     1,    41,    49,   101,   293,   294,   295,   298,
     153,   348,   313,   313,    81,   313,   355,   240,     1,   108,
     127,   182,   241,   345,   351,     1,   210,   234,   312,   153,
     229,    73,     1,   194,   216,   217,    96,   314,   210,   242,
     326,   153,     1,     7,   327,   143,   143,   284,   171,     1,
     153,   282,   283,    52,   247,    17,    44,   245,   313,   245,
     313,   149,   181,     1,    14,   308,   306,   361,   362,   363,
       1,   345,   354,    26,    41,    49,    63,   143,   121,   291,
     208,   261,   286,   287,   313,   143,   121,   250,   293,   294,
     295,   298,   148,   159,     1,    26,   297,     1,   294,   339,
      81,   143,   143,   241,   158,   141,   143,   143,     1,    93,
     101,   235,   242,   242,   216,   217,     1,   218,   219,   220,
     345,   314,   143,   143,    42,   327,     1,   153,   220,   326,
       1,   153,   285,   282,   283,   242,   121,    79,   208,   308,
      26,   117,   179,   345,   354,   153,   153,   148,   148,   260,
       1,   362,     1,   150,   267,   286,   297,   153,     1,    63,
     296,   300,   294,   143,   312,   312,   235,    73,    93,     1,
      45,   236,   143,     1,   196,   230,   218,   219,   220,   345,
     121,   181,   313,   220,     1,   221,   228,   345,   327,   285,
     286,   152,   143,   282,     1,   206,   207,   251,   280,   288,
     342,   308,    16,    26,    26,   313,   286,   153,   153,   362,
     267,   129,   169,   268,   313,   296,   300,   148,     1,   110,
     299,   236,   236,   348,   236,   313,     1,   150,   237,   312,
     230,   313,   218,   153,   143,   221,   228,   345,   143,     1,
     133,   222,   143,    87,   195,   206,   207,   251,   280,   288,
     342,    16,    16,   143,   143,   286,   238,   143,   299,   347,
     237,   237,   237,   153,   236,   221,   222,    73,   246,     1,
     232,   310,     1,    80,   101,   364,   143,   143,   364,   309,
     238,   237,   143,   242,     1,    89,   140,   157,   223,   224,
     232,   232,   364,    80,   299,     1,    45,   138,   301,   302,
     143,   223,   224,     1,    18,    35,   136,   225,   227,   313,
     301,   302,    87,   102,     5,    28,    46,     1,   101,   103,
     304,   225,   227,   313,    19,    79,   225,    19,    66,     1,
      64,    90,   115,   134,   303,   303,   304,   103,     1,    97,
     305,    96,   303,   107,   159,    23,   305,   305,    51,   167,
       1,    18,   226,   227,   226,   227,    66
};

  /* YYR1[YYN] -- Symbol number of symbol that rule YYN derives.  */
static const yytype_int16 yyr1[] =
{
       0,   201,   202,   202,   203,   203,   203,   204,   204,   204,
     204,   204,   204,   204,   205,   205,   205,   205,   205,   206,
     206,   206,   206,   206,   207,   207,   208,   208,   208,   209,
     209,   209,   210,   210,   211,   211,   211,   212,   212,   213,
     213,   213,   213,   214,   214,   214,   215,   215,   216,   216,
     216,   217,   217,   218,   218,   218,   219,   219,   220,   220,
     221,   221,   222,   222,   222,   223,   223,   223,   223,   224,
     224,   224,   224,   225,   225,   225,   226,   226,   226,   227,
     227,   227,   227,   228,   228,   228,   229,   229,   229,   230,
     230,   230,   231,   231,   231,   232,   232,   233,   233,   234,
     234,   234,   234,   234,   235,   235,   235,   235,   236,   236,
     236,   237,   237,   237,   238,   238,   238,   239,   239,   239,
     240,   240,   240,   240,   241,   241,   241,   241,   241,   241,
     242,   242,   242,   243,   243,   243,   244,   244,   244,   244,
     245,   245,   245,   246,   246,   246,   247,   247,   247,   247,
     248,   248,   248,   249,   249,   250,   250,   250,   250,   251,
     251,   251,   251,   252,   252,   252,   253,   253,   254,   254,
     255,   255,   255,   255,   256,   256,   256,   257,   257,   258,
     258,   259,   259,   259,   260,   260,   260,   261,   261,   261,
     262,   262,   262,   262,   262,   262,   262,   262,   262,   262,
     263,   263,   263,   264,   264,   264,   264,   265,   265,   265,
     265,   265,   266,   266,   266,   266,   267,   267,   267,   267,
     268,   268,   268,   268,   269,   269,   269,   269,   270,   270,
     270,   270,   270,   271,   271,   271,   272,   272,   272,   272,
     273,   273,   274,   274,   274,   275,   275,   276,   276,   277,
     277,   277,   277,   278,   278,   279,   279,   280,   280,   281,
     281,   281,   281,   282,   282,   282,   283,   283,   284,   284,
     284,   284,   285,   285,   285,   286,   286,   286,   287,   287,
     288,   288,   288,   289,   289,   289,   289,   289,   289,   290,
     290,   290,   290,   290,   290,   290,   290,   291,   291,   291,
     292,   292,   293,   293,   293,   294,   294,   294,   295,   295,
     296,   296,   296,   297,   297,   297,   298,   298,   298,   298,
     299,   299,   300,   300,   300,   301,   301,   301,   302,   302,
     302,   302,   302,   302,   303,   303,   303,   303,   303,   303,
     304,   304,   304,   304,   305,   305,   305,   305,   306,   306,
     307,   307,   307,   308,   308,   308,   308,   308,   309,   309,
     309,   310,   310,   310,   311,   311,   311,   312,   312,   312,
     313,   313,   313,   313,   313,   313,   313,   314,   314,   314,
     314,   314,   314,   314,   314,   314,   314,   314,   315,   315,
     316,   316,   316,   317,   317,   317,   317,   317,   317,   317,
     317,   318,   318,   318,   318,   318,   319,   319,   319,   320,
     320,   320,   320,   321,   321,   321,   321,   321,   322,   322,
     322,   323,   323,   324,   324,   324,   325,   325,   325,   326,
     326,   326,   327,   327,   327,   327,   328,   328,   328,   329,
     329,   330,   330,   330,   330,   330,   330,   330,   331,   331,
     332,   332,   332,   332,   332,   332,   332,   333,   333,   334,
     334,   335,   335,   335,   335,   336,   336,   337,   337,   337,
     338,   338,   338,   339,   339,   340,   340,   341,   341,   341,
     342,   342,   342,   342,   342,   343,   343,   343,   344,   344,
     344,   345,   345,   346,   346,   347,   347,   348,   348,   349,
     349,   349,   349,   349,   350,   350,   351,   351,   352,   352,
     352,   352,   352,   352,   352,   353,   353,   353,   354,   354,
     355,   355,   355,   356,   356,   356,   357,   357,   358,   358,
     358,   358,   358,   359,   359,   359,   359,   359,   359,   359,
     359,   359,   359,   359,   360,   360,   360,   360,   360,   360,
     360,   360,   360,   360,   360,   360,   360,   360,   361,   361,
     361,   362,   362,   362,   363,   363,   363,   363,   363,   364,
     364,   364,   364
};

  /* YYR2[YYN] -- Number of symbols on the right hand side of rule YYN.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     1,     2,     3,     2,     2,     1,     1,
       1,     1,     1,     1,     2,     1,     1,     1,     1,     2,
       1,     1,     1,     1,     2,     4,     2,     1,     1,     2,
       3,     3,     2,     4,     2,     1,     3,     2,     7,     2,
       1,     1,     1,     2,     1,     0,     2,     1,     2,     1,
       0,     2,     2,     2,     1,     3,     2,     5,     2,     1,
       2,     4,     2,     3,     0,     2,     2,     5,     0,     2,
       1,     1,     1,     2,     1,     2,     2,     1,     2,     2,
       2,     2,     2,     2,     1,     0,     2,     4,     0,     2,
       2,     0,     2,     1,     0,     2,     2,     2,     2,     2,
       6,     8,     7,     7,     2,     3,     2,     0,     2,     2,
       0,     2,     4,     0,     2,     1,     3,     2,     2,     0,
       2,     1,     1,     3,     2,     1,     2,     1,     1,     0,
       2,     4,     2,     2,     1,     0,     2,     2,     4,     4,
       2,     2,     0,     2,     3,     0,     2,     2,     2,     0,
       2,     1,     3,     2,     3,     2,     1,     1,     0,     2,
       2,     3,     0,     2,     1,     3,     2,     5,     2,     2,
       2,     1,     1,     0,     2,     9,    10,     2,    11,     2,
      11,     2,     9,    11,     2,     1,     0,     2,     1,     3,
       2,     3,     3,     3,     3,     3,     3,     3,     3,     3,
       2,     1,     0,     2,     1,     1,     0,     2,     3,     3,
       3,     0,     2,     3,     3,     0,     2,     2,     2,     0,
       2,     1,     1,     0,     2,     3,     3,     3,     2,     3,
       3,     3,     3,     2,     1,     0,     2,     1,     1,     1,
       2,     1,     2,     1,     1,     2,     4,     2,     6,     2,
       1,     1,     0,     2,     4,     2,     5,     2,     7,     2,
       2,     3,     3,     2,     1,     3,     2,     3,     2,     5,
       7,     0,     2,     4,     0,     2,     1,     3,     2,     2,
       2,     9,     8,     2,     3,     5,     3,     3,     1,     2,
       3,     1,     2,     2,     1,     2,     2,     2,     1,     3,
       2,     3,     2,     3,     0,     2,     1,     2,     2,     1,
       2,     2,     0,     2,     5,     0,     2,     2,     2,     1,
       2,     5,     2,     2,     0,     2,     1,     0,     2,     2,
       2,     2,     3,     3,     2,     2,     2,     1,     1,     2,
       2,     2,     3,     0,     2,     2,     2,     0,     2,     2,
       2,     1,     0,     2,     3,     4,     4,     0,     2,     3,
       0,     2,     1,     3,     2,     3,     5,     2,     1,     0,
       2,     1,     1,     1,     1,     1,     1,     2,     3,     1,
       1,     1,     1,     1,     1,     1,     1,     3,     2,     6,
       2,     1,     1,     2,     2,     2,     2,     3,     4,     1,
       1,     2,     1,     3,     3,     4,     2,     3,     3,     2,
       6,     6,     4,     2,     4,     3,     6,     5,     2,     5,
       6,     2,     5,     2,     5,     7,     2,     1,     0,     2,
       5,     0,     2,     4,     2,     0,     2,     1,     2,     2,
       4,     2,     3,     3,     3,     3,     3,     3,     2,     6,
       2,     1,     1,     1,     1,     1,     1,     2,     4,     2,
       4,     2,     1,     1,     1,     2,     1,     2,     1,     1,
       2,     1,     1,     2,     1,     2,     1,     2,     1,     0,
       2,     1,     1,     1,     1,     2,     3,     0,     2,     2,
       0,     2,     1,     2,     2,     2,     1,     2,     1,     2,
       1,     1,     1,     0,     2,     1,     2,     1,     2,     1,
       1,     1,     1,     1,     1,     2,     1,     0,     2,     1,
       2,     1,     1,     2,     1,     1,     2,     4,     2,     1,
       1,     1,     1,     2,     1,     1,     1,     1,     1,     1,
       1,     2,     2,     1,     2,     1,     1,     1,     1,     1,
       1,     1,     1,     2,     1,     1,     1,     1,     2,     1,
       0,     2,     1,     3,     2,     6,     5,     6,     7,     2,
       1,     2,     0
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
yy_symbol_value_print (FILE *yyo, int yytype, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, Program* result, yyscan_t scanner)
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
yy_symbol_print (FILE *yyo, int yytype, YYSTYPE const * const yyvaluep, YYLTYPE const * const yylocationp, Program* result, yyscan_t scanner)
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
yy_reduce_print (yy_state_t *yyssp, YYSTYPE *yyvsp, YYLTYPE *yylsp, int yyrule, Program* result, yyscan_t scanner)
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
yydestruct (const char *yymsg, int yytype, YYSTYPE *yyvaluep, YYLTYPE *yylocationp, Program* result, yyscan_t scanner)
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
    case 197: /* INTLITERAL  */
#line 417 "bison.y"
           {
	 
}
#line 3264 "bison_parser.cpp"
        break;

    case 198: /* FLOATLITERAL  */
#line 417 "bison.y"
           {
	 
}
#line 3272 "bison_parser.cpp"
        break;

    case 199: /* IDENTIFIER  */
#line 413 "bison.y"
           {
	free( (((*yyvaluep).sval)) );
}
#line 3280 "bison_parser.cpp"
        break;

    case 200: /* STRINGLITERAL  */
#line 413 "bison.y"
           {
	free( (((*yyvaluep).sval)) );
}
#line 3288 "bison_parser.cpp"
        break;

    case 202: /* program  */
#line 421 "bison.y"
            { if(((*yyvaluep).program_t)!=NULL)((*yyvaluep).program_t)->deep_delete(); }
#line 3294 "bison_parser.cpp"
        break;

    case 203: /* stmtlist  */
#line 421 "bison.y"
            { if(((*yyvaluep).stmtlist_t)!=NULL)((*yyvaluep).stmtlist_t)->deep_delete(); }
#line 3300 "bison_parser.cpp"
        break;

    case 204: /* stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).stmt_t)!=NULL)((*yyvaluep).stmt_t)->deep_delete(); }
#line 3306 "bison_parser.cpp"
        break;

    case 205: /* create_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).create_stmt_t)!=NULL)((*yyvaluep).create_stmt_t)->deep_delete(); }
#line 3312 "bison_parser.cpp"
        break;

    case 206: /* drop_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).drop_stmt_t)!=NULL)((*yyvaluep).drop_stmt_t)->deep_delete(); }
#line 3318 "bison_parser.cpp"
        break;

    case 207: /* alter_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).alter_stmt_t)!=NULL)((*yyvaluep).alter_stmt_t)->deep_delete(); }
#line 3324 "bison_parser.cpp"
        break;

    case 208: /* select_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_stmt_t)!=NULL)((*yyvaluep).select_stmt_t)->deep_delete(); }
#line 3330 "bison_parser.cpp"
        break;

    case 209: /* select_with_parens  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_with_parens_t)!=NULL)((*yyvaluep).select_with_parens_t)->deep_delete(); }
#line 3336 "bison_parser.cpp"
        break;

    case 210: /* select_no_parens  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_no_parens_t)!=NULL)((*yyvaluep).select_no_parens_t)->deep_delete(); }
#line 3342 "bison_parser.cpp"
        break;

    case 211: /* select_clause_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_clause_list_t)!=NULL)((*yyvaluep).select_clause_list_t)->deep_delete(); }
#line 3348 "bison_parser.cpp"
        break;

    case 212: /* select_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_clause_t)!=NULL)((*yyvaluep).select_clause_t)->deep_delete(); }
#line 3354 "bison_parser.cpp"
        break;

    case 213: /* combine_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).combine_clause_t)!=NULL)((*yyvaluep).combine_clause_t)->deep_delete(); }
#line 3360 "bison_parser.cpp"
        break;

    case 214: /* opt_from_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_from_clause_t)!=NULL)((*yyvaluep).opt_from_clause_t)->deep_delete(); }
#line 3366 "bison_parser.cpp"
        break;

    case 215: /* select_target  */
#line 421 "bison.y"
            { if(((*yyvaluep).select_target_t)!=NULL)((*yyvaluep).select_target_t)->deep_delete(); }
#line 3372 "bison_parser.cpp"
        break;

    case 216: /* opt_window_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_window_clause_t)!=NULL)((*yyvaluep).opt_window_clause_t)->deep_delete(); }
#line 3378 "bison_parser.cpp"
        break;

    case 217: /* window_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).window_clause_t)!=NULL)((*yyvaluep).window_clause_t)->deep_delete(); }
#line 3384 "bison_parser.cpp"
        break;

    case 218: /* window_def_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).window_def_list_t)!=NULL)((*yyvaluep).window_def_list_t)->deep_delete(); }
#line 3390 "bison_parser.cpp"
        break;

    case 219: /* window_def  */
#line 421 "bison.y"
            { if(((*yyvaluep).window_def_t)!=NULL)((*yyvaluep).window_def_t)->deep_delete(); }
#line 3396 "bison_parser.cpp"
        break;

    case 220: /* window_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).window_name_t)!=NULL)((*yyvaluep).window_name_t)->deep_delete(); }
#line 3402 "bison_parser.cpp"
        break;

    case 221: /* window  */
#line 421 "bison.y"
            { if(((*yyvaluep).window_t)!=NULL)((*yyvaluep).window_t)->deep_delete(); }
#line 3408 "bison_parser.cpp"
        break;

    case 222: /* opt_partition  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_partition_t)!=NULL)((*yyvaluep).opt_partition_t)->deep_delete(); }
#line 3414 "bison_parser.cpp"
        break;

    case 223: /* opt_frame_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_frame_clause_t)!=NULL)((*yyvaluep).opt_frame_clause_t)->deep_delete(); }
#line 3420 "bison_parser.cpp"
        break;

    case 224: /* range_or_rows  */
#line 421 "bison.y"
            { if(((*yyvaluep).range_or_rows_t)!=NULL)((*yyvaluep).range_or_rows_t)->deep_delete(); }
#line 3426 "bison_parser.cpp"
        break;

    case 225: /* frame_bound_start  */
#line 421 "bison.y"
            { if(((*yyvaluep).frame_bound_start_t)!=NULL)((*yyvaluep).frame_bound_start_t)->deep_delete(); }
#line 3432 "bison_parser.cpp"
        break;

    case 226: /* frame_bound_end  */
#line 421 "bison.y"
            { if(((*yyvaluep).frame_bound_end_t)!=NULL)((*yyvaluep).frame_bound_end_t)->deep_delete(); }
#line 3438 "bison_parser.cpp"
        break;

    case 227: /* frame_bound  */
#line 421 "bison.y"
            { if(((*yyvaluep).frame_bound_t)!=NULL)((*yyvaluep).frame_bound_t)->deep_delete(); }
#line 3444 "bison_parser.cpp"
        break;

    case 228: /* opt_exist_window_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_exist_window_name_t)!=NULL)((*yyvaluep).opt_exist_window_name_t)->deep_delete(); }
#line 3450 "bison_parser.cpp"
        break;

    case 229: /* opt_group_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_group_clause_t)!=NULL)((*yyvaluep).opt_group_clause_t)->deep_delete(); }
#line 3456 "bison_parser.cpp"
        break;

    case 230: /* opt_having_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_having_clause_t)!=NULL)((*yyvaluep).opt_having_clause_t)->deep_delete(); }
#line 3462 "bison_parser.cpp"
        break;

    case 231: /* opt_where_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_where_clause_t)!=NULL)((*yyvaluep).opt_where_clause_t)->deep_delete(); }
#line 3468 "bison_parser.cpp"
        break;

    case 232: /* where_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).where_clause_t)!=NULL)((*yyvaluep).where_clause_t)->deep_delete(); }
#line 3474 "bison_parser.cpp"
        break;

    case 233: /* from_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).from_clause_t)!=NULL)((*yyvaluep).from_clause_t)->deep_delete(); }
#line 3480 "bison_parser.cpp"
        break;

    case 234: /* table_ref  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_ref_t)!=NULL)((*yyvaluep).table_ref_t)->deep_delete(); }
#line 3486 "bison_parser.cpp"
        break;

    case 235: /* opt_index  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_index_t)!=NULL)((*yyvaluep).opt_index_t)->deep_delete(); }
#line 3492 "bison_parser.cpp"
        break;

    case 236: /* opt_on  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_on_t)!=NULL)((*yyvaluep).opt_on_t)->deep_delete(); }
#line 3498 "bison_parser.cpp"
        break;

    case 237: /* opt_using  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_using_t)!=NULL)((*yyvaluep).opt_using_t)->deep_delete(); }
#line 3504 "bison_parser.cpp"
        break;

    case 238: /* column_name_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_name_list_t)!=NULL)((*yyvaluep).column_name_list_t)->deep_delete(); }
#line 3510 "bison_parser.cpp"
        break;

    case 239: /* opt_table_prefix  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_table_prefix_t)!=NULL)((*yyvaluep).opt_table_prefix_t)->deep_delete(); }
#line 3516 "bison_parser.cpp"
        break;

    case 240: /* join_op  */
#line 421 "bison.y"
            { if(((*yyvaluep).join_op_t)!=NULL)((*yyvaluep).join_op_t)->deep_delete(); }
#line 3522 "bison_parser.cpp"
        break;

    case 241: /* opt_join_type  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_join_type_t)!=NULL)((*yyvaluep).opt_join_type_t)->deep_delete(); }
#line 3528 "bison_parser.cpp"
        break;

    case 242: /* expr_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).expr_list_t)!=NULL)((*yyvaluep).expr_list_t)->deep_delete(); }
#line 3534 "bison_parser.cpp"
        break;

    case 243: /* opt_limit_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_limit_clause_t)!=NULL)((*yyvaluep).opt_limit_clause_t)->deep_delete(); }
#line 3540 "bison_parser.cpp"
        break;

    case 244: /* limit_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).limit_clause_t)!=NULL)((*yyvaluep).limit_clause_t)->deep_delete(); }
#line 3546 "bison_parser.cpp"
        break;

    case 245: /* opt_limit_row_count  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_limit_row_count_t)!=NULL)((*yyvaluep).opt_limit_row_count_t)->deep_delete(); }
#line 3552 "bison_parser.cpp"
        break;

    case 246: /* opt_order_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_order_clause_t)!=NULL)((*yyvaluep).opt_order_clause_t)->deep_delete(); }
#line 3558 "bison_parser.cpp"
        break;

    case 247: /* opt_order_nulls  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_order_nulls_t)!=NULL)((*yyvaluep).opt_order_nulls_t)->deep_delete(); }
#line 3564 "bison_parser.cpp"
        break;

    case 248: /* order_item_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).order_item_list_t)!=NULL)((*yyvaluep).order_item_list_t)->deep_delete(); }
#line 3570 "bison_parser.cpp"
        break;

    case 249: /* order_item  */
#line 421 "bison.y"
            { if(((*yyvaluep).order_item_t)!=NULL)((*yyvaluep).order_item_t)->deep_delete(); }
#line 3576 "bison_parser.cpp"
        break;

    case 250: /* opt_order_behavior  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_order_behavior_t)!=NULL)((*yyvaluep).opt_order_behavior_t)->deep_delete(); }
#line 3582 "bison_parser.cpp"
        break;

    case 251: /* opt_with_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_with_clause_t)!=NULL)((*yyvaluep).opt_with_clause_t)->deep_delete(); }
#line 3588 "bison_parser.cpp"
        break;

    case 252: /* cte_table_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).cte_table_list_t)!=NULL)((*yyvaluep).cte_table_list_t)->deep_delete(); }
#line 3594 "bison_parser.cpp"
        break;

    case 253: /* cte_table  */
#line 421 "bison.y"
            { if(((*yyvaluep).cte_table_t)!=NULL)((*yyvaluep).cte_table_t)->deep_delete(); }
#line 3600 "bison_parser.cpp"
        break;

    case 254: /* cte_table_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).cte_table_name_t)!=NULL)((*yyvaluep).cte_table_name_t)->deep_delete(); }
#line 3606 "bison_parser.cpp"
        break;

    case 255: /* opt_all_or_distinct  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_all_or_distinct_t)!=NULL)((*yyvaluep).opt_all_or_distinct_t)->deep_delete(); }
#line 3612 "bison_parser.cpp"
        break;

    case 256: /* create_table_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).create_table_stmt_t)!=NULL)((*yyvaluep).create_table_stmt_t)->deep_delete(); }
#line 3618 "bison_parser.cpp"
        break;

    case 257: /* create_index_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).create_index_stmt_t)!=NULL)((*yyvaluep).create_index_stmt_t)->deep_delete(); }
#line 3624 "bison_parser.cpp"
        break;

    case 258: /* create_trigger_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).create_trigger_stmt_t)!=NULL)((*yyvaluep).create_trigger_stmt_t)->deep_delete(); }
#line 3630 "bison_parser.cpp"
        break;

    case 259: /* create_view_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).create_view_stmt_t)!=NULL)((*yyvaluep).create_view_stmt_t)->deep_delete(); }
#line 3636 "bison_parser.cpp"
        break;

    case 260: /* opt_table_option_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_table_option_list_t)!=NULL)((*yyvaluep).opt_table_option_list_t)->deep_delete(); }
#line 3642 "bison_parser.cpp"
        break;

    case 261: /* table_option_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_option_list_t)!=NULL)((*yyvaluep).table_option_list_t)->deep_delete(); }
#line 3648 "bison_parser.cpp"
        break;

    case 262: /* table_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_option_t)!=NULL)((*yyvaluep).table_option_t)->deep_delete(); }
#line 3654 "bison_parser.cpp"
        break;

    case 263: /* opt_op_comma  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_op_comma_t)!=NULL)((*yyvaluep).opt_op_comma_t)->deep_delete(); }
#line 3660 "bison_parser.cpp"
        break;

    case 264: /* opt_ignore_or_replace  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_ignore_or_replace_t)!=NULL)((*yyvaluep).opt_ignore_or_replace_t)->deep_delete(); }
#line 3666 "bison_parser.cpp"
        break;

    case 265: /* opt_view_algorithm  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_view_algorithm_t)!=NULL)((*yyvaluep).opt_view_algorithm_t)->deep_delete(); }
#line 3672 "bison_parser.cpp"
        break;

    case 266: /* opt_sql_security  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_sql_security_t)!=NULL)((*yyvaluep).opt_sql_security_t)->deep_delete(); }
#line 3678 "bison_parser.cpp"
        break;

    case 267: /* opt_index_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_index_option_t)!=NULL)((*yyvaluep).opt_index_option_t)->deep_delete(); }
#line 3684 "bison_parser.cpp"
        break;

    case 268: /* opt_extra_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_extra_option_t)!=NULL)((*yyvaluep).opt_extra_option_t)->deep_delete(); }
#line 3690 "bison_parser.cpp"
        break;

    case 269: /* index_algorithm_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).index_algorithm_option_t)!=NULL)((*yyvaluep).index_algorithm_option_t)->deep_delete(); }
#line 3696 "bison_parser.cpp"
        break;

    case 270: /* lock_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).lock_option_t)!=NULL)((*yyvaluep).lock_option_t)->deep_delete(); }
#line 3702 "bison_parser.cpp"
        break;

    case 271: /* opt_op_equal  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_op_equal_t)!=NULL)((*yyvaluep).opt_op_equal_t)->deep_delete(); }
#line 3708 "bison_parser.cpp"
        break;

    case 272: /* trigger_events  */
#line 421 "bison.y"
            { if(((*yyvaluep).trigger_events_t)!=NULL)((*yyvaluep).trigger_events_t)->deep_delete(); }
#line 3714 "bison_parser.cpp"
        break;

    case 273: /* trigger_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).trigger_name_t)!=NULL)((*yyvaluep).trigger_name_t)->deep_delete(); }
#line 3720 "bison_parser.cpp"
        break;

    case 274: /* trigger_action_time  */
#line 421 "bison.y"
            { if(((*yyvaluep).trigger_action_time_t)!=NULL)((*yyvaluep).trigger_action_time_t)->deep_delete(); }
#line 3726 "bison_parser.cpp"
        break;

    case 275: /* drop_index_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).drop_index_stmt_t)!=NULL)((*yyvaluep).drop_index_stmt_t)->deep_delete(); }
#line 3732 "bison_parser.cpp"
        break;

    case 276: /* drop_table_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).drop_table_stmt_t)!=NULL)((*yyvaluep).drop_table_stmt_t)->deep_delete(); }
#line 3738 "bison_parser.cpp"
        break;

    case 277: /* opt_restrict_or_cascade  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_restrict_or_cascade_t)!=NULL)((*yyvaluep).opt_restrict_or_cascade_t)->deep_delete(); }
#line 3744 "bison_parser.cpp"
        break;

    case 278: /* drop_trigger_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).drop_trigger_stmt_t)!=NULL)((*yyvaluep).drop_trigger_stmt_t)->deep_delete(); }
#line 3750 "bison_parser.cpp"
        break;

    case 279: /* drop_view_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).drop_view_stmt_t)!=NULL)((*yyvaluep).drop_view_stmt_t)->deep_delete(); }
#line 3756 "bison_parser.cpp"
        break;

    case 280: /* insert_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).insert_stmt_t)!=NULL)((*yyvaluep).insert_stmt_t)->deep_delete(); }
#line 3762 "bison_parser.cpp"
        break;

    case 281: /* insert_rest  */
#line 421 "bison.y"
            { if(((*yyvaluep).insert_rest_t)!=NULL)((*yyvaluep).insert_rest_t)->deep_delete(); }
#line 3768 "bison_parser.cpp"
        break;

    case 282: /* super_values_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).super_values_list_t)!=NULL)((*yyvaluep).super_values_list_t)->deep_delete(); }
#line 3774 "bison_parser.cpp"
        break;

    case 283: /* values_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).values_list_t)!=NULL)((*yyvaluep).values_list_t)->deep_delete(); }
#line 3780 "bison_parser.cpp"
        break;

    case 284: /* opt_on_conflict  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_on_conflict_t)!=NULL)((*yyvaluep).opt_on_conflict_t)->deep_delete(); }
#line 3786 "bison_parser.cpp"
        break;

    case 285: /* opt_conflict_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_conflict_expr_t)!=NULL)((*yyvaluep).opt_conflict_expr_t)->deep_delete(); }
#line 3792 "bison_parser.cpp"
        break;

    case 286: /* indexed_column_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).indexed_column_list_t)!=NULL)((*yyvaluep).indexed_column_list_t)->deep_delete(); }
#line 3798 "bison_parser.cpp"
        break;

    case 287: /* indexed_column  */
#line 421 "bison.y"
            { if(((*yyvaluep).indexed_column_t)!=NULL)((*yyvaluep).indexed_column_t)->deep_delete(); }
#line 3804 "bison_parser.cpp"
        break;

    case 288: /* update_stmt  */
#line 421 "bison.y"
            { if(((*yyvaluep).update_stmt_t)!=NULL)((*yyvaluep).update_stmt_t)->deep_delete(); }
#line 3810 "bison_parser.cpp"
        break;

    case 289: /* alter_action  */
#line 421 "bison.y"
            { if(((*yyvaluep).alter_action_t)!=NULL)((*yyvaluep).alter_action_t)->deep_delete(); }
#line 3816 "bison_parser.cpp"
        break;

    case 290: /* alter_constant_action  */
#line 421 "bison.y"
            { if(((*yyvaluep).alter_constant_action_t)!=NULL)((*yyvaluep).alter_constant_action_t)->deep_delete(); }
#line 3822 "bison_parser.cpp"
        break;

    case 291: /* column_def_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_def_list_t)!=NULL)((*yyvaluep).column_def_list_t)->deep_delete(); }
#line 3828 "bison_parser.cpp"
        break;

    case 292: /* column_def  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_def_t)!=NULL)((*yyvaluep).column_def_t)->deep_delete(); }
#line 3834 "bison_parser.cpp"
        break;

    case 293: /* opt_column_constraint_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_column_constraint_list_t)!=NULL)((*yyvaluep).opt_column_constraint_list_t)->deep_delete(); }
#line 3840 "bison_parser.cpp"
        break;

    case 294: /* column_constraint_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_constraint_list_t)!=NULL)((*yyvaluep).column_constraint_list_t)->deep_delete(); }
#line 3846 "bison_parser.cpp"
        break;

    case 295: /* column_constraint  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_constraint_t)!=NULL)((*yyvaluep).column_constraint_t)->deep_delete(); }
#line 3852 "bison_parser.cpp"
        break;

    case 296: /* opt_reference_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_reference_clause_t)!=NULL)((*yyvaluep).opt_reference_clause_t)->deep_delete(); }
#line 3858 "bison_parser.cpp"
        break;

    case 297: /* opt_check  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_check_t)!=NULL)((*yyvaluep).opt_check_t)->deep_delete(); }
#line 3864 "bison_parser.cpp"
        break;

    case 298: /* constraint_type  */
#line 421 "bison.y"
            { if(((*yyvaluep).constraint_type_t)!=NULL)((*yyvaluep).constraint_type_t)->deep_delete(); }
#line 3870 "bison_parser.cpp"
        break;

    case 299: /* reference_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).reference_clause_t)!=NULL)((*yyvaluep).reference_clause_t)->deep_delete(); }
#line 3876 "bison_parser.cpp"
        break;

    case 300: /* opt_foreign_key  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_foreign_key_t)!=NULL)((*yyvaluep).opt_foreign_key_t)->deep_delete(); }
#line 3882 "bison_parser.cpp"
        break;

    case 301: /* opt_foreign_key_actions  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_foreign_key_actions_t)!=NULL)((*yyvaluep).opt_foreign_key_actions_t)->deep_delete(); }
#line 3888 "bison_parser.cpp"
        break;

    case 302: /* foreign_key_actions  */
#line 421 "bison.y"
            { if(((*yyvaluep).foreign_key_actions_t)!=NULL)((*yyvaluep).foreign_key_actions_t)->deep_delete(); }
#line 3894 "bison_parser.cpp"
        break;

    case 303: /* key_actions  */
#line 421 "bison.y"
            { if(((*yyvaluep).key_actions_t)!=NULL)((*yyvaluep).key_actions_t)->deep_delete(); }
#line 3900 "bison_parser.cpp"
        break;

    case 304: /* opt_constraint_attribute_spec  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_constraint_attribute_spec_t)!=NULL)((*yyvaluep).opt_constraint_attribute_spec_t)->deep_delete(); }
#line 3906 "bison_parser.cpp"
        break;

    case 305: /* opt_initial_time  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_initial_time_t)!=NULL)((*yyvaluep).opt_initial_time_t)->deep_delete(); }
#line 3912 "bison_parser.cpp"
        break;

    case 306: /* constraint_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).constraint_name_t)!=NULL)((*yyvaluep).constraint_name_t)->deep_delete(); }
#line 3918 "bison_parser.cpp"
        break;

    case 307: /* opt_temp  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_temp_t)!=NULL)((*yyvaluep).opt_temp_t)->deep_delete(); }
#line 3924 "bison_parser.cpp"
        break;

    case 308: /* opt_check_option  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_check_option_t)!=NULL)((*yyvaluep).opt_check_option_t)->deep_delete(); }
#line 3930 "bison_parser.cpp"
        break;

    case 309: /* opt_column_name_list_p  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_column_name_list_p_t)!=NULL)((*yyvaluep).opt_column_name_list_p_t)->deep_delete(); }
#line 3936 "bison_parser.cpp"
        break;

    case 310: /* set_clause_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).set_clause_list_t)!=NULL)((*yyvaluep).set_clause_list_t)->deep_delete(); }
#line 3942 "bison_parser.cpp"
        break;

    case 311: /* set_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).set_clause_t)!=NULL)((*yyvaluep).set_clause_t)->deep_delete(); }
#line 3948 "bison_parser.cpp"
        break;

    case 312: /* opt_as_alias  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_as_alias_t)!=NULL)((*yyvaluep).opt_as_alias_t)->deep_delete(); }
#line 3954 "bison_parser.cpp"
        break;

    case 313: /* expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).expr_t)!=NULL)((*yyvaluep).expr_t)->deep_delete(); }
#line 3960 "bison_parser.cpp"
        break;

    case 314: /* operand  */
#line 421 "bison.y"
            { if(((*yyvaluep).operand_t)!=NULL)((*yyvaluep).operand_t)->deep_delete(); }
#line 3966 "bison_parser.cpp"
        break;

    case 315: /* cast_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).cast_expr_t)!=NULL)((*yyvaluep).cast_expr_t)->deep_delete(); }
#line 3972 "bison_parser.cpp"
        break;

    case 316: /* scalar_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).scalar_expr_t)!=NULL)((*yyvaluep).scalar_expr_t)->deep_delete(); }
#line 3978 "bison_parser.cpp"
        break;

    case 317: /* unary_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).unary_expr_t)!=NULL)((*yyvaluep).unary_expr_t)->deep_delete(); }
#line 3984 "bison_parser.cpp"
        break;

    case 318: /* binary_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).binary_expr_t)!=NULL)((*yyvaluep).binary_expr_t)->deep_delete(); }
#line 3990 "bison_parser.cpp"
        break;

    case 319: /* logic_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).logic_expr_t)!=NULL)((*yyvaluep).logic_expr_t)->deep_delete(); }
#line 3996 "bison_parser.cpp"
        break;

    case 320: /* in_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).in_expr_t)!=NULL)((*yyvaluep).in_expr_t)->deep_delete(); }
#line 4002 "bison_parser.cpp"
        break;

    case 321: /* case_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).case_expr_t)!=NULL)((*yyvaluep).case_expr_t)->deep_delete(); }
#line 4008 "bison_parser.cpp"
        break;

    case 322: /* between_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).between_expr_t)!=NULL)((*yyvaluep).between_expr_t)->deep_delete(); }
#line 4014 "bison_parser.cpp"
        break;

    case 323: /* exists_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).exists_expr_t)!=NULL)((*yyvaluep).exists_expr_t)->deep_delete(); }
#line 4020 "bison_parser.cpp"
        break;

    case 324: /* function_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).function_expr_t)!=NULL)((*yyvaluep).function_expr_t)->deep_delete(); }
#line 4026 "bison_parser.cpp"
        break;

    case 325: /* opt_distinct  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_distinct_t)!=NULL)((*yyvaluep).opt_distinct_t)->deep_delete(); }
#line 4032 "bison_parser.cpp"
        break;

    case 326: /* opt_filter_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_filter_clause_t)!=NULL)((*yyvaluep).opt_filter_clause_t)->deep_delete(); }
#line 4038 "bison_parser.cpp"
        break;

    case 327: /* opt_over_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_over_clause_t)!=NULL)((*yyvaluep).opt_over_clause_t)->deep_delete(); }
#line 4044 "bison_parser.cpp"
        break;

    case 328: /* case_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).case_list_t)!=NULL)((*yyvaluep).case_list_t)->deep_delete(); }
#line 4050 "bison_parser.cpp"
        break;

    case 329: /* case_clause  */
#line 421 "bison.y"
            { if(((*yyvaluep).case_clause_t)!=NULL)((*yyvaluep).case_clause_t)->deep_delete(); }
#line 4056 "bison_parser.cpp"
        break;

    case 330: /* comp_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).comp_expr_t)!=NULL)((*yyvaluep).comp_expr_t)->deep_delete(); }
#line 4062 "bison_parser.cpp"
        break;

    case 331: /* extract_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).extract_expr_t)!=NULL)((*yyvaluep).extract_expr_t)->deep_delete(); }
#line 4068 "bison_parser.cpp"
        break;

    case 332: /* datetime_field  */
#line 421 "bison.y"
            { if(((*yyvaluep).datetime_field_t)!=NULL)((*yyvaluep).datetime_field_t)->deep_delete(); }
#line 4074 "bison_parser.cpp"
        break;

    case 333: /* array_expr  */
#line 421 "bison.y"
            { if(((*yyvaluep).array_expr_t)!=NULL)((*yyvaluep).array_expr_t)->deep_delete(); }
#line 4080 "bison_parser.cpp"
        break;

    case 334: /* array_index  */
#line 421 "bison.y"
            { if(((*yyvaluep).array_index_t)!=NULL)((*yyvaluep).array_index_t)->deep_delete(); }
#line 4086 "bison_parser.cpp"
        break;

    case 335: /* literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).literal_t)!=NULL)((*yyvaluep).literal_t)->deep_delete(); }
#line 4092 "bison_parser.cpp"
        break;

    case 336: /* string_literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).string_literal_t)!=NULL)((*yyvaluep).string_literal_t)->deep_delete(); }
#line 4098 "bison_parser.cpp"
        break;

    case 337: /* bool_literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).bool_literal_t)!=NULL)((*yyvaluep).bool_literal_t)->deep_delete(); }
#line 4104 "bison_parser.cpp"
        break;

    case 338: /* num_literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).num_literal_t)!=NULL)((*yyvaluep).num_literal_t)->deep_delete(); }
#line 4110 "bison_parser.cpp"
        break;

    case 339: /* int_literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).int_literal_t)!=NULL)((*yyvaluep).int_literal_t)->deep_delete(); }
#line 4116 "bison_parser.cpp"
        break;

    case 340: /* float_literal  */
#line 421 "bison.y"
            { if(((*yyvaluep).float_literal_t)!=NULL)((*yyvaluep).float_literal_t)->deep_delete(); }
#line 4122 "bison_parser.cpp"
        break;

    case 341: /* opt_column  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_column_t)!=NULL)((*yyvaluep).opt_column_t)->deep_delete(); }
#line 4128 "bison_parser.cpp"
        break;

    case 342: /* trigger_body  */
#line 421 "bison.y"
            { if(((*yyvaluep).trigger_body_t)!=NULL)((*yyvaluep).trigger_body_t)->deep_delete(); }
#line 4134 "bison_parser.cpp"
        break;

    case 343: /* opt_if_not_exist  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_if_not_exist_t)!=NULL)((*yyvaluep).opt_if_not_exist_t)->deep_delete(); }
#line 4140 "bison_parser.cpp"
        break;

    case 344: /* opt_if_exist  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_if_exist_t)!=NULL)((*yyvaluep).opt_if_exist_t)->deep_delete(); }
#line 4146 "bison_parser.cpp"
        break;

    case 345: /* identifier  */
#line 421 "bison.y"
            { if(((*yyvaluep).identifier_t)!=NULL)((*yyvaluep).identifier_t)->deep_delete(); }
#line 4152 "bison_parser.cpp"
        break;

    case 346: /* as_alias  */
#line 421 "bison.y"
            { if(((*yyvaluep).as_alias_t)!=NULL)((*yyvaluep).as_alias_t)->deep_delete(); }
#line 4158 "bison_parser.cpp"
        break;

    case 347: /* table_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_name_t)!=NULL)((*yyvaluep).table_name_t)->deep_delete(); }
#line 4164 "bison_parser.cpp"
        break;

    case 348: /* column_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).column_name_t)!=NULL)((*yyvaluep).column_name_t)->deep_delete(); }
#line 4170 "bison_parser.cpp"
        break;

    case 349: /* opt_index_keyword  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_index_keyword_t)!=NULL)((*yyvaluep).opt_index_keyword_t)->deep_delete(); }
#line 4176 "bison_parser.cpp"
        break;

    case 350: /* view_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).view_name_t)!=NULL)((*yyvaluep).view_name_t)->deep_delete(); }
#line 4182 "bison_parser.cpp"
        break;

    case 351: /* function_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).function_name_t)!=NULL)((*yyvaluep).function_name_t)->deep_delete(); }
#line 4188 "bison_parser.cpp"
        break;

    case 352: /* binary_op  */
#line 421 "bison.y"
            { if(((*yyvaluep).binary_op_t)!=NULL)((*yyvaluep).binary_op_t)->deep_delete(); }
#line 4194 "bison_parser.cpp"
        break;

    case 353: /* opt_not  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_not_t)!=NULL)((*yyvaluep).opt_not_t)->deep_delete(); }
#line 4200 "bison_parser.cpp"
        break;

    case 354: /* name  */
#line 421 "bison.y"
            { if(((*yyvaluep).name_t)!=NULL)((*yyvaluep).name_t)->deep_delete(); }
#line 4206 "bison_parser.cpp"
        break;

    case 355: /* type_name  */
#line 421 "bison.y"
            { if(((*yyvaluep).type_name_t)!=NULL)((*yyvaluep).type_name_t)->deep_delete(); }
#line 4212 "bison_parser.cpp"
        break;

    case 356: /* character_type  */
#line 421 "bison.y"
            { if(((*yyvaluep).character_type_t)!=NULL)((*yyvaluep).character_type_t)->deep_delete(); }
#line 4218 "bison_parser.cpp"
        break;

    case 357: /* character_with_length  */
#line 421 "bison.y"
            { if(((*yyvaluep).character_with_length_t)!=NULL)((*yyvaluep).character_with_length_t)->deep_delete(); }
#line 4224 "bison_parser.cpp"
        break;

    case 358: /* character_without_length  */
#line 421 "bison.y"
            { if(((*yyvaluep).character_without_length_t)!=NULL)((*yyvaluep).character_without_length_t)->deep_delete(); }
#line 4230 "bison_parser.cpp"
        break;

    case 359: /* character_conflicta  */
#line 421 "bison.y"
            { if(((*yyvaluep).character_conflicta_t)!=NULL)((*yyvaluep).character_conflicta_t)->deep_delete(); }
#line 4236 "bison_parser.cpp"
        break;

    case 360: /* numeric_type  */
#line 421 "bison.y"
            { if(((*yyvaluep).numeric_type_t)!=NULL)((*yyvaluep).numeric_type_t)->deep_delete(); }
#line 4242 "bison_parser.cpp"
        break;

    case 361: /* opt_table_constraint_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_table_constraint_list_t)!=NULL)((*yyvaluep).opt_table_constraint_list_t)->deep_delete(); }
#line 4248 "bison_parser.cpp"
        break;

    case 362: /* table_constraint_list  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_constraint_list_t)!=NULL)((*yyvaluep).table_constraint_list_t)->deep_delete(); }
#line 4254 "bison_parser.cpp"
        break;

    case 363: /* table_constraint  */
#line 421 "bison.y"
            { if(((*yyvaluep).table_constraint_t)!=NULL)((*yyvaluep).table_constraint_t)->deep_delete(); }
#line 4260 "bison_parser.cpp"
        break;

    case 364: /* opt_enforced  */
#line 421 "bison.y"
            { if(((*yyvaluep).opt_enforced_t)!=NULL)((*yyvaluep).opt_enforced_t)->deep_delete(); }
#line 4266 "bison_parser.cpp"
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
yyparse (Program* result, yyscan_t scanner)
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
#line 18 "bison.y"
{
    // Initialize
    yylloc.first_column = 0;
    yylloc.last_column = 0;
    yylloc.first_line = 0;
    yylloc.last_line = 0;
    yylloc.total_column = 0;
    yylloc.string_length = 0;
}

#line 4384 "bison_parser.cpp"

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
#line 425 "bison.y"
                  { (yyval.program_t) = (yyvsp[0].program_t); }
#line 4583 "bison_parser.cpp"
    break;

  case 3:
#line 426 "bison.y"
                  {
		(yyval.program_t) = result;
		(yyval.program_t)->case_idx_ = CASE0;
		(yyval.program_t)->stmtlist_ = (yyvsp[0].stmtlist_t);
				(yyval.program_t) = NULL;

	}
#line 4595 "bison_parser.cpp"
    break;

  case 4:
#line 436 "bison.y"
                   { (yyval.stmtlist_t) = (yyvsp[0].stmtlist_t); }
#line 4601 "bison_parser.cpp"
    break;

  case 5:
#line 437 "bison.y"
                               {
		(yyval.stmtlist_t) = new Stmtlist();
		(yyval.stmtlist_t)->case_idx_ = CASE0;
		(yyval.stmtlist_t)->stmt_ = (yyvsp[-2].stmt_t);
		(yyval.stmtlist_t)->stmtlist_ = (yyvsp[0].stmtlist_t);
		
	}
#line 4613 "bison_parser.cpp"
    break;

  case 6:
#line 444 "bison.y"
                      {
		(yyval.stmtlist_t) = new Stmtlist();
		(yyval.stmtlist_t)->case_idx_ = CASE1;
		(yyval.stmtlist_t)->stmt_ = (yyvsp[-1].stmt_t);
		
	}
#line 4624 "bison_parser.cpp"
    break;

  case 7:
#line 453 "bison.y"
               { (yyval.stmt_t) = (yyvsp[0].stmt_t); }
#line 4630 "bison_parser.cpp"
    break;

  case 8:
#line 454 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE0;
		(yyval.stmt_t)->create_stmt_ = (yyvsp[0].create_stmt_t);
		
	}
#line 4641 "bison_parser.cpp"
    break;

  case 9:
#line 460 "bison.y"
                   {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE1;
		(yyval.stmt_t)->drop_stmt_ = (yyvsp[0].drop_stmt_t);
		
	}
#line 4652 "bison_parser.cpp"
    break;

  case 10:
#line 466 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE2;
		(yyval.stmt_t)->select_stmt_ = (yyvsp[0].select_stmt_t);
		
	}
#line 4663 "bison_parser.cpp"
    break;

  case 11:
#line 472 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE3;
		(yyval.stmt_t)->update_stmt_ = (yyvsp[0].update_stmt_t);
		
	}
#line 4674 "bison_parser.cpp"
    break;

  case 12:
#line 478 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE4;
		(yyval.stmt_t)->insert_stmt_ = (yyvsp[0].insert_stmt_t);
		
	}
#line 4685 "bison_parser.cpp"
    break;

  case 13:
#line 484 "bison.y"
                    {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE5;
		(yyval.stmt_t)->alter_stmt_ = (yyvsp[0].alter_stmt_t);
		
	}
#line 4696 "bison_parser.cpp"
    break;

  case 14:
#line 493 "bison.y"
                      { (yyval.create_stmt_t) = (yyvsp[0].create_stmt_t); }
#line 4702 "bison_parser.cpp"
    break;

  case 15:
#line 494 "bison.y"
                           {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE0;
		(yyval.create_stmt_t)->create_table_stmt_ = (yyvsp[0].create_table_stmt_t);
		
	}
#line 4713 "bison_parser.cpp"
    break;

  case 16:
#line 500 "bison.y"
                           {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE1;
		(yyval.create_stmt_t)->create_index_stmt_ = (yyvsp[0].create_index_stmt_t);
		
	}
#line 4724 "bison_parser.cpp"
    break;

  case 17:
#line 506 "bison.y"
                             {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE2;
		(yyval.create_stmt_t)->create_trigger_stmt_ = (yyvsp[0].create_trigger_stmt_t);
		
	}
#line 4735 "bison_parser.cpp"
    break;

  case 18:
#line 512 "bison.y"
                          {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE3;
		(yyval.create_stmt_t)->create_view_stmt_ = (yyvsp[0].create_view_stmt_t);
		
	}
#line 4746 "bison_parser.cpp"
    break;

  case 19:
#line 521 "bison.y"
                    { (yyval.drop_stmt_t) = (yyvsp[0].drop_stmt_t); }
#line 4752 "bison_parser.cpp"
    break;

  case 20:
#line 522 "bison.y"
                         {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_stmt_t)->drop_index_stmt_ = (yyvsp[0].drop_index_stmt_t);
		
	}
#line 4763 "bison_parser.cpp"
    break;

  case 21:
#line 528 "bison.y"
                         {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE1;
		(yyval.drop_stmt_t)->drop_table_stmt_ = (yyvsp[0].drop_table_stmt_t);
		
	}
#line 4774 "bison_parser.cpp"
    break;

  case 22:
#line 534 "bison.y"
                           {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE2;
		(yyval.drop_stmt_t)->drop_trigger_stmt_ = (yyvsp[0].drop_trigger_stmt_t);
		
	}
#line 4785 "bison_parser.cpp"
    break;

  case 23:
#line 540 "bison.y"
                        {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE3;
		(yyval.drop_stmt_t)->drop_view_stmt_ = (yyvsp[0].drop_view_stmt_t);
		
	}
#line 4796 "bison_parser.cpp"
    break;

  case 24:
#line 549 "bison.y"
                     { (yyval.alter_stmt_t) = (yyvsp[0].alter_stmt_t); }
#line 4802 "bison_parser.cpp"
    break;

  case 25:
#line 550 "bison.y"
                                             {
		(yyval.alter_stmt_t) = new AlterStmt();
		(yyval.alter_stmt_t)->case_idx_ = CASE0;
		(yyval.alter_stmt_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.alter_stmt_t)->alter_action_ = (yyvsp[0].alter_action_t);
		
	}
#line 4814 "bison_parser.cpp"
    break;

  case 26:
#line 560 "bison.y"
                      { (yyval.select_stmt_t) = (yyvsp[0].select_stmt_t); }
#line 4820 "bison_parser.cpp"
    break;

  case 27:
#line 561 "bison.y"
                                      {
		(yyval.select_stmt_t) = new SelectStmt();
		(yyval.select_stmt_t)->case_idx_ = CASE0;
		(yyval.select_stmt_t)->select_no_parens_ = (yyvsp[0].select_no_parens_t);
		
	}
#line 4831 "bison_parser.cpp"
    break;

  case 28:
#line 567 "bison.y"
                                        {
		(yyval.select_stmt_t) = new SelectStmt();
		(yyval.select_stmt_t)->case_idx_ = CASE1;
		(yyval.select_stmt_t)->select_with_parens_ = (yyvsp[0].select_with_parens_t);
		
	}
#line 4842 "bison_parser.cpp"
    break;

  case 29:
#line 576 "bison.y"
                             { (yyval.select_with_parens_t) = (yyvsp[0].select_with_parens_t); }
#line 4848 "bison_parser.cpp"
    break;

  case 30:
#line 577 "bison.y"
                                      {
		(yyval.select_with_parens_t) = new SelectWithParens();
		(yyval.select_with_parens_t)->case_idx_ = CASE0;
		(yyval.select_with_parens_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 4859 "bison_parser.cpp"
    break;

  case 31:
#line 583 "bison.y"
                                        {
		(yyval.select_with_parens_t) = new SelectWithParens();
		(yyval.select_with_parens_t)->case_idx_ = CASE1;
		(yyval.select_with_parens_t)->select_with_parens_ = (yyvsp[-1].select_with_parens_t);
		
	}
#line 4870 "bison_parser.cpp"
    break;

  case 32:
#line 592 "bison.y"
                           { (yyval.select_no_parens_t) = (yyvsp[0].select_no_parens_t); }
#line 4876 "bison_parser.cpp"
    break;

  case 33:
#line 593 "bison.y"
                                                                              {
		(yyval.select_no_parens_t) = new SelectNoParens();
		(yyval.select_no_parens_t)->case_idx_ = CASE0;
		(yyval.select_no_parens_t)->opt_with_clause_ = (yyvsp[-3].opt_with_clause_t);
		(yyval.select_no_parens_t)->select_clause_list_ = (yyvsp[-2].select_clause_list_t);
		(yyval.select_no_parens_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.select_no_parens_t)->opt_limit_clause_ = (yyvsp[0].opt_limit_clause_t);
		
	}
#line 4890 "bison_parser.cpp"
    break;

  case 34:
#line 605 "bison.y"
                             { (yyval.select_clause_list_t) = (yyvsp[0].select_clause_list_t); }
#line 4896 "bison_parser.cpp"
    break;

  case 35:
#line 606 "bison.y"
                       {
		(yyval.select_clause_list_t) = new SelectClauseList();
		(yyval.select_clause_list_t)->case_idx_ = CASE0;
		(yyval.select_clause_list_t)->select_clause_ = (yyvsp[0].select_clause_t);
		
	}
#line 4907 "bison_parser.cpp"
    break;

  case 36:
#line 612 "bison.y"
                                                         {
		(yyval.select_clause_list_t) = new SelectClauseList();
		(yyval.select_clause_list_t)->case_idx_ = CASE1;
		(yyval.select_clause_list_t)->select_clause_ = (yyvsp[-2].select_clause_t);
		(yyval.select_clause_list_t)->combine_clause_ = (yyvsp[-1].combine_clause_t);
		(yyval.select_clause_list_t)->select_clause_list_ = (yyvsp[0].select_clause_list_t);
		
	}
#line 4920 "bison_parser.cpp"
    break;

  case 37:
#line 623 "bison.y"
                        { (yyval.select_clause_t) = (yyvsp[0].select_clause_t); }
#line 4926 "bison_parser.cpp"
    break;

  case 38:
#line 624 "bison.y"
                                                                                                                      {
		(yyval.select_clause_t) = new SelectClause();
		(yyval.select_clause_t)->case_idx_ = CASE0;
		(yyval.select_clause_t)->opt_all_or_distinct_ = (yyvsp[-5].opt_all_or_distinct_t);
		(yyval.select_clause_t)->select_target_ = (yyvsp[-4].select_target_t);
		(yyval.select_clause_t)->opt_from_clause_ = (yyvsp[-3].opt_from_clause_t);
		(yyval.select_clause_t)->opt_where_clause_ = (yyvsp[-2].opt_where_clause_t);
		(yyval.select_clause_t)->opt_group_clause_ = (yyvsp[-1].opt_group_clause_t);
		(yyval.select_clause_t)->opt_window_clause_ = (yyvsp[0].opt_window_clause_t);
		
	}
#line 4942 "bison_parser.cpp"
    break;

  case 39:
#line 638 "bison.y"
                         { (yyval.combine_clause_t) = (yyvsp[0].combine_clause_t); }
#line 4948 "bison_parser.cpp"
    break;

  case 40:
#line 639 "bison.y"
               {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE0;
		
	}
#line 4958 "bison_parser.cpp"
    break;

  case 41:
#line 644 "bison.y"
                   {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE1;
		
	}
#line 4968 "bison_parser.cpp"
    break;

  case 42:
#line 649 "bison.y"
                {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE2;
		
	}
#line 4978 "bison_parser.cpp"
    break;

  case 43:
#line 657 "bison.y"
                          { (yyval.opt_from_clause_t) = (yyvsp[0].opt_from_clause_t); }
#line 4984 "bison_parser.cpp"
    break;

  case 44:
#line 658 "bison.y"
                     {
		(yyval.opt_from_clause_t) = new OptFromClause();
		(yyval.opt_from_clause_t)->case_idx_ = CASE0;
		(yyval.opt_from_clause_t)->from_clause_ = (yyvsp[0].from_clause_t);
		
	}
#line 4995 "bison_parser.cpp"
    break;

  case 45:
#line 664 "bison.y"
          {
		(yyval.opt_from_clause_t) = new OptFromClause();
		(yyval.opt_from_clause_t)->case_idx_ = CASE1;
		
	}
#line 5005 "bison_parser.cpp"
    break;

  case 46:
#line 672 "bison.y"
                        { (yyval.select_target_t) = (yyvsp[0].select_target_t); }
#line 5011 "bison_parser.cpp"
    break;

  case 47:
#line 673 "bison.y"
                   {
		(yyval.select_target_t) = new SelectTarget();
		(yyval.select_target_t)->case_idx_ = CASE0;
		(yyval.select_target_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 5022 "bison_parser.cpp"
    break;

  case 48:
#line 682 "bison.y"
                            { (yyval.opt_window_clause_t) = (yyvsp[0].opt_window_clause_t); }
#line 5028 "bison_parser.cpp"
    break;

  case 49:
#line 683 "bison.y"
                       {
		(yyval.opt_window_clause_t) = new OptWindowClause();
		(yyval.opt_window_clause_t)->case_idx_ = CASE0;
		(yyval.opt_window_clause_t)->window_clause_ = (yyvsp[0].window_clause_t);
		
	}
#line 5039 "bison_parser.cpp"
    break;

  case 50:
#line 689 "bison.y"
          {
		(yyval.opt_window_clause_t) = new OptWindowClause();
		(yyval.opt_window_clause_t)->case_idx_ = CASE1;
		
	}
#line 5049 "bison_parser.cpp"
    break;

  case 51:
#line 697 "bison.y"
                        { (yyval.window_clause_t) = (yyvsp[0].window_clause_t); }
#line 5055 "bison_parser.cpp"
    break;

  case 52:
#line 698 "bison.y"
                                {
		(yyval.window_clause_t) = new WindowClause();
		(yyval.window_clause_t)->case_idx_ = CASE0;
		(yyval.window_clause_t)->window_def_list_ = (yyvsp[0].window_def_list_t);
		
	}
#line 5066 "bison_parser.cpp"
    break;

  case 53:
#line 707 "bison.y"
                          { (yyval.window_def_list_t) = (yyvsp[0].window_def_list_t); }
#line 5072 "bison_parser.cpp"
    break;

  case 54:
#line 708 "bison.y"
                    {
		(yyval.window_def_list_t) = new WindowDefList();
		(yyval.window_def_list_t)->case_idx_ = CASE0;
		(yyval.window_def_list_t)->window_def_ = (yyvsp[0].window_def_t);
		
	}
#line 5083 "bison_parser.cpp"
    break;

  case 55:
#line 714 "bison.y"
                                             {
		(yyval.window_def_list_t) = new WindowDefList();
		(yyval.window_def_list_t)->case_idx_ = CASE1;
		(yyval.window_def_list_t)->window_def_ = (yyvsp[-2].window_def_t);
		(yyval.window_def_list_t)->window_def_list_ = (yyvsp[0].window_def_list_t);
		
	}
#line 5095 "bison_parser.cpp"
    break;

  case 56:
#line 724 "bison.y"
                     { (yyval.window_def_t) = (yyvsp[0].window_def_t); }
#line 5101 "bison_parser.cpp"
    break;

  case 57:
#line 725 "bison.y"
                                           {
		(yyval.window_def_t) = new WindowDef();
		(yyval.window_def_t)->case_idx_ = CASE0;
		(yyval.window_def_t)->window_name_ = (yyvsp[-4].window_name_t);
		(yyval.window_def_t)->window_ = (yyvsp[-1].window_t);
		if((yyval.window_def_t)){
			auto tmp1 = (yyval.window_def_t)->window_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataWindowName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}


	}
#line 5125 "bison_parser.cpp"
    break;

  case 58:
#line 747 "bison.y"
                      { (yyval.window_name_t) = (yyvsp[0].window_name_t); }
#line 5131 "bison_parser.cpp"
    break;

  case 59:
#line 748 "bison.y"
                    {
		(yyval.window_name_t) = new WindowName();
		(yyval.window_name_t)->case_idx_ = CASE0;
		(yyval.window_name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 5142 "bison_parser.cpp"
    break;

  case 60:
#line 757 "bison.y"
                 { (yyval.window_t) = (yyvsp[0].window_t); }
#line 5148 "bison_parser.cpp"
    break;

  case 61:
#line 758 "bison.y"
                                                                               {
		(yyval.window_t) = new Window();
		(yyval.window_t)->case_idx_ = CASE0;
		(yyval.window_t)->opt_exist_window_name_ = (yyvsp[-3].opt_exist_window_name_t);
		(yyval.window_t)->opt_partition_ = (yyvsp[-2].opt_partition_t);
		(yyval.window_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.window_t)->opt_frame_clause_ = (yyvsp[0].opt_frame_clause_t);
		
	}
#line 5162 "bison_parser.cpp"
    break;

  case 62:
#line 770 "bison.y"
                        { (yyval.opt_partition_t) = (yyvsp[0].opt_partition_t); }
#line 5168 "bison_parser.cpp"
    break;

  case 63:
#line 771 "bison.y"
                                {
		(yyval.opt_partition_t) = new OptPartition();
		(yyval.opt_partition_t)->case_idx_ = CASE0;
		(yyval.opt_partition_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 5179 "bison_parser.cpp"
    break;

  case 64:
#line 777 "bison.y"
          {
		(yyval.opt_partition_t) = new OptPartition();
		(yyval.opt_partition_t)->case_idx_ = CASE1;
		
	}
#line 5189 "bison_parser.cpp"
    break;

  case 65:
#line 785 "bison.y"
                           { (yyval.opt_frame_clause_t) = (yyvsp[0].opt_frame_clause_t); }
#line 5195 "bison_parser.cpp"
    break;

  case 66:
#line 786 "bison.y"
                                         {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE0;
		(yyval.opt_frame_clause_t)->range_or_rows_ = (yyvsp[-1].range_or_rows_t);
		(yyval.opt_frame_clause_t)->frame_bound_start_ = (yyvsp[0].frame_bound_start_t);
		
	}
#line 5207 "bison_parser.cpp"
    break;

  case 67:
#line 793 "bison.y"
                                                                     {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE1;
		(yyval.opt_frame_clause_t)->range_or_rows_ = (yyvsp[-4].range_or_rows_t);
		(yyval.opt_frame_clause_t)->frame_bound_start_ = (yyvsp[-2].frame_bound_start_t);
		(yyval.opt_frame_clause_t)->frame_bound_end_ = (yyvsp[0].frame_bound_end_t);
		
	}
#line 5220 "bison_parser.cpp"
    break;

  case 68:
#line 801 "bison.y"
          {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE2;
		
	}
#line 5230 "bison_parser.cpp"
    break;

  case 69:
#line 809 "bison.y"
                        { (yyval.range_or_rows_t) = (yyvsp[0].range_or_rows_t); }
#line 5236 "bison_parser.cpp"
    break;

  case 70:
#line 810 "bison.y"
               {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE0;
		
	}
#line 5246 "bison_parser.cpp"
    break;

  case 71:
#line 815 "bison.y"
              {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE1;
		
	}
#line 5256 "bison_parser.cpp"
    break;

  case 72:
#line 820 "bison.y"
                {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE2;
		
	}
#line 5266 "bison_parser.cpp"
    break;

  case 73:
#line 828 "bison.y"
                            { (yyval.frame_bound_start_t) = (yyvsp[0].frame_bound_start_t); }
#line 5272 "bison_parser.cpp"
    break;

  case 74:
#line 829 "bison.y"
                     {
		(yyval.frame_bound_start_t) = new FrameBoundStart();
		(yyval.frame_bound_start_t)->case_idx_ = CASE0;
		(yyval.frame_bound_start_t)->frame_bound_ = (yyvsp[0].frame_bound_t);
		
	}
#line 5283 "bison_parser.cpp"
    break;

  case 75:
#line 835 "bison.y"
                             {
		(yyval.frame_bound_start_t) = new FrameBoundStart();
		(yyval.frame_bound_start_t)->case_idx_ = CASE1;
		
	}
#line 5293 "bison_parser.cpp"
    break;

  case 76:
#line 843 "bison.y"
                          { (yyval.frame_bound_end_t) = (yyvsp[0].frame_bound_end_t); }
#line 5299 "bison_parser.cpp"
    break;

  case 77:
#line 844 "bison.y"
                     {
		(yyval.frame_bound_end_t) = new FrameBoundEnd();
		(yyval.frame_bound_end_t)->case_idx_ = CASE0;
		(yyval.frame_bound_end_t)->frame_bound_ = (yyvsp[0].frame_bound_t);
		
	}
#line 5310 "bison_parser.cpp"
    break;

  case 78:
#line 850 "bison.y"
                             {
		(yyval.frame_bound_end_t) = new FrameBoundEnd();
		(yyval.frame_bound_end_t)->case_idx_ = CASE1;
		
	}
#line 5320 "bison_parser.cpp"
    break;

  case 79:
#line 858 "bison.y"
                      { (yyval.frame_bound_t) = (yyvsp[0].frame_bound_t); }
#line 5326 "bison_parser.cpp"
    break;

  case 80:
#line 859 "bison.y"
                        {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE0;
		(yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 5337 "bison_parser.cpp"
    break;

  case 81:
#line 865 "bison.y"
                        {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE1;
		(yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 5348 "bison_parser.cpp"
    break;

  case 82:
#line 871 "bison.y"
                     {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE2;
		
	}
#line 5358 "bison_parser.cpp"
    break;

  case 83:
#line 879 "bison.y"
                                { (yyval.opt_exist_window_name_t) = (yyvsp[0].opt_exist_window_name_t); }
#line 5364 "bison_parser.cpp"
    break;

  case 84:
#line 880 "bison.y"
                    {
		(yyval.opt_exist_window_name_t) = new OptExistWindowName();
		(yyval.opt_exist_window_name_t)->case_idx_ = CASE0;
		(yyval.opt_exist_window_name_t)->identifier_ = (yyvsp[0].identifier_t);
		if((yyval.opt_exist_window_name_t)){
			auto tmp1 = (yyval.opt_exist_window_name_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataWindowName; 
				tmp1->scope_ = 1; 
				tmp1->data_flag_ =(DATAFLAG)8; 
			}
		}


	}
#line 5384 "bison_parser.cpp"
    break;

  case 85:
#line 895 "bison.y"
          {
		(yyval.opt_exist_window_name_t) = new OptExistWindowName();
		(yyval.opt_exist_window_name_t)->case_idx_ = CASE1;
		
	}
#line 5394 "bison_parser.cpp"
    break;

  case 86:
#line 903 "bison.y"
                           { (yyval.opt_group_clause_t) = (yyvsp[0].opt_group_clause_t); }
#line 5400 "bison_parser.cpp"
    break;

  case 87:
#line 904 "bison.y"
                                              {
		(yyval.opt_group_clause_t) = new OptGroupClause();
		(yyval.opt_group_clause_t)->case_idx_ = CASE0;
		(yyval.opt_group_clause_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		(yyval.opt_group_clause_t)->opt_having_clause_ = (yyvsp[0].opt_having_clause_t);
		
	}
#line 5412 "bison_parser.cpp"
    break;

  case 88:
#line 911 "bison.y"
          {
		(yyval.opt_group_clause_t) = new OptGroupClause();
		(yyval.opt_group_clause_t)->case_idx_ = CASE1;
		
	}
#line 5422 "bison_parser.cpp"
    break;

  case 89:
#line 919 "bison.y"
                            { (yyval.opt_having_clause_t) = (yyvsp[0].opt_having_clause_t); }
#line 5428 "bison_parser.cpp"
    break;

  case 90:
#line 920 "bison.y"
                     {
		(yyval.opt_having_clause_t) = new OptHavingClause();
		(yyval.opt_having_clause_t)->case_idx_ = CASE0;
		(yyval.opt_having_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5439 "bison_parser.cpp"
    break;

  case 91:
#line 926 "bison.y"
          {
		(yyval.opt_having_clause_t) = new OptHavingClause();
		(yyval.opt_having_clause_t)->case_idx_ = CASE1;
		
	}
#line 5449 "bison_parser.cpp"
    break;

  case 92:
#line 934 "bison.y"
                           { (yyval.opt_where_clause_t) = (yyvsp[0].opt_where_clause_t); }
#line 5455 "bison_parser.cpp"
    break;

  case 93:
#line 935 "bison.y"
                      {
		(yyval.opt_where_clause_t) = new OptWhereClause();
		(yyval.opt_where_clause_t)->case_idx_ = CASE0;
		(yyval.opt_where_clause_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 5466 "bison_parser.cpp"
    break;

  case 94:
#line 941 "bison.y"
          {
		(yyval.opt_where_clause_t) = new OptWhereClause();
		(yyval.opt_where_clause_t)->case_idx_ = CASE1;
		
	}
#line 5476 "bison_parser.cpp"
    break;

  case 95:
#line 949 "bison.y"
                       { (yyval.where_clause_t) = (yyvsp[0].where_clause_t); }
#line 5482 "bison_parser.cpp"
    break;

  case 96:
#line 950 "bison.y"
                    {
		(yyval.where_clause_t) = new WhereClause();
		(yyval.where_clause_t)->case_idx_ = CASE0;
		(yyval.where_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5493 "bison_parser.cpp"
    break;

  case 97:
#line 959 "bison.y"
                      { (yyval.from_clause_t) = (yyvsp[0].from_clause_t); }
#line 5499 "bison_parser.cpp"
    break;

  case 98:
#line 960 "bison.y"
                        {
		(yyval.from_clause_t) = new FromClause();
		(yyval.from_clause_t)->case_idx_ = CASE0;
		(yyval.from_clause_t)->table_ref_ = (yyvsp[0].table_ref_t);
		
	}
#line 5510 "bison_parser.cpp"
    break;

  case 99:
#line 969 "bison.y"
                    { (yyval.table_ref_t) = (yyvsp[0].table_ref_t); }
#line 5516 "bison_parser.cpp"
    break;

  case 100:
#line 970 "bison.y"
                                                                             {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE0;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-5].opt_table_prefix_t);
		(yyval.table_ref_t)->table_name_ = (yyvsp[-4].table_name_t);
		(yyval.table_ref_t)->opt_as_alias_ = (yyvsp[-3].opt_as_alias_t);
		(yyval.table_ref_t)->opt_index_ = (yyvsp[-2].opt_index_t);
		(yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
		(yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
		
	}
#line 5532 "bison_parser.cpp"
    break;

  case 101:
#line 981 "bison.y"
                                                                                            {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE1;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-7].opt_table_prefix_t);
		(yyval.table_ref_t)->function_name_ = (yyvsp[-6].function_name_t);
		(yyval.table_ref_t)->expr_list_ = (yyvsp[-4].expr_list_t);
		(yyval.table_ref_t)->opt_as_alias_ = (yyvsp[-2].opt_as_alias_t);
		(yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
		(yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
		
	}
#line 5548 "bison_parser.cpp"
    break;

  case 102:
#line 992 "bison.y"
                                                                                     {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE2;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-6].opt_table_prefix_t);
		(yyval.table_ref_t)->select_no_parens_ = (yyvsp[-4].select_no_parens_t);
		(yyval.table_ref_t)->opt_as_alias_ = (yyvsp[-2].opt_as_alias_t);
		(yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
		(yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
		
	}
#line 5563 "bison_parser.cpp"
    break;

  case 103:
#line 1002 "bison.y"
                                                                              {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE3;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-6].opt_table_prefix_t);
		(yyval.table_ref_t)->table_ref_ = (yyvsp[-4].table_ref_t);
		(yyval.table_ref_t)->opt_as_alias_ = (yyvsp[-2].opt_as_alias_t);
		(yyval.table_ref_t)->opt_on_ = (yyvsp[-1].opt_on_t);
		(yyval.table_ref_t)->opt_using_ = (yyvsp[0].opt_using_t);
		
	}
#line 5578 "bison_parser.cpp"
    break;

  case 104:
#line 1015 "bison.y"
                    { (yyval.opt_index_t) = (yyvsp[0].opt_index_t); }
#line 5584 "bison_parser.cpp"
    break;

  case 105:
#line 1016 "bison.y"
                                {
		(yyval.opt_index_t) = new OptIndex();
		(yyval.opt_index_t)->case_idx_ = CASE0;
		(yyval.opt_index_t)->column_name_ = (yyvsp[0].column_name_t);
		
	}
#line 5595 "bison_parser.cpp"
    break;

  case 106:
#line 1022 "bison.y"
                     {
		(yyval.opt_index_t) = new OptIndex();
		(yyval.opt_index_t)->case_idx_ = CASE1;
		
	}
#line 5605 "bison_parser.cpp"
    break;

  case 107:
#line 1027 "bison.y"
          {
		(yyval.opt_index_t) = new OptIndex();
		(yyval.opt_index_t)->case_idx_ = CASE2;
		
	}
#line 5615 "bison_parser.cpp"
    break;

  case 108:
#line 1035 "bison.y"
                 { (yyval.opt_on_t) = (yyvsp[0].opt_on_t); }
#line 5621 "bison_parser.cpp"
    break;

  case 109:
#line 1036 "bison.y"
                 {
		(yyval.opt_on_t) = new OptOn();
		(yyval.opt_on_t)->case_idx_ = CASE0;
		(yyval.opt_on_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5632 "bison_parser.cpp"
    break;

  case 110:
#line 1042 "bison.y"
                    {
		(yyval.opt_on_t) = new OptOn();
		(yyval.opt_on_t)->case_idx_ = CASE1;
		
	}
#line 5642 "bison_parser.cpp"
    break;

  case 111:
#line 1050 "bison.y"
                    { (yyval.opt_using_t) = (yyvsp[0].opt_using_t); }
#line 5648 "bison_parser.cpp"
    break;

  case 112:
#line 1051 "bison.y"
                                            {
		(yyval.opt_using_t) = new OptUsing();
		(yyval.opt_using_t)->case_idx_ = CASE0;
		(yyval.opt_using_t)->column_name_list_ = (yyvsp[-1].column_name_list_t);
		
	}
#line 5659 "bison_parser.cpp"
    break;

  case 113:
#line 1057 "bison.y"
          {
		(yyval.opt_using_t) = new OptUsing();
		(yyval.opt_using_t)->case_idx_ = CASE1;
		
	}
#line 5669 "bison_parser.cpp"
    break;

  case 114:
#line 1065 "bison.y"
                           { (yyval.column_name_list_t) = (yyvsp[0].column_name_list_t); }
#line 5675 "bison_parser.cpp"
    break;

  case 115:
#line 1066 "bison.y"
                     {
		(yyval.column_name_list_t) = new ColumnNameList();
		(yyval.column_name_list_t)->case_idx_ = CASE0;
		(yyval.column_name_list_t)->column_name_ = (yyvsp[0].column_name_t);
		
	}
#line 5686 "bison_parser.cpp"
    break;

  case 116:
#line 1072 "bison.y"
                                               {
		(yyval.column_name_list_t) = new ColumnNameList();
		(yyval.column_name_list_t)->case_idx_ = CASE1;
		(yyval.column_name_list_t)->column_name_ = (yyvsp[-2].column_name_t);
		(yyval.column_name_list_t)->column_name_list_ = (yyvsp[0].column_name_list_t);
		
	}
#line 5698 "bison_parser.cpp"
    break;

  case 117:
#line 1082 "bison.y"
                           { (yyval.opt_table_prefix_t) = (yyvsp[0].opt_table_prefix_t); }
#line 5704 "bison_parser.cpp"
    break;

  case 118:
#line 1083 "bison.y"
                           {
		(yyval.opt_table_prefix_t) = new OptTablePrefix();
		(yyval.opt_table_prefix_t)->case_idx_ = CASE0;
		(yyval.opt_table_prefix_t)->table_ref_ = (yyvsp[-1].table_ref_t);
		(yyval.opt_table_prefix_t)->join_op_ = (yyvsp[0].join_op_t);
		
	}
#line 5716 "bison_parser.cpp"
    break;

  case 119:
#line 1090 "bison.y"
          {
		(yyval.opt_table_prefix_t) = new OptTablePrefix();
		(yyval.opt_table_prefix_t)->case_idx_ = CASE1;
		
	}
#line 5726 "bison_parser.cpp"
    break;

  case 120:
#line 1098 "bison.y"
                  { (yyval.join_op_t) = (yyvsp[0].join_op_t); }
#line 5732 "bison_parser.cpp"
    break;

  case 121:
#line 1099 "bison.y"
                  {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE0;
		
	}
#line 5742 "bison_parser.cpp"
    break;

  case 122:
#line 1104 "bison.y"
              {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE1;
		
	}
#line 5752 "bison_parser.cpp"
    break;

  case 123:
#line 1109 "bison.y"
                                    {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE2;
		(yyval.join_op_t)->opt_join_type_ = (yyvsp[-1].opt_join_type_t);
		
	}
#line 5763 "bison_parser.cpp"
    break;

  case 124:
#line 1118 "bison.y"
                        { (yyval.opt_join_type_t) = (yyvsp[0].opt_join_type_t); }
#line 5769 "bison_parser.cpp"
    break;

  case 125:
#line 1119 "bison.y"
              {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE0;
		
	}
#line 5779 "bison_parser.cpp"
    break;

  case 126:
#line 1124 "bison.y"
                    {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE1;
		
	}
#line 5789 "bison_parser.cpp"
    break;

  case 127:
#line 1129 "bison.y"
               {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE2;
		
	}
#line 5799 "bison_parser.cpp"
    break;

  case 128:
#line 1134 "bison.y"
               {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE3;
		
	}
#line 5809 "bison_parser.cpp"
    break;

  case 129:
#line 1139 "bison.y"
          {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE4;
		
	}
#line 5819 "bison_parser.cpp"
    break;

  case 130:
#line 1147 "bison.y"
                    { (yyval.expr_list_t) = (yyvsp[0].expr_list_t); }
#line 5825 "bison_parser.cpp"
    break;

  case 131:
#line 1148 "bison.y"
                                              {
		(yyval.expr_list_t) = new ExprList();
		(yyval.expr_list_t)->case_idx_ = CASE0;
		(yyval.expr_list_t)->expr_ = (yyvsp[-3].expr_t);
		(yyval.expr_list_t)->opt_as_alias_ = (yyvsp[-2].opt_as_alias_t);
		(yyval.expr_list_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 5838 "bison_parser.cpp"
    break;

  case 132:
#line 1156 "bison.y"
                           {
		(yyval.expr_list_t) = new ExprList();
		(yyval.expr_list_t)->case_idx_ = CASE1;
		(yyval.expr_list_t)->expr_ = (yyvsp[-1].expr_t);
		(yyval.expr_list_t)->opt_as_alias_ = (yyvsp[0].opt_as_alias_t);
		
	}
#line 5850 "bison_parser.cpp"
    break;

  case 133:
#line 1166 "bison.y"
                           { (yyval.opt_limit_clause_t) = (yyvsp[0].opt_limit_clause_t); }
#line 5856 "bison_parser.cpp"
    break;

  case 134:
#line 1167 "bison.y"
                      {
		(yyval.opt_limit_clause_t) = new OptLimitClause();
		(yyval.opt_limit_clause_t)->case_idx_ = CASE0;
		(yyval.opt_limit_clause_t)->limit_clause_ = (yyvsp[0].limit_clause_t);
		
	}
#line 5867 "bison_parser.cpp"
    break;

  case 135:
#line 1173 "bison.y"
          {
		(yyval.opt_limit_clause_t) = new OptLimitClause();
		(yyval.opt_limit_clause_t)->case_idx_ = CASE1;
		
	}
#line 5877 "bison_parser.cpp"
    break;

  case 136:
#line 1181 "bison.y"
                       { (yyval.limit_clause_t) = (yyvsp[0].limit_clause_t); }
#line 5883 "bison_parser.cpp"
    break;

  case 137:
#line 1182 "bison.y"
                    {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE0;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[0].expr_t);
		
	}
#line 5894 "bison_parser.cpp"
    break;

  case 138:
#line 1188 "bison.y"
                                {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE1;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.limit_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 5906 "bison_parser.cpp"
    break;

  case 139:
#line 1195 "bison.y"
                                  {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE2;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.limit_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 5918 "bison_parser.cpp"
    break;

  case 140:
#line 1205 "bison.y"
                              { (yyval.opt_limit_row_count_t) = (yyvsp[0].opt_limit_row_count_t); }
#line 5924 "bison_parser.cpp"
    break;

  case 141:
#line 1206 "bison.y"
                    {
		(yyval.opt_limit_row_count_t) = new OptLimitRowCount();
		(yyval.opt_limit_row_count_t)->case_idx_ = CASE0;
		(yyval.opt_limit_row_count_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5935 "bison_parser.cpp"
    break;

  case 142:
#line 1212 "bison.y"
          {
		(yyval.opt_limit_row_count_t) = new OptLimitRowCount();
		(yyval.opt_limit_row_count_t)->case_idx_ = CASE1;
		
	}
#line 5945 "bison_parser.cpp"
    break;

  case 143:
#line 1220 "bison.y"
                           { (yyval.opt_order_clause_t) = (yyvsp[0].opt_order_clause_t); }
#line 5951 "bison_parser.cpp"
    break;

  case 144:
#line 1221 "bison.y"
                                  {
		(yyval.opt_order_clause_t) = new OptOrderClause();
		(yyval.opt_order_clause_t)->case_idx_ = CASE0;
		(yyval.opt_order_clause_t)->order_item_list_ = (yyvsp[0].order_item_list_t);
		
	}
#line 5962 "bison_parser.cpp"
    break;

  case 145:
#line 1227 "bison.y"
          {
		(yyval.opt_order_clause_t) = new OptOrderClause();
		(yyval.opt_order_clause_t)->case_idx_ = CASE1;
		
	}
#line 5972 "bison_parser.cpp"
    break;

  case 146:
#line 1235 "bison.y"
                          { (yyval.opt_order_nulls_t) = (yyvsp[0].opt_order_nulls_t); }
#line 5978 "bison_parser.cpp"
    break;

  case 147:
#line 1236 "bison.y"
                     {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE0;
		
	}
#line 5988 "bison_parser.cpp"
    break;

  case 148:
#line 1241 "bison.y"
                    {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE1;
		
	}
#line 5998 "bison_parser.cpp"
    break;

  case 149:
#line 1246 "bison.y"
          {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE2;
		
	}
#line 6008 "bison_parser.cpp"
    break;

  case 150:
#line 1254 "bison.y"
                          { (yyval.order_item_list_t) = (yyvsp[0].order_item_list_t); }
#line 6014 "bison_parser.cpp"
    break;

  case 151:
#line 1255 "bison.y"
                    {
		(yyval.order_item_list_t) = new OrderItemList();
		(yyval.order_item_list_t)->case_idx_ = CASE0;
		(yyval.order_item_list_t)->order_item_ = (yyvsp[0].order_item_t);
		
	}
#line 6025 "bison_parser.cpp"
    break;

  case 152:
#line 1261 "bison.y"
                                             {
		(yyval.order_item_list_t) = new OrderItemList();
		(yyval.order_item_list_t)->case_idx_ = CASE1;
		(yyval.order_item_list_t)->order_item_ = (yyvsp[-2].order_item_t);
		(yyval.order_item_list_t)->order_item_list_ = (yyvsp[0].order_item_list_t);
		
	}
#line 6037 "bison_parser.cpp"
    break;

  case 153:
#line 1271 "bison.y"
                     { (yyval.order_item_t) = (yyvsp[0].order_item_t); }
#line 6043 "bison_parser.cpp"
    break;

  case 154:
#line 1272 "bison.y"
                                                 {
		(yyval.order_item_t) = new OrderItem();
		(yyval.order_item_t)->case_idx_ = CASE0;
		(yyval.order_item_t)->expr_ = (yyvsp[-2].expr_t);
		(yyval.order_item_t)->opt_order_behavior_ = (yyvsp[-1].opt_order_behavior_t);
		(yyval.order_item_t)->opt_order_nulls_ = (yyvsp[0].opt_order_nulls_t);
		
	}
#line 6056 "bison_parser.cpp"
    break;

  case 155:
#line 1283 "bison.y"
                             { (yyval.opt_order_behavior_t) = (yyvsp[0].opt_order_behavior_t); }
#line 6062 "bison_parser.cpp"
    break;

  case 156:
#line 1284 "bison.y"
             {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE0;
		
	}
#line 6072 "bison_parser.cpp"
    break;

  case 157:
#line 1289 "bison.y"
              {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE1;
		
	}
#line 6082 "bison_parser.cpp"
    break;

  case 158:
#line 1294 "bison.y"
          {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE2;
		
	}
#line 6092 "bison_parser.cpp"
    break;

  case 159:
#line 1302 "bison.y"
                          { (yyval.opt_with_clause_t) = (yyvsp[0].opt_with_clause_t); }
#line 6098 "bison_parser.cpp"
    break;

  case 160:
#line 1303 "bison.y"
                             {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE0;
		(yyval.opt_with_clause_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 6109 "bison_parser.cpp"
    break;

  case 161:
#line 1309 "bison.y"
                                       {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE1;
		(yyval.opt_with_clause_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 6120 "bison_parser.cpp"
    break;

  case 162:
#line 1315 "bison.y"
          {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE2;
		
	}
#line 6130 "bison_parser.cpp"
    break;

  case 163:
#line 1323 "bison.y"
                         { (yyval.cte_table_list_t) = (yyvsp[0].cte_table_list_t); }
#line 6136 "bison_parser.cpp"
    break;

  case 164:
#line 1324 "bison.y"
                   {
		(yyval.cte_table_list_t) = new CteTableList();
		(yyval.cte_table_list_t)->case_idx_ = CASE0;
		(yyval.cte_table_list_t)->cte_table_ = (yyvsp[0].cte_table_t);
		
	}
#line 6147 "bison_parser.cpp"
    break;

  case 165:
#line 1330 "bison.y"
                                           {
		(yyval.cte_table_list_t) = new CteTableList();
		(yyval.cte_table_list_t)->case_idx_ = CASE1;
		(yyval.cte_table_list_t)->cte_table_ = (yyvsp[-2].cte_table_t);
		(yyval.cte_table_list_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 6159 "bison_parser.cpp"
    break;

  case 166:
#line 1340 "bison.y"
                    { (yyval.cte_table_t) = (yyvsp[0].cte_table_t); }
#line 6165 "bison_parser.cpp"
    break;

  case 167:
#line 1341 "bison.y"
                                                   {
		(yyval.cte_table_t) = new CteTable();
		(yyval.cte_table_t)->case_idx_ = CASE0;
		(yyval.cte_table_t)->cte_table_name_ = (yyvsp[-4].cte_table_name_t);
		(yyval.cte_table_t)->select_stmt_ = (yyvsp[-1].select_stmt_t);
		
	}
#line 6177 "bison_parser.cpp"
    break;

  case 168:
#line 1351 "bison.y"
                         { (yyval.cte_table_name_t) = (yyvsp[0].cte_table_name_t); }
#line 6183 "bison_parser.cpp"
    break;

  case 169:
#line 1352 "bison.y"
                                           {
		(yyval.cte_table_name_t) = new CteTableName();
		(yyval.cte_table_name_t)->case_idx_ = CASE0;
		(yyval.cte_table_name_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.cte_table_name_t)->opt_column_name_list_p_ = (yyvsp[0].opt_column_name_list_p_t);
		
	}
#line 6195 "bison_parser.cpp"
    break;

  case 170:
#line 1362 "bison.y"
                              { (yyval.opt_all_or_distinct_t) = (yyvsp[0].opt_all_or_distinct_t); }
#line 6201 "bison_parser.cpp"
    break;

  case 171:
#line 1363 "bison.y"
             {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE0;
		
	}
#line 6211 "bison_parser.cpp"
    break;

  case 172:
#line 1368 "bison.y"
                  {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE1;
		
	}
#line 6221 "bison_parser.cpp"
    break;

  case 173:
#line 1373 "bison.y"
          {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE2;
		
	}
#line 6231 "bison_parser.cpp"
    break;

  case 174:
#line 1381 "bison.y"
                            { (yyval.create_table_stmt_t) = (yyvsp[0].create_table_stmt_t); }
#line 6237 "bison_parser.cpp"
    break;

  case 175:
#line 1382 "bison.y"
                                                                                                                      {
		(yyval.create_table_stmt_t) = new CreateTableStmt();
		(yyval.create_table_stmt_t)->case_idx_ = CASE0;
		(yyval.create_table_stmt_t)->opt_temp_ = (yyvsp[-7].opt_temp_t);
		(yyval.create_table_stmt_t)->opt_if_not_exist_ = (yyvsp[-5].opt_if_not_exist_t);
		(yyval.create_table_stmt_t)->table_name_ = (yyvsp[-4].table_name_t);
		(yyval.create_table_stmt_t)->opt_table_option_list_ = (yyvsp[-3].opt_table_option_list_t);
		(yyval.create_table_stmt_t)->opt_ignore_or_replace_ = (yyvsp[-2].opt_ignore_or_replace_t);
		(yyval.create_table_stmt_t)->select_stmt_ = (yyvsp[0].select_stmt_t);
		if((yyval.create_table_stmt_t)){
			auto tmp1 = (yyval.create_table_stmt_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)128; 
				}
			}
		}


	}
#line 6265 "bison_parser.cpp"
    break;

  case 176:
#line 1405 "bison.y"
                                                                                                                                       {
		(yyval.create_table_stmt_t) = new CreateTableStmt();
		(yyval.create_table_stmt_t)->case_idx_ = CASE1;
		(yyval.create_table_stmt_t)->opt_temp_ = (yyvsp[-8].opt_temp_t);
		(yyval.create_table_stmt_t)->opt_if_not_exist_ = (yyvsp[-6].opt_if_not_exist_t);
		(yyval.create_table_stmt_t)->table_name_ = (yyvsp[-5].table_name_t);
		(yyval.create_table_stmt_t)->column_def_list_ = (yyvsp[-3].column_def_list_t);
		(yyval.create_table_stmt_t)->opt_table_constraint_list_ = (yyvsp[-2].opt_table_constraint_list_t);
		(yyval.create_table_stmt_t)->opt_table_option_list_ = (yyvsp[0].opt_table_option_list_t);
		if((yyval.create_table_stmt_t)){
			auto tmp1 = (yyval.create_table_stmt_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}

		if((yyval.create_table_stmt_t)){
			auto tmp1 = (yyval.create_table_stmt_t)->column_def_list_; 
			while(tmp1){
				auto tmp2 = tmp1->column_def_; 
				if(tmp2){
					auto tmp3 = tmp2->identifier_; 
					if(tmp3){
						tmp3->data_type_ = kDataColumnName; 
						tmp3->scope_ = 2; 
						tmp3->data_flag_ =(DATAFLAG)1; 
					}
				}
				tmp1 = tmp1->column_def_list_;
			}
		}


	}
#line 6309 "bison_parser.cpp"
    break;

  case 177:
#line 1447 "bison.y"
                            { (yyval.create_index_stmt_t) = (yyvsp[0].create_index_stmt_t); }
#line 6315 "bison_parser.cpp"
    break;

  case 178:
#line 1448 "bison.y"
                                                                                                                                   {
		(yyval.create_index_stmt_t) = new CreateIndexStmt();
		(yyval.create_index_stmt_t)->case_idx_ = CASE0;
		(yyval.create_index_stmt_t)->opt_index_keyword_ = (yyvsp[-9].opt_index_keyword_t);
		(yyval.create_index_stmt_t)->table_name_1_ = (yyvsp[-7].table_name_t);
		(yyval.create_index_stmt_t)->table_name_2_ = (yyvsp[-5].table_name_t);
		(yyval.create_index_stmt_t)->indexed_column_list_ = (yyvsp[-3].indexed_column_list_t);
		(yyval.create_index_stmt_t)->opt_index_option_ = (yyvsp[-1].opt_index_option_t);
		(yyval.create_index_stmt_t)->opt_extra_option_ = (yyvsp[0].opt_extra_option_t);
		if((yyval.create_index_stmt_t)){
			auto tmp1 = (yyval.create_index_stmt_t)->table_name_1_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 2; 
					tmp2->data_flag_ =(DATAFLAG)128; 
				}
			}
		}

		if((yyval.create_index_stmt_t)){
			auto tmp1 = (yyval.create_index_stmt_t)->table_name_2_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)8; 
				}
			}
		}


	}
#line 6355 "bison_parser.cpp"
    break;

  case 179:
#line 1486 "bison.y"
                              { (yyval.create_trigger_stmt_t) = (yyvsp[0].create_trigger_stmt_t); }
#line 6361 "bison_parser.cpp"
    break;

  case 180:
#line 1487 "bison.y"
                                                                                                                {
		(yyval.create_trigger_stmt_t) = new CreateTriggerStmt();
		(yyval.create_trigger_stmt_t)->case_idx_ = CASE0;
		(yyval.create_trigger_stmt_t)->trigger_name_ = (yyvsp[-8].trigger_name_t);
		(yyval.create_trigger_stmt_t)->trigger_action_time_ = (yyvsp[-7].trigger_action_time_t);
		(yyval.create_trigger_stmt_t)->trigger_events_ = (yyvsp[-6].trigger_events_t);
		(yyval.create_trigger_stmt_t)->table_name_ = (yyvsp[-4].table_name_t);
		(yyval.create_trigger_stmt_t)->trigger_body_ = (yyvsp[0].trigger_body_t);
		if((yyval.create_trigger_stmt_t)){
			auto tmp1 = (yyval.create_trigger_stmt_t)->trigger_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTriggerName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}

		if((yyval.create_trigger_stmt_t)){
			auto tmp1 = (yyval.create_trigger_stmt_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)8; 
				}
			}
		}


	}
#line 6400 "bison_parser.cpp"
    break;

  case 181:
#line 1524 "bison.y"
                           { (yyval.create_view_stmt_t) = (yyvsp[0].create_view_stmt_t); }
#line 6406 "bison_parser.cpp"
    break;

  case 182:
#line 1525 "bison.y"
                                                                                                                          {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE0;
		(yyval.create_view_stmt_t)->opt_view_algorithm_ = (yyvsp[-7].opt_view_algorithm_t);
		(yyval.create_view_stmt_t)->opt_sql_security_ = (yyvsp[-6].opt_sql_security_t);
		(yyval.create_view_stmt_t)->view_name_ = (yyvsp[-4].view_name_t);
		(yyval.create_view_stmt_t)->opt_column_name_list_p_ = (yyvsp[-3].opt_column_name_list_p_t);
		(yyval.create_view_stmt_t)->select_stmt_ = (yyvsp[-1].select_stmt_t);
		(yyval.create_view_stmt_t)->opt_check_option_ = (yyvsp[0].opt_check_option_t);
		if((yyval.create_view_stmt_t)){
			auto tmp1 = (yyval.create_view_stmt_t)->view_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 10; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}

		if((yyval.create_view_stmt_t)){
			auto tmp1 = (yyval.create_view_stmt_t)->opt_column_name_list_p_; 
			if(tmp1){
				auto tmp2 = tmp1->column_name_list_; 
				while(tmp2){
					auto tmp3 = tmp2->column_name_; 
					if(tmp3){
						auto tmp4 = tmp3->identifier_; 
						if(tmp4){
							tmp4->data_type_ = kDataColumnName; 
							tmp4->scope_ = 11; 
							tmp4->data_flag_ =(DATAFLAG)1; 
						}
					}
					tmp2 = tmp2->column_name_list_;
				}
			}
		}


	}
#line 6453 "bison_parser.cpp"
    break;

  case 183:
#line 1567 "bison.y"
                                                                                                                                     {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE1;
		(yyval.create_view_stmt_t)->opt_view_algorithm_ = (yyvsp[-7].opt_view_algorithm_t);
		(yyval.create_view_stmt_t)->opt_sql_security_ = (yyvsp[-6].opt_sql_security_t);
		(yyval.create_view_stmt_t)->view_name_ = (yyvsp[-4].view_name_t);
		(yyval.create_view_stmt_t)->opt_column_name_list_p_ = (yyvsp[-3].opt_column_name_list_p_t);
		(yyval.create_view_stmt_t)->select_stmt_ = (yyvsp[-1].select_stmt_t);
		(yyval.create_view_stmt_t)->opt_check_option_ = (yyvsp[0].opt_check_option_t);
		if((yyval.create_view_stmt_t)){
			auto tmp1 = (yyval.create_view_stmt_t)->view_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 10; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}

		if((yyval.create_view_stmt_t)){
			auto tmp1 = (yyval.create_view_stmt_t)->opt_column_name_list_p_; 
			if(tmp1){
				auto tmp2 = tmp1->column_name_list_; 
				while(tmp2){
					auto tmp3 = tmp2->column_name_; 
					if(tmp3){
						auto tmp4 = tmp3->identifier_; 
						if(tmp4){
							tmp4->data_type_ = kDataColumnName; 
							tmp4->scope_ = 11; 
							tmp4->data_flag_ =(DATAFLAG)1; 
						}
					}
					tmp2 = tmp2->column_name_list_;
				}
			}
		}


	}
#line 6500 "bison_parser.cpp"
    break;

  case 184:
#line 1612 "bison.y"
                                { (yyval.opt_table_option_list_t) = (yyvsp[0].opt_table_option_list_t); }
#line 6506 "bison_parser.cpp"
    break;

  case 185:
#line 1613 "bison.y"
                           {
		(yyval.opt_table_option_list_t) = new OptTableOptionList();
		(yyval.opt_table_option_list_t)->case_idx_ = CASE0;
		(yyval.opt_table_option_list_t)->table_option_list_ = (yyvsp[0].table_option_list_t);
		
	}
#line 6517 "bison_parser.cpp"
    break;

  case 186:
#line 1619 "bison.y"
          {
		(yyval.opt_table_option_list_t) = new OptTableOptionList();
		(yyval.opt_table_option_list_t)->case_idx_ = CASE1;
		
	}
#line 6527 "bison_parser.cpp"
    break;

  case 187:
#line 1627 "bison.y"
                            { (yyval.table_option_list_t) = (yyvsp[0].table_option_list_t); }
#line 6533 "bison_parser.cpp"
    break;

  case 188:
#line 1628 "bison.y"
                      {
		(yyval.table_option_list_t) = new TableOptionList();
		(yyval.table_option_list_t)->case_idx_ = CASE0;
		(yyval.table_option_list_t)->table_option_ = (yyvsp[0].table_option_t);
		
	}
#line 6544 "bison_parser.cpp"
    break;

  case 189:
#line 1634 "bison.y"
                                                     {
		(yyval.table_option_list_t) = new TableOptionList();
		(yyval.table_option_list_t)->case_idx_ = CASE1;
		(yyval.table_option_list_t)->table_option_ = (yyvsp[-2].table_option_t);
		(yyval.table_option_list_t)->opt_op_comma_ = (yyvsp[-1].opt_op_comma_t);
		(yyval.table_option_list_t)->table_option_list_ = (yyvsp[0].table_option_list_t);
		
	}
#line 6557 "bison_parser.cpp"
    break;

  case 190:
#line 1645 "bison.y"
                       { (yyval.table_option_t) = (yyvsp[0].table_option_t); }
#line 6563 "bison_parser.cpp"
    break;

  case 191:
#line 1646 "bison.y"
                                       {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE0;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6574 "bison_parser.cpp"
    break;

  case 192:
#line 1652 "bison.y"
                                          {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE1;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6585 "bison_parser.cpp"
    break;

  case 193:
#line 1658 "bison.y"
                                         {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE2;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6596 "bison_parser.cpp"
    break;

  case 194:
#line 1664 "bison.y"
                                         {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE3;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6607 "bison_parser.cpp"
    break;

  case 195:
#line 1670 "bison.y"
                                         {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE4;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6618 "bison_parser.cpp"
    break;

  case 196:
#line 1676 "bison.y"
                                       {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE5;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6629 "bison_parser.cpp"
    break;

  case 197:
#line 1682 "bison.y"
                                            {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE6;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6640 "bison_parser.cpp"
    break;

  case 198:
#line 1688 "bison.y"
                                           {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE7;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6651 "bison_parser.cpp"
    break;

  case 199:
#line 1694 "bison.y"
                                         {
		(yyval.table_option_t) = new TableOption();
		(yyval.table_option_t)->case_idx_ = CASE8;
		(yyval.table_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6662 "bison_parser.cpp"
    break;

  case 200:
#line 1703 "bison.y"
                       { (yyval.opt_op_comma_t) = (yyvsp[0].opt_op_comma_t); }
#line 6668 "bison_parser.cpp"
    break;

  case 201:
#line 1704 "bison.y"
                  {
		(yyval.opt_op_comma_t) = new OptOpComma();
		(yyval.opt_op_comma_t)->case_idx_ = CASE0;
		
	}
#line 6678 "bison_parser.cpp"
    break;

  case 202:
#line 1709 "bison.y"
          {
		(yyval.opt_op_comma_t) = new OptOpComma();
		(yyval.opt_op_comma_t)->case_idx_ = CASE1;
		
	}
#line 6688 "bison_parser.cpp"
    break;

  case 203:
#line 1717 "bison.y"
                                { (yyval.opt_ignore_or_replace_t) = (yyvsp[0].opt_ignore_or_replace_t); }
#line 6694 "bison_parser.cpp"
    break;

  case 204:
#line 1718 "bison.y"
                {
		(yyval.opt_ignore_or_replace_t) = new OptIgnoreOrReplace();
		(yyval.opt_ignore_or_replace_t)->case_idx_ = CASE0;
		
	}
#line 6704 "bison_parser.cpp"
    break;

  case 205:
#line 1723 "bison.y"
                 {
		(yyval.opt_ignore_or_replace_t) = new OptIgnoreOrReplace();
		(yyval.opt_ignore_or_replace_t)->case_idx_ = CASE1;
		
	}
#line 6714 "bison_parser.cpp"
    break;

  case 206:
#line 1728 "bison.y"
          {
		(yyval.opt_ignore_or_replace_t) = new OptIgnoreOrReplace();
		(yyval.opt_ignore_or_replace_t)->case_idx_ = CASE2;
		
	}
#line 6724 "bison_parser.cpp"
    break;

  case 207:
#line 1736 "bison.y"
                             { (yyval.opt_view_algorithm_t) = (yyvsp[0].opt_view_algorithm_t); }
#line 6730 "bison_parser.cpp"
    break;

  case 208:
#line 1737 "bison.y"
                                      {
		(yyval.opt_view_algorithm_t) = new OptViewAlgorithm();
		(yyval.opt_view_algorithm_t)->case_idx_ = CASE0;
		
	}
#line 6740 "bison_parser.cpp"
    break;

  case 209:
#line 1742 "bison.y"
                                  {
		(yyval.opt_view_algorithm_t) = new OptViewAlgorithm();
		(yyval.opt_view_algorithm_t)->case_idx_ = CASE1;
		
	}
#line 6750 "bison_parser.cpp"
    break;

  case 210:
#line 1747 "bison.y"
                                      {
		(yyval.opt_view_algorithm_t) = new OptViewAlgorithm();
		(yyval.opt_view_algorithm_t)->case_idx_ = CASE2;
		
	}
#line 6760 "bison_parser.cpp"
    break;

  case 211:
#line 1752 "bison.y"
          {
		(yyval.opt_view_algorithm_t) = new OptViewAlgorithm();
		(yyval.opt_view_algorithm_t)->case_idx_ = CASE3;
		
	}
#line 6770 "bison_parser.cpp"
    break;

  case 212:
#line 1760 "bison.y"
                           { (yyval.opt_sql_security_t) = (yyvsp[0].opt_sql_security_t); }
#line 6776 "bison_parser.cpp"
    break;

  case 213:
#line 1761 "bison.y"
                              {
		(yyval.opt_sql_security_t) = new OptSqlSecurity();
		(yyval.opt_sql_security_t)->case_idx_ = CASE0;
		
	}
#line 6786 "bison_parser.cpp"
    break;

  case 214:
#line 1766 "bison.y"
                              {
		(yyval.opt_sql_security_t) = new OptSqlSecurity();
		(yyval.opt_sql_security_t)->case_idx_ = CASE1;
		
	}
#line 6796 "bison_parser.cpp"
    break;

  case 215:
#line 1771 "bison.y"
          {
		(yyval.opt_sql_security_t) = new OptSqlSecurity();
		(yyval.opt_sql_security_t)->case_idx_ = CASE2;
		
	}
#line 6806 "bison_parser.cpp"
    break;

  case 216:
#line 1779 "bison.y"
                           { (yyval.opt_index_option_t) = (yyvsp[0].opt_index_option_t); }
#line 6812 "bison_parser.cpp"
    break;

  case 217:
#line 1780 "bison.y"
                     {
		(yyval.opt_index_option_t) = new OptIndexOption();
		(yyval.opt_index_option_t)->case_idx_ = CASE0;
		
	}
#line 6822 "bison_parser.cpp"
    break;

  case 218:
#line 1785 "bison.y"
                    {
		(yyval.opt_index_option_t) = new OptIndexOption();
		(yyval.opt_index_option_t)->case_idx_ = CASE1;
		
	}
#line 6832 "bison_parser.cpp"
    break;

  case 219:
#line 1790 "bison.y"
          {
		(yyval.opt_index_option_t) = new OptIndexOption();
		(yyval.opt_index_option_t)->case_idx_ = CASE2;
		
	}
#line 6842 "bison_parser.cpp"
    break;

  case 220:
#line 1798 "bison.y"
                           { (yyval.opt_extra_option_t) = (yyvsp[0].opt_extra_option_t); }
#line 6848 "bison_parser.cpp"
    break;

  case 221:
#line 1799 "bison.y"
                                {
		(yyval.opt_extra_option_t) = new OptExtraOption();
		(yyval.opt_extra_option_t)->case_idx_ = CASE0;
		(yyval.opt_extra_option_t)->index_algorithm_option_ = (yyvsp[0].index_algorithm_option_t);
		
	}
#line 6859 "bison_parser.cpp"
    break;

  case 222:
#line 1805 "bison.y"
                     {
		(yyval.opt_extra_option_t) = new OptExtraOption();
		(yyval.opt_extra_option_t)->case_idx_ = CASE1;
		(yyval.opt_extra_option_t)->lock_option_ = (yyvsp[0].lock_option_t);
		
	}
#line 6870 "bison_parser.cpp"
    break;

  case 223:
#line 1811 "bison.y"
          {
		(yyval.opt_extra_option_t) = new OptExtraOption();
		(yyval.opt_extra_option_t)->case_idx_ = CASE2;
		
	}
#line 6880 "bison_parser.cpp"
    break;

  case 224:
#line 1819 "bison.y"
                                 { (yyval.index_algorithm_option_t) = (yyvsp[0].index_algorithm_option_t); }
#line 6886 "bison_parser.cpp"
    break;

  case 225:
#line 1820 "bison.y"
                                        {
		(yyval.index_algorithm_option_t) = new IndexAlgorithmOption();
		(yyval.index_algorithm_option_t)->case_idx_ = CASE0;
		(yyval.index_algorithm_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6897 "bison_parser.cpp"
    break;

  case 226:
#line 1826 "bison.y"
                                        {
		(yyval.index_algorithm_option_t) = new IndexAlgorithmOption();
		(yyval.index_algorithm_option_t)->case_idx_ = CASE1;
		(yyval.index_algorithm_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6908 "bison_parser.cpp"
    break;

  case 227:
#line 1832 "bison.y"
                                     {
		(yyval.index_algorithm_option_t) = new IndexAlgorithmOption();
		(yyval.index_algorithm_option_t)->case_idx_ = CASE2;
		(yyval.index_algorithm_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6919 "bison_parser.cpp"
    break;

  case 228:
#line 1841 "bison.y"
                      { (yyval.lock_option_t) = (yyvsp[0].lock_option_t); }
#line 6925 "bison_parser.cpp"
    break;

  case 229:
#line 1842 "bison.y"
                                   {
		(yyval.lock_option_t) = new LockOption();
		(yyval.lock_option_t)->case_idx_ = CASE0;
		(yyval.lock_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6936 "bison_parser.cpp"
    break;

  case 230:
#line 1848 "bison.y"
                                {
		(yyval.lock_option_t) = new LockOption();
		(yyval.lock_option_t)->case_idx_ = CASE1;
		(yyval.lock_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6947 "bison_parser.cpp"
    break;

  case 231:
#line 1854 "bison.y"
                                  {
		(yyval.lock_option_t) = new LockOption();
		(yyval.lock_option_t)->case_idx_ = CASE2;
		(yyval.lock_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6958 "bison_parser.cpp"
    break;

  case 232:
#line 1860 "bison.y"
                                     {
		(yyval.lock_option_t) = new LockOption();
		(yyval.lock_option_t)->case_idx_ = CASE3;
		(yyval.lock_option_t)->opt_op_equal_ = (yyvsp[-1].opt_op_equal_t);
		
	}
#line 6969 "bison_parser.cpp"
    break;

  case 233:
#line 1869 "bison.y"
                       { (yyval.opt_op_equal_t) = (yyvsp[0].opt_op_equal_t); }
#line 6975 "bison_parser.cpp"
    break;

  case 234:
#line 1870 "bison.y"
                  {
		(yyval.opt_op_equal_t) = new OptOpEqual();
		(yyval.opt_op_equal_t)->case_idx_ = CASE0;
		
	}
#line 6985 "bison_parser.cpp"
    break;

  case 235:
#line 1875 "bison.y"
          {
		(yyval.opt_op_equal_t) = new OptOpEqual();
		(yyval.opt_op_equal_t)->case_idx_ = CASE1;
		
	}
#line 6995 "bison_parser.cpp"
    break;

  case 236:
#line 1883 "bison.y"
                         { (yyval.trigger_events_t) = (yyvsp[0].trigger_events_t); }
#line 7001 "bison_parser.cpp"
    break;

  case 237:
#line 1884 "bison.y"
                {
		(yyval.trigger_events_t) = new TriggerEvents();
		(yyval.trigger_events_t)->case_idx_ = CASE0;
		
	}
#line 7011 "bison_parser.cpp"
    break;

  case 238:
#line 1889 "bison.y"
                {
		(yyval.trigger_events_t) = new TriggerEvents();
		(yyval.trigger_events_t)->case_idx_ = CASE1;
		
	}
#line 7021 "bison_parser.cpp"
    break;

  case 239:
#line 1894 "bison.y"
                {
		(yyval.trigger_events_t) = new TriggerEvents();
		(yyval.trigger_events_t)->case_idx_ = CASE2;
		
	}
#line 7031 "bison_parser.cpp"
    break;

  case 240:
#line 1902 "bison.y"
                       { (yyval.trigger_name_t) = (yyvsp[0].trigger_name_t); }
#line 7037 "bison_parser.cpp"
    break;

  case 241:
#line 1903 "bison.y"
                    {
		(yyval.trigger_name_t) = new TriggerName();
		(yyval.trigger_name_t)->case_idx_ = CASE0;
		(yyval.trigger_name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 7048 "bison_parser.cpp"
    break;

  case 242:
#line 1912 "bison.y"
                              { (yyval.trigger_action_time_t) = (yyvsp[0].trigger_action_time_t); }
#line 7054 "bison_parser.cpp"
    break;

  case 243:
#line 1913 "bison.y"
                {
		(yyval.trigger_action_time_t) = new TriggerActionTime();
		(yyval.trigger_action_time_t)->case_idx_ = CASE0;
		
	}
#line 7064 "bison_parser.cpp"
    break;

  case 244:
#line 1918 "bison.y"
               {
		(yyval.trigger_action_time_t) = new TriggerActionTime();
		(yyval.trigger_action_time_t)->case_idx_ = CASE1;
		
	}
#line 7074 "bison_parser.cpp"
    break;

  case 245:
#line 1926 "bison.y"
                          { (yyval.drop_index_stmt_t) = (yyvsp[0].drop_index_stmt_t); }
#line 7080 "bison_parser.cpp"
    break;

  case 246:
#line 1927 "bison.y"
                                                {
		(yyval.drop_index_stmt_t) = new DropIndexStmt();
		(yyval.drop_index_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_index_stmt_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.drop_index_stmt_t)->opt_extra_option_ = (yyvsp[0].opt_extra_option_t);
		if((yyval.drop_index_stmt_t)){
			auto tmp1 = (yyval.drop_index_stmt_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)2; 
				}
			}
		}


	}
#line 7104 "bison_parser.cpp"
    break;

  case 247:
#line 1949 "bison.y"
                          { (yyval.drop_table_stmt_t) = (yyvsp[0].drop_table_stmt_t); }
#line 7110 "bison_parser.cpp"
    break;

  case 248:
#line 1950 "bison.y"
                                                                             {
		(yyval.drop_table_stmt_t) = new DropTableStmt();
		(yyval.drop_table_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_table_stmt_t)->opt_temp_ = (yyvsp[-4].opt_temp_t);
		(yyval.drop_table_stmt_t)->opt_if_exist_ = (yyvsp[-2].opt_if_exist_t);
		(yyval.drop_table_stmt_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.drop_table_stmt_t)->opt_restrict_or_cascade_ = (yyvsp[0].opt_restrict_or_cascade_t);
		if((yyval.drop_table_stmt_t)){
			auto tmp1 = (yyval.drop_table_stmt_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)2; 
				}
			}
		}


	}
#line 7136 "bison_parser.cpp"
    break;

  case 249:
#line 1974 "bison.y"
                                  { (yyval.opt_restrict_or_cascade_t) = (yyvsp[0].opt_restrict_or_cascade_t); }
#line 7142 "bison_parser.cpp"
    break;

  case 250:
#line 1975 "bison.y"
                  {
		(yyval.opt_restrict_or_cascade_t) = new OptRestrictOrCascade();
		(yyval.opt_restrict_or_cascade_t)->case_idx_ = CASE0;
		
	}
#line 7152 "bison_parser.cpp"
    break;

  case 251:
#line 1980 "bison.y"
                 {
		(yyval.opt_restrict_or_cascade_t) = new OptRestrictOrCascade();
		(yyval.opt_restrict_or_cascade_t)->case_idx_ = CASE1;
		
	}
#line 7162 "bison_parser.cpp"
    break;

  case 252:
#line 1985 "bison.y"
          {
		(yyval.opt_restrict_or_cascade_t) = new OptRestrictOrCascade();
		(yyval.opt_restrict_or_cascade_t)->case_idx_ = CASE2;
		
	}
#line 7172 "bison_parser.cpp"
    break;

  case 253:
#line 1993 "bison.y"
                            { (yyval.drop_trigger_stmt_t) = (yyvsp[0].drop_trigger_stmt_t); }
#line 7178 "bison_parser.cpp"
    break;

  case 254:
#line 1994 "bison.y"
                                                {
		(yyval.drop_trigger_stmt_t) = new DropTriggerStmt();
		(yyval.drop_trigger_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_trigger_stmt_t)->opt_if_exist_ = (yyvsp[-1].opt_if_exist_t);
		(yyval.drop_trigger_stmt_t)->trigger_name_ = (yyvsp[0].trigger_name_t);
		if((yyval.drop_trigger_stmt_t)){
			auto tmp1 = (yyval.drop_trigger_stmt_t)->trigger_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTriggerName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)2; 
				}
			}
		}


	}
#line 7202 "bison_parser.cpp"
    break;

  case 255:
#line 2016 "bison.y"
                         { (yyval.drop_view_stmt_t) = (yyvsp[0].drop_view_stmt_t); }
#line 7208 "bison_parser.cpp"
    break;

  case 256:
#line 2017 "bison.y"
                                                                  {
		(yyval.drop_view_stmt_t) = new DropViewStmt();
		(yyval.drop_view_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_view_stmt_t)->opt_if_exist_ = (yyvsp[-2].opt_if_exist_t);
		(yyval.drop_view_stmt_t)->view_name_ = (yyvsp[-1].view_name_t);
		(yyval.drop_view_stmt_t)->opt_restrict_or_cascade_ = (yyvsp[0].opt_restrict_or_cascade_t);
		if((yyval.drop_view_stmt_t)){
			auto tmp1 = (yyval.drop_view_stmt_t)->view_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 1; 
					tmp2->data_flag_ =(DATAFLAG)2; 
				}
			}
		}


	}
#line 7233 "bison_parser.cpp"
    break;

  case 257:
#line 2040 "bison.y"
                      { (yyval.insert_stmt_t) = (yyvsp[0].insert_stmt_t); }
#line 7239 "bison_parser.cpp"
    break;

  case 258:
#line 2041 "bison.y"
                                                                                         {
		(yyval.insert_stmt_t) = new InsertStmt();
		(yyval.insert_stmt_t)->case_idx_ = CASE0;
		(yyval.insert_stmt_t)->opt_with_clause_ = (yyvsp[-6].opt_with_clause_t);
		(yyval.insert_stmt_t)->table_name_ = (yyvsp[-3].table_name_t);
		(yyval.insert_stmt_t)->opt_as_alias_ = (yyvsp[-2].opt_as_alias_t);
		(yyval.insert_stmt_t)->insert_rest_ = (yyvsp[-1].insert_rest_t);
		(yyval.insert_stmt_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);
		
	}
#line 7254 "bison_parser.cpp"
    break;

  case 259:
#line 2054 "bison.y"
                      { (yyval.insert_rest_t) = (yyvsp[0].insert_rest_t); }
#line 7260 "bison_parser.cpp"
    break;

  case 260:
#line 2055 "bison.y"
                                                 {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE0;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-1].opt_column_name_list_p_t);
		(yyval.insert_rest_t)->select_no_parens_ = (yyvsp[0].select_no_parens_t);
		
	}
#line 7272 "bison_parser.cpp"
    break;

  case 261:
#line 2062 "bison.y"
                                               {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE1;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		
	}
#line 7283 "bison_parser.cpp"
    break;

  case 262:
#line 2068 "bison.y"
                                                         {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE2;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		(yyval.insert_rest_t)->super_values_list_ = (yyvsp[0].super_values_list_t);
		
	}
#line 7295 "bison_parser.cpp"
    break;

  case 263:
#line 2078 "bison.y"
                            { (yyval.super_values_list_t) = (yyvsp[0].super_values_list_t); }
#line 7301 "bison_parser.cpp"
    break;

  case 264:
#line 2079 "bison.y"
                     {
		(yyval.super_values_list_t) = new SuperValuesList();
		(yyval.super_values_list_t)->case_idx_ = CASE0;
		(yyval.super_values_list_t)->values_list_ = (yyvsp[0].values_list_t);
		
	}
#line 7312 "bison_parser.cpp"
    break;

  case 265:
#line 2085 "bison.y"
                                                {
		(yyval.super_values_list_t) = new SuperValuesList();
		(yyval.super_values_list_t)->case_idx_ = CASE1;
		(yyval.super_values_list_t)->values_list_ = (yyvsp[-2].values_list_t);
		(yyval.super_values_list_t)->super_values_list_ = (yyvsp[0].super_values_list_t);
		
	}
#line 7324 "bison_parser.cpp"
    break;

  case 266:
#line 2095 "bison.y"
                      { (yyval.values_list_t) = (yyvsp[0].values_list_t); }
#line 7330 "bison_parser.cpp"
    break;

  case 267:
#line 2096 "bison.y"
                               {
		(yyval.values_list_t) = new ValuesList();
		(yyval.values_list_t)->case_idx_ = CASE0;
		(yyval.values_list_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 7341 "bison_parser.cpp"
    break;

  case 268:
#line 2105 "bison.y"
                          { (yyval.opt_on_conflict_t) = (yyvsp[0].opt_on_conflict_t); }
#line 7347 "bison_parser.cpp"
    break;

  case 269:
#line 2106 "bison.y"
                                                  {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE0;
		(yyval.opt_on_conflict_t)->opt_conflict_expr_ = (yyvsp[-2].opt_conflict_expr_t);
		
	}
#line 7358 "bison_parser.cpp"
    break;

  case 270:
#line 2112 "bison.y"
                                                                              {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE1;
		(yyval.opt_on_conflict_t)->opt_conflict_expr_ = (yyvsp[-4].opt_conflict_expr_t);
		(yyval.opt_on_conflict_t)->set_clause_list_ = (yyvsp[-1].set_clause_list_t);
		(yyval.opt_on_conflict_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 7371 "bison_parser.cpp"
    break;

  case 271:
#line 2120 "bison.y"
          {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE2;
		
	}
#line 7381 "bison_parser.cpp"
    break;

  case 272:
#line 2128 "bison.y"
                            { (yyval.opt_conflict_expr_t) = (yyvsp[0].opt_conflict_expr_t); }
#line 7387 "bison_parser.cpp"
    break;

  case 273:
#line 2129 "bison.y"
                                                      {
		(yyval.opt_conflict_expr_t) = new OptConflictExpr();
		(yyval.opt_conflict_expr_t)->case_idx_ = CASE0;
		(yyval.opt_conflict_expr_t)->indexed_column_list_ = (yyvsp[-2].indexed_column_list_t);
		(yyval.opt_conflict_expr_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 7399 "bison_parser.cpp"
    break;

  case 274:
#line 2136 "bison.y"
          {
		(yyval.opt_conflict_expr_t) = new OptConflictExpr();
		(yyval.opt_conflict_expr_t)->case_idx_ = CASE1;
		
	}
#line 7409 "bison_parser.cpp"
    break;

  case 275:
#line 2144 "bison.y"
                              { (yyval.indexed_column_list_t) = (yyvsp[0].indexed_column_list_t); }
#line 7415 "bison_parser.cpp"
    break;

  case 276:
#line 2145 "bison.y"
                        {
		(yyval.indexed_column_list_t) = new IndexedColumnList();
		(yyval.indexed_column_list_t)->case_idx_ = CASE0;
		(yyval.indexed_column_list_t)->indexed_column_ = (yyvsp[0].indexed_column_t);
		
	}
#line 7426 "bison_parser.cpp"
    break;

  case 277:
#line 2151 "bison.y"
                                                     {
		(yyval.indexed_column_list_t) = new IndexedColumnList();
		(yyval.indexed_column_list_t)->case_idx_ = CASE1;
		(yyval.indexed_column_list_t)->indexed_column_ = (yyvsp[-2].indexed_column_t);
		(yyval.indexed_column_list_t)->indexed_column_list_ = (yyvsp[0].indexed_column_list_t);
		
	}
#line 7438 "bison_parser.cpp"
    break;

  case 278:
#line 2161 "bison.y"
                         { (yyval.indexed_column_t) = (yyvsp[0].indexed_column_t); }
#line 7444 "bison_parser.cpp"
    break;

  case 279:
#line 2162 "bison.y"
                                 {
		(yyval.indexed_column_t) = new IndexedColumn();
		(yyval.indexed_column_t)->case_idx_ = CASE0;
		(yyval.indexed_column_t)->expr_ = (yyvsp[-1].expr_t);
		(yyval.indexed_column_t)->opt_order_behavior_ = (yyvsp[0].opt_order_behavior_t);
		
	}
#line 7456 "bison_parser.cpp"
    break;

  case 280:
#line 2172 "bison.y"
                      { (yyval.update_stmt_t) = (yyvsp[0].update_stmt_t); }
#line 7462 "bison_parser.cpp"
    break;

  case 281:
#line 2173 "bison.y"
                                                                                                                         {
		(yyval.update_stmt_t) = new UpdateStmt();
		(yyval.update_stmt_t)->case_idx_ = CASE0;
		(yyval.update_stmt_t)->table_name_ = (yyvsp[-6].table_name_t);
		(yyval.update_stmt_t)->opt_as_alias_ = (yyvsp[-5].opt_as_alias_t);
		(yyval.update_stmt_t)->set_clause_list_ = (yyvsp[-3].set_clause_list_t);
		(yyval.update_stmt_t)->opt_where_clause_ = (yyvsp[-2].opt_where_clause_t);
		(yyval.update_stmt_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.update_stmt_t)->opt_limit_row_count_ = (yyvsp[0].opt_limit_row_count_t);
		
	}
#line 7478 "bison_parser.cpp"
    break;

  case 282:
#line 2184 "bison.y"
                                                                                                                  {
		(yyval.update_stmt_t) = new UpdateStmt();
		(yyval.update_stmt_t)->case_idx_ = CASE1;
		(yyval.update_stmt_t)->table_name_ = (yyvsp[-6].table_name_t);
		(yyval.update_stmt_t)->opt_as_alias_ = (yyvsp[-5].opt_as_alias_t);
		(yyval.update_stmt_t)->set_clause_list_ = (yyvsp[-3].set_clause_list_t);
		(yyval.update_stmt_t)->opt_where_clause_ = (yyvsp[-2].opt_where_clause_t);
		(yyval.update_stmt_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.update_stmt_t)->opt_limit_row_count_ = (yyvsp[0].opt_limit_row_count_t);
		
	}
#line 7494 "bison_parser.cpp"
    break;

  case 283:
#line 2198 "bison.y"
                       { (yyval.alter_action_t) = (yyvsp[0].alter_action_t); }
#line 7500 "bison_parser.cpp"
    break;

  case 284:
#line 2199 "bison.y"
                              {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE0;
		(yyval.alter_action_t)->table_name_ = (yyvsp[0].table_name_t);
		if((yyval.alter_action_t)){
			auto tmp1 = (yyval.alter_action_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 2; 
					tmp2->data_flag_ =(DATAFLAG)64; 
				}
			}
		}


	}
#line 7523 "bison_parser.cpp"
    break;

  case 285:
#line 2217 "bison.y"
                                                      {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE1;
		(yyval.alter_action_t)->opt_column_ = (yyvsp[-3].opt_column_t);
		(yyval.alter_action_t)->column_name_1_ = (yyvsp[-2].column_name_t);
		(yyval.alter_action_t)->column_name_2_ = (yyvsp[0].column_name_t);
		if((yyval.alter_action_t)){
			auto tmp1 = (yyval.alter_action_t)->column_name_1_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataColumnName; 
					tmp2->scope_ = 2; 
					tmp2->data_flag_ =(DATAFLAG)8; 
				}
			}
		}

		if((yyval.alter_action_t)){
			auto tmp1 = (yyval.alter_action_t)->column_name_2_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataColumnName; 
					tmp2->scope_ = 3; 
					tmp2->data_flag_ =(DATAFLAG)64; 
				}
			}
		}


	}
#line 7560 "bison_parser.cpp"
    break;

  case 286:
#line 2249 "bison.y"
                                   {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE2;
		(yyval.alter_action_t)->opt_column_ = (yyvsp[-1].opt_column_t);
		(yyval.alter_action_t)->column_def_ = (yyvsp[0].column_def_t);
		if((yyval.alter_action_t)){
			auto tmp1 = (yyval.alter_action_t)->column_def_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataColumnName; 
					tmp2->scope_ = 2; 
					tmp2->data_flag_ =(DATAFLAG)1; 
				}
			}
		}


	}
#line 7584 "bison_parser.cpp"
    break;

  case 287:
#line 2268 "bison.y"
                                     {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE3;
		(yyval.alter_action_t)->opt_column_ = (yyvsp[-1].opt_column_t);
		(yyval.alter_action_t)->column_name_1_ = (yyvsp[0].column_name_t);
		if((yyval.alter_action_t)){
			auto tmp1 = (yyval.alter_action_t)->column_name_1_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataColumnName; 
					tmp2->scope_ = 2; 
					tmp2->data_flag_ =(DATAFLAG)2; 
				}
			}
		}


	}
#line 7608 "bison_parser.cpp"
    break;

  case 288:
#line 2287 "bison.y"
                               {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE4;
		(yyval.alter_action_t)->alter_constant_action_ = (yyvsp[0].alter_constant_action_t);
		
	}
#line 7619 "bison_parser.cpp"
    break;

  case 289:
#line 2296 "bison.y"
                                { (yyval.alter_constant_action_t) = (yyvsp[0].alter_constant_action_t); }
#line 7625 "bison_parser.cpp"
    break;

  case 290:
#line 2297 "bison.y"
                          {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE0;
		
	}
#line 7635 "bison_parser.cpp"
    break;

  case 291:
#line 2302 "bison.y"
               {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE1;
		
	}
#line 7645 "bison_parser.cpp"
    break;

  case 292:
#line 2307 "bison.y"
                      {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE2;
		
	}
#line 7655 "bison_parser.cpp"
    break;

  case 293:
#line 2312 "bison.y"
                     {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE3;
		
	}
#line 7665 "bison_parser.cpp"
    break;

  case 294:
#line 2317 "bison.y"
                     {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE4;
		(yyval.alter_constant_action_t)->lock_option_ = (yyvsp[0].lock_option_t);
		
	}
#line 7676 "bison_parser.cpp"
    break;

  case 295:
#line 2323 "bison.y"
                         {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE5;
		
	}
#line 7686 "bison_parser.cpp"
    break;

  case 296:
#line 2328 "bison.y"
                            {
		(yyval.alter_constant_action_t) = new AlterConstantAction();
		(yyval.alter_constant_action_t)->case_idx_ = CASE6;
		
	}
#line 7696 "bison_parser.cpp"
    break;

  case 297:
#line 2336 "bison.y"
                          { (yyval.column_def_list_t) = (yyvsp[0].column_def_list_t); }
#line 7702 "bison_parser.cpp"
    break;

  case 298:
#line 2337 "bison.y"
                    {
		(yyval.column_def_list_t) = new ColumnDefList();
		(yyval.column_def_list_t)->case_idx_ = CASE0;
		(yyval.column_def_list_t)->column_def_ = (yyvsp[0].column_def_t);
		
	}
#line 7713 "bison_parser.cpp"
    break;

  case 299:
#line 2343 "bison.y"
                                             {
		(yyval.column_def_list_t) = new ColumnDefList();
		(yyval.column_def_list_t)->case_idx_ = CASE1;
		(yyval.column_def_list_t)->column_def_ = (yyvsp[-2].column_def_t);
		(yyval.column_def_list_t)->column_def_list_ = (yyvsp[0].column_def_list_t);
		
	}
#line 7725 "bison_parser.cpp"
    break;

  case 300:
#line 2353 "bison.y"
                     { (yyval.column_def_t) = (yyvsp[0].column_def_t); }
#line 7731 "bison_parser.cpp"
    break;

  case 301:
#line 2354 "bison.y"
                                                         {
		(yyval.column_def_t) = new ColumnDef();
		(yyval.column_def_t)->case_idx_ = CASE0;
		(yyval.column_def_t)->identifier_ = (yyvsp[-2].identifier_t);
		(yyval.column_def_t)->type_name_ = (yyvsp[-1].type_name_t);
		(yyval.column_def_t)->opt_column_constraint_list_ = (yyvsp[0].opt_column_constraint_list_t);
		if((yyval.column_def_t)){
			auto tmp1 = (yyval.column_def_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataColumnName; 
				tmp1->scope_ = 2; 
				tmp1->data_flag_ =(DATAFLAG)1; 
			}
		}


	}
#line 7753 "bison_parser.cpp"
    break;

  case 302:
#line 2374 "bison.y"
                                     { (yyval.opt_column_constraint_list_t) = (yyvsp[0].opt_column_constraint_list_t); }
#line 7759 "bison_parser.cpp"
    break;

  case 303:
#line 2375 "bison.y"
                                                               {
		(yyval.opt_column_constraint_list_t) = new OptColumnConstraintList();
		(yyval.opt_column_constraint_list_t)->case_idx_ = CASE0;
		(yyval.opt_column_constraint_list_t)->column_constraint_list_ = (yyvsp[-2].column_constraint_list_t);
		(yyval.opt_column_constraint_list_t)->opt_check_ = (yyvsp[-1].opt_check_t);
		(yyval.opt_column_constraint_list_t)->opt_reference_clause_ = (yyvsp[0].opt_reference_clause_t);
		
	}
#line 7772 "bison_parser.cpp"
    break;

  case 304:
#line 2383 "bison.y"
          {
		(yyval.opt_column_constraint_list_t) = new OptColumnConstraintList();
		(yyval.opt_column_constraint_list_t)->case_idx_ = CASE1;
		
	}
#line 7782 "bison_parser.cpp"
    break;

  case 305:
#line 2391 "bison.y"
                                 { (yyval.column_constraint_list_t) = (yyvsp[0].column_constraint_list_t); }
#line 7788 "bison_parser.cpp"
    break;

  case 306:
#line 2392 "bison.y"
                           {
		(yyval.column_constraint_list_t) = new ColumnConstraintList();
		(yyval.column_constraint_list_t)->case_idx_ = CASE0;
		(yyval.column_constraint_list_t)->column_constraint_ = (yyvsp[0].column_constraint_t);
		
	}
#line 7799 "bison_parser.cpp"
    break;

  case 307:
#line 2398 "bison.y"
                                                  {
		(yyval.column_constraint_list_t) = new ColumnConstraintList();
		(yyval.column_constraint_list_t)->case_idx_ = CASE1;
		(yyval.column_constraint_list_t)->column_constraint_ = (yyvsp[-1].column_constraint_t);
		(yyval.column_constraint_list_t)->column_constraint_list_ = (yyvsp[0].column_constraint_list_t);
		
	}
#line 7811 "bison_parser.cpp"
    break;

  case 308:
#line 2408 "bison.y"
                            { (yyval.column_constraint_t) = (yyvsp[0].column_constraint_t); }
#line 7817 "bison_parser.cpp"
    break;

  case 309:
#line 2409 "bison.y"
                         {
		(yyval.column_constraint_t) = new ColumnConstraint();
		(yyval.column_constraint_t)->case_idx_ = CASE0;
		(yyval.column_constraint_t)->constraint_type_ = (yyvsp[0].constraint_type_t);
		
	}
#line 7828 "bison_parser.cpp"
    break;

  case 310:
#line 2418 "bison.y"
                               { (yyval.opt_reference_clause_t) = (yyvsp[0].opt_reference_clause_t); }
#line 7834 "bison_parser.cpp"
    break;

  case 311:
#line 2419 "bison.y"
                                          {
		(yyval.opt_reference_clause_t) = new OptReferenceClause();
		(yyval.opt_reference_clause_t)->case_idx_ = CASE0;
		(yyval.opt_reference_clause_t)->opt_foreign_key_ = (yyvsp[-1].opt_foreign_key_t);
		(yyval.opt_reference_clause_t)->reference_clause_ = (yyvsp[0].reference_clause_t);
		
	}
#line 7846 "bison_parser.cpp"
    break;

  case 312:
#line 2426 "bison.y"
          {
		(yyval.opt_reference_clause_t) = new OptReferenceClause();
		(yyval.opt_reference_clause_t)->case_idx_ = CASE1;
		
	}
#line 7856 "bison_parser.cpp"
    break;

  case 313:
#line 2434 "bison.y"
                    { (yyval.opt_check_t) = (yyvsp[0].opt_check_t); }
#line 7862 "bison_parser.cpp"
    break;

  case 314:
#line 2435 "bison.y"
                                             {
		(yyval.opt_check_t) = new OptCheck();
		(yyval.opt_check_t)->case_idx_ = CASE0;
		(yyval.opt_check_t)->expr_ = (yyvsp[-2].expr_t);
		(yyval.opt_check_t)->opt_enforced_ = (yyvsp[0].opt_enforced_t);
		
	}
#line 7874 "bison_parser.cpp"
    break;

  case 315:
#line 2442 "bison.y"
          {
		(yyval.opt_check_t) = new OptCheck();
		(yyval.opt_check_t)->case_idx_ = CASE1;
		
	}
#line 7884 "bison_parser.cpp"
    break;

  case 316:
#line 2450 "bison.y"
                          { (yyval.constraint_type_t) = (yyvsp[0].constraint_type_t); }
#line 7890 "bison_parser.cpp"
    break;

  case 317:
#line 2451 "bison.y"
                     {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE0;
		
	}
#line 7900 "bison_parser.cpp"
    break;

  case 318:
#line 2456 "bison.y"
                  {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE1;
		
	}
#line 7910 "bison_parser.cpp"
    break;

  case 319:
#line 2461 "bison.y"
                {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE2;
		
	}
#line 7920 "bison_parser.cpp"
    break;

  case 320:
#line 2469 "bison.y"
                           { (yyval.reference_clause_t) = (yyvsp[0].reference_clause_t); }
#line 7926 "bison_parser.cpp"
    break;

  case 321:
#line 2470 "bison.y"
                                                                                                            {
		(yyval.reference_clause_t) = new ReferenceClause();
		(yyval.reference_clause_t)->case_idx_ = CASE0;
		(yyval.reference_clause_t)->table_name_ = (yyvsp[-3].table_name_t);
		(yyval.reference_clause_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		(yyval.reference_clause_t)->opt_foreign_key_actions_ = (yyvsp[-1].opt_foreign_key_actions_t);
		(yyval.reference_clause_t)->opt_constraint_attribute_spec_ = (yyvsp[0].opt_constraint_attribute_spec_t);
		if((yyval.reference_clause_t)){
			auto tmp1 = (yyval.reference_clause_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 100; 
					tmp2->data_flag_ =(DATAFLAG)8; 
				}
			}
		}

		if((yyval.reference_clause_t)){
			auto tmp1 = (yyval.reference_clause_t)->opt_column_name_list_p_; 
			if(tmp1){
				auto tmp2 = tmp1->column_name_list_; 
				while(tmp2){
					auto tmp3 = tmp2->column_name_; 
					if(tmp3){
						auto tmp4 = tmp3->identifier_; 
						if(tmp4){
							tmp4->data_type_ = kDataColumnName; 
							tmp4->scope_ = 101; 
							tmp4->data_flag_ =(DATAFLAG)8; 
						}
					}
					tmp2 = tmp2->column_name_list_;
				}
			}
		}


	}
#line 7971 "bison_parser.cpp"
    break;

  case 322:
#line 2513 "bison.y"
                          { (yyval.opt_foreign_key_t) = (yyvsp[0].opt_foreign_key_t); }
#line 7977 "bison_parser.cpp"
    break;

  case 323:
#line 2514 "bison.y"
                     {
		(yyval.opt_foreign_key_t) = new OptForeignKey();
		(yyval.opt_foreign_key_t)->case_idx_ = CASE0;
		
	}
#line 7987 "bison_parser.cpp"
    break;

  case 324:
#line 2519 "bison.y"
          {
		(yyval.opt_foreign_key_t) = new OptForeignKey();
		(yyval.opt_foreign_key_t)->case_idx_ = CASE1;
		
	}
#line 7997 "bison_parser.cpp"
    break;

  case 325:
#line 2527 "bison.y"
                                  { (yyval.opt_foreign_key_actions_t) = (yyvsp[0].opt_foreign_key_actions_t); }
#line 8003 "bison_parser.cpp"
    break;

  case 326:
#line 2528 "bison.y"
                             {
		(yyval.opt_foreign_key_actions_t) = new OptForeignKeyActions();
		(yyval.opt_foreign_key_actions_t)->case_idx_ = CASE0;
		(yyval.opt_foreign_key_actions_t)->foreign_key_actions_ = (yyvsp[0].foreign_key_actions_t);
		
	}
#line 8014 "bison_parser.cpp"
    break;

  case 327:
#line 2534 "bison.y"
          {
		(yyval.opt_foreign_key_actions_t) = new OptForeignKeyActions();
		(yyval.opt_foreign_key_actions_t)->case_idx_ = CASE1;
		
	}
#line 8024 "bison_parser.cpp"
    break;

  case 328:
#line 2542 "bison.y"
                              { (yyval.foreign_key_actions_t) = (yyvsp[0].foreign_key_actions_t); }
#line 8030 "bison_parser.cpp"
    break;

  case 329:
#line 2543 "bison.y"
                    {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE0;
		
	}
#line 8040 "bison_parser.cpp"
    break;

  case 330:
#line 2548 "bison.y"
                       {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE1;
		
	}
#line 8050 "bison_parser.cpp"
    break;

  case 331:
#line 2553 "bison.y"
                      {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE2;
		
	}
#line 8060 "bison_parser.cpp"
    break;

  case 332:
#line 2558 "bison.y"
                               {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE3;
		(yyval.foreign_key_actions_t)->key_actions_ = (yyvsp[0].key_actions_t);
		
	}
#line 8071 "bison_parser.cpp"
    break;

  case 333:
#line 2564 "bison.y"
                               {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE4;
		(yyval.foreign_key_actions_t)->key_actions_ = (yyvsp[0].key_actions_t);
		
	}
#line 8082 "bison_parser.cpp"
    break;

  case 334:
#line 2573 "bison.y"
                      { (yyval.key_actions_t) = (yyvsp[0].key_actions_t); }
#line 8088 "bison_parser.cpp"
    break;

  case 335:
#line 2574 "bison.y"
                  {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE0;
		
	}
#line 8098 "bison_parser.cpp"
    break;

  case 336:
#line 2579 "bison.y"
                     {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE1;
		
	}
#line 8108 "bison_parser.cpp"
    break;

  case 337:
#line 2584 "bison.y"
                 {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE2;
		
	}
#line 8118 "bison_parser.cpp"
    break;

  case 338:
#line 2589 "bison.y"
                  {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE3;
		
	}
#line 8128 "bison_parser.cpp"
    break;

  case 339:
#line 2594 "bison.y"
                   {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE4;
		
	}
#line 8138 "bison_parser.cpp"
    break;

  case 340:
#line 2602 "bison.y"
                                        { (yyval.opt_constraint_attribute_spec_t) = (yyvsp[0].opt_constraint_attribute_spec_t); }
#line 8144 "bison_parser.cpp"
    break;

  case 341:
#line 2603 "bison.y"
                                      {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE0;
		(yyval.opt_constraint_attribute_spec_t)->opt_initial_time_ = (yyvsp[0].opt_initial_time_t);
		
	}
#line 8155 "bison_parser.cpp"
    break;

  case 342:
#line 2609 "bison.y"
                                          {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE1;
		(yyval.opt_constraint_attribute_spec_t)->opt_initial_time_ = (yyvsp[0].opt_initial_time_t);
		
	}
#line 8166 "bison_parser.cpp"
    break;

  case 343:
#line 2615 "bison.y"
          {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE2;
		
	}
#line 8176 "bison_parser.cpp"
    break;

  case 344:
#line 2623 "bison.y"
                           { (yyval.opt_initial_time_t) = (yyvsp[0].opt_initial_time_t); }
#line 8182 "bison_parser.cpp"
    break;

  case 345:
#line 2624 "bison.y"
                            {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE0;
		
	}
#line 8192 "bison_parser.cpp"
    break;

  case 346:
#line 2629 "bison.y"
                             {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE1;
		
	}
#line 8202 "bison_parser.cpp"
    break;

  case 347:
#line 2634 "bison.y"
          {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE2;
		
	}
#line 8212 "bison_parser.cpp"
    break;

  case 348:
#line 2642 "bison.y"
                          { (yyval.constraint_name_t) = (yyvsp[0].constraint_name_t); }
#line 8218 "bison_parser.cpp"
    break;

  case 349:
#line 2643 "bison.y"
                         {
		(yyval.constraint_name_t) = new ConstraintName();
		(yyval.constraint_name_t)->case_idx_ = CASE0;
		(yyval.constraint_name_t)->name_ = (yyvsp[0].name_t);
		
	}
#line 8229 "bison_parser.cpp"
    break;

  case 350:
#line 2652 "bison.y"
                   { (yyval.opt_temp_t) = (yyvsp[0].opt_temp_t); }
#line 8235 "bison_parser.cpp"
    break;

  case 351:
#line 2653 "bison.y"
                   {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE0;
		
	}
#line 8245 "bison_parser.cpp"
    break;

  case 352:
#line 2658 "bison.y"
          {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE1;
		
	}
#line 8255 "bison_parser.cpp"
    break;

  case 353:
#line 2666 "bison.y"
                           { (yyval.opt_check_option_t) = (yyvsp[0].opt_check_option_t); }
#line 8261 "bison_parser.cpp"
    break;

  case 354:
#line 2667 "bison.y"
                           {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE0;
		
	}
#line 8271 "bison_parser.cpp"
    break;

  case 355:
#line 2672 "bison.y"
                                    {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE1;
		
	}
#line 8281 "bison_parser.cpp"
    break;

  case 356:
#line 2677 "bison.y"
                                 {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE2;
		
	}
#line 8291 "bison_parser.cpp"
    break;

  case 357:
#line 2682 "bison.y"
          {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE3;
		
	}
#line 8301 "bison_parser.cpp"
    break;

  case 358:
#line 2690 "bison.y"
                                 { (yyval.opt_column_name_list_p_t) = (yyvsp[0].opt_column_name_list_p_t); }
#line 8307 "bison_parser.cpp"
    break;

  case 359:
#line 2691 "bison.y"
                                      {
		(yyval.opt_column_name_list_p_t) = new OptColumnNameListP();
		(yyval.opt_column_name_list_p_t)->case_idx_ = CASE0;
		(yyval.opt_column_name_list_p_t)->column_name_list_ = (yyvsp[-1].column_name_list_t);
		
	}
#line 8318 "bison_parser.cpp"
    break;

  case 360:
#line 2697 "bison.y"
          {
		(yyval.opt_column_name_list_p_t) = new OptColumnNameListP();
		(yyval.opt_column_name_list_p_t)->case_idx_ = CASE1;
		
	}
#line 8328 "bison_parser.cpp"
    break;

  case 361:
#line 2705 "bison.y"
                          { (yyval.set_clause_list_t) = (yyvsp[0].set_clause_list_t); }
#line 8334 "bison_parser.cpp"
    break;

  case 362:
#line 2706 "bison.y"
                    {
		(yyval.set_clause_list_t) = new SetClauseList();
		(yyval.set_clause_list_t)->case_idx_ = CASE0;
		(yyval.set_clause_list_t)->set_clause_ = (yyvsp[0].set_clause_t);
		
	}
#line 8345 "bison_parser.cpp"
    break;

  case 363:
#line 2712 "bison.y"
                                             {
		(yyval.set_clause_list_t) = new SetClauseList();
		(yyval.set_clause_list_t)->case_idx_ = CASE1;
		(yyval.set_clause_list_t)->set_clause_ = (yyvsp[-2].set_clause_t);
		(yyval.set_clause_list_t)->set_clause_list_ = (yyvsp[0].set_clause_list_t);
		
	}
#line 8357 "bison_parser.cpp"
    break;

  case 364:
#line 2722 "bison.y"
                     { (yyval.set_clause_t) = (yyvsp[0].set_clause_t); }
#line 8363 "bison_parser.cpp"
    break;

  case 365:
#line 2723 "bison.y"
                                   {
		(yyval.set_clause_t) = new SetClause();
		(yyval.set_clause_t)->case_idx_ = CASE0;
		(yyval.set_clause_t)->column_name_ = (yyvsp[-2].column_name_t);
		(yyval.set_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 8375 "bison_parser.cpp"
    break;

  case 366:
#line 2730 "bison.y"
                                                    {
		(yyval.set_clause_t) = new SetClause();
		(yyval.set_clause_t)->case_idx_ = CASE1;
		(yyval.set_clause_t)->column_name_list_ = (yyvsp[-3].column_name_list_t);
		(yyval.set_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 8387 "bison_parser.cpp"
    break;

  case 367:
#line 2740 "bison.y"
                       { (yyval.opt_as_alias_t) = (yyvsp[0].opt_as_alias_t); }
#line 8393 "bison_parser.cpp"
    break;

  case 368:
#line 2741 "bison.y"
                  {
		(yyval.opt_as_alias_t) = new OptAsAlias();
		(yyval.opt_as_alias_t)->case_idx_ = CASE0;
		(yyval.opt_as_alias_t)->as_alias_ = (yyvsp[0].as_alias_t);
		
	}
#line 8404 "bison_parser.cpp"
    break;

  case 369:
#line 2747 "bison.y"
          {
		(yyval.opt_as_alias_t) = new OptAsAlias();
		(yyval.opt_as_alias_t)->case_idx_ = CASE1;
		
	}
#line 8414 "bison_parser.cpp"
    break;

  case 370:
#line 2755 "bison.y"
               { (yyval.expr_t) = (yyvsp[0].expr_t); }
#line 8420 "bison_parser.cpp"
    break;

  case 371:
#line 2756 "bison.y"
                 {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE0;
		(yyval.expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 8431 "bison_parser.cpp"
    break;

  case 372:
#line 2762 "bison.y"
                      {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE1;
		(yyval.expr_t)->between_expr_ = (yyvsp[0].between_expr_t);
		
	}
#line 8442 "bison_parser.cpp"
    break;

  case 373:
#line 2768 "bison.y"
                     {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE2;
		(yyval.expr_t)->exists_expr_ = (yyvsp[0].exists_expr_t);
		
	}
#line 8453 "bison_parser.cpp"
    break;

  case 374:
#line 2774 "bison.y"
                 {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE3;
		(yyval.expr_t)->in_expr_ = (yyvsp[0].in_expr_t);
		
	}
#line 8464 "bison_parser.cpp"
    break;

  case 375:
#line 2780 "bison.y"
                   {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE4;
		(yyval.expr_t)->cast_expr_ = (yyvsp[0].cast_expr_t);
		
	}
#line 8475 "bison_parser.cpp"
    break;

  case 376:
#line 2786 "bison.y"
                    {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE5;
		(yyval.expr_t)->logic_expr_ = (yyvsp[0].logic_expr_t);
		
	}
#line 8486 "bison_parser.cpp"
    break;

  case 377:
#line 2795 "bison.y"
                  { (yyval.operand_t) = (yyvsp[0].operand_t); }
#line 8492 "bison_parser.cpp"
    break;

  case 378:
#line 2796 "bison.y"
                               {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE0;
		(yyval.operand_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 8503 "bison_parser.cpp"
    break;

  case 379:
#line 2802 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE1;
		(yyval.operand_t)->array_index_ = (yyvsp[0].array_index_t);
		
	}
#line 8514 "bison_parser.cpp"
    break;

  case 380:
#line 2808 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE2;
		(yyval.operand_t)->scalar_expr_ = (yyvsp[0].scalar_expr_t);
		
	}
#line 8525 "bison_parser.cpp"
    break;

  case 381:
#line 2814 "bison.y"
                    {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE3;
		(yyval.operand_t)->unary_expr_ = (yyvsp[0].unary_expr_t);
		
	}
#line 8536 "bison_parser.cpp"
    break;

  case 382:
#line 2820 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE4;
		(yyval.operand_t)->binary_expr_ = (yyvsp[0].binary_expr_t);
		
	}
#line 8547 "bison_parser.cpp"
    break;

  case 383:
#line 2826 "bison.y"
                   {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE5;
		(yyval.operand_t)->case_expr_ = (yyvsp[0].case_expr_t);
		
	}
#line 8558 "bison_parser.cpp"
    break;

  case 384:
#line 2832 "bison.y"
                      {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE6;
		(yyval.operand_t)->extract_expr_ = (yyvsp[0].extract_expr_t);
		
	}
#line 8569 "bison_parser.cpp"
    break;

  case 385:
#line 2838 "bison.y"
                    {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE7;
		(yyval.operand_t)->array_expr_ = (yyvsp[0].array_expr_t);
		
	}
#line 8580 "bison_parser.cpp"
    break;

  case 386:
#line 2844 "bison.y"
                       {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE8;
		(yyval.operand_t)->function_expr_ = (yyvsp[0].function_expr_t);
		
	}
#line 8591 "bison_parser.cpp"
    break;

  case 387:
#line 2850 "bison.y"
                                      {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE9;
		(yyval.operand_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 8602 "bison_parser.cpp"
    break;

  case 388:
#line 2859 "bison.y"
                    { (yyval.cast_expr_t) = (yyvsp[0].cast_expr_t); }
#line 8608 "bison_parser.cpp"
    break;

  case 389:
#line 2860 "bison.y"
                                            {
		(yyval.cast_expr_t) = new CastExpr();
		(yyval.cast_expr_t)->case_idx_ = CASE0;
		(yyval.cast_expr_t)->expr_ = (yyvsp[-3].expr_t);
		(yyval.cast_expr_t)->type_name_ = (yyvsp[-1].type_name_t);
		
	}
#line 8620 "bison_parser.cpp"
    break;

  case 390:
#line 2870 "bison.y"
                      { (yyval.scalar_expr_t) = (yyvsp[0].scalar_expr_t); }
#line 8626 "bison_parser.cpp"
    break;

  case 391:
#line 2871 "bison.y"
                     {
		(yyval.scalar_expr_t) = new ScalarExpr();
		(yyval.scalar_expr_t)->case_idx_ = CASE0;
		(yyval.scalar_expr_t)->column_name_ = (yyvsp[0].column_name_t);
		
	}
#line 8637 "bison_parser.cpp"
    break;

  case 392:
#line 2877 "bison.y"
                 {
		(yyval.scalar_expr_t) = new ScalarExpr();
		(yyval.scalar_expr_t)->case_idx_ = CASE1;
		(yyval.scalar_expr_t)->literal_ = (yyvsp[0].literal_t);
		
	}
#line 8648 "bison_parser.cpp"
    break;

  case 393:
#line 2886 "bison.y"
                     { (yyval.unary_expr_t) = (yyvsp[0].unary_expr_t); }
#line 8654 "bison_parser.cpp"
    break;

  case 394:
#line 2887 "bison.y"
                                    {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE0;
		(yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 8665 "bison_parser.cpp"
    break;

  case 395:
#line 2893 "bison.y"
                              {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE1;
		(yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 8676 "bison_parser.cpp"
    break;

  case 396:
#line 2899 "bison.y"
                                    {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE2;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-1].operand_t);
		
	}
#line 8687 "bison_parser.cpp"
    break;

  case 397:
#line 2905 "bison.y"
                         {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE3;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-2].operand_t);
		
	}
#line 8698 "bison_parser.cpp"
    break;

  case 398:
#line 2911 "bison.y"
                             {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE4;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-3].operand_t);
		
	}
#line 8709 "bison_parser.cpp"
    break;

  case 399:
#line 2917 "bison.y"
              {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE5;
		
	}
#line 8719 "bison_parser.cpp"
    break;

  case 400:
#line 2922 "bison.y"
                {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE6;
		
	}
#line 8729 "bison_parser.cpp"
    break;

  case 401:
#line 2930 "bison.y"
                      { (yyval.binary_expr_t) = (yyvsp[0].binary_expr_t); }
#line 8735 "bison_parser.cpp"
    break;

  case 402:
#line 2931 "bison.y"
                   {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE0;
		(yyval.binary_expr_t)->comp_expr_ = (yyvsp[0].comp_expr_t);
		
	}
#line 8746 "bison_parser.cpp"
    break;

  case 403:
#line 2937 "bison.y"
                                               {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE1;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.binary_expr_t)->binary_op_ = (yyvsp[-1].binary_op_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 8759 "bison_parser.cpp"
    break;

  case 404:
#line 2945 "bison.y"
                              {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE2;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 8771 "bison_parser.cpp"
    break;

  case 405:
#line 2952 "bison.y"
                                  {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE3;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-3].operand_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 8783 "bison_parser.cpp"
    break;

  case 406:
#line 2962 "bison.y"
                     { (yyval.logic_expr_t) = (yyvsp[0].logic_expr_t); }
#line 8789 "bison_parser.cpp"
    break;

  case 407:
#line 2963 "bison.y"
                       {
		(yyval.logic_expr_t) = new LogicExpr();
		(yyval.logic_expr_t)->case_idx_ = CASE0;
		(yyval.logic_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.logic_expr_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 8801 "bison_parser.cpp"
    break;

  case 408:
#line 2970 "bison.y"
                      {
		(yyval.logic_expr_t) = new LogicExpr();
		(yyval.logic_expr_t)->case_idx_ = CASE1;
		(yyval.logic_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.logic_expr_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 8813 "bison_parser.cpp"
    break;

  case 409:
#line 2980 "bison.y"
                  { (yyval.in_expr_t) = (yyvsp[0].in_expr_t); }
#line 8819 "bison_parser.cpp"
    break;

  case 410:
#line 2981 "bison.y"
                                                         {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE0;
		(yyval.in_expr_t)->operand_ = (yyvsp[-5].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.in_expr_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 8832 "bison_parser.cpp"
    break;

  case 411:
#line 2989 "bison.y"
                                                  {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE1;
		(yyval.in_expr_t)->operand_ = (yyvsp[-5].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.in_expr_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 8845 "bison_parser.cpp"
    break;

  case 412:
#line 2997 "bison.y"
                                       {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE2;
		(yyval.in_expr_t)->operand_ = (yyvsp[-3].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-2].opt_not_t);
		(yyval.in_expr_t)->table_name_ = (yyvsp[0].table_name_t);
		
	}
#line 8858 "bison_parser.cpp"
    break;

  case 413:
#line 3008 "bison.y"
                    { (yyval.case_expr_t) = (yyvsp[0].case_expr_t); }
#line 8864 "bison_parser.cpp"
    break;

  case 414:
#line 3009 "bison.y"
                                 {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE0;
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.case_expr_t)->case_list_ = (yyvsp[-1].case_list_t);
		
	}
#line 8876 "bison_parser.cpp"
    break;

  case 415:
#line 3016 "bison.y"
                            {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE1;
		(yyval.case_expr_t)->case_list_ = (yyvsp[-1].case_list_t);
		
	}
#line 8887 "bison_parser.cpp"
    break;

  case 416:
#line 3022 "bison.y"
                                           {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE2;
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-4].expr_t);
		(yyval.case_expr_t)->case_list_ = (yyvsp[-3].case_list_t);
		(yyval.case_expr_t)->expr_2_ = (yyvsp[-1].expr_t);
		
	}
#line 8900 "bison_parser.cpp"
    break;

  case 417:
#line 3030 "bison.y"
                                      {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE3;
		(yyval.case_expr_t)->case_list_ = (yyvsp[-3].case_list_t);
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-1].expr_t);
		
	}
#line 8912 "bison_parser.cpp"
    break;

  case 418:
#line 3040 "bison.y"
                       { (yyval.between_expr_t) = (yyvsp[0].between_expr_t); }
#line 8918 "bison_parser.cpp"
    break;

  case 419:
#line 3041 "bison.y"
                                                          {
		(yyval.between_expr_t) = new BetweenExpr();
		(yyval.between_expr_t)->case_idx_ = CASE0;
		(yyval.between_expr_t)->operand_1_ = (yyvsp[-4].operand_t);
		(yyval.between_expr_t)->operand_2_ = (yyvsp[-2].operand_t);
		(yyval.between_expr_t)->operand_3_ = (yyvsp[0].operand_t);
		
	}
#line 8931 "bison_parser.cpp"
    break;

  case 420:
#line 3049 "bison.y"
                                                          {
		(yyval.between_expr_t) = new BetweenExpr();
		(yyval.between_expr_t)->case_idx_ = CASE1;
		(yyval.between_expr_t)->operand_1_ = (yyvsp[-5].operand_t);
		(yyval.between_expr_t)->operand_2_ = (yyvsp[-2].operand_t);
		(yyval.between_expr_t)->operand_3_ = (yyvsp[0].operand_t);
		
	}
#line 8944 "bison_parser.cpp"
    break;

  case 421:
#line 3060 "bison.y"
                      { (yyval.exists_expr_t) = (yyvsp[0].exists_expr_t); }
#line 8950 "bison_parser.cpp"
    break;

  case 422:
#line 3061 "bison.y"
                                                     {
		(yyval.exists_expr_t) = new ExistsExpr();
		(yyval.exists_expr_t)->case_idx_ = CASE0;
		(yyval.exists_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.exists_expr_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 8962 "bison_parser.cpp"
    break;

  case 423:
#line 3071 "bison.y"
                        { (yyval.function_expr_t) = (yyvsp[0].function_expr_t); }
#line 8968 "bison_parser.cpp"
    break;

  case 424:
#line 3072 "bison.y"
                                                                     {
		(yyval.function_expr_t) = new FunctionExpr();
		(yyval.function_expr_t)->case_idx_ = CASE0;
		(yyval.function_expr_t)->function_name_ = (yyvsp[-4].function_name_t);
		(yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
		(yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
		
	}
#line 8981 "bison_parser.cpp"
    break;

  case 425:
#line 3080 "bison.y"
                                                                                            {
		(yyval.function_expr_t) = new FunctionExpr();
		(yyval.function_expr_t)->case_idx_ = CASE1;
		(yyval.function_expr_t)->function_name_ = (yyvsp[-6].function_name_t);
		(yyval.function_expr_t)->opt_distinct_ = (yyvsp[-4].opt_distinct_t);
		(yyval.function_expr_t)->expr_list_ = (yyvsp[-3].expr_list_t);
		(yyval.function_expr_t)->opt_filter_clause_ = (yyvsp[-1].opt_filter_clause_t);
		(yyval.function_expr_t)->opt_over_clause_ = (yyvsp[0].opt_over_clause_t);
		
	}
#line 8996 "bison_parser.cpp"
    break;

  case 426:
#line 3093 "bison.y"
                       { (yyval.opt_distinct_t) = (yyvsp[0].opt_distinct_t); }
#line 9002 "bison_parser.cpp"
    break;

  case 427:
#line 3094 "bison.y"
                  {
		(yyval.opt_distinct_t) = new OptDistinct();
		(yyval.opt_distinct_t)->case_idx_ = CASE0;
		
	}
#line 9012 "bison_parser.cpp"
    break;

  case 428:
#line 3099 "bison.y"
          {
		(yyval.opt_distinct_t) = new OptDistinct();
		(yyval.opt_distinct_t)->case_idx_ = CASE1;
		
	}
#line 9022 "bison_parser.cpp"
    break;

  case 429:
#line 3107 "bison.y"
                            { (yyval.opt_filter_clause_t) = (yyvsp[0].opt_filter_clause_t); }
#line 9028 "bison_parser.cpp"
    break;

  case 430:
#line 3108 "bison.y"
                                       {
		(yyval.opt_filter_clause_t) = new OptFilterClause();
		(yyval.opt_filter_clause_t)->case_idx_ = CASE0;
		(yyval.opt_filter_clause_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 9039 "bison_parser.cpp"
    break;

  case 431:
#line 3114 "bison.y"
          {
		(yyval.opt_filter_clause_t) = new OptFilterClause();
		(yyval.opt_filter_clause_t)->case_idx_ = CASE1;
		
	}
#line 9049 "bison_parser.cpp"
    break;

  case 432:
#line 3122 "bison.y"
                          { (yyval.opt_over_clause_t) = (yyvsp[0].opt_over_clause_t); }
#line 9055 "bison_parser.cpp"
    break;

  case 433:
#line 3123 "bison.y"
                                 {
		(yyval.opt_over_clause_t) = new OptOverClause();
		(yyval.opt_over_clause_t)->case_idx_ = CASE0;
		(yyval.opt_over_clause_t)->window_ = (yyvsp[-1].window_t);
		
	}
#line 9066 "bison_parser.cpp"
    break;

  case 434:
#line 3129 "bison.y"
                          {
		(yyval.opt_over_clause_t) = new OptOverClause();
		(yyval.opt_over_clause_t)->case_idx_ = CASE1;
		(yyval.opt_over_clause_t)->window_name_ = (yyvsp[0].window_name_t);
		
	}
#line 9077 "bison_parser.cpp"
    break;

  case 435:
#line 3135 "bison.y"
          {
		(yyval.opt_over_clause_t) = new OptOverClause();
		(yyval.opt_over_clause_t)->case_idx_ = CASE2;
		
	}
#line 9087 "bison_parser.cpp"
    break;

  case 436:
#line 3143 "bison.y"
                    { (yyval.case_list_t) = (yyvsp[0].case_list_t); }
#line 9093 "bison_parser.cpp"
    break;

  case 437:
#line 3144 "bison.y"
                     {
		(yyval.case_list_t) = new CaseList();
		(yyval.case_list_t)->case_idx_ = CASE0;
		(yyval.case_list_t)->case_clause_ = (yyvsp[0].case_clause_t);
		
	}
#line 9104 "bison_parser.cpp"
    break;

  case 438:
#line 3150 "bison.y"
                               {
		(yyval.case_list_t) = new CaseList();
		(yyval.case_list_t)->case_idx_ = CASE1;
		(yyval.case_list_t)->case_clause_ = (yyvsp[-1].case_clause_t);
		(yyval.case_list_t)->case_list_ = (yyvsp[0].case_list_t);
		
	}
#line 9116 "bison_parser.cpp"
    break;

  case 439:
#line 3160 "bison.y"
                      { (yyval.case_clause_t) = (yyvsp[0].case_clause_t); }
#line 9122 "bison_parser.cpp"
    break;

  case 440:
#line 3161 "bison.y"
                             {
		(yyval.case_clause_t) = new CaseClause();
		(yyval.case_clause_t)->case_idx_ = CASE0;
		(yyval.case_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.case_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 9134 "bison_parser.cpp"
    break;

  case 441:
#line 3171 "bison.y"
                    { (yyval.comp_expr_t) = (yyvsp[0].comp_expr_t); }
#line 9140 "bison_parser.cpp"
    break;

  case 442:
#line 3172 "bison.y"
                                  {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE0;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9152 "bison_parser.cpp"
    break;

  case 443:
#line 3179 "bison.y"
                                     {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE1;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9164 "bison_parser.cpp"
    break;

  case 444:
#line 3186 "bison.y"
                                        {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE2;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9176 "bison_parser.cpp"
    break;

  case 445:
#line 3193 "bison.y"
                                     {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE3;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9188 "bison_parser.cpp"
    break;

  case 446:
#line 3200 "bison.y"
                                   {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE4;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9200 "bison_parser.cpp"
    break;

  case 447:
#line 3207 "bison.y"
                                      {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE5;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 9212 "bison_parser.cpp"
    break;

  case 448:
#line 3217 "bison.y"
                       { (yyval.extract_expr_t) = (yyvsp[0].extract_expr_t); }
#line 9218 "bison_parser.cpp"
    break;

  case 449:
#line 3218 "bison.y"
                                                      {
		(yyval.extract_expr_t) = new ExtractExpr();
		(yyval.extract_expr_t)->case_idx_ = CASE0;
		(yyval.extract_expr_t)->datetime_field_ = (yyvsp[-3].datetime_field_t);
		(yyval.extract_expr_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 9230 "bison_parser.cpp"
    break;

  case 450:
#line 3228 "bison.y"
                         { (yyval.datetime_field_t) = (yyvsp[0].datetime_field_t); }
#line 9236 "bison_parser.cpp"
    break;

  case 451:
#line 3229 "bison.y"
                {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE0;
		
	}
#line 9246 "bison_parser.cpp"
    break;

  case 452:
#line 3234 "bison.y"
                {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE1;
		
	}
#line 9256 "bison_parser.cpp"
    break;

  case 453:
#line 3239 "bison.y"
              {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE2;
		
	}
#line 9266 "bison_parser.cpp"
    break;

  case 454:
#line 3244 "bison.y"
             {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE3;
		
	}
#line 9276 "bison_parser.cpp"
    break;

  case 455:
#line 3249 "bison.y"
               {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE4;
		
	}
#line 9286 "bison_parser.cpp"
    break;

  case 456:
#line 3254 "bison.y"
              {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE5;
		
	}
#line 9296 "bison_parser.cpp"
    break;

  case 457:
#line 3262 "bison.y"
                     { (yyval.array_expr_t) = (yyvsp[0].array_expr_t); }
#line 9302 "bison_parser.cpp"
    break;

  case 458:
#line 3263 "bison.y"
                                                 {
		(yyval.array_expr_t) = new ArrayExpr();
		(yyval.array_expr_t)->case_idx_ = CASE0;
		(yyval.array_expr_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 9313 "bison_parser.cpp"
    break;

  case 459:
#line 3272 "bison.y"
                      { (yyval.array_index_t) = (yyvsp[0].array_index_t); }
#line 9319 "bison_parser.cpp"
    break;

  case 460:
#line 3273 "bison.y"
                                                     {
		(yyval.array_index_t) = new ArrayIndex();
		(yyval.array_index_t)->case_idx_ = CASE0;
		(yyval.array_index_t)->operand_ = (yyvsp[-3].operand_t);
		(yyval.array_index_t)->int_literal_ = (yyvsp[-1].int_literal_t);
		
	}
#line 9331 "bison_parser.cpp"
    break;

  case 461:
#line 3283 "bison.y"
                  { (yyval.literal_t) = (yyvsp[0].literal_t); }
#line 9337 "bison_parser.cpp"
    break;

  case 462:
#line 3284 "bison.y"
                        {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE0;
		(yyval.literal_t)->string_literal_ = (yyvsp[0].string_literal_t);
		
	}
#line 9348 "bison_parser.cpp"
    break;

  case 463:
#line 3290 "bison.y"
                      {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE1;
		(yyval.literal_t)->bool_literal_ = (yyvsp[0].bool_literal_t);
		
	}
#line 9359 "bison_parser.cpp"
    break;

  case 464:
#line 3296 "bison.y"
                     {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE2;
		(yyval.literal_t)->num_literal_ = (yyvsp[0].num_literal_t);
		
	}
#line 9370 "bison_parser.cpp"
    break;

  case 465:
#line 3305 "bison.y"
                         { (yyval.string_literal_t) = (yyvsp[0].string_literal_t); }
#line 9376 "bison_parser.cpp"
    break;

  case 466:
#line 3306 "bison.y"
                       {
		(yyval.string_literal_t) = new StringLiteral();
		(yyval.string_literal_t)->string_val_ = (yyvsp[0].sval);
		free((yyvsp[0].sval));
		
	}
#line 9387 "bison_parser.cpp"
    break;

  case 467:
#line 3315 "bison.y"
                       { (yyval.bool_literal_t) = (yyvsp[0].bool_literal_t); }
#line 9393 "bison_parser.cpp"
    break;

  case 468:
#line 3316 "bison.y"
              {
		(yyval.bool_literal_t) = new BoolLiteral();
		(yyval.bool_literal_t)->case_idx_ = CASE0;
		
	}
#line 9403 "bison_parser.cpp"
    break;

  case 469:
#line 3321 "bison.y"
               {
		(yyval.bool_literal_t) = new BoolLiteral();
		(yyval.bool_literal_t)->case_idx_ = CASE1;
		
	}
#line 9413 "bison_parser.cpp"
    break;

  case 470:
#line 3329 "bison.y"
                      { (yyval.num_literal_t) = (yyvsp[0].num_literal_t); }
#line 9419 "bison_parser.cpp"
    break;

  case 471:
#line 3330 "bison.y"
                     {
		(yyval.num_literal_t) = new NumLiteral();
		(yyval.num_literal_t)->case_idx_ = CASE0;
		(yyval.num_literal_t)->int_literal_ = (yyvsp[0].int_literal_t);
		
	}
#line 9430 "bison_parser.cpp"
    break;

  case 472:
#line 3336 "bison.y"
                       {
		(yyval.num_literal_t) = new NumLiteral();
		(yyval.num_literal_t)->case_idx_ = CASE1;
		(yyval.num_literal_t)->float_literal_ = (yyvsp[0].float_literal_t);
		
	}
#line 9441 "bison_parser.cpp"
    break;

  case 473:
#line 3345 "bison.y"
                      { (yyval.int_literal_t) = (yyvsp[0].int_literal_t); }
#line 9447 "bison_parser.cpp"
    break;

  case 474:
#line 3346 "bison.y"
                    {
		(yyval.int_literal_t) = new IntLiteral();
		(yyval.int_literal_t)->int_val_ = (yyvsp[0].ival);
		
	}
#line 9457 "bison_parser.cpp"
    break;

  case 475:
#line 3354 "bison.y"
                        { (yyval.float_literal_t) = (yyvsp[0].float_literal_t); }
#line 9463 "bison_parser.cpp"
    break;

  case 476:
#line 3355 "bison.y"
                      {
		(yyval.float_literal_t) = new FloatLiteral();
		(yyval.float_literal_t)->float_val_ = (yyvsp[0].fval);
		
	}
#line 9473 "bison_parser.cpp"
    break;

  case 477:
#line 3363 "bison.y"
                     { (yyval.opt_column_t) = (yyvsp[0].opt_column_t); }
#line 9479 "bison_parser.cpp"
    break;

  case 478:
#line 3364 "bison.y"
                {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->case_idx_ = CASE0;
		
	}
#line 9489 "bison_parser.cpp"
    break;

  case 479:
#line 3369 "bison.y"
          {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->case_idx_ = CASE1;
		
	}
#line 9499 "bison_parser.cpp"
    break;

  case 480:
#line 3377 "bison.y"
                       { (yyval.trigger_body_t) = (yyvsp[0].trigger_body_t); }
#line 9505 "bison_parser.cpp"
    break;

  case 481:
#line 3378 "bison.y"
                   {
		(yyval.trigger_body_t) = new TriggerBody();
		(yyval.trigger_body_t)->case_idx_ = CASE0;
		(yyval.trigger_body_t)->drop_stmt_ = (yyvsp[0].drop_stmt_t);
		
	}
#line 9516 "bison_parser.cpp"
    break;

  case 482:
#line 3384 "bison.y"
                     {
		(yyval.trigger_body_t) = new TriggerBody();
		(yyval.trigger_body_t)->case_idx_ = CASE1;
		(yyval.trigger_body_t)->update_stmt_ = (yyvsp[0].update_stmt_t);
		
	}
#line 9527 "bison_parser.cpp"
    break;

  case 483:
#line 3390 "bison.y"
                     {
		(yyval.trigger_body_t) = new TriggerBody();
		(yyval.trigger_body_t)->case_idx_ = CASE2;
		(yyval.trigger_body_t)->insert_stmt_ = (yyvsp[0].insert_stmt_t);
		
	}
#line 9538 "bison_parser.cpp"
    break;

  case 484:
#line 3396 "bison.y"
                    {
		(yyval.trigger_body_t) = new TriggerBody();
		(yyval.trigger_body_t)->case_idx_ = CASE3;
		(yyval.trigger_body_t)->alter_stmt_ = (yyvsp[0].alter_stmt_t);
		
	}
#line 9549 "bison_parser.cpp"
    break;

  case 485:
#line 3405 "bison.y"
                           { (yyval.opt_if_not_exist_t) = (yyvsp[0].opt_if_not_exist_t); }
#line 9555 "bison_parser.cpp"
    break;

  case 486:
#line 3406 "bison.y"
                       {
		(yyval.opt_if_not_exist_t) = new OptIfNotExist();
		(yyval.opt_if_not_exist_t)->case_idx_ = CASE0;
		
	}
#line 9565 "bison_parser.cpp"
    break;

  case 487:
#line 3411 "bison.y"
          {
		(yyval.opt_if_not_exist_t) = new OptIfNotExist();
		(yyval.opt_if_not_exist_t)->case_idx_ = CASE1;
		
	}
#line 9575 "bison_parser.cpp"
    break;

  case 488:
#line 3419 "bison.y"
                       { (yyval.opt_if_exist_t) = (yyvsp[0].opt_if_exist_t); }
#line 9581 "bison_parser.cpp"
    break;

  case 489:
#line 3420 "bison.y"
                   {
		(yyval.opt_if_exist_t) = new OptIfExist();
		(yyval.opt_if_exist_t)->case_idx_ = CASE0;
		
	}
#line 9591 "bison_parser.cpp"
    break;

  case 490:
#line 3425 "bison.y"
          {
		(yyval.opt_if_exist_t) = new OptIfExist();
		(yyval.opt_if_exist_t)->case_idx_ = CASE1;
		
	}
#line 9601 "bison_parser.cpp"
    break;

  case 491:
#line 3433 "bison.y"
                     { (yyval.identifier_t) = (yyvsp[0].identifier_t); }
#line 9607 "bison_parser.cpp"
    break;

  case 492:
#line 3434 "bison.y"
                    {
		(yyval.identifier_t) = new Identifier();
		(yyval.identifier_t)->string_val_ = (yyvsp[0].sval);
		free((yyvsp[0].sval));
		
	}
#line 9618 "bison_parser.cpp"
    break;

  case 493:
#line 3443 "bison.y"
                   { (yyval.as_alias_t) = (yyvsp[0].as_alias_t); }
#line 9624 "bison_parser.cpp"
    break;

  case 494:
#line 3444 "bison.y"
                       {
		(yyval.as_alias_t) = new AsAlias();
		(yyval.as_alias_t)->case_idx_ = CASE0;
		(yyval.as_alias_t)->identifier_ = (yyvsp[0].identifier_t);
		if((yyval.as_alias_t)){
			auto tmp1 = (yyval.as_alias_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataAliasName; 
				tmp1->scope_ = 1; 
				tmp1->data_flag_ =(DATAFLAG)1; 
			}
		}


	}
#line 9644 "bison_parser.cpp"
    break;

  case 495:
#line 3462 "bison.y"
                     { (yyval.table_name_t) = (yyvsp[0].table_name_t); }
#line 9650 "bison_parser.cpp"
    break;

  case 496:
#line 3463 "bison.y"
                    {
		(yyval.table_name_t) = new TableName();
		(yyval.table_name_t)->case_idx_ = CASE0;
		(yyval.table_name_t)->identifier_ = (yyvsp[0].identifier_t);
		if((yyval.table_name_t)){
			auto tmp1 = (yyval.table_name_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataTableName; 
				tmp1->scope_ = 1; 
				tmp1->data_flag_ =(DATAFLAG)8; 
			}
		}


	}
#line 9670 "bison_parser.cpp"
    break;

  case 497:
#line 3481 "bison.y"
                      { (yyval.column_name_t) = (yyvsp[0].column_name_t); }
#line 9676 "bison_parser.cpp"
    break;

  case 498:
#line 3482 "bison.y"
                    {
		(yyval.column_name_t) = new ColumnName();
		(yyval.column_name_t)->case_idx_ = CASE0;
		(yyval.column_name_t)->identifier_ = (yyvsp[0].identifier_t);
		if((yyval.column_name_t)){
			auto tmp1 = (yyval.column_name_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataColumnName; 
				tmp1->scope_ = 2; 
				tmp1->data_flag_ =(DATAFLAG)8; 
			}
		}


	}
#line 9696 "bison_parser.cpp"
    break;

  case 499:
#line 3500 "bison.y"
                            { (yyval.opt_index_keyword_t) = (yyvsp[0].opt_index_keyword_t); }
#line 9702 "bison_parser.cpp"
    break;

  case 500:
#line 3501 "bison.y"
                {
		(yyval.opt_index_keyword_t) = new OptIndexKeyword();
		(yyval.opt_index_keyword_t)->case_idx_ = CASE0;
		
	}
#line 9712 "bison_parser.cpp"
    break;

  case 501:
#line 3506 "bison.y"
                  {
		(yyval.opt_index_keyword_t) = new OptIndexKeyword();
		(yyval.opt_index_keyword_t)->case_idx_ = CASE1;
		
	}
#line 9722 "bison_parser.cpp"
    break;

  case 502:
#line 3511 "bison.y"
                 {
		(yyval.opt_index_keyword_t) = new OptIndexKeyword();
		(yyval.opt_index_keyword_t)->case_idx_ = CASE2;
		
	}
#line 9732 "bison_parser.cpp"
    break;

  case 503:
#line 3516 "bison.y"
          {
		(yyval.opt_index_keyword_t) = new OptIndexKeyword();
		(yyval.opt_index_keyword_t)->case_idx_ = CASE3;
		
	}
#line 9742 "bison_parser.cpp"
    break;

  case 504:
#line 3524 "bison.y"
                    { (yyval.view_name_t) = (yyvsp[0].view_name_t); }
#line 9748 "bison_parser.cpp"
    break;

  case 505:
#line 3525 "bison.y"
                    {
		(yyval.view_name_t) = new ViewName();
		(yyval.view_name_t)->case_idx_ = CASE0;
		(yyval.view_name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 9759 "bison_parser.cpp"
    break;

  case 506:
#line 3534 "bison.y"
                        { (yyval.function_name_t) = (yyvsp[0].function_name_t); }
#line 9765 "bison_parser.cpp"
    break;

  case 507:
#line 3535 "bison.y"
                    {
		(yyval.function_name_t) = new FunctionName();
		(yyval.function_name_t)->case_idx_ = CASE0;
		(yyval.function_name_t)->identifier_ = (yyvsp[0].identifier_t);
		if((yyval.function_name_t)){
			auto tmp1 = (yyval.function_name_t)->identifier_; 
			if(tmp1){
				tmp1->data_type_ = kDataFunctionName; 
				tmp1->scope_ = 1; 
				tmp1->data_flag_ =(DATAFLAG)4; 
			}
		}


	}
#line 9785 "bison_parser.cpp"
    break;

  case 508:
#line 3553 "bison.y"
                    { (yyval.binary_op_t) = (yyvsp[0].binary_op_t); }
#line 9791 "bison_parser.cpp"
    break;

  case 509:
#line 3554 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE0;
		
	}
#line 9801 "bison_parser.cpp"
    break;

  case 510:
#line 3559 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE1;
		
	}
#line 9811 "bison_parser.cpp"
    break;

  case 511:
#line 3564 "bison.y"
                   {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE2;
		
	}
#line 9821 "bison_parser.cpp"
    break;

  case 512:
#line 3569 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE3;
		
	}
#line 9831 "bison_parser.cpp"
    break;

  case 513:
#line 3574 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE4;
		
	}
#line 9841 "bison_parser.cpp"
    break;

  case 514:
#line 3579 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE5;
		
	}
#line 9851 "bison_parser.cpp"
    break;

  case 515:
#line 3587 "bison.y"
                  { (yyval.opt_not_t) = (yyvsp[0].opt_not_t); }
#line 9857 "bison_parser.cpp"
    break;

  case 516:
#line 3588 "bison.y"
             {
		(yyval.opt_not_t) = new OptNot();
		(yyval.opt_not_t)->case_idx_ = CASE0;
		
	}
#line 9867 "bison_parser.cpp"
    break;

  case 517:
#line 3593 "bison.y"
          {
		(yyval.opt_not_t) = new OptNot();
		(yyval.opt_not_t)->case_idx_ = CASE1;
		
	}
#line 9877 "bison_parser.cpp"
    break;

  case 518:
#line 3601 "bison.y"
               { (yyval.name_t) = (yyvsp[0].name_t); }
#line 9883 "bison_parser.cpp"
    break;

  case 519:
#line 3602 "bison.y"
                    {
		(yyval.name_t) = new Name();
		(yyval.name_t)->case_idx_ = CASE0;
		(yyval.name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 9894 "bison_parser.cpp"
    break;

  case 520:
#line 3611 "bison.y"
                    { (yyval.type_name_t) = (yyvsp[0].type_name_t); }
#line 9900 "bison_parser.cpp"
    break;

  case 521:
#line 3612 "bison.y"
                      {
		(yyval.type_name_t) = new TypeName();
		(yyval.type_name_t)->case_idx_ = CASE0;
		(yyval.type_name_t)->numeric_type_ = (yyvsp[0].numeric_type_t);
		
	}
#line 9911 "bison_parser.cpp"
    break;

  case 522:
#line 3618 "bison.y"
                        {
		(yyval.type_name_t) = new TypeName();
		(yyval.type_name_t)->case_idx_ = CASE1;
		(yyval.type_name_t)->character_type_ = (yyvsp[0].character_type_t);
		
	}
#line 9922 "bison_parser.cpp"
    break;

  case 523:
#line 3627 "bison.y"
                         { (yyval.character_type_t) = (yyvsp[0].character_type_t); }
#line 9928 "bison_parser.cpp"
    break;

  case 524:
#line 3628 "bison.y"
                               {
		(yyval.character_type_t) = new CharacterType();
		(yyval.character_type_t)->case_idx_ = CASE0;
		(yyval.character_type_t)->character_with_length_ = (yyvsp[0].character_with_length_t);
		
	}
#line 9939 "bison_parser.cpp"
    break;

  case 525:
#line 3634 "bison.y"
                                  {
		(yyval.character_type_t) = new CharacterType();
		(yyval.character_type_t)->case_idx_ = CASE1;
		(yyval.character_type_t)->character_without_length_ = (yyvsp[0].character_without_length_t);
		
	}
#line 9950 "bison_parser.cpp"
    break;

  case 526:
#line 3643 "bison.y"
                                { (yyval.character_with_length_t) = (yyvsp[0].character_with_length_t); }
#line 9956 "bison_parser.cpp"
    break;

  case 527:
#line 3644 "bison.y"
                                                     {
		(yyval.character_with_length_t) = new CharacterWithLength();
		(yyval.character_with_length_t)->case_idx_ = CASE0;
		(yyval.character_with_length_t)->character_conflicta_ = (yyvsp[-3].character_conflicta_t);
		(yyval.character_with_length_t)->int_literal_ = (yyvsp[-1].int_literal_t);
		
	}
#line 9968 "bison_parser.cpp"
    break;

  case 528:
#line 3654 "bison.y"
                                   { (yyval.character_without_length_t) = (yyvsp[0].character_without_length_t); }
#line 9974 "bison_parser.cpp"
    break;

  case 529:
#line 3655 "bison.y"
                             {
		(yyval.character_without_length_t) = new CharacterWithoutLength();
		(yyval.character_without_length_t)->case_idx_ = CASE0;
		(yyval.character_without_length_t)->character_conflicta_ = (yyvsp[0].character_conflicta_t);
		
	}
#line 9985 "bison_parser.cpp"
    break;

  case 530:
#line 3661 "bison.y"
             {
		(yyval.character_without_length_t) = new CharacterWithoutLength();
		(yyval.character_without_length_t)->case_idx_ = CASE1;
		
	}
#line 9995 "bison_parser.cpp"
    break;

  case 531:
#line 3666 "bison.y"
              {
		(yyval.character_without_length_t) = new CharacterWithoutLength();
		(yyval.character_without_length_t)->case_idx_ = CASE2;
		
	}
#line 10005 "bison_parser.cpp"
    break;

  case 532:
#line 3671 "bison.y"
                {
		(yyval.character_without_length_t) = new CharacterWithoutLength();
		(yyval.character_without_length_t)->case_idx_ = CASE3;
		
	}
#line 10015 "bison_parser.cpp"
    break;

  case 533:
#line 3679 "bison.y"
                              { (yyval.character_conflicta_t) = (yyvsp[0].character_conflicta_t); }
#line 10021 "bison_parser.cpp"
    break;

  case 534:
#line 3680 "bison.y"
                   {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE0;
		
	}
#line 10031 "bison_parser.cpp"
    break;

  case 535:
#line 3685 "bison.y"
              {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE1;
		
	}
#line 10041 "bison_parser.cpp"
    break;

  case 536:
#line 3690 "bison.y"
                 {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE2;
		
	}
#line 10051 "bison_parser.cpp"
    break;

  case 537:
#line 3695 "bison.y"
              {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE3;
		
	}
#line 10061 "bison_parser.cpp"
    break;

  case 538:
#line 3700 "bison.y"
                  {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE4;
		
	}
#line 10071 "bison_parser.cpp"
    break;

  case 539:
#line 3705 "bison.y"
                    {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE5;
		
	}
#line 10081 "bison_parser.cpp"
    break;

  case 540:
#line 3710 "bison.y"
                  {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE6;
		
	}
#line 10091 "bison_parser.cpp"
    break;

  case 541:
#line 3715 "bison.y"
                            {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE7;
		
	}
#line 10101 "bison_parser.cpp"
    break;

  case 542:
#line 3720 "bison.y"
                       {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE8;
		
	}
#line 10111 "bison_parser.cpp"
    break;

  case 543:
#line 3725 "bison.y"
               {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE9;
		
	}
#line 10121 "bison_parser.cpp"
    break;

  case 544:
#line 3733 "bison.y"
                       { (yyval.numeric_type_t) = (yyvsp[0].numeric_type_t); }
#line 10127 "bison_parser.cpp"
    break;

  case 545:
#line 3734 "bison.y"
             {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE0;
		
	}
#line 10137 "bison_parser.cpp"
    break;

  case 546:
#line 3739 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE1;
		
	}
#line 10147 "bison_parser.cpp"
    break;

  case 547:
#line 3744 "bison.y"
                  {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE2;
		
	}
#line 10157 "bison_parser.cpp"
    break;

  case 548:
#line 3749 "bison.y"
                {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE3;
		
	}
#line 10167 "bison_parser.cpp"
    break;

  case 549:
#line 3754 "bison.y"
              {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE4;
		
	}
#line 10177 "bison_parser.cpp"
    break;

  case 550:
#line 3759 "bison.y"
               {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE5;
		
	}
#line 10187 "bison_parser.cpp"
    break;

  case 551:
#line 3764 "bison.y"
               {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE6;
		
	}
#line 10197 "bison_parser.cpp"
    break;

  case 552:
#line 3769 "bison.y"
                {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE7;
		
	}
#line 10207 "bison_parser.cpp"
    break;

  case 553:
#line 3774 "bison.y"
                          {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE8;
		
	}
#line 10217 "bison_parser.cpp"
    break;

  case 554:
#line 3779 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE9;
		
	}
#line 10227 "bison_parser.cpp"
    break;

  case 555:
#line 3784 "bison.y"
             {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE10;
		
	}
#line 10237 "bison_parser.cpp"
    break;

  case 556:
#line 3789 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE11;
		
	}
#line 10247 "bison_parser.cpp"
    break;

  case 557:
#line 3794 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE12;
		
	}
#line 10257 "bison_parser.cpp"
    break;

  case 558:
#line 3802 "bison.y"
                                    { (yyval.opt_table_constraint_list_t) = (yyvsp[0].opt_table_constraint_list_t); }
#line 10263 "bison_parser.cpp"
    break;

  case 559:
#line 3803 "bison.y"
                               {
		(yyval.opt_table_constraint_list_t) = new OptTableConstraintList();
		(yyval.opt_table_constraint_list_t)->case_idx_ = CASE0;
		(yyval.opt_table_constraint_list_t)->table_constraint_list_ = (yyvsp[0].table_constraint_list_t);
		
	}
#line 10274 "bison_parser.cpp"
    break;

  case 560:
#line 3809 "bison.y"
          {
		(yyval.opt_table_constraint_list_t) = new OptTableConstraintList();
		(yyval.opt_table_constraint_list_t)->case_idx_ = CASE1;
		
	}
#line 10284 "bison_parser.cpp"
    break;

  case 561:
#line 3817 "bison.y"
                                { (yyval.table_constraint_list_t) = (yyvsp[0].table_constraint_list_t); }
#line 10290 "bison_parser.cpp"
    break;

  case 562:
#line 3818 "bison.y"
                          {
		(yyval.table_constraint_list_t) = new TableConstraintList();
		(yyval.table_constraint_list_t)->case_idx_ = CASE0;
		(yyval.table_constraint_list_t)->table_constraint_ = (yyvsp[0].table_constraint_t);
		
	}
#line 10301 "bison_parser.cpp"
    break;

  case 563:
#line 3824 "bison.y"
                                                         {
		(yyval.table_constraint_list_t) = new TableConstraintList();
		(yyval.table_constraint_list_t)->case_idx_ = CASE1;
		(yyval.table_constraint_list_t)->table_constraint_ = (yyvsp[-2].table_constraint_t);
		(yyval.table_constraint_list_t)->table_constraint_list_ = (yyvsp[0].table_constraint_list_t);
		
	}
#line 10313 "bison_parser.cpp"
    break;

  case 564:
#line 3834 "bison.y"
                           { (yyval.table_constraint_t) = (yyvsp[0].table_constraint_t); }
#line 10319 "bison_parser.cpp"
    break;

  case 565:
#line 3835 "bison.y"
                                                                     {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE0;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-5].constraint_name_t);
		(yyval.table_constraint_t)->indexed_column_list_ = (yyvsp[-1].indexed_column_list_t);
		
	}
#line 10331 "bison_parser.cpp"
    break;

  case 566:
#line 3842 "bison.y"
                                                                {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE1;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-4].constraint_name_t);
		(yyval.table_constraint_t)->indexed_column_list_ = (yyvsp[-1].indexed_column_list_t);
		
	}
#line 10343 "bison_parser.cpp"
    break;

  case 567:
#line 3849 "bison.y"
                                                             {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE2;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-5].constraint_name_t);
		(yyval.table_constraint_t)->expr_ = (yyvsp[-2].expr_t);
		(yyval.table_constraint_t)->opt_enforced_ = (yyvsp[0].opt_enforced_t);
		
	}
#line 10356 "bison_parser.cpp"
    break;

  case 568:
#line 3857 "bison.y"
                                                                                   {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE3;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-6].constraint_name_t);
		(yyval.table_constraint_t)->column_name_list_ = (yyvsp[-2].column_name_list_t);
		(yyval.table_constraint_t)->reference_clause_ = (yyvsp[0].reference_clause_t);
		if((yyval.table_constraint_t)){
			auto tmp1 = (yyval.table_constraint_t)->column_name_list_; 
			while(tmp1){
				auto tmp2 = tmp1->column_name_; 
				if(tmp2){
					auto tmp3 = tmp2->identifier_; 
					if(tmp3){
						tmp3->data_type_ = kDataColumnName; 
						tmp3->scope_ = 2; 
						tmp3->data_flag_ =(DATAFLAG)8; 
					}
				}
				tmp1 = tmp1->column_name_list_;
			}
		}


	}
#line 10385 "bison_parser.cpp"
    break;

  case 569:
#line 3884 "bison.y"
                       { (yyval.opt_enforced_t) = (yyvsp[0].opt_enforced_t); }
#line 10391 "bison_parser.cpp"
    break;

  case 570:
#line 3885 "bison.y"
                  {
		(yyval.opt_enforced_t) = new OptEnforced();
		(yyval.opt_enforced_t)->case_idx_ = CASE0;
		
	}
#line 10401 "bison_parser.cpp"
    break;

  case 571:
#line 3890 "bison.y"
                      {
		(yyval.opt_enforced_t) = new OptEnforced();
		(yyval.opt_enforced_t)->case_idx_ = CASE1;
		
	}
#line 10411 "bison_parser.cpp"
    break;

  case 572:
#line 3895 "bison.y"
          {
		(yyval.opt_enforced_t) = new OptEnforced();
		(yyval.opt_enforced_t)->case_idx_ = CASE2;
		
	}
#line 10421 "bison_parser.cpp"
    break;


#line 10425 "bison_parser.cpp"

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
#line 3902 "bison.y"

