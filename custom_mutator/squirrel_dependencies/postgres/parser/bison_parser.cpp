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
    SQL_SIMPLE = 259,
    SQL_TEXT = 260,
    SQL_OVER = 261,
    SQL_BETWEEN = 262,
    SQL_OP_SEMI = 263,
    SQL_BIGINT = 264,
    SQL_LIMIT = 265,
    SQL_WITH = 266,
    SQL_ORDER = 267,
    SQL_LAST = 268,
    SQL_UNBOUNDED = 269,
    SQL_PRECEDING = 270,
    SQL_EXCEPT = 271,
    SQL_NUMERIC = 272,
    SQL_OP_LESSTHAN = 273,
    SQL_PROCEDURE = 274,
    SQL_ACTION = 275,
    SQL_FIRST = 276,
    SQL_OP_GREATEREQ = 277,
    SQL_CHECK = 278,
    SQL_FULL = 279,
    SQL_NATURAL = 280,
    SQL_DOUBLE = 281,
    SQL_NATIONAL = 282,
    SQL_OP_ADD = 283,
    SQL_CURRENT = 284,
    SQL_TRIGGER = 285,
    SQL_OP_SUB = 286,
    SQL_FALSE = 287,
    SQL_UNIQUE = 288,
    SQL_WHERE = 289,
    SQL_MINUTE = 290,
    SQL_BEFORE = 291,
    SQL_ON = 292,
    SQL_PARTIAL = 293,
    SQL_OF = 294,
    SQL_AFTER = 295,
    SQL_PRIMARY = 296,
    SQL_MONTH = 297,
    SQL_DEFERRED = 298,
    SQL_OP_DOUBLE_DOLLAR = 299,
    SQL_VARYING = 300,
    SQL_OP_GREATERTHAN = 301,
    SQL_OR = 302,
    SQL_PLPGSQL = 303,
    SQL_DELETE = 304,
    SQL_INDEX = 305,
    SQL_RETURN = 306,
    SQL_OP_MUL = 307,
    SQL_FOREIGN = 308,
    SQL_RESTRICT = 309,
    SQL_FOLLOWING = 310,
    SQL_TIES = 311,
    SQL_DEC = 312,
    SQL_SELECT = 313,
    SQL_BEGIN = 314,
    SQL_LANGUAGE = 315,
    SQL_DISTINCT = 316,
    SQL_TRUE = 317,
    SQL_BY = 318,
    SQL_OP_MOD = 319,
    SQL_VALUES = 320,
    SQL_IS = 321,
    SQL_ROW = 322,
    SQL_FUNCTION = 323,
    SQL_END = 324,
    SQL_RECURSIVE = 325,
    SQL_FOR = 326,
    SQL_UNION = 327,
    SQL_NULLS = 328,
    SQL_UPDATE = 329,
    SQL_ELSE = 330,
    SQL_RANGE = 331,
    SQL_OFFSET = 332,
    SQL_INDEXED = 333,
    SQL_INSTEAD = 334,
    SQL_NCHAR = 335,
    SQL_AND = 336,
    SQL_REINDEX = 337,
    SQL_INITIALLY = 338,
    SQL_YEAR = 339,
    SQL_PRECISION = 340,
    SQL_FILTER = 341,
    SQL_NOT = 342,
    SQL_VIEW = 343,
    SQL_DEFFERRABLE = 344,
    SQL_REAL = 345,
    SQL_THEN = 346,
    SQL_OPTION = 347,
    SQL_DEFAULT = 348,
    SQL_GLOBAL = 349,
    SQL_CROSS = 350,
    SQL_CHAR = 351,
    SQL_REFERENCES = 352,
    SQL_OP_XOR = 353,
    SQL_GROUP = 354,
    SQL_CASE = 355,
    SQL_SET = 356,
    SQL_HOUR = 357,
    SQL_NO = 358,
    SQL_COLUMN = 359,
    SQL_LOCAL = 360,
    SQL_DROP = 361,
    SQL_REPLACE = 362,
    SQL_ASC = 363,
    SQL_OP_COMMA = 364,
    SQL_TABLE = 365,
    SQL_ARRAY = 366,
    SQL_IF = 367,
    SQL_EXTRACT = 368,
    SQL_LEFT = 369,
    SQL_OUTER = 370,
    SQL_DECIMAL = 371,
    SQL_PARTITION = 372,
    SQL_CASCADE = 373,
    SQL_ADD = 374,
    SQL_OTHERS = 375,
    SQL_OP_LESSEQ = 376,
    SQL_MATCH = 377,
    SQL_ALL = 378,
    SQL_ROWS = 379,
    SQL_JOIN = 380,
    SQL_LIKE = 381,
    SQL_INTEGER = 382,
    SQL_OP_RP = 383,
    SQL_INT = 384,
    SQL_BOOLEAN = 385,
    SQL_KEY = 386,
    SQL_EACH = 387,
    SQL_USING = 388,
    SQL_RENAME = 389,
    SQL_DO = 390,
    SQL_FLOAT = 391,
    SQL_OP_LP = 392,
    SQL_CHARACTER = 393,
    SQL_UMINUS = 394,
    SQL_CAST = 395,
    SQL_GROUPS = 396,
    SQL_NULL = 397,
    SQL_SMALLINT = 398,
    SQL_INSERT = 399,
    SQL_TEMPORARY = 400,
    SQL_CONSTRAINT = 401,
    SQL_CREATE = 402,
    SQL_OP_LBRACKET = 403,
    SQL_WHEN = 404,
    SQL_IMMEDIATE = 405,
    SQL_TO = 406,
    SQL_EXCLUDE = 407,
    SQL_DAY = 408,
    SQL_CONFLICT = 409,
    SQL_OP_RBRACKET = 410,
    SQL_EXECUTE = 411,
    SQL_EXISTS = 412,
    SQL_INTO = 413,
    SQL_OP_DIVIDE = 414,
    SQL_CASCADED = 415,
    SQL_ISNULL = 416,
    SQL_AS = 417,
    SQL_INNER = 418,
    SQL_INTERSECT = 419,
    SQL_IN = 420,
    SQL_OP_EQUAL = 421,
    SQL_VARCHAR = 422,
    SQL_ALTER = 423,
    SQL_DESC = 424,
    SQL_FROM = 425,
    SQL_TEMP = 426,
    SQL_UNLOGGED = 427,
    SQL_SECOND = 428,
    SQL_WINDOW = 429,
    SQL_NOTHING = 430,
    SQL_HAVING = 431,
    SQL_INTLITERAL = 432,
    SQL_STRINGLITERAL = 433,
    SQL_FLOATLITERAL = 434,
    SQL_IDENTIFIER = 435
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
	OptFrameExclude *	opt_frame_exclude_t;
	FrameExclude *	frame_exclude_t;
	OptExistWindowName *	opt_exist_window_name_t;
	OptGroupClause *	opt_group_clause_t;
	OptHavingClause *	opt_having_clause_t;
	OptWhereClause *	opt_where_clause_t;
	WhereClause *	where_clause_t;
	FromClause *	from_clause_t;
	TableRef *	table_ref_t;
	OptOnOrUsing *	opt_on_or_using_t;
	OnOrUsing *	on_or_using_t;
	ColumnNameList *	column_name_list_t;
	OptTablePrefix *	opt_table_prefix_t;
	JoinOp *	join_op_t;
	OptJoinType *	opt_join_type_t;
	ExprList *	expr_list_t;
	OptLimitClause *	opt_limit_clause_t;
	LimitClause *	limit_clause_t;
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
	CreateViewStmt *	create_view_stmt_t;
	DropIndexStmt *	drop_index_stmt_t;
	DropTableStmt *	drop_table_stmt_t;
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
	ReindexStmt *	reindex_stmt_t;
	AlterAction *	alter_action_t;
	ColumnDefList *	column_def_list_t;
	ColumnDef *	column_def_t;
	OptColumnConstraintList *	opt_column_constraint_list_t;
	ColumnConstraintList *	column_constraint_list_t;
	ColumnConstraint *	column_constraint_t;
	ConstraintType *	constraint_type_t;
	ForeignClause *	foreign_clause_t;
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
	CaseList *	case_list_t;
	CaseClause *	case_clause_t;
	CompExpr *	comp_expr_t;
	ExtractExpr *	extract_expr_t;
	DatetimeField *	datetime_field_t;
	ArrayIndex *	array_index_t;
	Literal *	literal_t;
	StringLiteral *	string_literal_t;
	BoolLiteral *	bool_literal_t;
	NumLiteral *	num_literal_t;
	IntLiteral *	int_literal_t;
	FloatLiteral *	float_literal_t;
	OptColumn *	opt_column_t;
	OptIfNotExist *	opt_if_not_exist_t;
	OptIfExist *	opt_if_exist_t;
	Identifier *	identifier_t;
	TableName *	table_name_t;
	ColumnName *	column_name_t;
	OptUnique *	opt_unique_t;
	ViewName *	view_name_t;
	BinaryOp *	binary_op_t;
	OptNot *	opt_not_t;
	Name *	name_t;
	TypeName *	type_name_t;
	CharacterType *	character_type_t;
	CharacterWithLength *	character_with_length_t;
	CharacterWithoutLength *	character_without_length_t;
	CharacterConflicta *	character_conflicta_t;
	OptVarying *	opt_varying_t;
	NumericType *	numeric_type_t;
	OptTableConstraintList *	opt_table_constraint_list_t;
	TableConstraintList *	table_constraint_list_t;
	TableConstraint *	table_constraint_t;

#line 473 "bison_parser.cpp"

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
#define YYFINAL  74
/* YYLAST -- Last index in YYTABLE.  */
#define YYLAST   4353

/* YYNTOKENS -- Number of terminals.  */
#define YYNTOKENS  181
/* YYNNTS -- Number of nonterminals.  */
#define YYNNTS  134
/* YYNRULES -- Number of rules.  */
#define YYNRULES  454
/* YYNSTATES -- Number of states.  */
#define YYNSTATES  821

#define YYUNDEFTOK  2
#define YYMAXUTOK   435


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
     175,   176,   177,   178,   179,   180
};

#if FF_DEBUG
  /* YYRLINE[YYN] -- Source line where rule number YYN was defined.  */
static const yytype_int16 yyrline[] =
{
       0,   362,   362,   363,   373,   374,   381,   390,   391,   397,
     403,   409,   415,   421,   427,   436,   437,   443,   449,   458,
     459,   465,   471,   480,   481,   491,   492,   498,   507,   508,
     514,   523,   524,   536,   537,   543,   554,   555,   569,   570,
     575,   580,   588,   589,   595,   603,   604,   613,   614,   620,
     628,   629,   638,   639,   645,   655,   656,   678,   679,   688,
     689,   701,   702,   708,   716,   717,   725,   734,   742,   743,
     748,   753,   761,   762,   768,   776,   777,   783,   791,   792,
     798,   804,   812,   813,   819,   827,   828,   833,   838,   843,
     851,   852,   867,   875,   876,   883,   891,   892,   898,   906,
     907,   913,   921,   922,   931,   932,   941,   942,   950,   958,
     969,   970,   976,   984,   985,   991,  1000,  1001,  1007,  1017,
    1018,  1025,  1033,  1034,  1039,  1044,  1053,  1054,  1059,  1064,
    1069,  1074,  1082,  1083,  1090,  1099,  1100,  1106,  1114,  1115,
    1121,  1128,  1138,  1139,  1145,  1153,  1154,  1159,  1164,  1172,
    1173,  1179,  1189,  1190,  1201,  1202,  1207,  1212,  1220,  1221,
    1227,  1233,  1241,  1242,  1248,  1258,  1259,  1269,  1270,  1280,
    1281,  1286,  1291,  1299,  1300,  1321,  1362,  1363,  1401,  1402,
    1443,  1484,  1525,  1569,  1570,  1592,  1593,  1615,  1616,  1638,
    1639,  1651,  1652,  1659,  1665,  1675,  1676,  1682,  1692,  1693,
    1702,  1703,  1709,  1717,  1725,  1726,  1733,  1741,  1742,  1748,
    1758,  1759,  1769,  1770,  1782,  1783,  1789,  1798,  1799,  1817,
    1849,  1859,  1860,  1866,  1876,  1877,  1897,  1898,  1904,  1912,
    1913,  1919,  1929,  1930,  1939,  1940,  1945,  1950,  1955,  1961,
    1970,  1971,  2014,  2015,  2021,  2029,  2030,  2035,  2040,  2045,
    2051,  2060,  2061,  2066,  2071,  2076,  2081,  2089,  2090,  2096,
    2102,  2110,  2111,  2116,  2121,  2129,  2130,  2139,  2140,  2145,
    2150,  2155,  2160,  2165,  2170,  2175,  2183,  2184,  2189,  2194,
    2199,  2207,  2208,  2214,  2222,  2223,  2229,  2239,  2240,  2247,
    2257,  2258,  2264,  2270,  2276,  2282,  2288,  2297,  2298,  2304,
    2310,  2316,  2322,  2328,  2334,  2340,  2349,  2350,  2360,  2361,
    2367,  2376,  2377,  2383,  2389,  2395,  2401,  2407,  2412,  2420,
    2421,  2427,  2435,  2442,  2452,  2453,  2460,  2470,  2471,  2479,
    2487,  2498,  2499,  2506,  2512,  2520,  2530,  2531,  2539,  2550,
    2551,  2561,  2562,  2568,  2578,  2579,  2589,  2590,  2597,  2604,
    2611,  2618,  2625,  2635,  2636,  2646,  2647,  2652,  2657,  2662,
    2667,  2672,  2680,  2681,  2691,  2692,  2698,  2704,  2713,  2714,
    2723,  2724,  2729,  2737,  2738,  2744,  2753,  2754,  2762,  2763,
    2771,  2772,  2777,  2785,  2786,  2791,  2799,  2800,  2805,  2813,
    2814,  2823,  2824,  2842,  2843,  2861,  2862,  2867,  2875,  2876,
    2885,  2886,  2891,  2896,  2901,  2906,  2914,  2915,  2920,  2928,
    2929,  2938,  2939,  2945,  2954,  2955,  2961,  2970,  2971,  2981,
    2982,  2991,  2992,  2998,  3004,  3009,  3014,  3020,  3026,  3035,
    3036,  3041,  3049,  3050,  3055,  3060,  3065,  3070,  3075,  3080,
    3085,  3090,  3095,  3100,  3108,  3109,  3115,  3123,  3124,  3130,
    3140,  3141,  3148,  3155,  3162
};
#endif

#if FF_DEBUG || YYERROR_VERBOSE || 1
/* YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
   First, the terminals, then, starting at YYNTOKENS, nonterminals.  */
static const char *const yytname[] =
{
  "$end", "error", "$undefined", "OP_NOTEQUAL", "SIMPLE", "TEXT", "OVER",
  "BETWEEN", "OP_SEMI", "BIGINT", "LIMIT", "WITH", "ORDER", "LAST",
  "UNBOUNDED", "PRECEDING", "EXCEPT", "NUMERIC", "OP_LESSTHAN",
  "PROCEDURE", "ACTION", "FIRST", "OP_GREATEREQ", "CHECK", "FULL",
  "NATURAL", "DOUBLE", "NATIONAL", "OP_ADD", "CURRENT", "TRIGGER",
  "OP_SUB", "FALSE", "UNIQUE", "WHERE", "MINUTE", "BEFORE", "ON",
  "PARTIAL", "OF", "AFTER", "PRIMARY", "MONTH", "DEFERRED",
  "OP_DOUBLE_DOLLAR", "VARYING", "OP_GREATERTHAN", "OR", "PLPGSQL",
  "DELETE", "INDEX", "RETURN", "OP_MUL", "FOREIGN", "RESTRICT",
  "FOLLOWING", "TIES", "DEC", "SELECT", "BEGIN", "LANGUAGE", "DISTINCT",
  "TRUE", "BY", "OP_MOD", "VALUES", "IS", "ROW", "FUNCTION", "END",
  "RECURSIVE", "FOR", "UNION", "NULLS", "UPDATE", "ELSE", "RANGE",
  "OFFSET", "INDEXED", "INSTEAD", "NCHAR", "AND", "REINDEX", "INITIALLY",
  "YEAR", "PRECISION", "FILTER", "NOT", "VIEW", "DEFFERRABLE", "REAL",
  "THEN", "OPTION", "DEFAULT", "GLOBAL", "CROSS", "CHAR", "REFERENCES",
  "OP_XOR", "GROUP", "CASE", "SET", "HOUR", "NO", "COLUMN", "LOCAL",
  "DROP", "REPLACE", "ASC", "OP_COMMA", "TABLE", "ARRAY", "IF", "EXTRACT",
  "LEFT", "OUTER", "DECIMAL", "PARTITION", "CASCADE", "ADD", "OTHERS",
  "OP_LESSEQ", "MATCH", "ALL", "ROWS", "JOIN", "LIKE", "INTEGER", "OP_RP",
  "INT", "BOOLEAN", "KEY", "EACH", "USING", "RENAME", "DO", "FLOAT",
  "OP_LP", "CHARACTER", "UMINUS", "CAST", "GROUPS", "NULL", "SMALLINT",
  "INSERT", "TEMPORARY", "CONSTRAINT", "CREATE", "OP_LBRACKET", "WHEN",
  "IMMEDIATE", "TO", "EXCLUDE", "DAY", "CONFLICT", "OP_RBRACKET",
  "EXECUTE", "EXISTS", "INTO", "OP_DIVIDE", "CASCADED", "ISNULL", "AS",
  "INNER", "INTERSECT", "IN", "OP_EQUAL", "VARCHAR", "ALTER", "DESC",
  "FROM", "TEMP", "UNLOGGED", "SECOND", "WINDOW", "NOTHING", "HAVING",
  "INTLITERAL", "STRINGLITERAL", "FLOATLITERAL", "IDENTIFIER", "$accept",
  "program", "stmtlist", "stmt", "create_stmt", "drop_stmt", "alter_stmt",
  "select_stmt", "select_with_parens", "select_no_parens",
  "select_clause_list", "select_clause", "combine_clause",
  "opt_from_clause", "select_target", "opt_window_clause", "window_clause",
  "window_def_list", "window_def", "window_name", "window",
  "opt_partition", "opt_frame_clause", "range_or_rows",
  "frame_bound_start", "frame_bound_end", "frame_bound",
  "opt_frame_exclude", "frame_exclude", "opt_exist_window_name",
  "opt_group_clause", "opt_having_clause", "opt_where_clause",
  "where_clause", "from_clause", "table_ref", "opt_on_or_using",
  "on_or_using", "column_name_list", "opt_table_prefix", "join_op",
  "opt_join_type", "expr_list", "opt_limit_clause", "limit_clause",
  "opt_order_clause", "opt_order_nulls", "order_item_list", "order_item",
  "opt_order_behavior", "opt_with_clause", "cte_table_list", "cte_table",
  "cte_table_name", "opt_all_or_distinct", "create_table_stmt",
  "create_index_stmt", "create_view_stmt", "drop_index_stmt",
  "drop_table_stmt", "drop_view_stmt", "insert_stmt", "insert_rest",
  "super_values_list", "values_list", "opt_on_conflict",
  "opt_conflict_expr", "indexed_column_list", "indexed_column",
  "update_stmt", "reindex_stmt", "alter_action", "column_def_list",
  "column_def", "opt_column_constraint_list", "column_constraint_list",
  "column_constraint", "constraint_type", "foreign_clause",
  "opt_foreign_key_actions", "foreign_key_actions", "key_actions",
  "opt_constraint_attribute_spec", "opt_initial_time", "constraint_name",
  "opt_temp", "opt_check_option", "opt_column_name_list_p",
  "set_clause_list", "set_clause", "expr", "operand", "cast_expr",
  "scalar_expr", "unary_expr", "binary_expr", "logic_expr", "in_expr",
  "case_expr", "between_expr", "exists_expr", "case_list", "case_clause",
  "comp_expr", "extract_expr", "datetime_field", "array_index", "literal",
  "string_literal", "bool_literal", "num_literal", "int_literal",
  "float_literal", "opt_column", "opt_if_not_exist", "opt_if_exist",
  "identifier", "table_name", "column_name", "opt_unique", "view_name",
  "binary_op", "opt_not", "name", "type_name", "character_type",
  "character_with_length", "character_without_length",
  "character_conflicta", "opt_varying", "numeric_type",
  "opt_table_constraint_list", "table_constraint_list", "table_constraint", YY_NULLPTR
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
     435
};
# endif

#define YYPACT_NINF (-745)

#define yypact_value_is_default(Yyn) \
  ((Yyn) == YYPACT_NINF)

#define YYTABLE_NINF (-447)

#define yytable_value_is_error(Yyn) \
  0

  /* YYPACT[STATE-NUM] -- Index in YYTABLE of the portion describing
     STATE-NUM.  */
static const yytype_int16 yypact[] =
{
     584,   584,     3,   377,   733,   593,   505,   -63,    65,  -745,
      60,  -745,  -745,  -745,  -745,  -745,  -745,   365,  -745,  -745,
    -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,    60,
    -745,  -745,  -745,  -745,  -745,  -745,   365,  -745,  -745,  -745,
    -745,  -745,  -745,  -745,  -745,  -745,    10,    10,  -745,  -745,
     272,   -61,  -745,   135,    33,    33,    36,    36,    36,   593,
     153,   276,    20,  2044,  -745,   185,   182,   286,  -745,  -745,
    -745,   666,   479,    33,  -745,  1054,    20,   927,    33,   376,
     618,  1741,  -745,   272,   -61,  -745,   135,  -745,    10,   450,
    2527,    58,  -745,    33,  -745,  -745,    36,   457,    33,    69,
      33,  -745,  -745,    20,  -745,  -745,  -745,  -745,   696,  -745,
    -745,  -745,  -745,   537,    69,    68,    68,    19,  1311,  -745,
    -745,  1741,   927,  -745,  -745,  1100,   534,    33,  1872,   582,
     855,    32,  -745,  -745,  -745,    20,  -745,   652,  -745,    58,
     526,  -745,   556,  -745,  -745,  -745,  -745,    69,  -745,  -745,
    -745,   696,   672,    69,   135,    68,   580,    33,    33,    19,
      25,    91,  -745,  -745,  -745,  1100,   616,  -745,  -745,  -745,
    1292,  1040,   535,   946,   554,  -745,  -745,  -745,  -745,  2024,
    -745,   670,  1429,  -745,  -745,  -745,  -745,  -745,  -745,  -745,
    -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,
    -745,  -745,   587,    55,   769,  -745,  1162,   855,  1171,  -745,
    -745,  -745,  -745,   652,   567,  -745,  -745,   556,  -745,    58,
    -745,  -745,   624,    69,   135,   577,  -745,   591,    92,   712,
    -745,    25,  -745,    71,    33,    86,  -745,  -745,   670,  1599,
    -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,
    -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,   587,
     616,   616,  1769,  1939,  1040,  1171,   408,    -8,   565,   448,
     946,   634,   657,  1171,  2024,    80,  2194,  -745,  1171,  1171,
    1220,   516,   616,   616,   616,   616,  -745,  -745,   616,  -745,
    -745,   -59,    67,   616,   616,     8,  -745,  -745,   616,   616,
     626,   673,    55,    58,   770,   717,   662,   769,   553,   682,
    1162,  -745,   738,  3991,  -745,  -745,  1171,   739,  -745,  -745,
    -745,    69,   135,   680,   652,  -745,    93,   652,    33,  -745,
      71,  -745,  4056,  -745,    86,   700,  2109,   463,   727,   525,
    -745,   565,   678,    24,   496,  -745,  1171,  -745,   448,  -745,
    -745,  -745,  -745,  -745,  -745,   694,  -745,  -745,  -745,   449,
    -745,  -745,    80,  1684,   102,  2194,  1171,  1415,  -745,   793,
    -745,  1220,  -745,  -745,  -745,  -745,  2789,  4156,  3469,  3639,
    3809,   744,  -745,   616,   616,  3979,  2959,     8,   741,  3129,
    2279,   106,   538,  -745,   717,   662,   775,  -745,    55,  1171,
    -745,   682,   553,   753,  -745,   538,   197,   856,  -745,  -745,
     738,  3991,  1162,  2301,  -745,  -745,  1280,  1171,  1171,   135,
     765,   652,   901,    93,    15,   820,  -745,   802,  -745,  4056,
    4056,  -745,  -745,  -745,   865,   -53,  -745,  1488,  -745,  1488,
    -745,  -745,  -745,  -745,  -745,  1488,  -745,  -745,  1658,  -745,
    -745,  -745,   805,  -745,  -745,    86,  1171,  -745,  1171,   864,
    -745,  1171,  4056,  1854,   102,   416,   345,  -745,  -745,  -745,
      30,  1514,  -745,  -745,   525,  1415,   888,   889,   616,  -745,
    4187,  3299,  -745,  -745,   946,  -745,   825,   789,  -745,   525,
    -745,   178,   197,  1220,  -745,   853,  -745,  -745,  -745,  1280,
     330,  -745,   525,   525,   804,   652,   901,   901,   333,  -745,
    -745,   820,    15,   119,   899,   836,  -745,   858,    93,  1234,
    -745,  -745,  -745,  -745,   805,  -745,  -745,  1488,  1488,  1488,
    -745,  -745,  -745,  -745,  1658,   849,  -745,   838,   831,    33,
    -745,  -745,  1721,  -745,  -745,     8,  -745,   525,   924,  -745,
     231,   862,  -745,   345,  -745,   866,  -745,   869,    30,   863,
     351,  1514,  1171,   859,  -745,  -745,  -745,  1220,   889,   126,
    -745,  -745,  2449,   616,   867,   878,  -745,  1171,   178,  1234,
     872,  -745,   853,   881,   197,  -745,  -745,  -745,   652,   901,
    -745,  -745,   919,   992,   993,   899,  -745,  -745,   858,   119,
    -745,  -745,   883,   884,   891,   892,  -745,    29,  -745,  1234,
     896,   916,   691,  -745,  -745,  -745,  -745,  -745,  1721,  -745,
    -745,  1171,  -745,  -745,  2697,  1142,  -745,   898,  -745,  -745,
    -745,  -745,  -745,  -745,  1514,  1514,  -745,  -745,   525,    58,
     871,  -745,  -745,   126,  -745,   920,   870,  -745,  2619,  -745,
    -745,   525,  -745,   900,   -36,  -745,  -745,   901,  -745,  -745,
     939,   944,  -745,  -745,  1171,  1234,   902,   905,    29,  -745,
    -745,   916,   691,   770,  1234,  -745,   844,  4203,  -745,  -745,
    -745,  -745,   909,   871,  1171,  -745,  -745,   920,   870,  -745,
     126,   911,   812,    55,  -745,  -745,  -745,  -745,   857,   910,
    1234,    58,  -745,  -745,  -745,  -745,  4203,   595,   846,  1551,
    -745,  -745,  -745,   525,  -745,   436,   812,  -745,   812,  -745,
    -745,   923,   928,  -745,  -745,   617,   617,  -745,  -745,  -745,
    1551,   968,  1011,  -745,   436,   938,   813,  -745,  -745,  -745,
    -745,    14,   617,  -745,   223,  1053,  -745,  -745,  -745,  -745,
    1011,  1011,   -16,  -745,  -745,   813,  -745,  -745,   813,  1005,
     561,    14,  -745,  -745,  -745,  -745,  -745,  -745,  -745,  -745,
    -745,  -745,  1220,   681,  -745,  -745,   681,  -745,  -745,  -745,
    -745,   736,  -745,   823,  1029,  1029,  1059,  1008,   319,  -745,
     929,  -745,  -745,   929,   995,  -745,  -745,   319,   832,  -745,
    -745,  -745,  1048,  -745,   832,  1015,  -745,  -745,   958,  -745,
    1048,  1030,   319,  -745,  -745,  -745,  -745,  -745,  -745,  -745,
    -745
};

  /* YYDEFACT[STATE-NUM] -- Default reduction number in state STATE-NUM.
     Performed when YYTABLE does not specify something else to do.  Zero
     means the default is an error.  */
static const yytype_int16 yydefact[] =
{
       0,     0,     0,     0,     0,     0,     0,     0,     0,     3,
       0,     8,     9,    13,    10,    27,    26,     0,    16,    17,
      18,    20,    21,    22,    12,    11,    14,     2,     3,     0,
       8,     9,    13,    10,    27,    26,     0,    16,    17,    18,
      20,    21,    22,    12,    11,    14,     0,     0,   390,   159,
     163,     0,   392,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   396,     0,     0,     0,   268,   269,
     274,     0,     0,     0,     1,     0,     0,     0,     0,     0,
       0,     0,   162,   163,     0,   389,     0,   160,     0,     0,
       0,     0,   168,     0,   216,   215,     0,     0,     0,     0,
       0,    28,    31,     0,    30,    29,   267,   395,     0,   272,
     273,   270,   271,     0,     0,     0,     0,     0,     0,     5,
      33,     0,     0,   171,   170,     0,     0,     0,     0,     0,
       0,     0,    41,    39,    40,     0,   164,     0,   281,     0,
       0,   394,   117,   391,   386,   387,   184,     0,   399,   188,
     186,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,    24,     4,   169,     0,     0,   372,   318,   371,
       0,     0,     0,     0,     0,   317,   377,   369,   379,     0,
      46,   134,     0,   295,   300,   301,   302,   296,   294,   303,
     292,   293,   320,   304,   299,   310,   365,   366,   367,   374,
     375,   309,     0,     0,     0,   142,     0,     0,     0,    32,
     136,    38,    35,     0,     0,   116,   389,   117,   282,     0,
     389,   398,     0,     0,     0,     0,   383,     0,     0,     0,
     217,     0,   381,     0,     0,     0,    45,    46,   134,     0,
     295,   300,   301,   302,   296,   294,   303,   292,   293,   320,
     304,   299,   310,   365,   366,   367,   374,   375,   309,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,    43,     0,     0,
       0,     0,     0,     0,     0,     0,   401,   402,     0,   405,
     404,     0,   407,     0,     0,     0,   403,   314,     0,     0,
       0,     0,     0,     0,     0,   285,     0,     0,     0,     0,
       0,   143,   150,     0,   135,   136,     0,   139,    25,   166,
     118,     0,     0,     0,     0,   384,     0,     0,     0,   380,
       0,   220,     0,   218,     0,     0,     0,     0,     0,   290,
     341,     0,     0,     0,     0,   333,     0,   343,     0,   357,
     360,   361,   358,   359,   356,     0,   132,   305,   298,     0,
      42,    43,     0,     0,     0,     0,     0,     0,   100,   326,
     325,     0,   133,   407,   400,   406,     0,     0,     0,     0,
       0,     0,   315,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,   284,   285,     0,     0,   213,     0,     0,
     191,     0,     0,     0,   190,     0,     0,     0,   192,   149,
     150,     0,     0,     0,   155,   156,     0,     0,     0,     0,
       0,     0,     0,     0,     0,   222,   174,     0,   224,     0,
       0,   425,   436,   442,     0,     0,   441,     0,   437,     0,
     440,   434,   433,   443,   438,     0,   435,   424,     0,   413,
     415,   416,   420,   412,   393,     0,     0,   332,     0,     0,
     355,     0,     0,     0,     0,     0,     0,   123,   124,   120,
       0,     0,    99,   100,   103,     0,     0,     0,     0,   316,
       0,     0,   376,   363,     0,   330,     0,     0,   286,   288,
     200,     0,     0,     0,   194,   196,   193,   151,   154,     0,
       0,   153,   140,   141,     0,     0,     0,     0,     0,   179,
     221,   222,     0,     0,     0,     0,   445,   448,     0,     0,
     411,   413,   415,   416,   420,   412,   439,     0,     0,     0,
     430,   428,   423,   422,     0,     0,   237,     0,     0,     0,
     225,   227,     0,   233,   239,     0,   219,   345,     0,   335,
       0,     0,   122,     0,   130,   127,   129,     0,     0,     0,
       0,     0,     0,     0,   107,   111,    93,     0,     0,     0,
      37,    48,     0,     0,     0,     0,   340,     0,     0,     0,
       0,   195,   196,     0,     0,   145,   147,   146,     0,     0,
     180,   276,     0,     0,     0,     0,   444,   445,   448,     0,
     410,   266,     0,     0,     0,     0,   175,     0,   223,     0,
       0,   208,     0,   427,   426,   429,   226,   227,     0,   233,
     239,     0,   235,   236,     0,     0,   231,     0,   334,   354,
     307,   126,   128,   125,     0,     0,   110,   111,   114,     0,
       0,    47,    48,     0,    51,    53,     0,    58,     0,   328,
     329,   289,   204,     0,     0,   199,   197,     0,   181,   277,
       0,     0,   389,   409,     0,     0,     0,     0,     0,   449,
     207,   208,     0,     0,     0,   211,     0,     0,   229,   418,
     108,   109,     0,     0,     0,    94,    52,    53,     0,    58,
       0,     0,     0,     0,   201,   182,   279,   278,     0,     0,
       0,     0,   447,   177,   209,   238,     0,     0,     0,     0,
     243,   115,    96,    97,    54,     0,     0,   205,     0,   453,
     452,     0,     0,   242,   243,     0,     0,   248,   246,   247,
       0,     0,     0,   241,     0,     0,     0,    91,   102,   202,
     451,     0,     0,   255,     0,     0,   254,   250,   249,   257,
       0,     0,     0,   258,    59,     0,    91,    56,     0,     0,
       0,     0,   454,   251,   253,   252,   256,   259,   261,   262,
     263,    61,     0,     0,   240,    62,     0,    69,    70,    71,
      60,     0,    64,     0,     0,     0,     0,     0,     0,    73,
       0,    72,    73,     0,     0,    74,    81,     0,     0,    65,
      79,    80,     0,    82,     0,     0,    89,    88,     0,    83,
       0,     0,     0,    76,    85,    87,    86,    75,    76,    77,
      66
};

  /* YYPGOTO[NTERM-NUM].  */
static const yytype_int16 yypgoto[] =
{
    -745,  1086,   304,   332,   359,   382,   386,   127,    31,   410,
     183,  1013,   959,   819,   930,   528,   529,  -159,   456,   466,
     379,   353,   338,   339,   -29,   307,  -744,    -5,   314,   385,
     646,   439,  -281,  -302,   860,  -262,  -296,   569,  -117,  -354,
     668,   585,  -123,   934,   937,  -121,   638,  -271,   837,  -403,
       5,   512,  1103,  1104,  1024,   387,   464,   491,   494,   509,
     513,   539,   847,  -237,   659,   754,   581,   132,   546,   555,
     568,   999,   -65,  -204,   630,  -424,  -323,  -199,  -485,   461,
     462,  -680,   440,   108,  -377,   246,   -87,   -33,  -290,   874,
     -76,   114,  -148,  -146,  -110,   -86,   136,   164,   -83,   172,
     203,   125,  -210,   -23,    -7,   826,    34,    47,    61,    85,
     165,  -151,   208,  -126,   426,   781,    -2,   606,   -88,  1110,
     -54,   239,  -164,   579,   116,   749,   751,   762,   766,   390,
     774,   683,  -235,  -346
};

  /* YYDEFGOTO[NTERM-NUM].  */
static const yytype_int16 yydefgoto[] =
{
      -1,     8,     9,    10,    11,    12,    13,    14,    15,    16,
      80,    81,   135,   276,   179,   570,   571,   644,   645,   646,
     735,   760,   780,   781,   788,   812,   789,   799,   809,   736,
     477,   685,   367,   368,   277,   463,   564,   565,   140,   364,
     469,   557,   356,   209,   210,   130,   501,   311,   312,   416,
      62,    49,    50,    51,   125,    18,    19,    20,    21,    22,
      23,    24,   308,   494,   495,   404,   580,   610,   611,    25,
      26,   162,   424,   425,   540,   626,   542,   543,   544,   709,
     710,   747,   733,   753,   514,   106,   509,    92,   304,   305,
     181,   182,   183,   184,   185,   186,   187,   188,   189,   190,
     191,   340,   268,   192,   193,   355,   194,   195,   196,   197,
     198,   199,   200,   233,   157,    98,   141,    53,   201,    72,
     149,   299,   202,   601,   448,   449,   450,   451,   452,   531,
     453,   515,   516,   517
};

  /* YYTABLE[YYPACT[STATE-NUM]] -- What to do in state STATE-NUM.  If
     positive, shift that token.  If negative, reduce the rule whose
     number is the opposite.  If YYTABLE_NINF, syntax error.  */
static const yytype_int16 yytable[] =
{
      52,   259,   180,   142,    46,    17,    36,   205,   464,   387,
     498,    46,   393,   363,   256,   761,   512,   240,   300,   241,
     159,    76,   215,   397,   541,   343,   231,   769,   381,   331,
     668,   558,    34,   131,    93,   235,    60,    96,   693,   409,
     792,     2,   237,   527,    85,    52,   748,    73,   132,   620,
     272,   217,    52,    52,   341,   242,   302,   138,   813,   139,
     154,   345,   763,   473,   103,    74,   818,   346,    75,   155,
     147,    52,   330,    47,   383,   300,    52,   258,    77,   243,
      17,   362,   246,   382,   472,   528,    52,   334,  -161,   238,
     101,    85,   231,   221,   423,   266,    52,   148,    52,   224,
     259,    89,   320,    93,   133,   329,   259,    93,   488,   256,
     617,   539,   148,   256,   241,   306,   240,   375,   241,   256,
     599,   225,   240,    36,   241,    52,   428,   643,    33,   232,
     313,   142,   317,   341,   770,   595,    90,   216,   160,   694,
     620,   497,   249,  -446,   388,   220,   259,   335,    97,    34,
     242,   148,   259,   161,   242,    52,    52,   372,   250,   256,
     242,   513,   240,   216,   241,   256,   598,  -121,   240,   322,
     241,   309,   258,   265,   243,   513,   258,   246,   243,   578,
     156,   246,   258,    48,   243,   176,   396,   246,   339,   342,
      48,   323,   303,   384,   238,   232,   134,   359,   492,   251,
     242,   678,   369,   370,   464,  -382,   242,   259,   560,   675,
    -121,   618,   252,    48,   395,   142,  -388,  -121,   103,   511,
     256,   148,   258,   240,   243,   241,   253,   246,   258,   326,
     243,   332,    52,   246,   411,    48,   482,   249,    48,   470,
     339,   249,   234,   484,    34,    33,   454,   249,  -385,    48,
     254,    48,    71,   250,   327,   581,   762,   250,   216,   120,
    -121,   242,   216,   250,   214,   636,    48,   419,   216,   675,
     459,  -382,    91,    48,   401,   103,   774,   597,   278,   239,
     262,   104,    48,   258,   263,   243,    48,   249,   246,   420,
     474,   595,   108,   249,   251,   238,   267,  -283,   251,    48,
     216,   244,   618,   250,   251,    28,    48,   252,   216,   250,
     306,   252,   279,  -206,   216,   579,   764,   252,   212,   148,
     797,   253,   598,   489,   332,   253,    52,   109,   429,   245,
     255,   253,   216,    29,   493,   619,   313,   247,   680,   681,
     318,   502,   503,   586,   251,   254,   553,   656,   249,   254,
     251,   587,   465,   110,   152,   254,   592,   252,   510,   629,
      30,   575,    52,   252,   250,   765,    76,   546,   248,   216,
     583,   253,   669,   257,   336,   263,   466,   253,   239,   119,
     547,    88,   548,    31,   239,   550,   504,    32,    37,    52,
     717,   344,   703,   347,   627,   254,   376,   377,   378,   379,
     244,   254,   380,   718,   105,   251,   244,   385,   386,   343,
     103,    35,   389,   390,   738,    61,   739,   465,   252,   590,
     591,   429,   163,    77,   239,   255,   619,    54,   245,   255,
     239,   111,   253,   702,   245,   255,   247,   734,   593,    78,
     554,   466,   247,   612,   640,   259,   244,   -84,   -92,   348,
      29,   422,   244,   608,   426,   278,   254,   112,   256,   555,
     467,   240,    52,   241,   337,    38,   347,   248,   257,   102,
    -131,   798,   257,   248,   245,   255,   468,    30,   257,   635,
     245,   255,   247,   349,   686,   239,   638,    55,   247,   279,
     350,   286,    39,   594,   287,    40,   278,   480,   481,   242,
      31,   651,   658,   612,    32,    37,    63,   244,   556,    79,
      41,   600,   -92,   248,    42,   289,   332,   281,   257,   248,
     374,   258,   682,   243,   257,   467,   246,   290,    35,   116,
     279,   714,   351,   672,   127,   245,   255,    52,    64,   405,
      43,   468,   158,   247,   286,   676,   520,   287,   506,     2,
     352,   142,    65,   -92,   402,  -397,    44,   265,    82,    87,
     -92,  -203,   128,   103,   -92,   457,   343,   647,   289,    45,
     695,   458,   278,   129,   248,  -275,   374,   -92,   551,   257,
     290,   226,    38,   271,   722,     1,   249,   137,   698,   612,
     403,   677,   572,  -275,    59,     2,  -161,   662,   612,    66,
     136,   353,   250,   373,     2,   306,   279,   216,   713,    39,
      67,   462,    40,   142,   145,  -275,    48,   260,   742,   128,
     259,   354,   296,    35,   612,   153,  -144,    41,  -144,  -144,
     129,    42,   589,   256,  -342,   203,   240,  -144,   241,   773,
    -342,   689,  -161,   251,   725,   206,   259,   166,   167,   775,
      68,  -161,    86,   213,   218,  -144,   252,    43,  -161,   256,
      94,    95,   240,     2,   241,   219,     3,   227,   168,   726,
     253,   743,   269,    44,   242,   296,    69,    70,   169,   117,
     102,  -408,   776,   405,   126,  -144,    45,   648,   647,  -144,
       4,   273,   413,     2,   254,   319,   258,   151,   243,   143,
     242,   246,  -144,   261,   146,   790,   150,   790,   793,   790,
    -161,   653,   321,   737,   265,   657,   171,   278,   744,   408,
     745,     5,   258,   239,   243,   278,   790,   246,  -161,   172,
       5,     6,   756,   204,   793,   746,   113,   784,   278,   324,
    -161,   670,   222,   785,   301,   244,  -144,   406,   325,   328,
     786,   279,     7,   173,   114,   791,   794,   777,   175,   279,
     223,   249,   357,   228,   229,   787,  -275,   166,   167,   456,
     307,   365,   279,   245,   255,   407,   115,   250,  -101,   280,
    -283,   247,   216,    56,  -275,   358,   278,   249,   168,     5,
      66,   391,   803,   176,   177,   178,    48,   699,   169,   414,
    -157,    67,   486,   250,   366,   778,   704,   820,   216,   -67,
     392,   408,   248,   716,   758,   102,   417,   257,   251,  -157,
     279,    57,   779,   170,   784,   -63,   398,  -283,   399,   532,
     785,   252,   721,   804,  -283,   533,   171,   786,    99,   100,
     333,    68,   421,    58,   251,   253,   366,   412,   418,   172,
     727,   455,   787,   384,   166,   167,   207,   252,   767,   768,
     415,   805,  -283,  -137,   461,   208,  -137,    69,    70,   254,
     728,   253,   683,   173,   279,   168,   174,   144,   175,   -98,
     559,   -98,   -98,   -98,   729,   169,   479,   -98,   806,   -63,
     568,   278,  -137,  -408,   574,   254,   483,   -49,   239,   -49,
     -49,   -49,   507,   487,   278,   -49,    91,   491,   -98,  -280,
     170,   278,   508,   176,   177,   178,    48,   613,   614,   615,
     244,   496,   602,   171,   239,   279,   -49,   505,   122,   518,
     759,   807,   603,   549,   427,   808,   172,   -63,   279,   519,
     604,   -63,   545,   -98,   800,   279,   244,   270,   245,   255,
     526,   567,   605,   576,   -63,   577,   247,     2,  -172,  -172,
     173,   -49,   584,   174,   606,   175,   588,   607,   102,   622,
     471,   278,   705,   623,   245,   255,   278,   166,   167,  -172,
     -68,   632,   247,  -137,   801,   719,   621,   248,   123,  -172,
     630,   634,   257,   628,   633,   649,   639,   485,   168,   -98,
     176,   177,   178,    48,  -161,   279,   650,   654,   169,   655,
     279,   659,   751,   248,  -172,   660,   661,   -49,   257,  -264,
     664,   665,   666,   667,   673,   674,   679,  -172,   692,   690,
     784,   696,   691,   170,  -264,   -98,   697,   711,   720,   700,
    -172,   264,   701,   786,  -264,   -98,   171,   684,   715,   810,
     124,   740,  -264,   -49,    -6,   118,   741,   750,   787,   172,
     166,   167,   811,   569,  -172,     2,   757,  -172,   772,  -172,
     471,   166,   167,   766,   795,   796,   802,   787,   816,   166,
     167,   168,   815,   173,  -172,   819,   174,    27,   175,   121,
     211,   169,   168,   360,   752,   236,   641,   642,  -264,   687,
     168,   165,   169,  -408,  -172,  -172,  -172,  -172,  -264,   688,
     169,   771,  -161,   754,   782,   783,   170,   817,   814,   755,
    -264,   566,   712,   176,   177,   178,    48,   170,  -161,   171,
     637,   166,   167,   552,   361,   170,     3,   585,   631,  -264,
     171,   314,   172,   625,   315,   624,   164,   410,   171,    83,
      84,   582,   168,   172,   400,   671,   490,  -264,   230,   652,
       4,   172,   169,   310,   616,   535,   173,   723,   724,   174,
     749,   175,   316,   107,   460,   536,   394,   173,   663,   521,
     174,   522,   175,   537,     0,   173,  -408,   170,   174,   265,
     175,     5,   523,   166,   167,   596,   524,  -408,  -161,     0,
     171,     6,   166,   167,   525,  -408,   176,   177,   178,    48,
       0,     0,     0,   172,   168,     0,     0,   176,   177,   178,
      48,   371,     7,   168,   169,   176,   177,   178,    48,   538,
       0,     0,     0,   169,     0,   609,     0,   173,     0,   539,
     174,     0,   175,     0,     0,     0,     0,     0,     0,   170,
       0,   166,   167,     0,     0,     0,     0,  -408,   170,     0,
       0,     0,   171,     0,     0,   166,   167,     0,     0,     0,
       0,   171,   168,     0,     0,   172,     0,   176,   177,   178,
      48,   499,   169,     0,   172,     0,   168,     0,  -148,     0,
    -148,  -148,     0,   260,     0,     0,   169,     0,     0,   173,
       0,     0,   174,     0,   175,     0,     0,   170,   173,     0,
       0,   174,   118,   175,     0,     0,     0,  -148,     0,  -408,
     171,   170,     2,   166,   167,     0,     0,     0,  -408,     0,
       0,     0,     0,   172,   171,     0,     0,     0,     0,   176,
     177,   178,    48,     0,   168,     0,     0,   172,   176,   177,
     178,    48,     0,   500,   169,     0,  -148,   173,     0,     0,
     174,     0,   175,     0,     0,     0,     0,     0,     0,  -161,
       0,   173,     0,     0,   174,     0,   175,  -408,     0,   261,
       0,     0,     0,     0,     0,  -161,     0,     0,     0,  -148,
       0,  -408,   171,     3,     0,     0,     0,   176,   177,   178,
      48,     0,     0,     0,  -148,   172,     0,     0,  -148,     0,
       0,   176,   177,   178,    48,     0,   475,     4,     0,     0,
       0,  -148,     0,   -95,     0,   -95,   -95,   -95,     0,   173,
     281,   -95,   282,     0,   175,     0,   283,  -291,     0,  -291,
    -291,  -291,     0,     0,  -291,  -291,     0,   284,     5,  -407,
       0,   285,   -95,     0,  -291,  -161,     0,   286,     6,     0,
     287,     0,     0,  -291,     0,     0,  -291,     0,     0,   176,
     177,   178,    48,     0,     0,   288,  -291,     0,     0,     7,
       0,   289,     0,     0,  -291,     0,     0,   -95,     0,   529,
       0,     0,     0,   290,     0,   291,  -431,     0,  -291,     0,
       0,  -291,  -291,     0,  -291,  -291,  -291,     0,     0,     0,
    -291,  -431,     0,     0,   476,   561,   292,     0,     0,     0,
    -291,  -431,  -112,     0,  -112,  -112,  -112,     0,  -291,  -431,
    -112,     0,     0,   530,     0,     0,     0,  -291,  -291,  -112,
       0,     0,     0,   -95,     0,     0,     0,     0,  -112,     0,
     293,   562,   730,  -291,  -291,   294,     0,  -291,     0,  -260,
       0,     0,     0,     0,  -291,     0,     0,     0,     0,     0,
    -291,     0,     0,     0,  -260,  -431,     0,   295,  -291,   -95,
       0,     0,     0,     0,  -260,  -431,  -112,     0,   296,   -95,
     297,  -291,  -260,  -291,  -408,   298,     0,  -431,  -291,  -291,
     281,     0,   282,  -291,     0,  -291,   283,  -291,     0,  -291,
    -291,  -291,     0,  -112,  -291,  -291,  -431,   284,     0,     0,
       0,   285,     0,  -112,  -291,  -431,     0,   286,     0,     0,
     287,     0,     0,  -291,  -431,     0,  -291,     0,   731,  -112,
     732,     0,  -112,     0,     0,   288,  -291,   563,  -260,     0,
       0,   289,     0,     0,  -291,     0,     0,     0,     0,   534,
    -260,     0,     0,   290,     0,   291,  -228,     0,  -291,     0,
       0,  -291,  -291,     0,  -291,  -291,  -291,     0,  -112,  -260,
    -291,   535,     0,     0,     0,   465,   292,     0,  -112,     0,
    -291,   536,  -105,     0,  -105,  -105,  -105,  -260,  -291,   537,
    -105,     0,     0,     0,     0,     0,     0,  -291,  -291,   466,
       0,     0,     0,     0,     0,     0,     0,     0,  -105,     0,
     293,  -105,   625,  -291,  -291,   294,     0,  -291,     0,  -230,
       0,     0,     0,     0,  -291,     0,     0,     0,     0,     0,
    -291,     0,   131,     0,   535,   538,     0,   295,  -291,   -34,
       0,   -34,   -34,   -34,   536,   539,  -105,   132,   296,     0,
     297,  -291,   537,  -291,  -297,   298,     0,  -228,  -291,  -291,
     337,     0,  -312,  -291,     0,  -291,  -312,  -312,   -34,  -312,
    -312,  -312,     0,  -105,  -312,  -312,  -228,  -312,     0,     0,
       0,  -312,     0,   467,  -312,     0,     0,  -312,     0,     0,
    -312,     0,     0,  -312,  -228,     0,  -312,     0,   538,   468,
       0,     0,  -105,   133,     0,  -312,  -312,     0,   539,     0,
       0,   289,     0,     0,  -312,     0,     0,     0,     0,     0,
    -230,     0,     0,   290,     0,  -312,     0,     0,  -312,     0,
       0,  -312,  -312,     0,  -312,  -312,  -312,     0,  -105,  -230,
    -312,     0,     0,     0,     0,   465,  -312,     0,  -105,     0,
    -312,     0,  -106,     0,  -106,  -106,  -106,  -230,  -312,   -34,
    -106,     0,     0,   128,     0,     0,     0,  -312,  -312,   466,
    -144,     0,  -144,  -144,   129,     0,     0,     0,  -106,     0,
    -312,  -106,     0,  -312,  -312,  -312,     0,  -312,     0,     0,
       0,     0,     0,     0,  -312,   134,     0,     0,     0,  -144,
    -312,     0,     0,     0,     0,     0,     0,   295,  -312,     0,
       0,     0,     0,     0,     0,     0,  -106,     0,   296,     0,
    -312,  -312,     0,  -312,  -312,  -312,     0,     0,  -312,  -312,
     337,     0,   282,  -312,     0,  -312,  -313,  -313,  -144,  -313,
    -313,  -313,     0,  -106,  -313,  -313,     0,   284,     0,     0,
       0,   285,     0,   467,  -313,     0,     0,   286,     0,     0,
     287,     0,     0,  -313,     0,     0,  -313,     0,     0,   468,
       0,     0,  -106,     0,     0,   288,  -313,     0,     0,     0,
       0,   289,     0,     0,  -313,     0,  -144,     0,     0,     0,
    -144,     0,     0,   290,     0,   291,     0,     0,  -313,     0,
       0,  -313,  -313,  -144,  -313,  -313,  -313,     0,  -106,     0,
    -313,     0,     0,     0,     0,   274,  -313,     0,  -106,     0,
    -313,     0,   -44,     0,   -44,   -44,   -44,     0,  -313,     0,
     -44,     0,     0,     0,     0,    63,     0,  -313,  -313,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   -44,     0,
     293,   -44,     0,  -313,  -313,   294,     0,  -313,     0,     0,
       0,     0,     0,     0,  -313,     0,     0,    64,     0,     0,
    -313,     0,     0,     0,     0,     0,     0,   295,  -313,     0,
       0,     0,     0,     0,  -397,     0,   -44,     0,   296,     0,
     297,  -313,     0,  -313,  -313,   298,     0,     0,  -313,  -313,
     337,     0,   282,  -313,  -275,  -313,  -297,  -297,     0,  -297,
    -297,  -297,     0,   -44,  -297,  -297,     0,   284,     0,     0,
       0,   285,  -275,     0,  -297,     0,     0,   286,    66,     0,
     287,     0,     0,  -297,     0,     0,  -297,     0,     0,    67,
       0,     0,   -44,     0,  -275,   288,  -297,     0,     0,     0,
       0,   289,     0,     0,  -297,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -297,     0,
       0,  -297,  -297,     0,  -297,  -297,  -297,     0,   -44,    68,
    -297,     0,     0,     0,   275,   365,   338,     0,   -44,     0,
    -297,     0,  -101,     0,  -101,  -101,  -101,     0,  -297,     0,
    -101,     0,     0,     0,     0,    69,    70,  -297,  -297,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   366,     0,
     293,  -101,     0,  -297,  -297,   294,     0,  -297,     0,     0,
       0,     0,     0,     0,  -297,     0,     0,     0,     0,     0,
    -297,     0,     0,     0,     0,     0,     0,   295,  -297,     0,
       0,     0,     0,     0,     0,     0,  -101,     0,   296,     0,
     297,  -297,     0,  -297,  -297,   298,     0,     0,  -297,  -297,
     337,     0,  -321,  -297,     0,  -297,  -321,  -321,     0,  -321,
    -321,  -321,     0,  -101,  -321,  -321,     0,  -321,     0,     0,
       0,  -321,   413,     0,  -321,     0,     0,  -321,     0,  -157,
    -321,  -157,  -157,  -321,     0,     0,  -321,     0,     0,     0,
       0,     0,  -101,     0,     0,  -321,  -321,     0,     0,     0,
       0,   289,     0,     0,  -321,     0,     0,     0,  -157,     0,
       0,     0,     0,   290,     0,  -321,     0,     0,  -321,     0,
       0,  -321,  -321,     0,  -321,  -321,  -321,     0,  -101,     0,
    -321,     0,     0,     0,     0,     0,  -321,     0,  -101,     0,
    -321,     0,     0,     0,  -157,     0,     0,  -157,  -321,     0,
       0,     0,     0,     0,     0,     0,     0,  -321,  -321,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
    -321,     0,     0,  -321,  -321,  -321,     0,  -321,     0,   414,
    -157,     0,     0,     0,  -321,     0,     0,     0,     0,     0,
    -321,     0,     0,     0,     0,  -157,     0,   295,  -321,  -157,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
    -321,  -321,  -157,  -321,  -321,  -321,     0,     0,  -321,  -321,
     337,     0,   282,  -321,     0,  -321,     0,  -337,     0,  -337,
    -337,  -337,     0,     0,  -337,  -337,     0,   284,     0,     0,
     415,   285,     0,     0,  -337,     0,     0,   286,     0,     0,
     287,     0,     0,  -337,     0,     0,  -337,     0,     0,     0,
       0,     0,     0,     0,     0,   288,  -337,     0,     0,     0,
       0,   289,     0,     0,  -337,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -337,     0,
       0,  -337,  -337,     0,  -337,  -337,  -337,     0,    90,     0,
    -337,     0,     0,     0,     0,  -283,   338,     0,     0,     0,
    -337,     0,     0,     0,     0,     0,     0,     0,  -337,     0,
    -283,     0,     0,     0,     0,     0,     0,  -337,  -337,     0,
    -283,     0,     0,     0,  -283,     0,     0,     0,  -283,     0,
     293,     0,     0,  -337,  -337,   294,     0,  -337,     0,     0,
       0,     0,     0,     0,  -337,     0,     0,     0,     0,     0,
    -337,     0,     0,     0,     0,     0,     0,   295,  -337,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -337,     0,  -337,  -283,   298,  -283,     0,  -337,  -337,
     337,     0,   282,  -337,  -283,  -337,     0,  -338,     0,  -338,
    -338,  -338,     0,     0,  -338,  -338,  -283,   284,     0,     0,
       0,   285,     0,     0,  -338,     0,     0,   286,     0,  -283,
     287,     0,     0,  -338,     0,  -283,  -338,     0,     0,     0,
       0,     0,     0,     0,    91,   288,  -338,     0,     0,     0,
       0,   289,     0,  -283,  -338,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -338,  -283,
       0,  -338,  -338,     0,  -338,  -338,  -338,     0,    90,     0,
    -338,     0,     0,     0,     0,  -283,   338,     0,     0,     0,
    -338,     0,     0,     0,     0,     0,     0,     0,  -338,     0,
    -283,     0,     0,     0,     0,     0,     0,  -338,  -338,     0,
    -283,     0,     0,     0,  -283,     0,     0,     0,  -283,     0,
     293,     0,     0,  -338,  -338,   294,     0,  -338,     0,     0,
       0,     0,     0,     0,  -338,     0,     0,     0,     0,     0,
    -338,     0,     0,     0,     0,     0,     0,   295,  -338,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -338,     0,  -338,  -283,   298,  -283,     0,  -338,  -338,
     337,     0,     0,  -338,  -283,  -338,  -348,  -348,     0,  -348,
    -348,  -348,     0,     0,  -348,  -348,  -283,   284,     0,     0,
       0,   285,     0,     0,  -348,     0,     0,   286,     0,  -283,
     287,     0,     0,  -348,     0,  -283,  -348,     0,     0,     0,
       0,     0,     0,     0,    91,   288,  -348,     0,     0,     0,
       0,   289,     0,  -283,  -348,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -348,     0,
       0,  -348,  -348,     0,  -348,  -348,  -348,     0,     0,     0,
    -348,     0,     0,     0,     0,     0,  -348,     0,     0,     0,
    -348,     0,     0,     0,     0,     0,     0,     0,  -348,     0,
       0,     0,     0,     0,     0,     0,     0,  -348,  -348,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     293,     0,     0,  -348,  -348,     0,     0,  -348,     0,     0,
       0,     0,     0,     0,  -348,     0,     0,     0,     0,     0,
    -348,     0,     0,     0,     0,     0,     0,   295,  -348,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -348,     0,  -348,  -348,     0,     0,     0,  -348,  -348,
     337,     0,     0,  -348,     0,  -348,  -322,  -322,     0,  -322,
    -322,  -322,     0,     0,  -322,  -322,     0,   284,     0,     0,
       0,   285,     0,     0,  -322,     0,     0,   286,     0,     0,
     287,     0,     0,  -322,     0,     0,  -322,     0,     0,     0,
       0,     0,     0,     0,     0,   288,  -322,     0,     0,     0,
       0,   289,     0,     0,  -322,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -322,     0,
       0,  -322,  -322,     0,  -322,  -322,  -322,     0,     0,     0,
    -322,     0,     0,     0,     0,     0,  -322,     0,     0,     0,
    -322,     0,     0,     0,     0,     0,     0,     0,  -322,     0,
       0,     0,     0,     0,     0,     0,     0,  -322,  -322,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     293,     0,     0,  -322,  -322,     0,     0,  -322,     0,     0,
       0,     0,     0,     0,  -322,     0,     0,     0,     0,     0,
    -322,     0,     0,     0,     0,     0,     0,   295,  -322,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -322,     0,  -322,  -322,     0,     0,     0,  -322,  -322,
     337,     0,     0,  -322,     0,  -322,  -347,  -347,     0,  -347,
    -347,  -347,     0,     0,  -347,  -347,     0,   284,     0,     0,
       0,   285,     0,     0,  -347,     0,     0,   286,     0,     0,
     287,     0,     0,  -347,     0,     0,  -347,     0,     0,     0,
       0,     0,     0,     0,     0,   288,  -347,     0,     0,     0,
       0,   289,     0,     0,  -347,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -347,     0,
       0,  -347,  -347,     0,  -347,  -347,  -347,     0,     0,     0,
    -347,     0,     0,     0,     0,     0,  -347,     0,     0,     0,
    -347,     0,     0,     0,     0,     0,     0,     0,  -347,     0,
       0,     0,     0,     0,     0,     0,     0,  -347,  -347,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     293,     0,     0,  -347,  -347,     0,     0,  -347,     0,     0,
       0,     0,     0,     0,  -347,     0,     0,     0,     0,     0,
    -347,     0,     0,     0,     0,     0,     0,   295,  -347,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -347,     0,  -347,  -347,     0,     0,     0,  -347,  -347,
     337,     0,     0,  -347,     0,  -347,  -323,  -323,     0,  -323,
    -323,  -323,     0,     0,  -323,  -323,     0,   284,     0,     0,
       0,   285,     0,     0,  -323,     0,     0,   286,     0,     0,
     287,     0,     0,  -323,     0,     0,  -323,     0,     0,     0,
       0,     0,     0,     0,     0,   288,  -323,     0,     0,     0,
       0,   289,     0,     0,  -323,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -323,     0,
       0,  -323,  -323,     0,  -323,  -323,  -323,     0,     0,     0,
    -323,     0,     0,     0,     0,     0,  -323,     0,     0,     0,
    -323,     0,     0,     0,     0,     0,     0,     0,  -323,     0,
       0,     0,     0,     0,     0,     0,     0,  -323,  -323,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
     293,     0,     0,  -323,  -323,     0,     0,  -323,     0,     0,
       0,     0,     0,     0,  -323,     0,     0,     0,     0,     0,
    -323,     0,     0,     0,     0,     0,     0,   295,  -323,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -323,     0,  -323,  -323,     0,     0,     0,  -323,  -323,
     337,     0,  -350,  -323,     0,  -323,  -350,  -350,     0,  -350,
    -350,  -350,     0,     0,  -350,  -350,     0,     0,     0,     0,
       0,     0,     0,     0,  -350,     0,     0,   286,     0,     0,
     287,     0,     0,  -350,     0,     0,  -350,     0,     0,     0,
       0,     0,     0,     0,     0,     0,  -350,     0,     0,     0,
       0,   289,     0,     0,  -350,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -350,     0,
       0,  -350,  -350,     0,  -350,  -350,  -350,     0,     0,     0,
    -350,     0,     0,     0,     0,     0,  -350,     0,     0,     0,
    -350,     0,     0,     0,     0,     0,     0,     0,  -350,     0,
       0,     0,     0,     0,     0,     0,     0,  -350,  -350,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -350,  -350,  -350,     0,  -350,     0,     0,
       0,     0,     0,     0,  -350,     0,     0,     0,     0,     0,
    -350,     0,     0,     0,     0,     0,     0,   295,  -350,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -350,     0,  -350,  -350,  -350,     0,     0,  -350,  -350,
     337,     0,  -352,  -350,     0,  -350,  -352,  -352,     0,  -352,
    -352,  -352,     0,     0,  -352,  -352,     0,     0,     0,     0,
       0,     0,     0,     0,  -352,     0,     0,   286,     0,     0,
     287,     0,     0,  -352,     0,     0,  -352,     0,     0,     0,
       0,     0,     0,     0,     0,     0,  -352,     0,     0,     0,
       0,   289,     0,     0,  -352,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -352,     0,
       0,  -352,  -352,     0,  -352,  -352,  -352,     0,     0,     0,
    -352,     0,     0,     0,     0,     0,  -352,     0,     0,     0,
    -352,     0,     0,     0,     0,     0,     0,     0,  -352,     0,
       0,     0,     0,     0,     0,     0,     0,  -352,  -352,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -352,  -352,  -352,     0,  -352,     0,     0,
       0,     0,     0,     0,  -352,     0,     0,     0,     0,     0,
    -352,     0,     0,     0,     0,     0,     0,   295,  -352,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -352,     0,  -352,  -352,  -352,     0,     0,  -352,  -352,
     337,     0,  -349,  -352,     0,  -352,  -349,  -349,     0,  -349,
    -349,  -349,     0,     0,  -349,  -349,     0,     0,     0,     0,
       0,     0,     0,     0,  -349,     0,     0,   286,     0,     0,
     287,     0,     0,  -349,     0,     0,  -349,     0,     0,     0,
       0,     0,     0,     0,     0,     0,  -349,     0,     0,     0,
       0,   289,     0,     0,  -349,     0,     0,     0,     0,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -349,     0,
       0,  -349,  -349,     0,  -349,  -349,  -349,     0,     0,     0,
    -349,     0,     0,     0,     0,     0,  -349,     0,     0,     0,
    -349,     0,     0,     0,     0,     0,     0,     0,  -349,     0,
       0,     0,     0,     0,     0,     0,     0,  -349,  -349,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,  -349,  -349,  -349,     0,  -349,     0,     0,
       0,     0,     0,     0,  -349,     0,     0,     0,     0,     0,
    -349,     0,     0,     0,     0,     0,     0,   295,  -349,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   296,     0,
     297,  -349,     0,  -349,  -349,  -349,     0,     0,  -349,  -349,
     337,     0,  -351,  -349,     0,  -349,  -351,  -351,     0,  -351,
    -351,  -351,   413,     0,  -351,  -351,     0,     0,     0,  -157,
       0,  -157,  -157,     0,  -351,     0,     0,   286,     0,     0,
     287,     0,     0,  -351,     0,     0,  -351,     0,     0,     0,
       0,     0,     0,     0,     0,     0,  -351,     0,  -157,     0,
       0,   289,     0,     0,  -351,     0,     0,     0,   278,     0,
       0,     0,     0,   290,     0,   291,     0,     0,  -351,     0,
       0,  -351,  -351,     0,  -351,  -351,  -351,   430,     0,     0,
    -351,   431,     0,     0,  -157,   432,  -351,  -157,     0,     0,
    -351,     0,   279,   433,     0,     0,     0,     0,  -351,     0,
       0,     0,   434,   435,     0,     0,     0,  -351,  -351,     0,
       0,     0,     0,     0,     0,     0,     0,     0,     0,   414,
    -157,     0,     0,  -351,  -351,  -351,     0,  -351,     0,     0,
       0,     0,     0,   436,  -351,  -157,     0,     0,     0,  -157,
    -351,     0,     0,     0,     0,     0,     0,   295,  -351,     0,
       0,     0,  -157,     0,     0,     0,   437,     0,   296,     0,
     297,  -351,     0,  -351,  -351,  -351,   438,     0,  -351,  -351,
       0,     0,   439,  -351,     0,  -351,     0,   337,     0,   282,
     415,     0,     0,     0,     0,     0,     0,     0,     0,     0,
       0,     0,   440,     0,   284,     0,     0,     0,   285,     0,
       0,     0,     0,   441,   286,   442,   443,   287,   337,     0,
     282,     0,   444,     0,   445,     0,     0,     0,     0,   446,
       0,     0,   288,     0,   706,   284,     0,     0,   289,   285,
       0,  -244,     0,     0,     0,   286,     0,     0,   287,     0,
     290,     0,   291,   447,     0,     0,  -244,     0,     0,     0,
       0,     0,     0,   288,     0,     0,  -244,   478,     0,   289,
     707,     0,     0,   338,  -244,     0,     0,     0,     0,     0,
       0,   290,     0,   291,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,     0,     0,   573,     0,
       0,     0,     0,     0,   338,     0,     0,   293,     0,     0,
       0,     0,   294,     0,     0,     0,     0,     0,     0,     0,
    -244,     0,  -244,     0,     0,     0,     0,     0,     0,     0,
    -244,     0,     0,     0,   295,     0,     0,     0,   293,     0,
       0,     0,  -244,   294,     0,   296,     0,   297,     0,     0,
       0,     0,   298,     0,     0,   708,     0,     0,     0,     0,
       0,  -244,     0,     0,     0,   295,     0,     0,     0,     0,
       0,     0,     0,     0,     0,     0,   296,     0,   297,  -244,
       0,     0,     0,   298
};

static const yytype_int16 yycheck[] =
{
       2,   165,   125,    91,     1,     0,     1,   128,   362,     1,
     413,     1,   302,   275,   165,     1,     1,   165,   182,   165,
       1,     1,   139,   304,   448,     1,     1,    43,    87,   233,
       1,     1,     1,     1,     1,   161,     5,     1,    74,   310,
     784,    11,   165,    96,    46,    47,   726,   110,    16,   534,
     173,   139,    54,    55,   264,   165,     1,    90,   802,     1,
     114,    69,   742,   365,    59,     0,   810,    75,     8,     1,
       1,    73,     1,    70,     7,   239,    78,   165,    58,   165,
      75,     1,   165,   142,   365,   138,    88,     1,    58,   165,
      59,    93,     1,   147,     1,   171,    98,    99,   100,   153,
     264,   162,   219,     1,    72,   231,   270,     1,   398,   260,
     534,    97,   114,   264,   260,   203,   264,   281,   264,   270,
       1,   154,   270,   118,   270,   127,   330,     1,     1,   104,
     206,   219,   208,   343,   150,   512,     1,   139,   119,   175,
     625,   412,   165,   128,   295,   147,   310,   235,   112,   118,
     260,   153,   316,   134,   264,   157,   158,   280,   165,   310,
     270,   146,   310,   165,   310,   316,   512,   137,   316,   223,
     316,   204,   260,   149,   260,   146,   264,   260,   264,     1,
     112,   264,   270,   180,   270,   177,   303,   270,   264,   265,
     180,   224,   137,   126,   270,   104,   164,   273,     1,   165,
     310,   625,   278,   279,   558,   180,   316,   371,   470,   612,
     180,   534,   165,   180,   302,   303,   180,   137,   213,   423,
     371,   223,   310,   371,   310,   371,   165,   310,   316,   137,
     316,   233,   234,   316,   310,   180,   387,   260,   180,   137,
     316,   264,   151,   137,   213,   118,   334,   270,   180,   180,
     165,   180,     6,   260,   162,   492,   741,   264,   260,    76,
     180,   371,   264,   270,   137,   561,   180,   321,   270,   672,
     346,   180,   137,   180,   307,   270,   761,   512,    47,   165,
     166,   128,   180,   371,   170,   371,   180,   310,   371,   322,
     366,   668,   107,   316,   260,   371,   171,   162,   264,   180,
     302,   165,   625,   310,   270,     1,   180,   260,   310,   316,
     398,   264,    81,   135,   316,   137,    93,   270,   135,   321,
       1,   260,   668,   399,   326,   264,   328,   145,   330,   165,
     165,   270,   334,     1,   137,   534,   412,   165,   634,   635,
     213,   417,   418,    13,   310,   260,     1,   584,   371,   264,
     316,    21,     1,   171,   108,   270,    23,   310,   423,   128,
       1,   484,   364,   316,   371,   142,     1,   455,   165,   371,
     493,   310,   607,   165,   260,   261,    25,   316,   264,    75,
     456,   109,   458,     1,   270,   461,   419,     1,     1,   391,
     692,   266,   673,   268,   545,   310,   282,   283,   284,   285,
     264,   316,   288,   693,   128,   371,   270,   293,   294,     1,
     405,     1,   298,   299,   716,     5,   718,     1,   371,   506,
     507,   423,   118,    58,   310,   260,   625,    50,   264,   264,
     316,   145,   371,   668,   270,   270,   264,     1,   105,    74,
      95,    25,   270,   519,   567,   609,   310,   128,    12,     1,
     118,   324,   316,   518,   327,    47,   371,   171,   609,   114,
     109,   609,   464,   609,     1,     1,   341,   264,   260,    59,
     125,   152,   264,   270,   310,   310,   125,   118,   270,   128,
     316,   316,   310,    35,   643,   371,   562,   110,   316,    81,
      42,    28,     1,   160,    31,     1,    47,   383,   384,   609,
     118,   577,   589,   579,   118,   118,     1,   371,   163,   144,
       1,   513,    76,   310,     1,    52,   518,     1,   310,   316,
     281,   609,   639,   609,   316,   109,   609,    64,   118,    50,
      81,   690,    84,   609,   158,   371,   371,   539,    33,     1,
       1,   125,   116,   371,    28,   621,   430,    31,   421,    11,
     102,   639,    47,   117,     1,    50,     1,   149,    46,    47,
     124,     8,     1,   558,   128,    69,     1,   569,    52,     1,
     657,    75,    47,    12,   371,    70,   337,   141,   462,   371,
      64,   155,   118,   173,   701,     1,   609,   137,   664,   665,
      37,   624,   478,    88,     1,    11,    58,   599,   674,    94,
      88,   153,   609,    87,    11,   693,    81,   609,   684,   118,
     105,   162,   118,   701,   157,   110,   180,     1,     1,     1,
     784,   173,   159,   213,   700,    88,     8,   118,    10,    11,
      12,   118,   505,   784,    69,   101,   784,    76,   784,   760,
      75,   643,    58,   609,    49,    63,   810,    31,    32,   772,
     145,    58,    46,     1,   128,    37,   609,   118,    74,   810,
      54,    55,   810,    11,   810,   109,    82,    87,    52,    74,
     609,    54,   137,   118,   784,   159,   171,   172,    62,    73,
     270,   165,     1,     1,    78,   124,   118,   573,   690,   128,
     106,   137,     1,    11,   609,   128,   784,     1,   784,    93,
     810,   784,   141,    87,    98,   781,   100,   783,   784,   785,
      58,   579,    88,   715,   149,   588,   100,    47,   101,   309,
     103,   137,   810,   609,   810,    47,   802,   810,   144,   113,
     137,   147,   734,   127,   810,   118,    70,     1,    47,   162,
      58,   609,    70,     7,   157,   609,   128,    65,   157,    37,
      14,    81,   168,   137,    88,   784,   785,    76,   142,    81,
      88,   784,   128,   157,   158,    29,    70,    31,    32,    91,
       1,     1,    81,   609,   609,    93,   110,   784,     8,   109,
      11,   609,   784,    50,    88,   128,    47,   810,    52,   137,
      94,   165,   797,   177,   178,   179,   180,   665,    62,   108,
     109,   105,   392,   810,    34,   124,   674,   812,   810,   128,
     137,   401,   609,     1,     1,   405,    77,   609,   784,   128,
      81,    88,   141,    87,     1,    12,   109,    58,   166,   439,
       7,   784,   700,     1,    65,   445,   100,    14,    57,    58,
     234,   145,   162,   110,   810,   784,    34,   109,   109,   113,
       4,   151,    29,   126,    31,    32,     1,   810,   750,   751,
     169,    29,    93,     8,   170,    10,    11,   171,   172,   784,
      24,   810,     1,   137,    81,    52,   140,    96,   142,     8,
     470,    10,    11,    12,    38,    62,   142,    16,    56,    76,
       1,    47,    37,   157,   484,   810,   155,     8,   784,    10,
      11,    12,     1,   128,    47,    16,   137,   154,    37,     8,
      87,    47,    11,   177,   178,   179,   180,   527,   528,   529,
     784,    65,    23,   100,   810,    81,    37,   162,     1,   109,
     117,    99,    33,    69,   328,   103,   113,   124,    81,   137,
      41,   128,   137,    72,    15,    81,   810,     1,   784,   784,
      85,    63,    53,   128,   141,   166,   784,    11,    31,    32,
     137,    72,   109,   140,   128,   142,   162,   109,   558,   131,
     364,    47,   128,   142,   810,   810,    47,    31,    32,    52,
     157,   115,   810,   128,    55,   128,   137,   784,    61,    62,
     128,   128,   784,    69,   125,   128,   137,   391,    52,   128,
     177,   178,   179,   180,    58,    81,   128,   135,    62,   128,
      81,    92,     1,   810,    87,    23,    23,   128,   810,     8,
     137,   137,   131,   131,   128,   109,   128,   100,   128,   109,
       1,    92,   162,    87,    23,   164,    92,   128,   128,   137,
     113,     1,   137,    14,    33,   174,   100,   176,   137,     1,
     123,   128,    41,   164,     0,     1,   128,    89,    29,   113,
      31,    32,    14,   174,   137,    11,   128,   140,    63,   142,
     464,    31,    32,    20,    15,    67,    81,    29,   120,    31,
      32,    52,    67,   137,   157,    55,   140,     1,   142,    76,
     131,    62,    52,   274,    83,   165,   568,   568,    87,   643,
      52,     1,    62,   157,   177,   178,   179,   180,    97,   643,
      62,   758,    58,   734,   776,   776,    87,   810,   804,   734,
     109,   475,   683,   177,   178,   179,   180,    87,    74,   100,
     561,    31,    32,   465,   274,    87,    82,   499,   553,   128,
     100,   207,   113,     1,   207,   539,   122,   310,   100,    46,
      46,   492,    52,   113,   307,   609,   402,   146,   159,   578,
     106,   113,    62,     1,   534,    23,   137,   706,   706,   140,
     730,   142,     1,    63,   348,    33,   302,   137,   599,   430,
     140,   430,   142,    41,    -1,   137,   157,    87,   140,   149,
     142,   137,   430,    31,    32,   512,   430,   157,   144,    -1,
     100,   147,    31,    32,   430,   157,   177,   178,   179,   180,
      -1,    -1,    -1,   113,    52,    -1,    -1,   177,   178,   179,
     180,     1,   168,    52,    62,   177,   178,   179,   180,    87,
      -1,    -1,    -1,    62,    -1,     1,    -1,   137,    -1,    97,
     140,    -1,   142,    -1,    -1,    -1,    -1,    -1,    -1,    87,
      -1,    31,    32,    -1,    -1,    -1,    -1,   157,    87,    -1,
      -1,    -1,   100,    -1,    -1,    31,    32,    -1,    -1,    -1,
      -1,   100,    52,    -1,    -1,   113,    -1,   177,   178,   179,
     180,     1,    62,    -1,   113,    -1,    52,    -1,     8,    -1,
      10,    11,    -1,     1,    -1,    -1,    62,    -1,    -1,   137,
      -1,    -1,   140,    -1,   142,    -1,    -1,    87,   137,    -1,
      -1,   140,     1,   142,    -1,    -1,    -1,    37,    -1,   157,
     100,    87,    11,    31,    32,    -1,    -1,    -1,   157,    -1,
      -1,    -1,    -1,   113,   100,    -1,    -1,    -1,    -1,   177,
     178,   179,   180,    -1,    52,    -1,    -1,   113,   177,   178,
     179,   180,    -1,    73,    62,    -1,    76,   137,    -1,    -1,
     140,    -1,   142,    -1,    -1,    -1,    -1,    -1,    -1,    58,
      -1,   137,    -1,    -1,   140,    -1,   142,   157,    -1,    87,
      -1,    -1,    -1,    -1,    -1,    74,    -1,    -1,    -1,   109,
      -1,   157,   100,    82,    -1,    -1,    -1,   177,   178,   179,
     180,    -1,    -1,    -1,   124,   113,    -1,    -1,   128,    -1,
      -1,   177,   178,   179,   180,    -1,     1,   106,    -1,    -1,
      -1,   141,    -1,     8,    -1,    10,    11,    12,    -1,   137,
       1,    16,     3,    -1,   142,    -1,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    18,   137,   157,
      -1,    22,    37,    -1,    25,   144,    -1,    28,   147,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,   177,
     178,   179,   180,    -1,    -1,    46,    47,    -1,    -1,   168,
      -1,    52,    -1,    -1,    55,    -1,    -1,    72,    -1,     1,
      -1,    -1,    -1,    64,    -1,    66,     8,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    23,    -1,    -1,    99,     1,    87,    -1,    -1,    -1,
      91,    33,     8,    -1,    10,    11,    12,    -1,    99,    41,
      16,    -1,    -1,    45,    -1,    -1,    -1,   108,   109,    25,
      -1,    -1,    -1,   128,    -1,    -1,    -1,    -1,    34,    -1,
     121,    37,     1,   124,   125,   126,    -1,   128,    -1,     8,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    23,    87,    -1,   148,   149,   164,
      -1,    -1,    -1,    -1,    33,    97,    72,    -1,   159,   174,
     161,   162,    41,   164,   165,   166,    -1,   109,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    99,    15,    16,   128,    18,    -1,    -1,
      -1,    22,    -1,   109,    25,   137,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,   146,    -1,    37,    -1,    87,   125,
      89,    -1,   128,    -1,    -1,    46,    47,   133,    97,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,     1,
     109,    -1,    -1,    64,    -1,    66,     8,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,   164,   128,
      81,    23,    -1,    -1,    -1,     1,    87,    -1,   174,    -1,
      91,    33,     8,    -1,    10,    11,    12,   146,    99,    41,
      16,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    25,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    34,    -1,
     121,    37,     1,   124,   125,   126,    -1,   128,    -1,     8,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,     1,    -1,    23,    87,    -1,   148,   149,     8,
      -1,    10,    11,    12,    33,    97,    72,    16,   159,    -1,
     161,   162,    41,   164,   165,   166,    -1,   109,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    37,    10,
      11,    12,    -1,    99,    15,    16,   128,    18,    -1,    -1,
      -1,    22,    -1,   109,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,   146,    -1,    37,    -1,    87,   125,
      -1,    -1,   128,    72,    -1,    46,    47,    -1,    97,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
     109,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,   164,   128,
      81,    -1,    -1,    -1,    -1,     1,    87,    -1,   174,    -1,
      91,    -1,     8,    -1,    10,    11,    12,   146,    99,   128,
      16,    -1,    -1,     1,    -1,    -1,    -1,   108,   109,    25,
       8,    -1,    10,    11,    12,    -1,    -1,    -1,    34,    -1,
     121,    37,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,   164,    -1,    -1,    -1,    37,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    72,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    76,    10,
      11,    12,    -1,    99,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,    -1,   109,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,   125,
      -1,    -1,   128,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,   124,    -1,    -1,    -1,
     128,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,   141,    75,    76,    77,    -1,   164,    -1,
      81,    -1,    -1,    -1,    -1,     1,    87,    -1,   174,    -1,
      91,    -1,     8,    -1,    10,    11,    12,    -1,    99,    -1,
      16,    -1,    -1,    -1,    -1,     1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    34,    -1,
     121,    37,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    33,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    50,    -1,    72,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    70,   176,     7,     8,    -1,    10,
      11,    12,    -1,    99,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,    88,    -1,    25,    -1,    -1,    28,    94,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,   105,
      -1,    -1,   128,    -1,   110,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,   164,   145,
      81,    -1,    -1,    -1,   170,     1,    87,    -1,   174,    -1,
      91,    -1,     8,    -1,    10,    11,    12,    -1,    99,    -1,
      16,    -1,    -1,    -1,    -1,   171,   172,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    34,    -1,
     121,    37,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    72,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    99,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,     1,    -1,    25,    -1,    -1,    28,    -1,     8,
      31,    10,    11,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,   128,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    37,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,   164,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,   174,    -1,
      91,    -1,    -1,    -1,    73,    -1,    -1,    76,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     121,    -1,    -1,   124,   125,   126,    -1,   128,    -1,   108,
     109,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,   124,    -1,   148,   149,   128,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,   141,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,    -1,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    18,    -1,    -1,
     169,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,     1,    -1,
      81,    -1,    -1,    -1,    -1,     8,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      23,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      33,    -1,    -1,    -1,    37,    -1,    -1,    -1,    41,    -1,
     121,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,    87,   166,    89,    -1,   169,   170,
       1,    -1,     3,   174,    97,   176,    -1,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,   109,    18,    -1,    -1,
      -1,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,   122,
      31,    -1,    -1,    34,    -1,   128,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   137,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,   146,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,   162,
      -1,    72,    73,    -1,    75,    76,    77,    -1,     1,    -1,
      81,    -1,    -1,    -1,    -1,     8,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      23,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      33,    -1,    -1,    -1,    37,    -1,    -1,    -1,    41,    -1,
     121,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,    87,   166,    89,    -1,   169,   170,
       1,    -1,    -1,   174,    97,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,   109,    18,    -1,    -1,
      -1,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,   122,
      31,    -1,    -1,    34,    -1,   128,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   137,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,   146,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     121,    -1,    -1,   124,   125,    -1,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,    -1,    -1,    -1,   169,   170,
       1,    -1,    -1,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     121,    -1,    -1,   124,   125,    -1,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,    -1,    -1,    -1,   169,   170,
       1,    -1,    -1,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     121,    -1,    -1,   124,   125,    -1,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,    -1,    -1,    -1,   169,   170,
       1,    -1,    -1,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    18,    -1,    -1,
      -1,    22,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    46,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
     121,    -1,    -1,   124,   125,    -1,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,    -1,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,    -1,    -1,    15,    16,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    47,    -1,    -1,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,    -1,    -1,    -1,
      81,    -1,    -1,    -1,    -1,    -1,    87,    -1,    -1,    -1,
      91,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    -1,   135,    -1,    -1,    -1,    -1,    -1,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    -1,    -1,   169,   170,
       1,    -1,     3,   174,    -1,   176,     7,     8,    -1,    10,
      11,    12,     1,    -1,    15,    16,    -1,    -1,    -1,     8,
      -1,    10,    11,    -1,    25,    -1,    -1,    28,    -1,    -1,
      31,    -1,    -1,    34,    -1,    -1,    37,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    47,    -1,    37,    -1,
      -1,    52,    -1,    -1,    55,    -1,    -1,    -1,    47,    -1,
      -1,    -1,    -1,    64,    -1,    66,    -1,    -1,    69,    -1,
      -1,    72,    73,    -1,    75,    76,    77,     1,    -1,    -1,
      81,     5,    -1,    -1,    73,     9,    87,    76,    -1,    -1,
      91,    -1,    81,    17,    -1,    -1,    -1,    -1,    99,    -1,
      -1,    -1,    26,    27,    -1,    -1,    -1,   108,   109,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,   108,
     109,    -1,    -1,   124,   125,   126,    -1,   128,    -1,    -1,
      -1,    -1,    -1,    57,   135,   124,    -1,    -1,    -1,   128,
     141,    -1,    -1,    -1,    -1,    -1,    -1,   148,   149,    -1,
      -1,    -1,   141,    -1,    -1,    -1,    80,    -1,   159,    -1,
     161,   162,    -1,   164,   165,   166,    90,    -1,   169,   170,
      -1,    -1,    96,   174,    -1,   176,    -1,     1,    -1,     3,
     169,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,   116,    -1,    18,    -1,    -1,    -1,    22,    -1,
      -1,    -1,    -1,   127,    28,   129,   130,    31,     1,    -1,
       3,    -1,   136,    -1,   138,    -1,    -1,    -1,    -1,   143,
      -1,    -1,    46,    -1,     1,    18,    -1,    -1,    52,    22,
      -1,     8,    -1,    -1,    -1,    28,    -1,    -1,    31,    -1,
      64,    -1,    66,   167,    -1,    -1,    23,    -1,    -1,    -1,
      -1,    -1,    -1,    46,    -1,    -1,    33,    81,    -1,    52,
      37,    -1,    -1,    87,    41,    -1,    -1,    -1,    -1,    -1,
      -1,    64,    -1,    66,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,    -1,    -1,    81,    -1,
      -1,    -1,    -1,    -1,    87,    -1,    -1,   121,    -1,    -1,
      -1,    -1,   126,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      87,    -1,    89,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      97,    -1,    -1,    -1,   148,    -1,    -1,    -1,   121,    -1,
      -1,    -1,   109,   126,    -1,   159,    -1,   161,    -1,    -1,
      -1,    -1,   166,    -1,    -1,   122,    -1,    -1,    -1,    -1,
      -1,   128,    -1,    -1,    -1,   148,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,    -1,    -1,   159,    -1,   161,   146,
      -1,    -1,    -1,   166
};

  /* YYSTOS[STATE-NUM] -- The (internal number of the) accessing
     symbol of state STATE-NUM.  */
static const yytype_int16 yystos[] =
{
       0,     1,    11,    82,   106,   137,   147,   168,   182,   183,
     184,   185,   186,   187,   188,   189,   190,   231,   236,   237,
     238,   239,   240,   241,   242,   250,   251,   182,   183,   184,
     185,   186,   187,   188,   189,   190,   231,   236,   237,   238,
     239,   240,   241,   242,   250,   251,     1,    70,   180,   232,
     233,   234,   297,   298,    50,   110,    50,    88,   110,     1,
     189,   190,   231,     1,    33,    47,    94,   105,   145,   171,
     172,   266,   300,   110,     0,     8,     1,    58,    74,   144,
     191,   192,   232,   233,   234,   297,   298,   232,   109,   162,
       1,   137,   268,     1,   298,   298,     1,   112,   296,   296,
     296,   189,   190,   231,   128,   128,   266,   300,   107,   145,
     171,   145,   171,    70,    88,   110,    50,   298,     1,   183,
     191,   192,     1,    61,   123,   235,   298,   158,     1,    12,
     226,     1,    16,    72,   164,   193,   232,   137,   268,     1,
     219,   297,   299,   298,   296,   157,   298,     1,   297,   301,
     298,     1,   266,    88,   301,     1,   112,   295,   295,     1,
     119,   134,   252,   183,   235,     1,    31,    32,    52,    62,
      87,   100,   113,   137,   140,   142,   177,   178,   179,   195,
     223,   271,   272,   273,   274,   275,   276,   277,   278,   279,
     280,   281,   284,   285,   287,   288,   289,   290,   291,   292,
     293,   299,   303,   101,   298,   226,    63,     1,    10,   224,
     225,   193,   191,     1,   188,   219,   297,   299,   128,   109,
     297,   301,    70,    88,   301,   268,   295,    87,   298,   298,
     252,     1,   104,   294,   151,   294,   195,   223,   271,   272,
     273,   274,   275,   276,   277,   278,   279,   280,   281,   284,
     285,   287,   288,   289,   290,   291,   292,   293,   299,   303,
       1,    87,   272,   272,     1,   149,   271,   282,   283,   137,
       1,   190,   223,   137,     1,   170,   194,   215,    47,    81,
     109,     1,     3,     7,    18,    22,    28,    31,    46,    52,
      64,    66,    87,   121,   126,   148,   159,   161,   166,   302,
     303,   157,     1,   137,   269,   270,   299,     1,   243,   268,
       1,   228,   229,   271,   224,   225,     1,   271,   188,   128,
     219,    88,   301,   268,   162,   157,   137,   162,    37,   294,
       1,   254,   297,   298,     1,   299,   272,     1,    87,   271,
     282,   283,   271,     1,   282,    69,    75,   282,     1,    35,
      42,    84,   102,   153,   173,   286,   223,   128,   128,   271,
     194,   215,     1,   216,   220,     1,    34,   213,   214,   271,
     271,     1,   223,    87,   302,   303,   272,   272,   272,   272,
     272,    87,   142,     7,   126,   272,   272,     1,   292,   272,
     272,   165,   137,   269,   270,   299,   219,   213,   109,   166,
     243,   268,     1,    37,   246,     1,    65,    93,   190,   228,
     229,   271,   109,     1,   108,   169,   230,    77,   109,   301,
     268,   162,   188,     1,   253,   254,   188,   298,   254,   297,
       1,     5,     9,    17,    26,    27,    57,    80,    90,    96,
     116,   127,   129,   130,   136,   138,   143,   167,   305,   306,
     307,   308,   309,   311,   299,   151,    91,    69,    75,   271,
     286,   170,   162,   216,   220,     1,    25,   109,   125,   221,
     137,   298,   213,   214,   271,     1,    99,   211,    81,   142,
     272,   272,   292,   155,   137,   298,   190,   128,   269,   271,
     246,   154,     1,   137,   244,   245,    65,   228,   230,     1,
      73,   227,   271,   271,   268,   162,   188,     1,    11,   267,
     253,   254,     1,   146,   265,   312,   313,   314,   109,   137,
     305,   306,   307,   308,   309,   311,    85,    96,   138,     1,
      45,   310,   310,   310,     1,    23,    33,    41,    87,    97,
     255,   256,   257,   258,   259,   137,   299,   271,   271,    69,
     271,   305,   221,     1,    95,   114,   163,   222,     1,   190,
     216,     1,    37,   133,   217,   218,   211,    63,     1,   174,
     196,   197,   272,    81,   190,   223,   128,   166,     1,   137,
     247,   244,   245,   223,   109,   227,    13,    21,   162,   188,
     267,   267,    23,   105,   160,   265,   312,   313,   314,     1,
     297,   304,    23,    33,    41,    53,   128,   109,   253,     1,
     248,   249,   271,   310,   310,   310,   255,   256,   257,   258,
     259,   137,   131,   142,   298,     1,   256,   292,    69,   128,
     128,   222,   115,   125,   128,   128,   217,   218,   271,   137,
     223,   196,   197,     1,   198,   199,   200,   297,   272,   128,
     128,   271,   247,   248,   135,   128,   244,   188,   267,    92,
      23,    23,   297,   304,   137,   137,   131,   131,     1,   313,
     248,   249,   271,   128,   109,   230,   271,   268,   256,   128,
     217,   217,   219,     1,   176,   212,   198,   199,   200,   297,
     109,   162,   128,    74,   175,   267,    92,    92,   271,   248,
     137,   137,   313,   213,   248,   128,     1,    37,   122,   260,
     261,   128,   212,   271,   198,   137,     1,   214,   269,   128,
     128,   248,   219,   260,   261,    49,    74,     4,    24,    38,
       1,    87,    89,   263,     1,   201,   210,   297,   214,   214,
     128,   128,     1,    54,   101,   103,   118,   262,   262,   263,
      89,     1,    83,   264,   201,   210,   297,   128,     1,   117,
     202,     1,   259,   262,    93,   142,    20,   264,   264,    43,
     150,   202,    63,   226,   259,   223,     1,    76,   124,   141,
     203,   204,   203,   204,     1,     7,    14,    29,   205,   207,
     271,   205,   207,   271,   205,    15,    67,     1,   152,   208,
      15,    55,    81,   208,     1,    29,    56,    99,   103,   209,
       1,    14,   206,   207,   209,    67,   120,   206,   207,    55,
     208
};

  /* YYR1[YYN] -- Symbol number of symbol that rule YYN derives.  */
static const yytype_int16 yyr1[] =
{
       0,   181,   182,   182,   183,   183,   183,   184,   184,   184,
     184,   184,   184,   184,   184,   185,   185,   185,   185,   186,
     186,   186,   186,   187,   187,   188,   188,   188,   189,   189,
     189,   190,   190,   191,   191,   191,   192,   192,   193,   193,
     193,   193,   194,   194,   194,   195,   195,   196,   196,   196,
     197,   197,   198,   198,   198,   199,   199,   200,   200,   201,
     201,   202,   202,   202,   203,   203,   203,   203,   204,   204,
     204,   204,   205,   205,   205,   206,   206,   206,   207,   207,
     207,   207,   208,   208,   208,   209,   209,   209,   209,   209,
     210,   210,   210,   211,   211,   211,   212,   212,   212,   213,
     213,   213,   214,   214,   215,   215,   216,   216,   216,   216,
     217,   217,   217,   218,   218,   218,   219,   219,   219,   220,
     220,   220,   221,   221,   221,   221,   222,   222,   222,   222,
     222,   222,   223,   223,   223,   224,   224,   224,   225,   225,
     225,   225,   226,   226,   226,   227,   227,   227,   227,   228,
     228,   228,   229,   229,   230,   230,   230,   230,   231,   231,
     231,   231,   232,   232,   232,   233,   233,   234,   234,   235,
     235,   235,   235,   236,   236,   236,   237,   237,   238,   238,
     238,   238,   238,   239,   239,   240,   240,   241,   241,   242,
     242,   243,   243,   243,   243,   244,   244,   244,   245,   245,
     246,   246,   246,   246,   247,   247,   247,   248,   248,   248,
     249,   249,   250,   250,   251,   251,   251,   252,   252,   252,
     252,   253,   253,   253,   254,   254,   255,   255,   255,   256,
     256,   256,   257,   257,   258,   258,   258,   258,   258,   258,
     259,   259,   260,   260,   260,   261,   261,   261,   261,   261,
     261,   262,   262,   262,   262,   262,   262,   263,   263,   263,
     263,   264,   264,   264,   264,   265,   265,   266,   266,   266,
     266,   266,   266,   266,   266,   266,   267,   267,   267,   267,
     267,   268,   268,   268,   269,   269,   269,   270,   270,   270,
     271,   271,   271,   271,   271,   271,   271,   272,   272,   272,
     272,   272,   272,   272,   272,   272,   273,   273,   274,   274,
     274,   275,   275,   275,   275,   275,   275,   275,   275,   276,
     276,   276,   276,   276,   277,   277,   277,   278,   278,   278,
     278,   279,   279,   279,   279,   279,   280,   280,   280,   281,
     281,   282,   282,   282,   283,   283,   284,   284,   284,   284,
     284,   284,   284,   285,   285,   286,   286,   286,   286,   286,
     286,   286,   287,   287,   288,   288,   288,   288,   289,   289,
     290,   290,   290,   291,   291,   291,   292,   292,   293,   293,
     294,   294,   294,   295,   295,   295,   296,   296,   296,   297,
     297,   298,   298,   299,   299,   300,   300,   300,   301,   301,
     302,   302,   302,   302,   302,   302,   303,   303,   303,   304,
     304,   305,   305,   305,   306,   306,   306,   307,   307,   308,
     308,   309,   309,   309,   309,   309,   309,   309,   309,   310,
     310,   310,   311,   311,   311,   311,   311,   311,   311,   311,
     311,   311,   311,   311,   312,   312,   312,   313,   313,   313,
     314,   314,   314,   314,   314
};

  /* YYR2[YYN] -- Number of symbols on the right hand side of rule YYN.  */
static const yytype_int8 yyr2[] =
{
       0,     2,     2,     1,     2,     3,     2,     2,     1,     1,
       1,     1,     1,     1,     1,     2,     1,     1,     1,     2,
       1,     1,     1,     2,     4,     2,     1,     1,     2,     3,
       3,     2,     4,     2,     1,     3,     2,     7,     2,     1,
       1,     1,     2,     1,     0,     2,     1,     2,     1,     0,
       2,     2,     2,     1,     3,     2,     5,     2,     1,     2,
       4,     2,     3,     0,     2,     3,     6,     0,     2,     1,
       1,     1,     2,     1,     2,     2,     1,     2,     2,     2,
       2,     2,     2,     2,     0,     2,     2,     2,     1,     1,
       2,     1,     0,     2,     4,     0,     2,     2,     0,     2,
       1,     0,     2,     2,     2,     2,     2,     3,     5,     5,
       2,     1,     0,     2,     2,     4,     2,     1,     3,     2,
       2,     0,     2,     1,     1,     3,     2,     1,     2,     1,
       1,     0,     2,     3,     1,     2,     1,     0,     2,     2,
       4,     4,     2,     3,     0,     2,     2,     2,     0,     2,
       1,     3,     2,     3,     2,     1,     1,     0,     2,     2,
       3,     0,     2,     1,     3,     2,     5,     2,     2,     2,
       1,     1,     0,     2,     7,     9,     2,    11,     2,     8,
       9,    10,    11,     2,     4,     2,     4,     2,     4,     2,
       6,     2,     2,     3,     3,     2,     1,     3,     2,     3,
       2,     5,     7,     0,     2,     4,     0,     2,     1,     3,
       2,     2,     2,     6,     2,     3,     3,     2,     3,     5,
       3,     2,     1,     3,     2,     3,     2,     1,     0,     2,
       1,     2,     2,     1,     2,     2,     2,     1,     4,     1,
       2,     5,     2,     1,     0,     2,     2,     2,     2,     3,
       3,     2,     2,     2,     1,     1,     2,     2,     2,     3,
       0,     2,     2,     2,     0,     2,     2,     2,     1,     1,
       2,     2,     2,     2,     1,     0,     2,     3,     4,     4,
       0,     2,     3,     0,     2,     1,     3,     2,     3,     5,
       2,     1,     1,     1,     1,     1,     1,     2,     3,     1,
       1,     1,     1,     1,     1,     3,     2,     6,     2,     1,
       1,     2,     2,     2,     2,     3,     4,     1,     1,     2,
       1,     3,     3,     4,     2,     3,     3,     2,     6,     6,
       4,     2,     4,     3,     6,     5,     2,     5,     6,     2,
       5,     2,     1,     2,     2,     4,     2,     3,     3,     3,
       3,     3,     3,     2,     6,     2,     1,     1,     1,     1,
       1,     1,     2,     4,     2,     1,     1,     1,     2,     1,
       2,     1,     1,     2,     1,     1,     2,     1,     2,     1,
       2,     1,     0,     2,     3,     0,     2,     2,     0,     2,
       1,     2,     1,     2,     1,     2,     1,     0,     2,     1,
       2,     1,     1,     1,     1,     1,     2,     1,     0,     2,
       1,     2,     1,     1,     2,     1,     1,     2,     4,     2,
       1,     2,     2,     2,     1,     1,     3,     3,     2,     2,
       1,     0,     2,     1,     1,     1,     1,     1,     1,     2,
       1,     1,     1,     1,     2,     1,     0,     2,     1,     3,
       2,     6,     5,     5,     7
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
    case 177: /* INTLITERAL  */
#line 354 "bison.y"
           {
	 
}
#line 2841 "bison_parser.cpp"
        break;

    case 178: /* STRINGLITERAL  */
#line 350 "bison.y"
           {
	free( (((*yyvaluep).sval)) );
}
#line 2849 "bison_parser.cpp"
        break;

    case 179: /* FLOATLITERAL  */
#line 354 "bison.y"
           {
	 
}
#line 2857 "bison_parser.cpp"
        break;

    case 180: /* IDENTIFIER  */
#line 350 "bison.y"
           {
	free( (((*yyvaluep).sval)) );
}
#line 2865 "bison_parser.cpp"
        break;

    case 182: /* program  */
#line 358 "bison.y"
            { if(((*yyvaluep).program_t)!=NULL)((*yyvaluep).program_t)->deep_delete(); }
#line 2871 "bison_parser.cpp"
        break;

    case 183: /* stmtlist  */
#line 358 "bison.y"
            { if(((*yyvaluep).stmtlist_t)!=NULL)((*yyvaluep).stmtlist_t)->deep_delete(); }
#line 2877 "bison_parser.cpp"
        break;

    case 184: /* stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).stmt_t)!=NULL)((*yyvaluep).stmt_t)->deep_delete(); }
#line 2883 "bison_parser.cpp"
        break;

    case 185: /* create_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).create_stmt_t)!=NULL)((*yyvaluep).create_stmt_t)->deep_delete(); }
#line 2889 "bison_parser.cpp"
        break;

    case 186: /* drop_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).drop_stmt_t)!=NULL)((*yyvaluep).drop_stmt_t)->deep_delete(); }
#line 2895 "bison_parser.cpp"
        break;

    case 187: /* alter_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).alter_stmt_t)!=NULL)((*yyvaluep).alter_stmt_t)->deep_delete(); }
#line 2901 "bison_parser.cpp"
        break;

    case 188: /* select_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_stmt_t)!=NULL)((*yyvaluep).select_stmt_t)->deep_delete(); }
#line 2907 "bison_parser.cpp"
        break;

    case 189: /* select_with_parens  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_with_parens_t)!=NULL)((*yyvaluep).select_with_parens_t)->deep_delete(); }
#line 2913 "bison_parser.cpp"
        break;

    case 190: /* select_no_parens  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_no_parens_t)!=NULL)((*yyvaluep).select_no_parens_t)->deep_delete(); }
#line 2919 "bison_parser.cpp"
        break;

    case 191: /* select_clause_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_clause_list_t)!=NULL)((*yyvaluep).select_clause_list_t)->deep_delete(); }
#line 2925 "bison_parser.cpp"
        break;

    case 192: /* select_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_clause_t)!=NULL)((*yyvaluep).select_clause_t)->deep_delete(); }
#line 2931 "bison_parser.cpp"
        break;

    case 193: /* combine_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).combine_clause_t)!=NULL)((*yyvaluep).combine_clause_t)->deep_delete(); }
#line 2937 "bison_parser.cpp"
        break;

    case 194: /* opt_from_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_from_clause_t)!=NULL)((*yyvaluep).opt_from_clause_t)->deep_delete(); }
#line 2943 "bison_parser.cpp"
        break;

    case 195: /* select_target  */
#line 358 "bison.y"
            { if(((*yyvaluep).select_target_t)!=NULL)((*yyvaluep).select_target_t)->deep_delete(); }
#line 2949 "bison_parser.cpp"
        break;

    case 196: /* opt_window_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_window_clause_t)!=NULL)((*yyvaluep).opt_window_clause_t)->deep_delete(); }
#line 2955 "bison_parser.cpp"
        break;

    case 197: /* window_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).window_clause_t)!=NULL)((*yyvaluep).window_clause_t)->deep_delete(); }
#line 2961 "bison_parser.cpp"
        break;

    case 198: /* window_def_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).window_def_list_t)!=NULL)((*yyvaluep).window_def_list_t)->deep_delete(); }
#line 2967 "bison_parser.cpp"
        break;

    case 199: /* window_def  */
#line 358 "bison.y"
            { if(((*yyvaluep).window_def_t)!=NULL)((*yyvaluep).window_def_t)->deep_delete(); }
#line 2973 "bison_parser.cpp"
        break;

    case 200: /* window_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).window_name_t)!=NULL)((*yyvaluep).window_name_t)->deep_delete(); }
#line 2979 "bison_parser.cpp"
        break;

    case 201: /* window  */
#line 358 "bison.y"
            { if(((*yyvaluep).window_t)!=NULL)((*yyvaluep).window_t)->deep_delete(); }
#line 2985 "bison_parser.cpp"
        break;

    case 202: /* opt_partition  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_partition_t)!=NULL)((*yyvaluep).opt_partition_t)->deep_delete(); }
#line 2991 "bison_parser.cpp"
        break;

    case 203: /* opt_frame_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_frame_clause_t)!=NULL)((*yyvaluep).opt_frame_clause_t)->deep_delete(); }
#line 2997 "bison_parser.cpp"
        break;

    case 204: /* range_or_rows  */
#line 358 "bison.y"
            { if(((*yyvaluep).range_or_rows_t)!=NULL)((*yyvaluep).range_or_rows_t)->deep_delete(); }
#line 3003 "bison_parser.cpp"
        break;

    case 205: /* frame_bound_start  */
#line 358 "bison.y"
            { if(((*yyvaluep).frame_bound_start_t)!=NULL)((*yyvaluep).frame_bound_start_t)->deep_delete(); }
#line 3009 "bison_parser.cpp"
        break;

    case 206: /* frame_bound_end  */
#line 358 "bison.y"
            { if(((*yyvaluep).frame_bound_end_t)!=NULL)((*yyvaluep).frame_bound_end_t)->deep_delete(); }
#line 3015 "bison_parser.cpp"
        break;

    case 207: /* frame_bound  */
#line 358 "bison.y"
            { if(((*yyvaluep).frame_bound_t)!=NULL)((*yyvaluep).frame_bound_t)->deep_delete(); }
#line 3021 "bison_parser.cpp"
        break;

    case 208: /* opt_frame_exclude  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_frame_exclude_t)!=NULL)((*yyvaluep).opt_frame_exclude_t)->deep_delete(); }
#line 3027 "bison_parser.cpp"
        break;

    case 209: /* frame_exclude  */
#line 358 "bison.y"
            { if(((*yyvaluep).frame_exclude_t)!=NULL)((*yyvaluep).frame_exclude_t)->deep_delete(); }
#line 3033 "bison_parser.cpp"
        break;

    case 210: /* opt_exist_window_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_exist_window_name_t)!=NULL)((*yyvaluep).opt_exist_window_name_t)->deep_delete(); }
#line 3039 "bison_parser.cpp"
        break;

    case 211: /* opt_group_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_group_clause_t)!=NULL)((*yyvaluep).opt_group_clause_t)->deep_delete(); }
#line 3045 "bison_parser.cpp"
        break;

    case 212: /* opt_having_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_having_clause_t)!=NULL)((*yyvaluep).opt_having_clause_t)->deep_delete(); }
#line 3051 "bison_parser.cpp"
        break;

    case 213: /* opt_where_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_where_clause_t)!=NULL)((*yyvaluep).opt_where_clause_t)->deep_delete(); }
#line 3057 "bison_parser.cpp"
        break;

    case 214: /* where_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).where_clause_t)!=NULL)((*yyvaluep).where_clause_t)->deep_delete(); }
#line 3063 "bison_parser.cpp"
        break;

    case 215: /* from_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).from_clause_t)!=NULL)((*yyvaluep).from_clause_t)->deep_delete(); }
#line 3069 "bison_parser.cpp"
        break;

    case 216: /* table_ref  */
#line 358 "bison.y"
            { if(((*yyvaluep).table_ref_t)!=NULL)((*yyvaluep).table_ref_t)->deep_delete(); }
#line 3075 "bison_parser.cpp"
        break;

    case 217: /* opt_on_or_using  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_on_or_using_t)!=NULL)((*yyvaluep).opt_on_or_using_t)->deep_delete(); }
#line 3081 "bison_parser.cpp"
        break;

    case 218: /* on_or_using  */
#line 358 "bison.y"
            { if(((*yyvaluep).on_or_using_t)!=NULL)((*yyvaluep).on_or_using_t)->deep_delete(); }
#line 3087 "bison_parser.cpp"
        break;

    case 219: /* column_name_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_name_list_t)!=NULL)((*yyvaluep).column_name_list_t)->deep_delete(); }
#line 3093 "bison_parser.cpp"
        break;

    case 220: /* opt_table_prefix  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_table_prefix_t)!=NULL)((*yyvaluep).opt_table_prefix_t)->deep_delete(); }
#line 3099 "bison_parser.cpp"
        break;

    case 221: /* join_op  */
#line 358 "bison.y"
            { if(((*yyvaluep).join_op_t)!=NULL)((*yyvaluep).join_op_t)->deep_delete(); }
#line 3105 "bison_parser.cpp"
        break;

    case 222: /* opt_join_type  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_join_type_t)!=NULL)((*yyvaluep).opt_join_type_t)->deep_delete(); }
#line 3111 "bison_parser.cpp"
        break;

    case 223: /* expr_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).expr_list_t)!=NULL)((*yyvaluep).expr_list_t)->deep_delete(); }
#line 3117 "bison_parser.cpp"
        break;

    case 224: /* opt_limit_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_limit_clause_t)!=NULL)((*yyvaluep).opt_limit_clause_t)->deep_delete(); }
#line 3123 "bison_parser.cpp"
        break;

    case 225: /* limit_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).limit_clause_t)!=NULL)((*yyvaluep).limit_clause_t)->deep_delete(); }
#line 3129 "bison_parser.cpp"
        break;

    case 226: /* opt_order_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_order_clause_t)!=NULL)((*yyvaluep).opt_order_clause_t)->deep_delete(); }
#line 3135 "bison_parser.cpp"
        break;

    case 227: /* opt_order_nulls  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_order_nulls_t)!=NULL)((*yyvaluep).opt_order_nulls_t)->deep_delete(); }
#line 3141 "bison_parser.cpp"
        break;

    case 228: /* order_item_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).order_item_list_t)!=NULL)((*yyvaluep).order_item_list_t)->deep_delete(); }
#line 3147 "bison_parser.cpp"
        break;

    case 229: /* order_item  */
#line 358 "bison.y"
            { if(((*yyvaluep).order_item_t)!=NULL)((*yyvaluep).order_item_t)->deep_delete(); }
#line 3153 "bison_parser.cpp"
        break;

    case 230: /* opt_order_behavior  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_order_behavior_t)!=NULL)((*yyvaluep).opt_order_behavior_t)->deep_delete(); }
#line 3159 "bison_parser.cpp"
        break;

    case 231: /* opt_with_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_with_clause_t)!=NULL)((*yyvaluep).opt_with_clause_t)->deep_delete(); }
#line 3165 "bison_parser.cpp"
        break;

    case 232: /* cte_table_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).cte_table_list_t)!=NULL)((*yyvaluep).cte_table_list_t)->deep_delete(); }
#line 3171 "bison_parser.cpp"
        break;

    case 233: /* cte_table  */
#line 358 "bison.y"
            { if(((*yyvaluep).cte_table_t)!=NULL)((*yyvaluep).cte_table_t)->deep_delete(); }
#line 3177 "bison_parser.cpp"
        break;

    case 234: /* cte_table_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).cte_table_name_t)!=NULL)((*yyvaluep).cte_table_name_t)->deep_delete(); }
#line 3183 "bison_parser.cpp"
        break;

    case 235: /* opt_all_or_distinct  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_all_or_distinct_t)!=NULL)((*yyvaluep).opt_all_or_distinct_t)->deep_delete(); }
#line 3189 "bison_parser.cpp"
        break;

    case 236: /* create_table_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).create_table_stmt_t)!=NULL)((*yyvaluep).create_table_stmt_t)->deep_delete(); }
#line 3195 "bison_parser.cpp"
        break;

    case 237: /* create_index_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).create_index_stmt_t)!=NULL)((*yyvaluep).create_index_stmt_t)->deep_delete(); }
#line 3201 "bison_parser.cpp"
        break;

    case 238: /* create_view_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).create_view_stmt_t)!=NULL)((*yyvaluep).create_view_stmt_t)->deep_delete(); }
#line 3207 "bison_parser.cpp"
        break;

    case 239: /* drop_index_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).drop_index_stmt_t)!=NULL)((*yyvaluep).drop_index_stmt_t)->deep_delete(); }
#line 3213 "bison_parser.cpp"
        break;

    case 240: /* drop_table_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).drop_table_stmt_t)!=NULL)((*yyvaluep).drop_table_stmt_t)->deep_delete(); }
#line 3219 "bison_parser.cpp"
        break;

    case 241: /* drop_view_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).drop_view_stmt_t)!=NULL)((*yyvaluep).drop_view_stmt_t)->deep_delete(); }
#line 3225 "bison_parser.cpp"
        break;

    case 242: /* insert_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).insert_stmt_t)!=NULL)((*yyvaluep).insert_stmt_t)->deep_delete(); }
#line 3231 "bison_parser.cpp"
        break;

    case 243: /* insert_rest  */
#line 358 "bison.y"
            { if(((*yyvaluep).insert_rest_t)!=NULL)((*yyvaluep).insert_rest_t)->deep_delete(); }
#line 3237 "bison_parser.cpp"
        break;

    case 244: /* super_values_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).super_values_list_t)!=NULL)((*yyvaluep).super_values_list_t)->deep_delete(); }
#line 3243 "bison_parser.cpp"
        break;

    case 245: /* values_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).values_list_t)!=NULL)((*yyvaluep).values_list_t)->deep_delete(); }
#line 3249 "bison_parser.cpp"
        break;

    case 246: /* opt_on_conflict  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_on_conflict_t)!=NULL)((*yyvaluep).opt_on_conflict_t)->deep_delete(); }
#line 3255 "bison_parser.cpp"
        break;

    case 247: /* opt_conflict_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_conflict_expr_t)!=NULL)((*yyvaluep).opt_conflict_expr_t)->deep_delete(); }
#line 3261 "bison_parser.cpp"
        break;

    case 248: /* indexed_column_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).indexed_column_list_t)!=NULL)((*yyvaluep).indexed_column_list_t)->deep_delete(); }
#line 3267 "bison_parser.cpp"
        break;

    case 249: /* indexed_column  */
#line 358 "bison.y"
            { if(((*yyvaluep).indexed_column_t)!=NULL)((*yyvaluep).indexed_column_t)->deep_delete(); }
#line 3273 "bison_parser.cpp"
        break;

    case 250: /* update_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).update_stmt_t)!=NULL)((*yyvaluep).update_stmt_t)->deep_delete(); }
#line 3279 "bison_parser.cpp"
        break;

    case 251: /* reindex_stmt  */
#line 358 "bison.y"
            { if(((*yyvaluep).reindex_stmt_t)!=NULL)((*yyvaluep).reindex_stmt_t)->deep_delete(); }
#line 3285 "bison_parser.cpp"
        break;

    case 252: /* alter_action  */
#line 358 "bison.y"
            { if(((*yyvaluep).alter_action_t)!=NULL)((*yyvaluep).alter_action_t)->deep_delete(); }
#line 3291 "bison_parser.cpp"
        break;

    case 253: /* column_def_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_def_list_t)!=NULL)((*yyvaluep).column_def_list_t)->deep_delete(); }
#line 3297 "bison_parser.cpp"
        break;

    case 254: /* column_def  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_def_t)!=NULL)((*yyvaluep).column_def_t)->deep_delete(); }
#line 3303 "bison_parser.cpp"
        break;

    case 255: /* opt_column_constraint_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_column_constraint_list_t)!=NULL)((*yyvaluep).opt_column_constraint_list_t)->deep_delete(); }
#line 3309 "bison_parser.cpp"
        break;

    case 256: /* column_constraint_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_constraint_list_t)!=NULL)((*yyvaluep).column_constraint_list_t)->deep_delete(); }
#line 3315 "bison_parser.cpp"
        break;

    case 257: /* column_constraint  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_constraint_t)!=NULL)((*yyvaluep).column_constraint_t)->deep_delete(); }
#line 3321 "bison_parser.cpp"
        break;

    case 258: /* constraint_type  */
#line 358 "bison.y"
            { if(((*yyvaluep).constraint_type_t)!=NULL)((*yyvaluep).constraint_type_t)->deep_delete(); }
#line 3327 "bison_parser.cpp"
        break;

    case 259: /* foreign_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).foreign_clause_t)!=NULL)((*yyvaluep).foreign_clause_t)->deep_delete(); }
#line 3333 "bison_parser.cpp"
        break;

    case 260: /* opt_foreign_key_actions  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_foreign_key_actions_t)!=NULL)((*yyvaluep).opt_foreign_key_actions_t)->deep_delete(); }
#line 3339 "bison_parser.cpp"
        break;

    case 261: /* foreign_key_actions  */
#line 358 "bison.y"
            { if(((*yyvaluep).foreign_key_actions_t)!=NULL)((*yyvaluep).foreign_key_actions_t)->deep_delete(); }
#line 3345 "bison_parser.cpp"
        break;

    case 262: /* key_actions  */
#line 358 "bison.y"
            { if(((*yyvaluep).key_actions_t)!=NULL)((*yyvaluep).key_actions_t)->deep_delete(); }
#line 3351 "bison_parser.cpp"
        break;

    case 263: /* opt_constraint_attribute_spec  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_constraint_attribute_spec_t)!=NULL)((*yyvaluep).opt_constraint_attribute_spec_t)->deep_delete(); }
#line 3357 "bison_parser.cpp"
        break;

    case 264: /* opt_initial_time  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_initial_time_t)!=NULL)((*yyvaluep).opt_initial_time_t)->deep_delete(); }
#line 3363 "bison_parser.cpp"
        break;

    case 265: /* constraint_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).constraint_name_t)!=NULL)((*yyvaluep).constraint_name_t)->deep_delete(); }
#line 3369 "bison_parser.cpp"
        break;

    case 266: /* opt_temp  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_temp_t)!=NULL)((*yyvaluep).opt_temp_t)->deep_delete(); }
#line 3375 "bison_parser.cpp"
        break;

    case 267: /* opt_check_option  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_check_option_t)!=NULL)((*yyvaluep).opt_check_option_t)->deep_delete(); }
#line 3381 "bison_parser.cpp"
        break;

    case 268: /* opt_column_name_list_p  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_column_name_list_p_t)!=NULL)((*yyvaluep).opt_column_name_list_p_t)->deep_delete(); }
#line 3387 "bison_parser.cpp"
        break;

    case 269: /* set_clause_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).set_clause_list_t)!=NULL)((*yyvaluep).set_clause_list_t)->deep_delete(); }
#line 3393 "bison_parser.cpp"
        break;

    case 270: /* set_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).set_clause_t)!=NULL)((*yyvaluep).set_clause_t)->deep_delete(); }
#line 3399 "bison_parser.cpp"
        break;

    case 271: /* expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).expr_t)!=NULL)((*yyvaluep).expr_t)->deep_delete(); }
#line 3405 "bison_parser.cpp"
        break;

    case 272: /* operand  */
#line 358 "bison.y"
            { if(((*yyvaluep).operand_t)!=NULL)((*yyvaluep).operand_t)->deep_delete(); }
#line 3411 "bison_parser.cpp"
        break;

    case 273: /* cast_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).cast_expr_t)!=NULL)((*yyvaluep).cast_expr_t)->deep_delete(); }
#line 3417 "bison_parser.cpp"
        break;

    case 274: /* scalar_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).scalar_expr_t)!=NULL)((*yyvaluep).scalar_expr_t)->deep_delete(); }
#line 3423 "bison_parser.cpp"
        break;

    case 275: /* unary_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).unary_expr_t)!=NULL)((*yyvaluep).unary_expr_t)->deep_delete(); }
#line 3429 "bison_parser.cpp"
        break;

    case 276: /* binary_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).binary_expr_t)!=NULL)((*yyvaluep).binary_expr_t)->deep_delete(); }
#line 3435 "bison_parser.cpp"
        break;

    case 277: /* logic_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).logic_expr_t)!=NULL)((*yyvaluep).logic_expr_t)->deep_delete(); }
#line 3441 "bison_parser.cpp"
        break;

    case 278: /* in_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).in_expr_t)!=NULL)((*yyvaluep).in_expr_t)->deep_delete(); }
#line 3447 "bison_parser.cpp"
        break;

    case 279: /* case_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).case_expr_t)!=NULL)((*yyvaluep).case_expr_t)->deep_delete(); }
#line 3453 "bison_parser.cpp"
        break;

    case 280: /* between_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).between_expr_t)!=NULL)((*yyvaluep).between_expr_t)->deep_delete(); }
#line 3459 "bison_parser.cpp"
        break;

    case 281: /* exists_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).exists_expr_t)!=NULL)((*yyvaluep).exists_expr_t)->deep_delete(); }
#line 3465 "bison_parser.cpp"
        break;

    case 282: /* case_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).case_list_t)!=NULL)((*yyvaluep).case_list_t)->deep_delete(); }
#line 3471 "bison_parser.cpp"
        break;

    case 283: /* case_clause  */
#line 358 "bison.y"
            { if(((*yyvaluep).case_clause_t)!=NULL)((*yyvaluep).case_clause_t)->deep_delete(); }
#line 3477 "bison_parser.cpp"
        break;

    case 284: /* comp_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).comp_expr_t)!=NULL)((*yyvaluep).comp_expr_t)->deep_delete(); }
#line 3483 "bison_parser.cpp"
        break;

    case 285: /* extract_expr  */
#line 358 "bison.y"
            { if(((*yyvaluep).extract_expr_t)!=NULL)((*yyvaluep).extract_expr_t)->deep_delete(); }
#line 3489 "bison_parser.cpp"
        break;

    case 286: /* datetime_field  */
#line 358 "bison.y"
            { if(((*yyvaluep).datetime_field_t)!=NULL)((*yyvaluep).datetime_field_t)->deep_delete(); }
#line 3495 "bison_parser.cpp"
        break;

    case 287: /* array_index  */
#line 358 "bison.y"
            { if(((*yyvaluep).array_index_t)!=NULL)((*yyvaluep).array_index_t)->deep_delete(); }
#line 3501 "bison_parser.cpp"
        break;

    case 288: /* literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).literal_t)!=NULL)((*yyvaluep).literal_t)->deep_delete(); }
#line 3507 "bison_parser.cpp"
        break;

    case 289: /* string_literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).string_literal_t)!=NULL)((*yyvaluep).string_literal_t)->deep_delete(); }
#line 3513 "bison_parser.cpp"
        break;

    case 290: /* bool_literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).bool_literal_t)!=NULL)((*yyvaluep).bool_literal_t)->deep_delete(); }
#line 3519 "bison_parser.cpp"
        break;

    case 291: /* num_literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).num_literal_t)!=NULL)((*yyvaluep).num_literal_t)->deep_delete(); }
#line 3525 "bison_parser.cpp"
        break;

    case 292: /* int_literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).int_literal_t)!=NULL)((*yyvaluep).int_literal_t)->deep_delete(); }
#line 3531 "bison_parser.cpp"
        break;

    case 293: /* float_literal  */
#line 358 "bison.y"
            { if(((*yyvaluep).float_literal_t)!=NULL)((*yyvaluep).float_literal_t)->deep_delete(); }
#line 3537 "bison_parser.cpp"
        break;

    case 294: /* opt_column  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_column_t)!=NULL)((*yyvaluep).opt_column_t)->deep_delete(); }
#line 3543 "bison_parser.cpp"
        break;

    case 295: /* opt_if_not_exist  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_if_not_exist_t)!=NULL)((*yyvaluep).opt_if_not_exist_t)->deep_delete(); }
#line 3549 "bison_parser.cpp"
        break;

    case 296: /* opt_if_exist  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_if_exist_t)!=NULL)((*yyvaluep).opt_if_exist_t)->deep_delete(); }
#line 3555 "bison_parser.cpp"
        break;

    case 297: /* identifier  */
#line 358 "bison.y"
            { if(((*yyvaluep).identifier_t)!=NULL)((*yyvaluep).identifier_t)->deep_delete(); }
#line 3561 "bison_parser.cpp"
        break;

    case 298: /* table_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).table_name_t)!=NULL)((*yyvaluep).table_name_t)->deep_delete(); }
#line 3567 "bison_parser.cpp"
        break;

    case 299: /* column_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).column_name_t)!=NULL)((*yyvaluep).column_name_t)->deep_delete(); }
#line 3573 "bison_parser.cpp"
        break;

    case 300: /* opt_unique  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_unique_t)!=NULL)((*yyvaluep).opt_unique_t)->deep_delete(); }
#line 3579 "bison_parser.cpp"
        break;

    case 301: /* view_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).view_name_t)!=NULL)((*yyvaluep).view_name_t)->deep_delete(); }
#line 3585 "bison_parser.cpp"
        break;

    case 302: /* binary_op  */
#line 358 "bison.y"
            { if(((*yyvaluep).binary_op_t)!=NULL)((*yyvaluep).binary_op_t)->deep_delete(); }
#line 3591 "bison_parser.cpp"
        break;

    case 303: /* opt_not  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_not_t)!=NULL)((*yyvaluep).opt_not_t)->deep_delete(); }
#line 3597 "bison_parser.cpp"
        break;

    case 304: /* name  */
#line 358 "bison.y"
            { if(((*yyvaluep).name_t)!=NULL)((*yyvaluep).name_t)->deep_delete(); }
#line 3603 "bison_parser.cpp"
        break;

    case 305: /* type_name  */
#line 358 "bison.y"
            { if(((*yyvaluep).type_name_t)!=NULL)((*yyvaluep).type_name_t)->deep_delete(); }
#line 3609 "bison_parser.cpp"
        break;

    case 306: /* character_type  */
#line 358 "bison.y"
            { if(((*yyvaluep).character_type_t)!=NULL)((*yyvaluep).character_type_t)->deep_delete(); }
#line 3615 "bison_parser.cpp"
        break;

    case 307: /* character_with_length  */
#line 358 "bison.y"
            { if(((*yyvaluep).character_with_length_t)!=NULL)((*yyvaluep).character_with_length_t)->deep_delete(); }
#line 3621 "bison_parser.cpp"
        break;

    case 308: /* character_without_length  */
#line 358 "bison.y"
            { if(((*yyvaluep).character_without_length_t)!=NULL)((*yyvaluep).character_without_length_t)->deep_delete(); }
#line 3627 "bison_parser.cpp"
        break;

    case 309: /* character_conflicta  */
#line 358 "bison.y"
            { if(((*yyvaluep).character_conflicta_t)!=NULL)((*yyvaluep).character_conflicta_t)->deep_delete(); }
#line 3633 "bison_parser.cpp"
        break;

    case 310: /* opt_varying  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_varying_t)!=NULL)((*yyvaluep).opt_varying_t)->deep_delete(); }
#line 3639 "bison_parser.cpp"
        break;

    case 311: /* numeric_type  */
#line 358 "bison.y"
            { if(((*yyvaluep).numeric_type_t)!=NULL)((*yyvaluep).numeric_type_t)->deep_delete(); }
#line 3645 "bison_parser.cpp"
        break;

    case 312: /* opt_table_constraint_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).opt_table_constraint_list_t)!=NULL)((*yyvaluep).opt_table_constraint_list_t)->deep_delete(); }
#line 3651 "bison_parser.cpp"
        break;

    case 313: /* table_constraint_list  */
#line 358 "bison.y"
            { if(((*yyvaluep).table_constraint_list_t)!=NULL)((*yyvaluep).table_constraint_list_t)->deep_delete(); }
#line 3657 "bison_parser.cpp"
        break;

    case 314: /* table_constraint  */
#line 358 "bison.y"
            { if(((*yyvaluep).table_constraint_t)!=NULL)((*yyvaluep).table_constraint_t)->deep_delete(); }
#line 3663 "bison_parser.cpp"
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

#line 3781 "bison_parser.cpp"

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
#line 362 "bison.y"
                  { (yyval.program_t) = (yyvsp[0].program_t); }
#line 3980 "bison_parser.cpp"
    break;

  case 3:
#line 363 "bison.y"
                  {
		(yyval.program_t) = result;
		(yyval.program_t)->case_idx_ = CASE0;
		(yyval.program_t)->stmtlist_ = (yyvsp[0].stmtlist_t);
				(yyval.program_t) = NULL;

	}
#line 3992 "bison_parser.cpp"
    break;

  case 4:
#line 373 "bison.y"
                   { (yyval.stmtlist_t) = (yyvsp[0].stmtlist_t); }
#line 3998 "bison_parser.cpp"
    break;

  case 5:
#line 374 "bison.y"
                               {
		(yyval.stmtlist_t) = new Stmtlist();
		(yyval.stmtlist_t)->case_idx_ = CASE0;
		(yyval.stmtlist_t)->stmt_ = (yyvsp[-2].stmt_t);
		(yyval.stmtlist_t)->stmtlist_ = (yyvsp[0].stmtlist_t);
		
	}
#line 4010 "bison_parser.cpp"
    break;

  case 6:
#line 381 "bison.y"
                      {
		(yyval.stmtlist_t) = new Stmtlist();
		(yyval.stmtlist_t)->case_idx_ = CASE1;
		(yyval.stmtlist_t)->stmt_ = (yyvsp[-1].stmt_t);
		
	}
#line 4021 "bison_parser.cpp"
    break;

  case 7:
#line 390 "bison.y"
               { (yyval.stmt_t) = (yyvsp[0].stmt_t); }
#line 4027 "bison_parser.cpp"
    break;

  case 8:
#line 391 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE0;
		(yyval.stmt_t)->create_stmt_ = (yyvsp[0].create_stmt_t);
		
	}
#line 4038 "bison_parser.cpp"
    break;

  case 9:
#line 397 "bison.y"
                   {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE1;
		(yyval.stmt_t)->drop_stmt_ = (yyvsp[0].drop_stmt_t);
		
	}
#line 4049 "bison_parser.cpp"
    break;

  case 10:
#line 403 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE2;
		(yyval.stmt_t)->select_stmt_ = (yyvsp[0].select_stmt_t);
		
	}
#line 4060 "bison_parser.cpp"
    break;

  case 11:
#line 409 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE3;
		(yyval.stmt_t)->update_stmt_ = (yyvsp[0].update_stmt_t);
		
	}
#line 4071 "bison_parser.cpp"
    break;

  case 12:
#line 415 "bison.y"
                     {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE4;
		(yyval.stmt_t)->insert_stmt_ = (yyvsp[0].insert_stmt_t);
		
	}
#line 4082 "bison_parser.cpp"
    break;

  case 13:
#line 421 "bison.y"
                    {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE5;
		(yyval.stmt_t)->alter_stmt_ = (yyvsp[0].alter_stmt_t);
		
	}
#line 4093 "bison_parser.cpp"
    break;

  case 14:
#line 427 "bison.y"
                      {
		(yyval.stmt_t) = new Stmt();
		(yyval.stmt_t)->case_idx_ = CASE6;
		(yyval.stmt_t)->reindex_stmt_ = (yyvsp[0].reindex_stmt_t);
		
	}
#line 4104 "bison_parser.cpp"
    break;

  case 15:
#line 436 "bison.y"
                      { (yyval.create_stmt_t) = (yyvsp[0].create_stmt_t); }
#line 4110 "bison_parser.cpp"
    break;

  case 16:
#line 437 "bison.y"
                           {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE0;
		(yyval.create_stmt_t)->create_table_stmt_ = (yyvsp[0].create_table_stmt_t);
		
	}
#line 4121 "bison_parser.cpp"
    break;

  case 17:
#line 443 "bison.y"
                           {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE1;
		(yyval.create_stmt_t)->create_index_stmt_ = (yyvsp[0].create_index_stmt_t);
		
	}
#line 4132 "bison_parser.cpp"
    break;

  case 18:
#line 449 "bison.y"
                          {
		(yyval.create_stmt_t) = new CreateStmt();
		(yyval.create_stmt_t)->case_idx_ = CASE2;
		(yyval.create_stmt_t)->create_view_stmt_ = (yyvsp[0].create_view_stmt_t);
		
	}
#line 4143 "bison_parser.cpp"
    break;

  case 19:
#line 458 "bison.y"
                    { (yyval.drop_stmt_t) = (yyvsp[0].drop_stmt_t); }
#line 4149 "bison_parser.cpp"
    break;

  case 20:
#line 459 "bison.y"
                         {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_stmt_t)->drop_index_stmt_ = (yyvsp[0].drop_index_stmt_t);
		
	}
#line 4160 "bison_parser.cpp"
    break;

  case 21:
#line 465 "bison.y"
                         {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE1;
		(yyval.drop_stmt_t)->drop_table_stmt_ = (yyvsp[0].drop_table_stmt_t);
		
	}
#line 4171 "bison_parser.cpp"
    break;

  case 22:
#line 471 "bison.y"
                        {
		(yyval.drop_stmt_t) = new DropStmt();
		(yyval.drop_stmt_t)->case_idx_ = CASE2;
		(yyval.drop_stmt_t)->drop_view_stmt_ = (yyvsp[0].drop_view_stmt_t);
		
	}
#line 4182 "bison_parser.cpp"
    break;

  case 23:
#line 480 "bison.y"
                     { (yyval.alter_stmt_t) = (yyvsp[0].alter_stmt_t); }
#line 4188 "bison_parser.cpp"
    break;

  case 24:
#line 481 "bison.y"
                                             {
		(yyval.alter_stmt_t) = new AlterStmt();
		(yyval.alter_stmt_t)->case_idx_ = CASE0;
		(yyval.alter_stmt_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.alter_stmt_t)->alter_action_ = (yyvsp[0].alter_action_t);
		
	}
#line 4200 "bison_parser.cpp"
    break;

  case 25:
#line 491 "bison.y"
                      { (yyval.select_stmt_t) = (yyvsp[0].select_stmt_t); }
#line 4206 "bison_parser.cpp"
    break;

  case 26:
#line 492 "bison.y"
                                      {
		(yyval.select_stmt_t) = new SelectStmt();
		(yyval.select_stmt_t)->case_idx_ = CASE0;
		(yyval.select_stmt_t)->select_no_parens_ = (yyvsp[0].select_no_parens_t);
		
	}
#line 4217 "bison_parser.cpp"
    break;

  case 27:
#line 498 "bison.y"
                                        {
		(yyval.select_stmt_t) = new SelectStmt();
		(yyval.select_stmt_t)->case_idx_ = CASE1;
		(yyval.select_stmt_t)->select_with_parens_ = (yyvsp[0].select_with_parens_t);
		
	}
#line 4228 "bison_parser.cpp"
    break;

  case 28:
#line 507 "bison.y"
                             { (yyval.select_with_parens_t) = (yyvsp[0].select_with_parens_t); }
#line 4234 "bison_parser.cpp"
    break;

  case 29:
#line 508 "bison.y"
                                      {
		(yyval.select_with_parens_t) = new SelectWithParens();
		(yyval.select_with_parens_t)->case_idx_ = CASE0;
		(yyval.select_with_parens_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 4245 "bison_parser.cpp"
    break;

  case 30:
#line 514 "bison.y"
                                        {
		(yyval.select_with_parens_t) = new SelectWithParens();
		(yyval.select_with_parens_t)->case_idx_ = CASE1;
		(yyval.select_with_parens_t)->select_with_parens_ = (yyvsp[-1].select_with_parens_t);
		
	}
#line 4256 "bison_parser.cpp"
    break;

  case 31:
#line 523 "bison.y"
                           { (yyval.select_no_parens_t) = (yyvsp[0].select_no_parens_t); }
#line 4262 "bison_parser.cpp"
    break;

  case 32:
#line 524 "bison.y"
                                                                              {
		(yyval.select_no_parens_t) = new SelectNoParens();
		(yyval.select_no_parens_t)->case_idx_ = CASE0;
		(yyval.select_no_parens_t)->opt_with_clause_ = (yyvsp[-3].opt_with_clause_t);
		(yyval.select_no_parens_t)->select_clause_list_ = (yyvsp[-2].select_clause_list_t);
		(yyval.select_no_parens_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.select_no_parens_t)->opt_limit_clause_ = (yyvsp[0].opt_limit_clause_t);
		
	}
#line 4276 "bison_parser.cpp"
    break;

  case 33:
#line 536 "bison.y"
                             { (yyval.select_clause_list_t) = (yyvsp[0].select_clause_list_t); }
#line 4282 "bison_parser.cpp"
    break;

  case 34:
#line 537 "bison.y"
                       {
		(yyval.select_clause_list_t) = new SelectClauseList();
		(yyval.select_clause_list_t)->case_idx_ = CASE0;
		(yyval.select_clause_list_t)->select_clause_ = (yyvsp[0].select_clause_t);
		
	}
#line 4293 "bison_parser.cpp"
    break;

  case 35:
#line 543 "bison.y"
                                                         {
		(yyval.select_clause_list_t) = new SelectClauseList();
		(yyval.select_clause_list_t)->case_idx_ = CASE1;
		(yyval.select_clause_list_t)->select_clause_ = (yyvsp[-2].select_clause_t);
		(yyval.select_clause_list_t)->combine_clause_ = (yyvsp[-1].combine_clause_t);
		(yyval.select_clause_list_t)->select_clause_list_ = (yyvsp[0].select_clause_list_t);
		
	}
#line 4306 "bison_parser.cpp"
    break;

  case 36:
#line 554 "bison.y"
                        { (yyval.select_clause_t) = (yyvsp[0].select_clause_t); }
#line 4312 "bison_parser.cpp"
    break;

  case 37:
#line 555 "bison.y"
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
#line 4328 "bison_parser.cpp"
    break;

  case 38:
#line 569 "bison.y"
                         { (yyval.combine_clause_t) = (yyvsp[0].combine_clause_t); }
#line 4334 "bison_parser.cpp"
    break;

  case 39:
#line 570 "bison.y"
               {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE0;
		
	}
#line 4344 "bison_parser.cpp"
    break;

  case 40:
#line 575 "bison.y"
                   {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE1;
		
	}
#line 4354 "bison_parser.cpp"
    break;

  case 41:
#line 580 "bison.y"
                {
		(yyval.combine_clause_t) = new CombineClause();
		(yyval.combine_clause_t)->case_idx_ = CASE2;
		
	}
#line 4364 "bison_parser.cpp"
    break;

  case 42:
#line 588 "bison.y"
                          { (yyval.opt_from_clause_t) = (yyvsp[0].opt_from_clause_t); }
#line 4370 "bison_parser.cpp"
    break;

  case 43:
#line 589 "bison.y"
                     {
		(yyval.opt_from_clause_t) = new OptFromClause();
		(yyval.opt_from_clause_t)->case_idx_ = CASE0;
		(yyval.opt_from_clause_t)->from_clause_ = (yyvsp[0].from_clause_t);
		
	}
#line 4381 "bison_parser.cpp"
    break;

  case 44:
#line 595 "bison.y"
          {
		(yyval.opt_from_clause_t) = new OptFromClause();
		(yyval.opt_from_clause_t)->case_idx_ = CASE1;
		
	}
#line 4391 "bison_parser.cpp"
    break;

  case 45:
#line 603 "bison.y"
                        { (yyval.select_target_t) = (yyvsp[0].select_target_t); }
#line 4397 "bison_parser.cpp"
    break;

  case 46:
#line 604 "bison.y"
                   {
		(yyval.select_target_t) = new SelectTarget();
		(yyval.select_target_t)->case_idx_ = CASE0;
		(yyval.select_target_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 4408 "bison_parser.cpp"
    break;

  case 47:
#line 613 "bison.y"
                            { (yyval.opt_window_clause_t) = (yyvsp[0].opt_window_clause_t); }
#line 4414 "bison_parser.cpp"
    break;

  case 48:
#line 614 "bison.y"
                       {
		(yyval.opt_window_clause_t) = new OptWindowClause();
		(yyval.opt_window_clause_t)->case_idx_ = CASE0;
		(yyval.opt_window_clause_t)->window_clause_ = (yyvsp[0].window_clause_t);
		
	}
#line 4425 "bison_parser.cpp"
    break;

  case 49:
#line 620 "bison.y"
          {
		(yyval.opt_window_clause_t) = new OptWindowClause();
		(yyval.opt_window_clause_t)->case_idx_ = CASE1;
		
	}
#line 4435 "bison_parser.cpp"
    break;

  case 50:
#line 628 "bison.y"
                        { (yyval.window_clause_t) = (yyvsp[0].window_clause_t); }
#line 4441 "bison_parser.cpp"
    break;

  case 51:
#line 629 "bison.y"
                                {
		(yyval.window_clause_t) = new WindowClause();
		(yyval.window_clause_t)->case_idx_ = CASE0;
		(yyval.window_clause_t)->window_def_list_ = (yyvsp[0].window_def_list_t);
		
	}
#line 4452 "bison_parser.cpp"
    break;

  case 52:
#line 638 "bison.y"
                          { (yyval.window_def_list_t) = (yyvsp[0].window_def_list_t); }
#line 4458 "bison_parser.cpp"
    break;

  case 53:
#line 639 "bison.y"
                    {
		(yyval.window_def_list_t) = new WindowDefList();
		(yyval.window_def_list_t)->case_idx_ = CASE0;
		(yyval.window_def_list_t)->window_def_ = (yyvsp[0].window_def_t);
		
	}
#line 4469 "bison_parser.cpp"
    break;

  case 54:
#line 645 "bison.y"
                                             {
		(yyval.window_def_list_t) = new WindowDefList();
		(yyval.window_def_list_t)->case_idx_ = CASE1;
		(yyval.window_def_list_t)->window_def_ = (yyvsp[-2].window_def_t);
		(yyval.window_def_list_t)->window_def_list_ = (yyvsp[0].window_def_list_t);
		
	}
#line 4481 "bison_parser.cpp"
    break;

  case 55:
#line 655 "bison.y"
                     { (yyval.window_def_t) = (yyvsp[0].window_def_t); }
#line 4487 "bison_parser.cpp"
    break;

  case 56:
#line 656 "bison.y"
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
#line 4511 "bison_parser.cpp"
    break;

  case 57:
#line 678 "bison.y"
                      { (yyval.window_name_t) = (yyvsp[0].window_name_t); }
#line 4517 "bison_parser.cpp"
    break;

  case 58:
#line 679 "bison.y"
                    {
		(yyval.window_name_t) = new WindowName();
		(yyval.window_name_t)->case_idx_ = CASE0;
		(yyval.window_name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 4528 "bison_parser.cpp"
    break;

  case 59:
#line 688 "bison.y"
                 { (yyval.window_t) = (yyvsp[0].window_t); }
#line 4534 "bison_parser.cpp"
    break;

  case 60:
#line 689 "bison.y"
                                                                               {
		(yyval.window_t) = new Window();
		(yyval.window_t)->case_idx_ = CASE0;
		(yyval.window_t)->opt_exist_window_name_ = (yyvsp[-3].opt_exist_window_name_t);
		(yyval.window_t)->opt_partition_ = (yyvsp[-2].opt_partition_t);
		(yyval.window_t)->opt_order_clause_ = (yyvsp[-1].opt_order_clause_t);
		(yyval.window_t)->opt_frame_clause_ = (yyvsp[0].opt_frame_clause_t);
		
	}
#line 4548 "bison_parser.cpp"
    break;

  case 61:
#line 701 "bison.y"
                        { (yyval.opt_partition_t) = (yyvsp[0].opt_partition_t); }
#line 4554 "bison_parser.cpp"
    break;

  case 62:
#line 702 "bison.y"
                                {
		(yyval.opt_partition_t) = new OptPartition();
		(yyval.opt_partition_t)->case_idx_ = CASE0;
		(yyval.opt_partition_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 4565 "bison_parser.cpp"
    break;

  case 63:
#line 708 "bison.y"
          {
		(yyval.opt_partition_t) = new OptPartition();
		(yyval.opt_partition_t)->case_idx_ = CASE1;
		
	}
#line 4575 "bison_parser.cpp"
    break;

  case 64:
#line 716 "bison.y"
                           { (yyval.opt_frame_clause_t) = (yyvsp[0].opt_frame_clause_t); }
#line 4581 "bison_parser.cpp"
    break;

  case 65:
#line 717 "bison.y"
                                                           {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE0;
		(yyval.opt_frame_clause_t)->range_or_rows_ = (yyvsp[-2].range_or_rows_t);
		(yyval.opt_frame_clause_t)->frame_bound_start_ = (yyvsp[-1].frame_bound_start_t);
		(yyval.opt_frame_clause_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
		
	}
#line 4594 "bison_parser.cpp"
    break;

  case 66:
#line 725 "bison.y"
                                                                                       {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE1;
		(yyval.opt_frame_clause_t)->range_or_rows_ = (yyvsp[-5].range_or_rows_t);
		(yyval.opt_frame_clause_t)->frame_bound_start_ = (yyvsp[-3].frame_bound_start_t);
		(yyval.opt_frame_clause_t)->frame_bound_end_ = (yyvsp[-1].frame_bound_end_t);
		(yyval.opt_frame_clause_t)->opt_frame_exclude_ = (yyvsp[0].opt_frame_exclude_t);
		
	}
#line 4608 "bison_parser.cpp"
    break;

  case 67:
#line 734 "bison.y"
          {
		(yyval.opt_frame_clause_t) = new OptFrameClause();
		(yyval.opt_frame_clause_t)->case_idx_ = CASE2;
		
	}
#line 4618 "bison_parser.cpp"
    break;

  case 68:
#line 742 "bison.y"
                        { (yyval.range_or_rows_t) = (yyvsp[0].range_or_rows_t); }
#line 4624 "bison_parser.cpp"
    break;

  case 69:
#line 743 "bison.y"
               {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE0;
		
	}
#line 4634 "bison_parser.cpp"
    break;

  case 70:
#line 748 "bison.y"
              {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE1;
		
	}
#line 4644 "bison_parser.cpp"
    break;

  case 71:
#line 753 "bison.y"
                {
		(yyval.range_or_rows_t) = new RangeOrRows();
		(yyval.range_or_rows_t)->case_idx_ = CASE2;
		
	}
#line 4654 "bison_parser.cpp"
    break;

  case 72:
#line 761 "bison.y"
                            { (yyval.frame_bound_start_t) = (yyvsp[0].frame_bound_start_t); }
#line 4660 "bison_parser.cpp"
    break;

  case 73:
#line 762 "bison.y"
                     {
		(yyval.frame_bound_start_t) = new FrameBoundStart();
		(yyval.frame_bound_start_t)->case_idx_ = CASE0;
		(yyval.frame_bound_start_t)->frame_bound_ = (yyvsp[0].frame_bound_t);
		
	}
#line 4671 "bison_parser.cpp"
    break;

  case 74:
#line 768 "bison.y"
                             {
		(yyval.frame_bound_start_t) = new FrameBoundStart();
		(yyval.frame_bound_start_t)->case_idx_ = CASE1;
		
	}
#line 4681 "bison_parser.cpp"
    break;

  case 75:
#line 776 "bison.y"
                          { (yyval.frame_bound_end_t) = (yyvsp[0].frame_bound_end_t); }
#line 4687 "bison_parser.cpp"
    break;

  case 76:
#line 777 "bison.y"
                     {
		(yyval.frame_bound_end_t) = new FrameBoundEnd();
		(yyval.frame_bound_end_t)->case_idx_ = CASE0;
		(yyval.frame_bound_end_t)->frame_bound_ = (yyvsp[0].frame_bound_t);
		
	}
#line 4698 "bison_parser.cpp"
    break;

  case 77:
#line 783 "bison.y"
                             {
		(yyval.frame_bound_end_t) = new FrameBoundEnd();
		(yyval.frame_bound_end_t)->case_idx_ = CASE1;
		
	}
#line 4708 "bison_parser.cpp"
    break;

  case 78:
#line 791 "bison.y"
                      { (yyval.frame_bound_t) = (yyvsp[0].frame_bound_t); }
#line 4714 "bison_parser.cpp"
    break;

  case 79:
#line 792 "bison.y"
                        {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE0;
		(yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 4725 "bison_parser.cpp"
    break;

  case 80:
#line 798 "bison.y"
                        {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE1;
		(yyval.frame_bound_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 4736 "bison_parser.cpp"
    break;

  case 81:
#line 804 "bison.y"
                     {
		(yyval.frame_bound_t) = new FrameBound();
		(yyval.frame_bound_t)->case_idx_ = CASE2;
		
	}
#line 4746 "bison_parser.cpp"
    break;

  case 82:
#line 812 "bison.y"
                            { (yyval.opt_frame_exclude_t) = (yyvsp[0].opt_frame_exclude_t); }
#line 4752 "bison_parser.cpp"
    break;

  case 83:
#line 813 "bison.y"
                               {
		(yyval.opt_frame_exclude_t) = new OptFrameExclude();
		(yyval.opt_frame_exclude_t)->case_idx_ = CASE0;
		(yyval.opt_frame_exclude_t)->frame_exclude_ = (yyvsp[0].frame_exclude_t);
		
	}
#line 4763 "bison_parser.cpp"
    break;

  case 84:
#line 819 "bison.y"
          {
		(yyval.opt_frame_exclude_t) = new OptFrameExclude();
		(yyval.opt_frame_exclude_t)->case_idx_ = CASE1;
		
	}
#line 4773 "bison_parser.cpp"
    break;

  case 85:
#line 827 "bison.y"
                        { (yyval.frame_exclude_t) = (yyvsp[0].frame_exclude_t); }
#line 4779 "bison_parser.cpp"
    break;

  case 86:
#line 828 "bison.y"
                   {
		(yyval.frame_exclude_t) = new FrameExclude();
		(yyval.frame_exclude_t)->case_idx_ = CASE0;
		
	}
#line 4789 "bison_parser.cpp"
    break;

  case 87:
#line 833 "bison.y"
                     {
		(yyval.frame_exclude_t) = new FrameExclude();
		(yyval.frame_exclude_t)->case_idx_ = CASE1;
		
	}
#line 4799 "bison_parser.cpp"
    break;

  case 88:
#line 838 "bison.y"
               {
		(yyval.frame_exclude_t) = new FrameExclude();
		(yyval.frame_exclude_t)->case_idx_ = CASE2;
		
	}
#line 4809 "bison_parser.cpp"
    break;

  case 89:
#line 843 "bison.y"
              {
		(yyval.frame_exclude_t) = new FrameExclude();
		(yyval.frame_exclude_t)->case_idx_ = CASE3;
		
	}
#line 4819 "bison_parser.cpp"
    break;

  case 90:
#line 851 "bison.y"
                                { (yyval.opt_exist_window_name_t) = (yyvsp[0].opt_exist_window_name_t); }
#line 4825 "bison_parser.cpp"
    break;

  case 91:
#line 852 "bison.y"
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
#line 4845 "bison_parser.cpp"
    break;

  case 92:
#line 867 "bison.y"
          {
		(yyval.opt_exist_window_name_t) = new OptExistWindowName();
		(yyval.opt_exist_window_name_t)->case_idx_ = CASE1;
		
	}
#line 4855 "bison_parser.cpp"
    break;

  case 93:
#line 875 "bison.y"
                           { (yyval.opt_group_clause_t) = (yyvsp[0].opt_group_clause_t); }
#line 4861 "bison_parser.cpp"
    break;

  case 94:
#line 876 "bison.y"
                                              {
		(yyval.opt_group_clause_t) = new OptGroupClause();
		(yyval.opt_group_clause_t)->case_idx_ = CASE0;
		(yyval.opt_group_clause_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		(yyval.opt_group_clause_t)->opt_having_clause_ = (yyvsp[0].opt_having_clause_t);
		
	}
#line 4873 "bison_parser.cpp"
    break;

  case 95:
#line 883 "bison.y"
          {
		(yyval.opt_group_clause_t) = new OptGroupClause();
		(yyval.opt_group_clause_t)->case_idx_ = CASE1;
		
	}
#line 4883 "bison_parser.cpp"
    break;

  case 96:
#line 891 "bison.y"
                            { (yyval.opt_having_clause_t) = (yyvsp[0].opt_having_clause_t); }
#line 4889 "bison_parser.cpp"
    break;

  case 97:
#line 892 "bison.y"
                     {
		(yyval.opt_having_clause_t) = new OptHavingClause();
		(yyval.opt_having_clause_t)->case_idx_ = CASE0;
		(yyval.opt_having_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 4900 "bison_parser.cpp"
    break;

  case 98:
#line 898 "bison.y"
          {
		(yyval.opt_having_clause_t) = new OptHavingClause();
		(yyval.opt_having_clause_t)->case_idx_ = CASE1;
		
	}
#line 4910 "bison_parser.cpp"
    break;

  case 99:
#line 906 "bison.y"
                           { (yyval.opt_where_clause_t) = (yyvsp[0].opt_where_clause_t); }
#line 4916 "bison_parser.cpp"
    break;

  case 100:
#line 907 "bison.y"
                      {
		(yyval.opt_where_clause_t) = new OptWhereClause();
		(yyval.opt_where_clause_t)->case_idx_ = CASE0;
		(yyval.opt_where_clause_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 4927 "bison_parser.cpp"
    break;

  case 101:
#line 913 "bison.y"
          {
		(yyval.opt_where_clause_t) = new OptWhereClause();
		(yyval.opt_where_clause_t)->case_idx_ = CASE1;
		
	}
#line 4937 "bison_parser.cpp"
    break;

  case 102:
#line 921 "bison.y"
                       { (yyval.where_clause_t) = (yyvsp[0].where_clause_t); }
#line 4943 "bison_parser.cpp"
    break;

  case 103:
#line 922 "bison.y"
                    {
		(yyval.where_clause_t) = new WhereClause();
		(yyval.where_clause_t)->case_idx_ = CASE0;
		(yyval.where_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 4954 "bison_parser.cpp"
    break;

  case 104:
#line 931 "bison.y"
                      { (yyval.from_clause_t) = (yyvsp[0].from_clause_t); }
#line 4960 "bison_parser.cpp"
    break;

  case 105:
#line 932 "bison.y"
                        {
		(yyval.from_clause_t) = new FromClause();
		(yyval.from_clause_t)->case_idx_ = CASE0;
		(yyval.from_clause_t)->table_ref_ = (yyvsp[0].table_ref_t);
		
	}
#line 4971 "bison_parser.cpp"
    break;

  case 106:
#line 941 "bison.y"
                    { (yyval.table_ref_t) = (yyvsp[0].table_ref_t); }
#line 4977 "bison_parser.cpp"
    break;

  case 107:
#line 942 "bison.y"
                                                     {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE0;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-2].opt_table_prefix_t);
		(yyval.table_ref_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.table_ref_t)->opt_on_or_using_ = (yyvsp[0].opt_on_or_using_t);
		
	}
#line 4990 "bison_parser.cpp"
    break;

  case 108:
#line 950 "bison.y"
                                                                       {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE1;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-4].opt_table_prefix_t);
		(yyval.table_ref_t)->select_no_parens_ = (yyvsp[-2].select_no_parens_t);
		(yyval.table_ref_t)->opt_on_or_using_ = (yyvsp[0].opt_on_or_using_t);
		
	}
#line 5003 "bison_parser.cpp"
    break;

  case 109:
#line 958 "bison.y"
                                                                {
		(yyval.table_ref_t) = new TableRef();
		(yyval.table_ref_t)->case_idx_ = CASE2;
		(yyval.table_ref_t)->opt_table_prefix_ = (yyvsp[-4].opt_table_prefix_t);
		(yyval.table_ref_t)->table_ref_ = (yyvsp[-2].table_ref_t);
		(yyval.table_ref_t)->opt_on_or_using_ = (yyvsp[0].opt_on_or_using_t);
		
	}
#line 5016 "bison_parser.cpp"
    break;

  case 110:
#line 969 "bison.y"
                          { (yyval.opt_on_or_using_t) = (yyvsp[0].opt_on_or_using_t); }
#line 5022 "bison_parser.cpp"
    break;

  case 111:
#line 970 "bison.y"
                     {
		(yyval.opt_on_or_using_t) = new OptOnOrUsing();
		(yyval.opt_on_or_using_t)->case_idx_ = CASE0;
		(yyval.opt_on_or_using_t)->on_or_using_ = (yyvsp[0].on_or_using_t);
		
	}
#line 5033 "bison_parser.cpp"
    break;

  case 112:
#line 976 "bison.y"
                    {
		(yyval.opt_on_or_using_t) = new OptOnOrUsing();
		(yyval.opt_on_or_using_t)->case_idx_ = CASE1;
		
	}
#line 5043 "bison_parser.cpp"
    break;

  case 113:
#line 984 "bison.y"
                      { (yyval.on_or_using_t) = (yyvsp[0].on_or_using_t); }
#line 5049 "bison_parser.cpp"
    break;

  case 114:
#line 985 "bison.y"
                 {
		(yyval.on_or_using_t) = new OnOrUsing();
		(yyval.on_or_using_t)->case_idx_ = CASE0;
		(yyval.on_or_using_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5060 "bison_parser.cpp"
    break;

  case 115:
#line 991 "bison.y"
                                            {
		(yyval.on_or_using_t) = new OnOrUsing();
		(yyval.on_or_using_t)->case_idx_ = CASE1;
		(yyval.on_or_using_t)->column_name_list_ = (yyvsp[-1].column_name_list_t);
		
	}
#line 5071 "bison_parser.cpp"
    break;

  case 116:
#line 1000 "bison.y"
                           { (yyval.column_name_list_t) = (yyvsp[0].column_name_list_t); }
#line 5077 "bison_parser.cpp"
    break;

  case 117:
#line 1001 "bison.y"
                     {
		(yyval.column_name_list_t) = new ColumnNameList();
		(yyval.column_name_list_t)->case_idx_ = CASE0;
		(yyval.column_name_list_t)->column_name_ = (yyvsp[0].column_name_t);
		
	}
#line 5088 "bison_parser.cpp"
    break;

  case 118:
#line 1007 "bison.y"
                                               {
		(yyval.column_name_list_t) = new ColumnNameList();
		(yyval.column_name_list_t)->case_idx_ = CASE1;
		(yyval.column_name_list_t)->column_name_ = (yyvsp[-2].column_name_t);
		(yyval.column_name_list_t)->column_name_list_ = (yyvsp[0].column_name_list_t);
		
	}
#line 5100 "bison_parser.cpp"
    break;

  case 119:
#line 1017 "bison.y"
                           { (yyval.opt_table_prefix_t) = (yyvsp[0].opt_table_prefix_t); }
#line 5106 "bison_parser.cpp"
    break;

  case 120:
#line 1018 "bison.y"
                           {
		(yyval.opt_table_prefix_t) = new OptTablePrefix();
		(yyval.opt_table_prefix_t)->case_idx_ = CASE0;
		(yyval.opt_table_prefix_t)->table_ref_ = (yyvsp[-1].table_ref_t);
		(yyval.opt_table_prefix_t)->join_op_ = (yyvsp[0].join_op_t);
		
	}
#line 5118 "bison_parser.cpp"
    break;

  case 121:
#line 1025 "bison.y"
          {
		(yyval.opt_table_prefix_t) = new OptTablePrefix();
		(yyval.opt_table_prefix_t)->case_idx_ = CASE1;
		
	}
#line 5128 "bison_parser.cpp"
    break;

  case 122:
#line 1033 "bison.y"
                  { (yyval.join_op_t) = (yyvsp[0].join_op_t); }
#line 5134 "bison_parser.cpp"
    break;

  case 123:
#line 1034 "bison.y"
                  {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE0;
		
	}
#line 5144 "bison_parser.cpp"
    break;

  case 124:
#line 1039 "bison.y"
              {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE1;
		
	}
#line 5154 "bison_parser.cpp"
    break;

  case 125:
#line 1044 "bison.y"
                                    {
		(yyval.join_op_t) = new JoinOp();
		(yyval.join_op_t)->case_idx_ = CASE2;
		(yyval.join_op_t)->opt_join_type_ = (yyvsp[-1].opt_join_type_t);
		
	}
#line 5165 "bison_parser.cpp"
    break;

  case 126:
#line 1053 "bison.y"
                        { (yyval.opt_join_type_t) = (yyvsp[0].opt_join_type_t); }
#line 5171 "bison_parser.cpp"
    break;

  case 127:
#line 1054 "bison.y"
              {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE0;
		
	}
#line 5181 "bison_parser.cpp"
    break;

  case 128:
#line 1059 "bison.y"
                    {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE1;
		
	}
#line 5191 "bison_parser.cpp"
    break;

  case 129:
#line 1064 "bison.y"
               {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE2;
		
	}
#line 5201 "bison_parser.cpp"
    break;

  case 130:
#line 1069 "bison.y"
               {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE3;
		
	}
#line 5211 "bison_parser.cpp"
    break;

  case 131:
#line 1074 "bison.y"
          {
		(yyval.opt_join_type_t) = new OptJoinType();
		(yyval.opt_join_type_t)->case_idx_ = CASE4;
		
	}
#line 5221 "bison_parser.cpp"
    break;

  case 132:
#line 1082 "bison.y"
                    { (yyval.expr_list_t) = (yyvsp[0].expr_list_t); }
#line 5227 "bison_parser.cpp"
    break;

  case 133:
#line 1083 "bison.y"
                                 {
		(yyval.expr_list_t) = new ExprList();
		(yyval.expr_list_t)->case_idx_ = CASE0;
		(yyval.expr_list_t)->expr_ = (yyvsp[-2].expr_t);
		(yyval.expr_list_t)->expr_list_ = (yyvsp[0].expr_list_t);
		
	}
#line 5239 "bison_parser.cpp"
    break;

  case 134:
#line 1090 "bison.y"
              {
		(yyval.expr_list_t) = new ExprList();
		(yyval.expr_list_t)->case_idx_ = CASE1;
		(yyval.expr_list_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 5250 "bison_parser.cpp"
    break;

  case 135:
#line 1099 "bison.y"
                           { (yyval.opt_limit_clause_t) = (yyvsp[0].opt_limit_clause_t); }
#line 5256 "bison_parser.cpp"
    break;

  case 136:
#line 1100 "bison.y"
                      {
		(yyval.opt_limit_clause_t) = new OptLimitClause();
		(yyval.opt_limit_clause_t)->case_idx_ = CASE0;
		(yyval.opt_limit_clause_t)->limit_clause_ = (yyvsp[0].limit_clause_t);
		
	}
#line 5267 "bison_parser.cpp"
    break;

  case 137:
#line 1106 "bison.y"
          {
		(yyval.opt_limit_clause_t) = new OptLimitClause();
		(yyval.opt_limit_clause_t)->case_idx_ = CASE1;
		
	}
#line 5277 "bison_parser.cpp"
    break;

  case 138:
#line 1114 "bison.y"
                       { (yyval.limit_clause_t) = (yyvsp[0].limit_clause_t); }
#line 5283 "bison_parser.cpp"
    break;

  case 139:
#line 1115 "bison.y"
                    {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE0;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[0].expr_t);
		
	}
#line 5294 "bison_parser.cpp"
    break;

  case 140:
#line 1121 "bison.y"
                                {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE1;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.limit_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 5306 "bison_parser.cpp"
    break;

  case 141:
#line 1128 "bison.y"
                                  {
		(yyval.limit_clause_t) = new LimitClause();
		(yyval.limit_clause_t)->case_idx_ = CASE2;
		(yyval.limit_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.limit_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 5318 "bison_parser.cpp"
    break;

  case 142:
#line 1138 "bison.y"
                           { (yyval.opt_order_clause_t) = (yyvsp[0].opt_order_clause_t); }
#line 5324 "bison_parser.cpp"
    break;

  case 143:
#line 1139 "bison.y"
                                  {
		(yyval.opt_order_clause_t) = new OptOrderClause();
		(yyval.opt_order_clause_t)->case_idx_ = CASE0;
		(yyval.opt_order_clause_t)->order_item_list_ = (yyvsp[0].order_item_list_t);
		
	}
#line 5335 "bison_parser.cpp"
    break;

  case 144:
#line 1145 "bison.y"
          {
		(yyval.opt_order_clause_t) = new OptOrderClause();
		(yyval.opt_order_clause_t)->case_idx_ = CASE1;
		
	}
#line 5345 "bison_parser.cpp"
    break;

  case 145:
#line 1153 "bison.y"
                          { (yyval.opt_order_nulls_t) = (yyvsp[0].opt_order_nulls_t); }
#line 5351 "bison_parser.cpp"
    break;

  case 146:
#line 1154 "bison.y"
                     {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE0;
		
	}
#line 5361 "bison_parser.cpp"
    break;

  case 147:
#line 1159 "bison.y"
                    {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE1;
		
	}
#line 5371 "bison_parser.cpp"
    break;

  case 148:
#line 1164 "bison.y"
          {
		(yyval.opt_order_nulls_t) = new OptOrderNulls();
		(yyval.opt_order_nulls_t)->case_idx_ = CASE2;
		
	}
#line 5381 "bison_parser.cpp"
    break;

  case 149:
#line 1172 "bison.y"
                          { (yyval.order_item_list_t) = (yyvsp[0].order_item_list_t); }
#line 5387 "bison_parser.cpp"
    break;

  case 150:
#line 1173 "bison.y"
                    {
		(yyval.order_item_list_t) = new OrderItemList();
		(yyval.order_item_list_t)->case_idx_ = CASE0;
		(yyval.order_item_list_t)->order_item_ = (yyvsp[0].order_item_t);
		
	}
#line 5398 "bison_parser.cpp"
    break;

  case 151:
#line 1179 "bison.y"
                                             {
		(yyval.order_item_list_t) = new OrderItemList();
		(yyval.order_item_list_t)->case_idx_ = CASE1;
		(yyval.order_item_list_t)->order_item_ = (yyvsp[-2].order_item_t);
		(yyval.order_item_list_t)->order_item_list_ = (yyvsp[0].order_item_list_t);
		
	}
#line 5410 "bison_parser.cpp"
    break;

  case 152:
#line 1189 "bison.y"
                     { (yyval.order_item_t) = (yyvsp[0].order_item_t); }
#line 5416 "bison_parser.cpp"
    break;

  case 153:
#line 1190 "bison.y"
                                                 {
		(yyval.order_item_t) = new OrderItem();
		(yyval.order_item_t)->case_idx_ = CASE0;
		(yyval.order_item_t)->expr_ = (yyvsp[-2].expr_t);
		(yyval.order_item_t)->opt_order_behavior_ = (yyvsp[-1].opt_order_behavior_t);
		(yyval.order_item_t)->opt_order_nulls_ = (yyvsp[0].opt_order_nulls_t);
		
	}
#line 5429 "bison_parser.cpp"
    break;

  case 154:
#line 1201 "bison.y"
                             { (yyval.opt_order_behavior_t) = (yyvsp[0].opt_order_behavior_t); }
#line 5435 "bison_parser.cpp"
    break;

  case 155:
#line 1202 "bison.y"
             {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE0;
		
	}
#line 5445 "bison_parser.cpp"
    break;

  case 156:
#line 1207 "bison.y"
              {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE1;
		
	}
#line 5455 "bison_parser.cpp"
    break;

  case 157:
#line 1212 "bison.y"
          {
		(yyval.opt_order_behavior_t) = new OptOrderBehavior();
		(yyval.opt_order_behavior_t)->case_idx_ = CASE2;
		
	}
#line 5465 "bison_parser.cpp"
    break;

  case 158:
#line 1220 "bison.y"
                          { (yyval.opt_with_clause_t) = (yyvsp[0].opt_with_clause_t); }
#line 5471 "bison_parser.cpp"
    break;

  case 159:
#line 1221 "bison.y"
                             {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE0;
		(yyval.opt_with_clause_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 5482 "bison_parser.cpp"
    break;

  case 160:
#line 1227 "bison.y"
                                       {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE1;
		(yyval.opt_with_clause_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 5493 "bison_parser.cpp"
    break;

  case 161:
#line 1233 "bison.y"
          {
		(yyval.opt_with_clause_t) = new OptWithClause();
		(yyval.opt_with_clause_t)->case_idx_ = CASE2;
		
	}
#line 5503 "bison_parser.cpp"
    break;

  case 162:
#line 1241 "bison.y"
                         { (yyval.cte_table_list_t) = (yyvsp[0].cte_table_list_t); }
#line 5509 "bison_parser.cpp"
    break;

  case 163:
#line 1242 "bison.y"
                   {
		(yyval.cte_table_list_t) = new CteTableList();
		(yyval.cte_table_list_t)->case_idx_ = CASE0;
		(yyval.cte_table_list_t)->cte_table_ = (yyvsp[0].cte_table_t);
		
	}
#line 5520 "bison_parser.cpp"
    break;

  case 164:
#line 1248 "bison.y"
                                           {
		(yyval.cte_table_list_t) = new CteTableList();
		(yyval.cte_table_list_t)->case_idx_ = CASE1;
		(yyval.cte_table_list_t)->cte_table_ = (yyvsp[-2].cte_table_t);
		(yyval.cte_table_list_t)->cte_table_list_ = (yyvsp[0].cte_table_list_t);
		
	}
#line 5532 "bison_parser.cpp"
    break;

  case 165:
#line 1258 "bison.y"
                    { (yyval.cte_table_t) = (yyvsp[0].cte_table_t); }
#line 5538 "bison_parser.cpp"
    break;

  case 166:
#line 1259 "bison.y"
                                                   {
		(yyval.cte_table_t) = new CteTable();
		(yyval.cte_table_t)->case_idx_ = CASE0;
		(yyval.cte_table_t)->cte_table_name_ = (yyvsp[-4].cte_table_name_t);
		(yyval.cte_table_t)->select_stmt_ = (yyvsp[-1].select_stmt_t);
		
	}
#line 5550 "bison_parser.cpp"
    break;

  case 167:
#line 1269 "bison.y"
                         { (yyval.cte_table_name_t) = (yyvsp[0].cte_table_name_t); }
#line 5556 "bison_parser.cpp"
    break;

  case 168:
#line 1270 "bison.y"
                                           {
		(yyval.cte_table_name_t) = new CteTableName();
		(yyval.cte_table_name_t)->case_idx_ = CASE0;
		(yyval.cte_table_name_t)->table_name_ = (yyvsp[-1].table_name_t);
		(yyval.cte_table_name_t)->opt_column_name_list_p_ = (yyvsp[0].opt_column_name_list_p_t);
		
	}
#line 5568 "bison_parser.cpp"
    break;

  case 169:
#line 1280 "bison.y"
                              { (yyval.opt_all_or_distinct_t) = (yyvsp[0].opt_all_or_distinct_t); }
#line 5574 "bison_parser.cpp"
    break;

  case 170:
#line 1281 "bison.y"
             {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE0;
		
	}
#line 5584 "bison_parser.cpp"
    break;

  case 171:
#line 1286 "bison.y"
                  {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE1;
		
	}
#line 5594 "bison_parser.cpp"
    break;

  case 172:
#line 1291 "bison.y"
          {
		(yyval.opt_all_or_distinct_t) = new OptAllOrDistinct();
		(yyval.opt_all_or_distinct_t)->case_idx_ = CASE2;
		
	}
#line 5604 "bison_parser.cpp"
    break;

  case 173:
#line 1299 "bison.y"
                            { (yyval.create_table_stmt_t) = (yyvsp[0].create_table_stmt_t); }
#line 5610 "bison_parser.cpp"
    break;

  case 174:
#line 1300 "bison.y"
                                                                          {
		(yyval.create_table_stmt_t) = new CreateTableStmt();
		(yyval.create_table_stmt_t)->case_idx_ = CASE0;
		(yyval.create_table_stmt_t)->opt_temp_ = (yyvsp[-5].opt_temp_t);
		(yyval.create_table_stmt_t)->opt_if_not_exist_ = (yyvsp[-3].opt_if_not_exist_t);
		(yyval.create_table_stmt_t)->table_name_ = (yyvsp[-2].table_name_t);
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
#line 5636 "bison_parser.cpp"
    break;

  case 175:
#line 1321 "bison.y"
                                                                                                                 {
		(yyval.create_table_stmt_t) = new CreateTableStmt();
		(yyval.create_table_stmt_t)->case_idx_ = CASE1;
		(yyval.create_table_stmt_t)->opt_temp_ = (yyvsp[-7].opt_temp_t);
		(yyval.create_table_stmt_t)->opt_if_not_exist_ = (yyvsp[-5].opt_if_not_exist_t);
		(yyval.create_table_stmt_t)->table_name_ = (yyvsp[-4].table_name_t);
		(yyval.create_table_stmt_t)->column_def_list_ = (yyvsp[-2].column_def_list_t);
		(yyval.create_table_stmt_t)->opt_table_constraint_list_ = (yyvsp[-1].opt_table_constraint_list_t);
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
#line 5679 "bison_parser.cpp"
    break;

  case 176:
#line 1362 "bison.y"
                            { (yyval.create_index_stmt_t) = (yyvsp[0].create_index_stmt_t); }
#line 5685 "bison_parser.cpp"
    break;

  case 177:
#line 1363 "bison.y"
                                                                                                                            {
		(yyval.create_index_stmt_t) = new CreateIndexStmt();
		(yyval.create_index_stmt_t)->case_idx_ = CASE0;
		(yyval.create_index_stmt_t)->opt_unique_ = (yyvsp[-9].opt_unique_t);
		(yyval.create_index_stmt_t)->opt_if_not_exist_ = (yyvsp[-7].opt_if_not_exist_t);
		(yyval.create_index_stmt_t)->table_name_1_ = (yyvsp[-6].table_name_t);
		(yyval.create_index_stmt_t)->table_name_2_ = (yyvsp[-4].table_name_t);
		(yyval.create_index_stmt_t)->indexed_column_list_ = (yyvsp[-2].indexed_column_list_t);
		(yyval.create_index_stmt_t)->opt_where_clause_ = (yyvsp[0].opt_where_clause_t);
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
#line 5725 "bison_parser.cpp"
    break;

  case 178:
#line 1401 "bison.y"
                           { (yyval.create_view_stmt_t) = (yyvsp[0].create_view_stmt_t); }
#line 5731 "bison_parser.cpp"
    break;

  case 179:
#line 1402 "bison.y"
                                                                                               {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE0;
		(yyval.create_view_stmt_t)->opt_temp_ = (yyvsp[-6].opt_temp_t);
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
#line 5777 "bison_parser.cpp"
    break;

  case 180:
#line 1443 "bison.y"
                                                                                                         {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE1;
		(yyval.create_view_stmt_t)->opt_temp_ = (yyvsp[-7].opt_temp_t);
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
#line 5823 "bison_parser.cpp"
    break;

  case 181:
#line 1484 "bison.y"
                                                                                                          {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE2;
		(yyval.create_view_stmt_t)->opt_temp_ = (yyvsp[-6].opt_temp_t);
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
#line 5869 "bison_parser.cpp"
    break;

  case 182:
#line 1525 "bison.y"
                                                                                                                    {
		(yyval.create_view_stmt_t) = new CreateViewStmt();
		(yyval.create_view_stmt_t)->case_idx_ = CASE3;
		(yyval.create_view_stmt_t)->opt_temp_ = (yyvsp[-7].opt_temp_t);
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
#line 5915 "bison_parser.cpp"
    break;

  case 183:
#line 1569 "bison.y"
                          { (yyval.drop_index_stmt_t) = (yyvsp[0].drop_index_stmt_t); }
#line 5921 "bison_parser.cpp"
    break;

  case 184:
#line 1570 "bison.y"
                                            {
		(yyval.drop_index_stmt_t) = new DropIndexStmt();
		(yyval.drop_index_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_index_stmt_t)->opt_if_exist_ = (yyvsp[-1].opt_if_exist_t);
		(yyval.drop_index_stmt_t)->table_name_ = (yyvsp[0].table_name_t);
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
#line 5945 "bison_parser.cpp"
    break;

  case 185:
#line 1592 "bison.y"
                          { (yyval.drop_table_stmt_t) = (yyvsp[0].drop_table_stmt_t); }
#line 5951 "bison_parser.cpp"
    break;

  case 186:
#line 1593 "bison.y"
                                            {
		(yyval.drop_table_stmt_t) = new DropTableStmt();
		(yyval.drop_table_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_table_stmt_t)->opt_if_exist_ = (yyvsp[-1].opt_if_exist_t);
		(yyval.drop_table_stmt_t)->table_name_ = (yyvsp[0].table_name_t);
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
#line 5975 "bison_parser.cpp"
    break;

  case 187:
#line 1615 "bison.y"
                         { (yyval.drop_view_stmt_t) = (yyvsp[0].drop_view_stmt_t); }
#line 5981 "bison_parser.cpp"
    break;

  case 188:
#line 1616 "bison.y"
                                          {
		(yyval.drop_view_stmt_t) = new DropViewStmt();
		(yyval.drop_view_stmt_t)->case_idx_ = CASE0;
		(yyval.drop_view_stmt_t)->opt_if_exist_ = (yyvsp[-1].opt_if_exist_t);
		(yyval.drop_view_stmt_t)->view_name_ = (yyvsp[0].view_name_t);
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
#line 6005 "bison_parser.cpp"
    break;

  case 189:
#line 1638 "bison.y"
                      { (yyval.insert_stmt_t) = (yyvsp[0].insert_stmt_t); }
#line 6011 "bison_parser.cpp"
    break;

  case 190:
#line 1639 "bison.y"
                                                                            {
		(yyval.insert_stmt_t) = new InsertStmt();
		(yyval.insert_stmt_t)->case_idx_ = CASE0;
		(yyval.insert_stmt_t)->opt_with_clause_ = (yyvsp[-5].opt_with_clause_t);
		(yyval.insert_stmt_t)->table_name_ = (yyvsp[-2].table_name_t);
		(yyval.insert_stmt_t)->insert_rest_ = (yyvsp[-1].insert_rest_t);
		(yyval.insert_stmt_t)->opt_on_conflict_ = (yyvsp[0].opt_on_conflict_t);
		
	}
#line 6025 "bison_parser.cpp"
    break;

  case 191:
#line 1651 "bison.y"
                      { (yyval.insert_rest_t) = (yyvsp[0].insert_rest_t); }
#line 6031 "bison_parser.cpp"
    break;

  case 192:
#line 1652 "bison.y"
                                                 {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE0;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-1].opt_column_name_list_p_t);
		(yyval.insert_rest_t)->select_no_parens_ = (yyvsp[0].select_no_parens_t);
		
	}
#line 6043 "bison_parser.cpp"
    break;

  case 193:
#line 1659 "bison.y"
                                               {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE1;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		
	}
#line 6054 "bison_parser.cpp"
    break;

  case 194:
#line 1665 "bison.y"
                                                         {
		(yyval.insert_rest_t) = new InsertRest();
		(yyval.insert_rest_t)->case_idx_ = CASE2;
		(yyval.insert_rest_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		(yyval.insert_rest_t)->super_values_list_ = (yyvsp[0].super_values_list_t);
		
	}
#line 6066 "bison_parser.cpp"
    break;

  case 195:
#line 1675 "bison.y"
                            { (yyval.super_values_list_t) = (yyvsp[0].super_values_list_t); }
#line 6072 "bison_parser.cpp"
    break;

  case 196:
#line 1676 "bison.y"
                     {
		(yyval.super_values_list_t) = new SuperValuesList();
		(yyval.super_values_list_t)->case_idx_ = CASE0;
		(yyval.super_values_list_t)->values_list_ = (yyvsp[0].values_list_t);
		
	}
#line 6083 "bison_parser.cpp"
    break;

  case 197:
#line 1682 "bison.y"
                                                {
		(yyval.super_values_list_t) = new SuperValuesList();
		(yyval.super_values_list_t)->case_idx_ = CASE1;
		(yyval.super_values_list_t)->values_list_ = (yyvsp[-2].values_list_t);
		(yyval.super_values_list_t)->super_values_list_ = (yyvsp[0].super_values_list_t);
		
	}
#line 6095 "bison_parser.cpp"
    break;

  case 198:
#line 1692 "bison.y"
                      { (yyval.values_list_t) = (yyvsp[0].values_list_t); }
#line 6101 "bison_parser.cpp"
    break;

  case 199:
#line 1693 "bison.y"
                               {
		(yyval.values_list_t) = new ValuesList();
		(yyval.values_list_t)->case_idx_ = CASE0;
		(yyval.values_list_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 6112 "bison_parser.cpp"
    break;

  case 200:
#line 1702 "bison.y"
                          { (yyval.opt_on_conflict_t) = (yyvsp[0].opt_on_conflict_t); }
#line 6118 "bison_parser.cpp"
    break;

  case 201:
#line 1703 "bison.y"
                                                  {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE0;
		(yyval.opt_on_conflict_t)->opt_conflict_expr_ = (yyvsp[-2].opt_conflict_expr_t);
		
	}
#line 6129 "bison_parser.cpp"
    break;

  case 202:
#line 1709 "bison.y"
                                                                              {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE1;
		(yyval.opt_on_conflict_t)->opt_conflict_expr_ = (yyvsp[-4].opt_conflict_expr_t);
		(yyval.opt_on_conflict_t)->set_clause_list_ = (yyvsp[-1].set_clause_list_t);
		(yyval.opt_on_conflict_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 6142 "bison_parser.cpp"
    break;

  case 203:
#line 1717 "bison.y"
          {
		(yyval.opt_on_conflict_t) = new OptOnConflict();
		(yyval.opt_on_conflict_t)->case_idx_ = CASE2;
		
	}
#line 6152 "bison_parser.cpp"
    break;

  case 204:
#line 1725 "bison.y"
                            { (yyval.opt_conflict_expr_t) = (yyvsp[0].opt_conflict_expr_t); }
#line 6158 "bison_parser.cpp"
    break;

  case 205:
#line 1726 "bison.y"
                                                      {
		(yyval.opt_conflict_expr_t) = new OptConflictExpr();
		(yyval.opt_conflict_expr_t)->case_idx_ = CASE0;
		(yyval.opt_conflict_expr_t)->indexed_column_list_ = (yyvsp[-2].indexed_column_list_t);
		(yyval.opt_conflict_expr_t)->where_clause_ = (yyvsp[0].where_clause_t);
		
	}
#line 6170 "bison_parser.cpp"
    break;

  case 206:
#line 1733 "bison.y"
          {
		(yyval.opt_conflict_expr_t) = new OptConflictExpr();
		(yyval.opt_conflict_expr_t)->case_idx_ = CASE1;
		
	}
#line 6180 "bison_parser.cpp"
    break;

  case 207:
#line 1741 "bison.y"
                              { (yyval.indexed_column_list_t) = (yyvsp[0].indexed_column_list_t); }
#line 6186 "bison_parser.cpp"
    break;

  case 208:
#line 1742 "bison.y"
                        {
		(yyval.indexed_column_list_t) = new IndexedColumnList();
		(yyval.indexed_column_list_t)->case_idx_ = CASE0;
		(yyval.indexed_column_list_t)->indexed_column_ = (yyvsp[0].indexed_column_t);
		
	}
#line 6197 "bison_parser.cpp"
    break;

  case 209:
#line 1748 "bison.y"
                                                     {
		(yyval.indexed_column_list_t) = new IndexedColumnList();
		(yyval.indexed_column_list_t)->case_idx_ = CASE1;
		(yyval.indexed_column_list_t)->indexed_column_ = (yyvsp[-2].indexed_column_t);
		(yyval.indexed_column_list_t)->indexed_column_list_ = (yyvsp[0].indexed_column_list_t);
		
	}
#line 6209 "bison_parser.cpp"
    break;

  case 210:
#line 1758 "bison.y"
                         { (yyval.indexed_column_t) = (yyvsp[0].indexed_column_t); }
#line 6215 "bison_parser.cpp"
    break;

  case 211:
#line 1759 "bison.y"
                                 {
		(yyval.indexed_column_t) = new IndexedColumn();
		(yyval.indexed_column_t)->case_idx_ = CASE0;
		(yyval.indexed_column_t)->expr_ = (yyvsp[-1].expr_t);
		(yyval.indexed_column_t)->opt_order_behavior_ = (yyvsp[0].opt_order_behavior_t);
		
	}
#line 6227 "bison_parser.cpp"
    break;

  case 212:
#line 1769 "bison.y"
                      { (yyval.update_stmt_t) = (yyvsp[0].update_stmt_t); }
#line 6233 "bison_parser.cpp"
    break;

  case 213:
#line 1770 "bison.y"
                                                                                {
		(yyval.update_stmt_t) = new UpdateStmt();
		(yyval.update_stmt_t)->case_idx_ = CASE0;
		(yyval.update_stmt_t)->opt_with_clause_ = (yyvsp[-5].opt_with_clause_t);
		(yyval.update_stmt_t)->table_name_ = (yyvsp[-3].table_name_t);
		(yyval.update_stmt_t)->set_clause_list_ = (yyvsp[-1].set_clause_list_t);
		(yyval.update_stmt_t)->opt_where_clause_ = (yyvsp[0].opt_where_clause_t);
		
	}
#line 6247 "bison_parser.cpp"
    break;

  case 214:
#line 1782 "bison.y"
                       { (yyval.reindex_stmt_t) = (yyvsp[0].reindex_stmt_t); }
#line 6253 "bison_parser.cpp"
    break;

  case 215:
#line 1783 "bison.y"
                                  {
		(yyval.reindex_stmt_t) = new ReindexStmt();
		(yyval.reindex_stmt_t)->case_idx_ = CASE0;
		(yyval.reindex_stmt_t)->table_name_ = (yyvsp[0].table_name_t);
		
	}
#line 6264 "bison_parser.cpp"
    break;

  case 216:
#line 1789 "bison.y"
                                  {
		(yyval.reindex_stmt_t) = new ReindexStmt();
		(yyval.reindex_stmt_t)->case_idx_ = CASE1;
		(yyval.reindex_stmt_t)->table_name_ = (yyvsp[0].table_name_t);
		
	}
#line 6275 "bison_parser.cpp"
    break;

  case 217:
#line 1798 "bison.y"
                       { (yyval.alter_action_t) = (yyvsp[0].alter_action_t); }
#line 6281 "bison_parser.cpp"
    break;

  case 218:
#line 1799 "bison.y"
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
#line 6304 "bison_parser.cpp"
    break;

  case 219:
#line 1817 "bison.y"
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
#line 6341 "bison_parser.cpp"
    break;

  case 220:
#line 1849 "bison.y"
                                   {
		(yyval.alter_action_t) = new AlterAction();
		(yyval.alter_action_t)->case_idx_ = CASE2;
		(yyval.alter_action_t)->opt_column_ = (yyvsp[-1].opt_column_t);
		(yyval.alter_action_t)->column_def_ = (yyvsp[0].column_def_t);
		
	}
#line 6353 "bison_parser.cpp"
    break;

  case 221:
#line 1859 "bison.y"
                          { (yyval.column_def_list_t) = (yyvsp[0].column_def_list_t); }
#line 6359 "bison_parser.cpp"
    break;

  case 222:
#line 1860 "bison.y"
                    {
		(yyval.column_def_list_t) = new ColumnDefList();
		(yyval.column_def_list_t)->case_idx_ = CASE0;
		(yyval.column_def_list_t)->column_def_ = (yyvsp[0].column_def_t);
		
	}
#line 6370 "bison_parser.cpp"
    break;

  case 223:
#line 1866 "bison.y"
                                             {
		(yyval.column_def_list_t) = new ColumnDefList();
		(yyval.column_def_list_t)->case_idx_ = CASE1;
		(yyval.column_def_list_t)->column_def_ = (yyvsp[-2].column_def_t);
		(yyval.column_def_list_t)->column_def_list_ = (yyvsp[0].column_def_list_t);
		
	}
#line 6382 "bison_parser.cpp"
    break;

  case 224:
#line 1876 "bison.y"
                     { (yyval.column_def_t) = (yyvsp[0].column_def_t); }
#line 6388 "bison_parser.cpp"
    break;

  case 225:
#line 1877 "bison.y"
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
#line 6410 "bison_parser.cpp"
    break;

  case 226:
#line 1897 "bison.y"
                                     { (yyval.opt_column_constraint_list_t) = (yyvsp[0].opt_column_constraint_list_t); }
#line 6416 "bison_parser.cpp"
    break;

  case 227:
#line 1898 "bison.y"
                                {
		(yyval.opt_column_constraint_list_t) = new OptColumnConstraintList();
		(yyval.opt_column_constraint_list_t)->case_idx_ = CASE0;
		(yyval.opt_column_constraint_list_t)->column_constraint_list_ = (yyvsp[0].column_constraint_list_t);
		
	}
#line 6427 "bison_parser.cpp"
    break;

  case 228:
#line 1904 "bison.y"
          {
		(yyval.opt_column_constraint_list_t) = new OptColumnConstraintList();
		(yyval.opt_column_constraint_list_t)->case_idx_ = CASE1;
		
	}
#line 6437 "bison_parser.cpp"
    break;

  case 229:
#line 1912 "bison.y"
                                 { (yyval.column_constraint_list_t) = (yyvsp[0].column_constraint_list_t); }
#line 6443 "bison_parser.cpp"
    break;

  case 230:
#line 1913 "bison.y"
                           {
		(yyval.column_constraint_list_t) = new ColumnConstraintList();
		(yyval.column_constraint_list_t)->case_idx_ = CASE0;
		(yyval.column_constraint_list_t)->column_constraint_ = (yyvsp[0].column_constraint_t);
		
	}
#line 6454 "bison_parser.cpp"
    break;

  case 231:
#line 1919 "bison.y"
                                                  {
		(yyval.column_constraint_list_t) = new ColumnConstraintList();
		(yyval.column_constraint_list_t)->case_idx_ = CASE1;
		(yyval.column_constraint_list_t)->column_constraint_ = (yyvsp[-1].column_constraint_t);
		(yyval.column_constraint_list_t)->column_constraint_list_ = (yyvsp[0].column_constraint_list_t);
		
	}
#line 6466 "bison_parser.cpp"
    break;

  case 232:
#line 1929 "bison.y"
                            { (yyval.column_constraint_t) = (yyvsp[0].column_constraint_t); }
#line 6472 "bison_parser.cpp"
    break;

  case 233:
#line 1930 "bison.y"
                         {
		(yyval.column_constraint_t) = new ColumnConstraint();
		(yyval.column_constraint_t)->case_idx_ = CASE0;
		(yyval.column_constraint_t)->constraint_type_ = (yyvsp[0].constraint_type_t);
		
	}
#line 6483 "bison_parser.cpp"
    break;

  case 234:
#line 1939 "bison.y"
                          { (yyval.constraint_type_t) = (yyvsp[0].constraint_type_t); }
#line 6489 "bison_parser.cpp"
    break;

  case 235:
#line 1940 "bison.y"
                     {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE0;
		
	}
#line 6499 "bison_parser.cpp"
    break;

  case 236:
#line 1945 "bison.y"
                  {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE1;
		
	}
#line 6509 "bison_parser.cpp"
    break;

  case 237:
#line 1950 "bison.y"
                {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE2;
		
	}
#line 6519 "bison_parser.cpp"
    break;

  case 238:
#line 1955 "bison.y"
                                {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE3;
		(yyval.constraint_type_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 6530 "bison_parser.cpp"
    break;

  case 239:
#line 1961 "bison.y"
                        {
		(yyval.constraint_type_t) = new ConstraintType();
		(yyval.constraint_type_t)->case_idx_ = CASE4;
		(yyval.constraint_type_t)->foreign_clause_ = (yyvsp[0].foreign_clause_t);
		
	}
#line 6541 "bison_parser.cpp"
    break;

  case 240:
#line 1970 "bison.y"
                         { (yyval.foreign_clause_t) = (yyvsp[0].foreign_clause_t); }
#line 6547 "bison_parser.cpp"
    break;

  case 241:
#line 1971 "bison.y"
                                                                                                            {
		(yyval.foreign_clause_t) = new ForeignClause();
		(yyval.foreign_clause_t)->case_idx_ = CASE0;
		(yyval.foreign_clause_t)->table_name_ = (yyvsp[-3].table_name_t);
		(yyval.foreign_clause_t)->opt_column_name_list_p_ = (yyvsp[-2].opt_column_name_list_p_t);
		(yyval.foreign_clause_t)->opt_foreign_key_actions_ = (yyvsp[-1].opt_foreign_key_actions_t);
		(yyval.foreign_clause_t)->opt_constraint_attribute_spec_ = (yyvsp[0].opt_constraint_attribute_spec_t);
		if((yyval.foreign_clause_t)){
			auto tmp1 = (yyval.foreign_clause_t)->table_name_; 
			if(tmp1){
				auto tmp2 = tmp1->identifier_; 
				if(tmp2){
					tmp2->data_type_ = kDataTableName; 
					tmp2->scope_ = 100; 
					tmp2->data_flag_ =(DATAFLAG)8; 
				}
			}
		}

		if((yyval.foreign_clause_t)){
			auto tmp1 = (yyval.foreign_clause_t)->opt_column_name_list_p_; 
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
#line 6592 "bison_parser.cpp"
    break;

  case 242:
#line 2014 "bison.y"
                                  { (yyval.opt_foreign_key_actions_t) = (yyvsp[0].opt_foreign_key_actions_t); }
#line 6598 "bison_parser.cpp"
    break;

  case 243:
#line 2015 "bison.y"
                             {
		(yyval.opt_foreign_key_actions_t) = new OptForeignKeyActions();
		(yyval.opt_foreign_key_actions_t)->case_idx_ = CASE0;
		(yyval.opt_foreign_key_actions_t)->foreign_key_actions_ = (yyvsp[0].foreign_key_actions_t);
		
	}
#line 6609 "bison_parser.cpp"
    break;

  case 244:
#line 2021 "bison.y"
          {
		(yyval.opt_foreign_key_actions_t) = new OptForeignKeyActions();
		(yyval.opt_foreign_key_actions_t)->case_idx_ = CASE1;
		
	}
#line 6619 "bison_parser.cpp"
    break;

  case 245:
#line 2029 "bison.y"
                              { (yyval.foreign_key_actions_t) = (yyvsp[0].foreign_key_actions_t); }
#line 6625 "bison_parser.cpp"
    break;

  case 246:
#line 2030 "bison.y"
                    {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE0;
		
	}
#line 6635 "bison_parser.cpp"
    break;

  case 247:
#line 2035 "bison.y"
                       {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE1;
		
	}
#line 6645 "bison_parser.cpp"
    break;

  case 248:
#line 2040 "bison.y"
                      {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE2;
		
	}
#line 6655 "bison_parser.cpp"
    break;

  case 249:
#line 2045 "bison.y"
                               {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE3;
		(yyval.foreign_key_actions_t)->key_actions_ = (yyvsp[0].key_actions_t);
		
	}
#line 6666 "bison_parser.cpp"
    break;

  case 250:
#line 2051 "bison.y"
                               {
		(yyval.foreign_key_actions_t) = new ForeignKeyActions();
		(yyval.foreign_key_actions_t)->case_idx_ = CASE4;
		(yyval.foreign_key_actions_t)->key_actions_ = (yyvsp[0].key_actions_t);
		
	}
#line 6677 "bison_parser.cpp"
    break;

  case 251:
#line 2060 "bison.y"
                      { (yyval.key_actions_t) = (yyvsp[0].key_actions_t); }
#line 6683 "bison_parser.cpp"
    break;

  case 252:
#line 2061 "bison.y"
                  {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE0;
		
	}
#line 6693 "bison_parser.cpp"
    break;

  case 253:
#line 2066 "bison.y"
                     {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE1;
		
	}
#line 6703 "bison_parser.cpp"
    break;

  case 254:
#line 2071 "bison.y"
                 {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE2;
		
	}
#line 6713 "bison_parser.cpp"
    break;

  case 255:
#line 2076 "bison.y"
                  {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE3;
		
	}
#line 6723 "bison_parser.cpp"
    break;

  case 256:
#line 2081 "bison.y"
                   {
		(yyval.key_actions_t) = new KeyActions();
		(yyval.key_actions_t)->case_idx_ = CASE4;
		
	}
#line 6733 "bison_parser.cpp"
    break;

  case 257:
#line 2089 "bison.y"
                                        { (yyval.opt_constraint_attribute_spec_t) = (yyvsp[0].opt_constraint_attribute_spec_t); }
#line 6739 "bison_parser.cpp"
    break;

  case 258:
#line 2090 "bison.y"
                                      {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE0;
		(yyval.opt_constraint_attribute_spec_t)->opt_initial_time_ = (yyvsp[0].opt_initial_time_t);
		
	}
#line 6750 "bison_parser.cpp"
    break;

  case 259:
#line 2096 "bison.y"
                                          {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE1;
		(yyval.opt_constraint_attribute_spec_t)->opt_initial_time_ = (yyvsp[0].opt_initial_time_t);
		
	}
#line 6761 "bison_parser.cpp"
    break;

  case 260:
#line 2102 "bison.y"
          {
		(yyval.opt_constraint_attribute_spec_t) = new OptConstraintAttributeSpec();
		(yyval.opt_constraint_attribute_spec_t)->case_idx_ = CASE2;
		
	}
#line 6771 "bison_parser.cpp"
    break;

  case 261:
#line 2110 "bison.y"
                           { (yyval.opt_initial_time_t) = (yyvsp[0].opt_initial_time_t); }
#line 6777 "bison_parser.cpp"
    break;

  case 262:
#line 2111 "bison.y"
                            {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE0;
		
	}
#line 6787 "bison_parser.cpp"
    break;

  case 263:
#line 2116 "bison.y"
                             {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE1;
		
	}
#line 6797 "bison_parser.cpp"
    break;

  case 264:
#line 2121 "bison.y"
          {
		(yyval.opt_initial_time_t) = new OptInitialTime();
		(yyval.opt_initial_time_t)->case_idx_ = CASE2;
		
	}
#line 6807 "bison_parser.cpp"
    break;

  case 265:
#line 2129 "bison.y"
                          { (yyval.constraint_name_t) = (yyvsp[0].constraint_name_t); }
#line 6813 "bison_parser.cpp"
    break;

  case 266:
#line 2130 "bison.y"
                         {
		(yyval.constraint_name_t) = new ConstraintName();
		(yyval.constraint_name_t)->case_idx_ = CASE0;
		(yyval.constraint_name_t)->name_ = (yyvsp[0].name_t);
		
	}
#line 6824 "bison_parser.cpp"
    break;

  case 267:
#line 2139 "bison.y"
                   { (yyval.opt_temp_t) = (yyvsp[0].opt_temp_t); }
#line 6830 "bison_parser.cpp"
    break;

  case 268:
#line 2140 "bison.y"
                   {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE0;
		
	}
#line 6840 "bison_parser.cpp"
    break;

  case 269:
#line 2145 "bison.y"
              {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE1;
		
	}
#line 6850 "bison_parser.cpp"
    break;

  case 270:
#line 2150 "bison.y"
                         {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE2;
		
	}
#line 6860 "bison_parser.cpp"
    break;

  case 271:
#line 2155 "bison.y"
                    {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE3;
		
	}
#line 6870 "bison_parser.cpp"
    break;

  case 272:
#line 2160 "bison.y"
                          {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE4;
		
	}
#line 6880 "bison_parser.cpp"
    break;

  case 273:
#line 2165 "bison.y"
                     {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE5;
		
	}
#line 6890 "bison_parser.cpp"
    break;

  case 274:
#line 2170 "bison.y"
                  {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE6;
		
	}
#line 6900 "bison_parser.cpp"
    break;

  case 275:
#line 2175 "bison.y"
          {
		(yyval.opt_temp_t) = new OptTemp();
		(yyval.opt_temp_t)->case_idx_ = CASE7;
		
	}
#line 6910 "bison_parser.cpp"
    break;

  case 276:
#line 2183 "bison.y"
                           { (yyval.opt_check_option_t) = (yyvsp[0].opt_check_option_t); }
#line 6916 "bison_parser.cpp"
    break;

  case 277:
#line 2184 "bison.y"
                           {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE0;
		
	}
#line 6926 "bison_parser.cpp"
    break;

  case 278:
#line 2189 "bison.y"
                                    {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE1;
		
	}
#line 6936 "bison_parser.cpp"
    break;

  case 279:
#line 2194 "bison.y"
                                 {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE2;
		
	}
#line 6946 "bison_parser.cpp"
    break;

  case 280:
#line 2199 "bison.y"
          {
		(yyval.opt_check_option_t) = new OptCheckOption();
		(yyval.opt_check_option_t)->case_idx_ = CASE3;
		
	}
#line 6956 "bison_parser.cpp"
    break;

  case 281:
#line 2207 "bison.y"
                                 { (yyval.opt_column_name_list_p_t) = (yyvsp[0].opt_column_name_list_p_t); }
#line 6962 "bison_parser.cpp"
    break;

  case 282:
#line 2208 "bison.y"
                                      {
		(yyval.opt_column_name_list_p_t) = new OptColumnNameListP();
		(yyval.opt_column_name_list_p_t)->case_idx_ = CASE0;
		(yyval.opt_column_name_list_p_t)->column_name_list_ = (yyvsp[-1].column_name_list_t);
		
	}
#line 6973 "bison_parser.cpp"
    break;

  case 283:
#line 2214 "bison.y"
          {
		(yyval.opt_column_name_list_p_t) = new OptColumnNameListP();
		(yyval.opt_column_name_list_p_t)->case_idx_ = CASE1;
		
	}
#line 6983 "bison_parser.cpp"
    break;

  case 284:
#line 2222 "bison.y"
                          { (yyval.set_clause_list_t) = (yyvsp[0].set_clause_list_t); }
#line 6989 "bison_parser.cpp"
    break;

  case 285:
#line 2223 "bison.y"
                    {
		(yyval.set_clause_list_t) = new SetClauseList();
		(yyval.set_clause_list_t)->case_idx_ = CASE0;
		(yyval.set_clause_list_t)->set_clause_ = (yyvsp[0].set_clause_t);
		
	}
#line 7000 "bison_parser.cpp"
    break;

  case 286:
#line 2229 "bison.y"
                                             {
		(yyval.set_clause_list_t) = new SetClauseList();
		(yyval.set_clause_list_t)->case_idx_ = CASE1;
		(yyval.set_clause_list_t)->set_clause_ = (yyvsp[-2].set_clause_t);
		(yyval.set_clause_list_t)->set_clause_list_ = (yyvsp[0].set_clause_list_t);
		
	}
#line 7012 "bison_parser.cpp"
    break;

  case 287:
#line 2239 "bison.y"
                     { (yyval.set_clause_t) = (yyvsp[0].set_clause_t); }
#line 7018 "bison_parser.cpp"
    break;

  case 288:
#line 2240 "bison.y"
                                   {
		(yyval.set_clause_t) = new SetClause();
		(yyval.set_clause_t)->case_idx_ = CASE0;
		(yyval.set_clause_t)->column_name_ = (yyvsp[-2].column_name_t);
		(yyval.set_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 7030 "bison_parser.cpp"
    break;

  case 289:
#line 2247 "bison.y"
                                                    {
		(yyval.set_clause_t) = new SetClause();
		(yyval.set_clause_t)->case_idx_ = CASE1;
		(yyval.set_clause_t)->column_name_list_ = (yyvsp[-3].column_name_list_t);
		(yyval.set_clause_t)->expr_ = (yyvsp[0].expr_t);
		
	}
#line 7042 "bison_parser.cpp"
    break;

  case 290:
#line 2257 "bison.y"
               { (yyval.expr_t) = (yyvsp[0].expr_t); }
#line 7048 "bison_parser.cpp"
    break;

  case 291:
#line 2258 "bison.y"
                 {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE0;
		(yyval.expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 7059 "bison_parser.cpp"
    break;

  case 292:
#line 2264 "bison.y"
                      {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE1;
		(yyval.expr_t)->between_expr_ = (yyvsp[0].between_expr_t);
		
	}
#line 7070 "bison_parser.cpp"
    break;

  case 293:
#line 2270 "bison.y"
                     {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE2;
		(yyval.expr_t)->exists_expr_ = (yyvsp[0].exists_expr_t);
		
	}
#line 7081 "bison_parser.cpp"
    break;

  case 294:
#line 2276 "bison.y"
                 {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE3;
		(yyval.expr_t)->in_expr_ = (yyvsp[0].in_expr_t);
		
	}
#line 7092 "bison_parser.cpp"
    break;

  case 295:
#line 2282 "bison.y"
                   {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE4;
		(yyval.expr_t)->cast_expr_ = (yyvsp[0].cast_expr_t);
		
	}
#line 7103 "bison_parser.cpp"
    break;

  case 296:
#line 2288 "bison.y"
                    {
		(yyval.expr_t) = new Expr();
		(yyval.expr_t)->case_idx_ = CASE5;
		(yyval.expr_t)->logic_expr_ = (yyvsp[0].logic_expr_t);
		
	}
#line 7114 "bison_parser.cpp"
    break;

  case 297:
#line 2297 "bison.y"
                  { (yyval.operand_t) = (yyvsp[0].operand_t); }
#line 7120 "bison_parser.cpp"
    break;

  case 298:
#line 2298 "bison.y"
                               {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE0;
		(yyval.operand_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 7131 "bison_parser.cpp"
    break;

  case 299:
#line 2304 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE1;
		(yyval.operand_t)->array_index_ = (yyvsp[0].array_index_t);
		
	}
#line 7142 "bison_parser.cpp"
    break;

  case 300:
#line 2310 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE2;
		(yyval.operand_t)->scalar_expr_ = (yyvsp[0].scalar_expr_t);
		
	}
#line 7153 "bison_parser.cpp"
    break;

  case 301:
#line 2316 "bison.y"
                    {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE3;
		(yyval.operand_t)->unary_expr_ = (yyvsp[0].unary_expr_t);
		
	}
#line 7164 "bison_parser.cpp"
    break;

  case 302:
#line 2322 "bison.y"
                     {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE4;
		(yyval.operand_t)->binary_expr_ = (yyvsp[0].binary_expr_t);
		
	}
#line 7175 "bison_parser.cpp"
    break;

  case 303:
#line 2328 "bison.y"
                   {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE5;
		(yyval.operand_t)->case_expr_ = (yyvsp[0].case_expr_t);
		
	}
#line 7186 "bison_parser.cpp"
    break;

  case 304:
#line 2334 "bison.y"
                      {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE6;
		(yyval.operand_t)->extract_expr_ = (yyvsp[0].extract_expr_t);
		
	}
#line 7197 "bison_parser.cpp"
    break;

  case 305:
#line 2340 "bison.y"
                                      {
		(yyval.operand_t) = new Operand();
		(yyval.operand_t)->case_idx_ = CASE7;
		(yyval.operand_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 7208 "bison_parser.cpp"
    break;

  case 306:
#line 2349 "bison.y"
                    { (yyval.cast_expr_t) = (yyvsp[0].cast_expr_t); }
#line 7214 "bison_parser.cpp"
    break;

  case 307:
#line 2350 "bison.y"
                                            {
		(yyval.cast_expr_t) = new CastExpr();
		(yyval.cast_expr_t)->case_idx_ = CASE0;
		(yyval.cast_expr_t)->expr_ = (yyvsp[-3].expr_t);
		(yyval.cast_expr_t)->type_name_ = (yyvsp[-1].type_name_t);
		
	}
#line 7226 "bison_parser.cpp"
    break;

  case 308:
#line 2360 "bison.y"
                      { (yyval.scalar_expr_t) = (yyvsp[0].scalar_expr_t); }
#line 7232 "bison_parser.cpp"
    break;

  case 309:
#line 2361 "bison.y"
                     {
		(yyval.scalar_expr_t) = new ScalarExpr();
		(yyval.scalar_expr_t)->case_idx_ = CASE0;
		(yyval.scalar_expr_t)->column_name_ = (yyvsp[0].column_name_t);
		
	}
#line 7243 "bison_parser.cpp"
    break;

  case 310:
#line 2367 "bison.y"
                 {
		(yyval.scalar_expr_t) = new ScalarExpr();
		(yyval.scalar_expr_t)->case_idx_ = CASE1;
		(yyval.scalar_expr_t)->literal_ = (yyvsp[0].literal_t);
		
	}
#line 7254 "bison_parser.cpp"
    break;

  case 311:
#line 2376 "bison.y"
                     { (yyval.unary_expr_t) = (yyvsp[0].unary_expr_t); }
#line 7260 "bison_parser.cpp"
    break;

  case 312:
#line 2377 "bison.y"
                                    {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE0;
		(yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 7271 "bison_parser.cpp"
    break;

  case 313:
#line 2383 "bison.y"
                              {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE1;
		(yyval.unary_expr_t)->operand_ = (yyvsp[0].operand_t);
		
	}
#line 7282 "bison_parser.cpp"
    break;

  case 314:
#line 2389 "bison.y"
                                    {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE2;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-1].operand_t);
		
	}
#line 7293 "bison_parser.cpp"
    break;

  case 315:
#line 2395 "bison.y"
                         {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE3;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-2].operand_t);
		
	}
#line 7304 "bison_parser.cpp"
    break;

  case 316:
#line 2401 "bison.y"
                             {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE4;
		(yyval.unary_expr_t)->operand_ = (yyvsp[-3].operand_t);
		
	}
#line 7315 "bison_parser.cpp"
    break;

  case 317:
#line 2407 "bison.y"
              {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE5;
		
	}
#line 7325 "bison_parser.cpp"
    break;

  case 318:
#line 2412 "bison.y"
                {
		(yyval.unary_expr_t) = new UnaryExpr();
		(yyval.unary_expr_t)->case_idx_ = CASE6;
		
	}
#line 7335 "bison_parser.cpp"
    break;

  case 319:
#line 2420 "bison.y"
                      { (yyval.binary_expr_t) = (yyvsp[0].binary_expr_t); }
#line 7341 "bison_parser.cpp"
    break;

  case 320:
#line 2421 "bison.y"
                   {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE0;
		(yyval.binary_expr_t)->comp_expr_ = (yyvsp[0].comp_expr_t);
		
	}
#line 7352 "bison_parser.cpp"
    break;

  case 321:
#line 2427 "bison.y"
                                               {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE1;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.binary_expr_t)->binary_op_ = (yyvsp[-1].binary_op_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7365 "bison_parser.cpp"
    break;

  case 322:
#line 2435 "bison.y"
                              {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE2;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7377 "bison_parser.cpp"
    break;

  case 323:
#line 2442 "bison.y"
                                  {
		(yyval.binary_expr_t) = new BinaryExpr();
		(yyval.binary_expr_t)->case_idx_ = CASE3;
		(yyval.binary_expr_t)->operand_1_ = (yyvsp[-3].operand_t);
		(yyval.binary_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7389 "bison_parser.cpp"
    break;

  case 324:
#line 2452 "bison.y"
                     { (yyval.logic_expr_t) = (yyvsp[0].logic_expr_t); }
#line 7395 "bison_parser.cpp"
    break;

  case 325:
#line 2453 "bison.y"
                       {
		(yyval.logic_expr_t) = new LogicExpr();
		(yyval.logic_expr_t)->case_idx_ = CASE0;
		(yyval.logic_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.logic_expr_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 7407 "bison_parser.cpp"
    break;

  case 326:
#line 2460 "bison.y"
                      {
		(yyval.logic_expr_t) = new LogicExpr();
		(yyval.logic_expr_t)->case_idx_ = CASE1;
		(yyval.logic_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.logic_expr_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 7419 "bison_parser.cpp"
    break;

  case 327:
#line 2470 "bison.y"
                  { (yyval.in_expr_t) = (yyvsp[0].in_expr_t); }
#line 7425 "bison_parser.cpp"
    break;

  case 328:
#line 2471 "bison.y"
                                                         {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE0;
		(yyval.in_expr_t)->operand_ = (yyvsp[-5].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.in_expr_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 7438 "bison_parser.cpp"
    break;

  case 329:
#line 2479 "bison.y"
                                                  {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE1;
		(yyval.in_expr_t)->operand_ = (yyvsp[-5].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.in_expr_t)->expr_list_ = (yyvsp[-1].expr_list_t);
		
	}
#line 7451 "bison_parser.cpp"
    break;

  case 330:
#line 2487 "bison.y"
                                       {
		(yyval.in_expr_t) = new InExpr();
		(yyval.in_expr_t)->case_idx_ = CASE2;
		(yyval.in_expr_t)->operand_ = (yyvsp[-3].operand_t);
		(yyval.in_expr_t)->opt_not_ = (yyvsp[-2].opt_not_t);
		(yyval.in_expr_t)->table_name_ = (yyvsp[0].table_name_t);
		
	}
#line 7464 "bison_parser.cpp"
    break;

  case 331:
#line 2498 "bison.y"
                    { (yyval.case_expr_t) = (yyvsp[0].case_expr_t); }
#line 7470 "bison_parser.cpp"
    break;

  case 332:
#line 2499 "bison.y"
                                 {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE0;
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.case_expr_t)->case_list_ = (yyvsp[-1].case_list_t);
		
	}
#line 7482 "bison_parser.cpp"
    break;

  case 333:
#line 2506 "bison.y"
                            {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE1;
		(yyval.case_expr_t)->case_list_ = (yyvsp[-1].case_list_t);
		
	}
#line 7493 "bison_parser.cpp"
    break;

  case 334:
#line 2512 "bison.y"
                                           {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE2;
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-4].expr_t);
		(yyval.case_expr_t)->case_list_ = (yyvsp[-3].case_list_t);
		(yyval.case_expr_t)->expr_2_ = (yyvsp[-1].expr_t);
		
	}
#line 7506 "bison_parser.cpp"
    break;

  case 335:
#line 2520 "bison.y"
                                      {
		(yyval.case_expr_t) = new CaseExpr();
		(yyval.case_expr_t)->case_idx_ = CASE3;
		(yyval.case_expr_t)->case_list_ = (yyvsp[-3].case_list_t);
		(yyval.case_expr_t)->expr_1_ = (yyvsp[-1].expr_t);
		
	}
#line 7518 "bison_parser.cpp"
    break;

  case 336:
#line 2530 "bison.y"
                       { (yyval.between_expr_t) = (yyvsp[0].between_expr_t); }
#line 7524 "bison_parser.cpp"
    break;

  case 337:
#line 2531 "bison.y"
                                                          {
		(yyval.between_expr_t) = new BetweenExpr();
		(yyval.between_expr_t)->case_idx_ = CASE0;
		(yyval.between_expr_t)->operand_1_ = (yyvsp[-4].operand_t);
		(yyval.between_expr_t)->operand_2_ = (yyvsp[-2].operand_t);
		(yyval.between_expr_t)->operand_3_ = (yyvsp[0].operand_t);
		
	}
#line 7537 "bison_parser.cpp"
    break;

  case 338:
#line 2539 "bison.y"
                                                          {
		(yyval.between_expr_t) = new BetweenExpr();
		(yyval.between_expr_t)->case_idx_ = CASE1;
		(yyval.between_expr_t)->operand_1_ = (yyvsp[-5].operand_t);
		(yyval.between_expr_t)->operand_2_ = (yyvsp[-2].operand_t);
		(yyval.between_expr_t)->operand_3_ = (yyvsp[0].operand_t);
		
	}
#line 7550 "bison_parser.cpp"
    break;

  case 339:
#line 2550 "bison.y"
                      { (yyval.exists_expr_t) = (yyvsp[0].exists_expr_t); }
#line 7556 "bison_parser.cpp"
    break;

  case 340:
#line 2551 "bison.y"
                                                     {
		(yyval.exists_expr_t) = new ExistsExpr();
		(yyval.exists_expr_t)->case_idx_ = CASE0;
		(yyval.exists_expr_t)->opt_not_ = (yyvsp[-4].opt_not_t);
		(yyval.exists_expr_t)->select_no_parens_ = (yyvsp[-1].select_no_parens_t);
		
	}
#line 7568 "bison_parser.cpp"
    break;

  case 341:
#line 2561 "bison.y"
                    { (yyval.case_list_t) = (yyvsp[0].case_list_t); }
#line 7574 "bison_parser.cpp"
    break;

  case 342:
#line 2562 "bison.y"
                     {
		(yyval.case_list_t) = new CaseList();
		(yyval.case_list_t)->case_idx_ = CASE0;
		(yyval.case_list_t)->case_clause_ = (yyvsp[0].case_clause_t);
		
	}
#line 7585 "bison_parser.cpp"
    break;

  case 343:
#line 2568 "bison.y"
                               {
		(yyval.case_list_t) = new CaseList();
		(yyval.case_list_t)->case_idx_ = CASE1;
		(yyval.case_list_t)->case_clause_ = (yyvsp[-1].case_clause_t);
		(yyval.case_list_t)->case_list_ = (yyvsp[0].case_list_t);
		
	}
#line 7597 "bison_parser.cpp"
    break;

  case 344:
#line 2578 "bison.y"
                      { (yyval.case_clause_t) = (yyvsp[0].case_clause_t); }
#line 7603 "bison_parser.cpp"
    break;

  case 345:
#line 2579 "bison.y"
                             {
		(yyval.case_clause_t) = new CaseClause();
		(yyval.case_clause_t)->case_idx_ = CASE0;
		(yyval.case_clause_t)->expr_1_ = (yyvsp[-2].expr_t);
		(yyval.case_clause_t)->expr_2_ = (yyvsp[0].expr_t);
		
	}
#line 7615 "bison_parser.cpp"
    break;

  case 346:
#line 2589 "bison.y"
                    { (yyval.comp_expr_t) = (yyvsp[0].comp_expr_t); }
#line 7621 "bison_parser.cpp"
    break;

  case 347:
#line 2590 "bison.y"
                                  {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE0;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7633 "bison_parser.cpp"
    break;

  case 348:
#line 2597 "bison.y"
                                     {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE1;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7645 "bison_parser.cpp"
    break;

  case 349:
#line 2604 "bison.y"
                                        {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE2;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7657 "bison_parser.cpp"
    break;

  case 350:
#line 2611 "bison.y"
                                     {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE3;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7669 "bison_parser.cpp"
    break;

  case 351:
#line 2618 "bison.y"
                                   {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE4;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7681 "bison_parser.cpp"
    break;

  case 352:
#line 2625 "bison.y"
                                      {
		(yyval.comp_expr_t) = new CompExpr();
		(yyval.comp_expr_t)->case_idx_ = CASE5;
		(yyval.comp_expr_t)->operand_1_ = (yyvsp[-2].operand_t);
		(yyval.comp_expr_t)->operand_2_ = (yyvsp[0].operand_t);
		
	}
#line 7693 "bison_parser.cpp"
    break;

  case 353:
#line 2635 "bison.y"
                       { (yyval.extract_expr_t) = (yyvsp[0].extract_expr_t); }
#line 7699 "bison_parser.cpp"
    break;

  case 354:
#line 2636 "bison.y"
                                                      {
		(yyval.extract_expr_t) = new ExtractExpr();
		(yyval.extract_expr_t)->case_idx_ = CASE0;
		(yyval.extract_expr_t)->datetime_field_ = (yyvsp[-3].datetime_field_t);
		(yyval.extract_expr_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 7711 "bison_parser.cpp"
    break;

  case 355:
#line 2646 "bison.y"
                         { (yyval.datetime_field_t) = (yyvsp[0].datetime_field_t); }
#line 7717 "bison_parser.cpp"
    break;

  case 356:
#line 2647 "bison.y"
                {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE0;
		
	}
#line 7727 "bison_parser.cpp"
    break;

  case 357:
#line 2652 "bison.y"
                {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE1;
		
	}
#line 7737 "bison_parser.cpp"
    break;

  case 358:
#line 2657 "bison.y"
              {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE2;
		
	}
#line 7747 "bison_parser.cpp"
    break;

  case 359:
#line 2662 "bison.y"
             {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE3;
		
	}
#line 7757 "bison_parser.cpp"
    break;

  case 360:
#line 2667 "bison.y"
               {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE4;
		
	}
#line 7767 "bison_parser.cpp"
    break;

  case 361:
#line 2672 "bison.y"
              {
		(yyval.datetime_field_t) = new DatetimeField();
		(yyval.datetime_field_t)->case_idx_ = CASE5;
		
	}
#line 7777 "bison_parser.cpp"
    break;

  case 362:
#line 2680 "bison.y"
                      { (yyval.array_index_t) = (yyvsp[0].array_index_t); }
#line 7783 "bison_parser.cpp"
    break;

  case 363:
#line 2681 "bison.y"
                                                     {
		(yyval.array_index_t) = new ArrayIndex();
		(yyval.array_index_t)->case_idx_ = CASE0;
		(yyval.array_index_t)->operand_ = (yyvsp[-3].operand_t);
		(yyval.array_index_t)->int_literal_ = (yyvsp[-1].int_literal_t);
		
	}
#line 7795 "bison_parser.cpp"
    break;

  case 364:
#line 2691 "bison.y"
                  { (yyval.literal_t) = (yyvsp[0].literal_t); }
#line 7801 "bison_parser.cpp"
    break;

  case 365:
#line 2692 "bison.y"
                        {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE0;
		(yyval.literal_t)->string_literal_ = (yyvsp[0].string_literal_t);
		
	}
#line 7812 "bison_parser.cpp"
    break;

  case 366:
#line 2698 "bison.y"
                      {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE1;
		(yyval.literal_t)->bool_literal_ = (yyvsp[0].bool_literal_t);
		
	}
#line 7823 "bison_parser.cpp"
    break;

  case 367:
#line 2704 "bison.y"
                     {
		(yyval.literal_t) = new Literal();
		(yyval.literal_t)->case_idx_ = CASE2;
		(yyval.literal_t)->num_literal_ = (yyvsp[0].num_literal_t);
		
	}
#line 7834 "bison_parser.cpp"
    break;

  case 368:
#line 2713 "bison.y"
                         { (yyval.string_literal_t) = (yyvsp[0].string_literal_t); }
#line 7840 "bison_parser.cpp"
    break;

  case 369:
#line 2714 "bison.y"
                       {
		(yyval.string_literal_t) = new StringLiteral();
		(yyval.string_literal_t)->string_val_ = (yyvsp[0].sval);
		free((yyvsp[0].sval));
		
	}
#line 7851 "bison_parser.cpp"
    break;

  case 370:
#line 2723 "bison.y"
                       { (yyval.bool_literal_t) = (yyvsp[0].bool_literal_t); }
#line 7857 "bison_parser.cpp"
    break;

  case 371:
#line 2724 "bison.y"
              {
		(yyval.bool_literal_t) = new BoolLiteral();
		(yyval.bool_literal_t)->case_idx_ = CASE0;
		
	}
#line 7867 "bison_parser.cpp"
    break;

  case 372:
#line 2729 "bison.y"
               {
		(yyval.bool_literal_t) = new BoolLiteral();
		(yyval.bool_literal_t)->case_idx_ = CASE1;
		
	}
#line 7877 "bison_parser.cpp"
    break;

  case 373:
#line 2737 "bison.y"
                      { (yyval.num_literal_t) = (yyvsp[0].num_literal_t); }
#line 7883 "bison_parser.cpp"
    break;

  case 374:
#line 2738 "bison.y"
                     {
		(yyval.num_literal_t) = new NumLiteral();
		(yyval.num_literal_t)->case_idx_ = CASE0;
		(yyval.num_literal_t)->int_literal_ = (yyvsp[0].int_literal_t);
		
	}
#line 7894 "bison_parser.cpp"
    break;

  case 375:
#line 2744 "bison.y"
                       {
		(yyval.num_literal_t) = new NumLiteral();
		(yyval.num_literal_t)->case_idx_ = CASE1;
		(yyval.num_literal_t)->float_literal_ = (yyvsp[0].float_literal_t);
		
	}
#line 7905 "bison_parser.cpp"
    break;

  case 376:
#line 2753 "bison.y"
                      { (yyval.int_literal_t) = (yyvsp[0].int_literal_t); }
#line 7911 "bison_parser.cpp"
    break;

  case 377:
#line 2754 "bison.y"
                    {
		(yyval.int_literal_t) = new IntLiteral();
		(yyval.int_literal_t)->int_val_ = (yyvsp[0].ival);
		
	}
#line 7921 "bison_parser.cpp"
    break;

  case 378:
#line 2762 "bison.y"
                        { (yyval.float_literal_t) = (yyvsp[0].float_literal_t); }
#line 7927 "bison_parser.cpp"
    break;

  case 379:
#line 2763 "bison.y"
                      {
		(yyval.float_literal_t) = new FloatLiteral();
		(yyval.float_literal_t)->float_val_ = (yyvsp[0].fval);
		
	}
#line 7937 "bison_parser.cpp"
    break;

  case 380:
#line 2771 "bison.y"
                     { (yyval.opt_column_t) = (yyvsp[0].opt_column_t); }
#line 7943 "bison_parser.cpp"
    break;

  case 381:
#line 2772 "bison.y"
                {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->case_idx_ = CASE0;
		
	}
#line 7953 "bison_parser.cpp"
    break;

  case 382:
#line 2777 "bison.y"
          {
		(yyval.opt_column_t) = new OptColumn();
		(yyval.opt_column_t)->case_idx_ = CASE1;
		
	}
#line 7963 "bison_parser.cpp"
    break;

  case 383:
#line 2785 "bison.y"
                           { (yyval.opt_if_not_exist_t) = (yyvsp[0].opt_if_not_exist_t); }
#line 7969 "bison_parser.cpp"
    break;

  case 384:
#line 2786 "bison.y"
                       {
		(yyval.opt_if_not_exist_t) = new OptIfNotExist();
		(yyval.opt_if_not_exist_t)->case_idx_ = CASE0;
		
	}
#line 7979 "bison_parser.cpp"
    break;

  case 385:
#line 2791 "bison.y"
          {
		(yyval.opt_if_not_exist_t) = new OptIfNotExist();
		(yyval.opt_if_not_exist_t)->case_idx_ = CASE1;
		
	}
#line 7989 "bison_parser.cpp"
    break;

  case 386:
#line 2799 "bison.y"
                       { (yyval.opt_if_exist_t) = (yyvsp[0].opt_if_exist_t); }
#line 7995 "bison_parser.cpp"
    break;

  case 387:
#line 2800 "bison.y"
                   {
		(yyval.opt_if_exist_t) = new OptIfExist();
		(yyval.opt_if_exist_t)->case_idx_ = CASE0;
		
	}
#line 8005 "bison_parser.cpp"
    break;

  case 388:
#line 2805 "bison.y"
          {
		(yyval.opt_if_exist_t) = new OptIfExist();
		(yyval.opt_if_exist_t)->case_idx_ = CASE1;
		
	}
#line 8015 "bison_parser.cpp"
    break;

  case 389:
#line 2813 "bison.y"
                     { (yyval.identifier_t) = (yyvsp[0].identifier_t); }
#line 8021 "bison_parser.cpp"
    break;

  case 390:
#line 2814 "bison.y"
                    {
		(yyval.identifier_t) = new Identifier();
		(yyval.identifier_t)->string_val_ = (yyvsp[0].sval);
		free((yyvsp[0].sval));
		
	}
#line 8032 "bison_parser.cpp"
    break;

  case 391:
#line 2823 "bison.y"
                     { (yyval.table_name_t) = (yyvsp[0].table_name_t); }
#line 8038 "bison_parser.cpp"
    break;

  case 392:
#line 2824 "bison.y"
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
#line 8058 "bison_parser.cpp"
    break;

  case 393:
#line 2842 "bison.y"
                      { (yyval.column_name_t) = (yyvsp[0].column_name_t); }
#line 8064 "bison_parser.cpp"
    break;

  case 394:
#line 2843 "bison.y"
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
#line 8084 "bison_parser.cpp"
    break;

  case 395:
#line 2861 "bison.y"
                     { (yyval.opt_unique_t) = (yyvsp[0].opt_unique_t); }
#line 8090 "bison_parser.cpp"
    break;

  case 396:
#line 2862 "bison.y"
                {
		(yyval.opt_unique_t) = new OptUnique();
		(yyval.opt_unique_t)->case_idx_ = CASE0;
		
	}
#line 8100 "bison_parser.cpp"
    break;

  case 397:
#line 2867 "bison.y"
          {
		(yyval.opt_unique_t) = new OptUnique();
		(yyval.opt_unique_t)->case_idx_ = CASE1;
		
	}
#line 8110 "bison_parser.cpp"
    break;

  case 398:
#line 2875 "bison.y"
                    { (yyval.view_name_t) = (yyvsp[0].view_name_t); }
#line 8116 "bison_parser.cpp"
    break;

  case 399:
#line 2876 "bison.y"
                    {
		(yyval.view_name_t) = new ViewName();
		(yyval.view_name_t)->case_idx_ = CASE0;
		(yyval.view_name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 8127 "bison_parser.cpp"
    break;

  case 400:
#line 2885 "bison.y"
                    { (yyval.binary_op_t) = (yyvsp[0].binary_op_t); }
#line 8133 "bison_parser.cpp"
    break;

  case 401:
#line 2886 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE0;
		
	}
#line 8143 "bison_parser.cpp"
    break;

  case 402:
#line 2891 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE1;
		
	}
#line 8153 "bison_parser.cpp"
    break;

  case 403:
#line 2896 "bison.y"
                   {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE2;
		
	}
#line 8163 "bison_parser.cpp"
    break;

  case 404:
#line 2901 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE3;
		
	}
#line 8173 "bison_parser.cpp"
    break;

  case 405:
#line 2906 "bison.y"
                {
		(yyval.binary_op_t) = new BinaryOp();
		(yyval.binary_op_t)->case_idx_ = CASE4;
		
	}
#line 8183 "bison_parser.cpp"
    break;

  case 406:
#line 2914 "bison.y"
                  { (yyval.opt_not_t) = (yyvsp[0].opt_not_t); }
#line 8189 "bison_parser.cpp"
    break;

  case 407:
#line 2915 "bison.y"
             {
		(yyval.opt_not_t) = new OptNot();
		(yyval.opt_not_t)->case_idx_ = CASE0;
		
	}
#line 8199 "bison_parser.cpp"
    break;

  case 408:
#line 2920 "bison.y"
          {
		(yyval.opt_not_t) = new OptNot();
		(yyval.opt_not_t)->case_idx_ = CASE1;
		
	}
#line 8209 "bison_parser.cpp"
    break;

  case 409:
#line 2928 "bison.y"
               { (yyval.name_t) = (yyvsp[0].name_t); }
#line 8215 "bison_parser.cpp"
    break;

  case 410:
#line 2929 "bison.y"
                    {
		(yyval.name_t) = new Name();
		(yyval.name_t)->case_idx_ = CASE0;
		(yyval.name_t)->identifier_ = (yyvsp[0].identifier_t);
		
	}
#line 8226 "bison_parser.cpp"
    break;

  case 411:
#line 2938 "bison.y"
                    { (yyval.type_name_t) = (yyvsp[0].type_name_t); }
#line 8232 "bison_parser.cpp"
    break;

  case 412:
#line 2939 "bison.y"
                      {
		(yyval.type_name_t) = new TypeName();
		(yyval.type_name_t)->case_idx_ = CASE0;
		(yyval.type_name_t)->numeric_type_ = (yyvsp[0].numeric_type_t);
		
	}
#line 8243 "bison_parser.cpp"
    break;

  case 413:
#line 2945 "bison.y"
                        {
		(yyval.type_name_t) = new TypeName();
		(yyval.type_name_t)->case_idx_ = CASE1;
		(yyval.type_name_t)->character_type_ = (yyvsp[0].character_type_t);
		
	}
#line 8254 "bison_parser.cpp"
    break;

  case 414:
#line 2954 "bison.y"
                         { (yyval.character_type_t) = (yyvsp[0].character_type_t); }
#line 8260 "bison_parser.cpp"
    break;

  case 415:
#line 2955 "bison.y"
                               {
		(yyval.character_type_t) = new CharacterType();
		(yyval.character_type_t)->case_idx_ = CASE0;
		(yyval.character_type_t)->character_with_length_ = (yyvsp[0].character_with_length_t);
		
	}
#line 8271 "bison_parser.cpp"
    break;

  case 416:
#line 2961 "bison.y"
                                  {
		(yyval.character_type_t) = new CharacterType();
		(yyval.character_type_t)->case_idx_ = CASE1;
		(yyval.character_type_t)->character_without_length_ = (yyvsp[0].character_without_length_t);
		
	}
#line 8282 "bison_parser.cpp"
    break;

  case 417:
#line 2970 "bison.y"
                                { (yyval.character_with_length_t) = (yyvsp[0].character_with_length_t); }
#line 8288 "bison_parser.cpp"
    break;

  case 418:
#line 2971 "bison.y"
                                                     {
		(yyval.character_with_length_t) = new CharacterWithLength();
		(yyval.character_with_length_t)->case_idx_ = CASE0;
		(yyval.character_with_length_t)->character_conflicta_ = (yyvsp[-3].character_conflicta_t);
		(yyval.character_with_length_t)->int_literal_ = (yyvsp[-1].int_literal_t);
		
	}
#line 8300 "bison_parser.cpp"
    break;

  case 419:
#line 2981 "bison.y"
                                   { (yyval.character_without_length_t) = (yyvsp[0].character_without_length_t); }
#line 8306 "bison_parser.cpp"
    break;

  case 420:
#line 2982 "bison.y"
                             {
		(yyval.character_without_length_t) = new CharacterWithoutLength();
		(yyval.character_without_length_t)->case_idx_ = CASE0;
		(yyval.character_without_length_t)->character_conflicta_ = (yyvsp[0].character_conflicta_t);
		
	}
#line 8317 "bison_parser.cpp"
    break;

  case 421:
#line 2991 "bison.y"
                              { (yyval.character_conflicta_t) = (yyvsp[0].character_conflicta_t); }
#line 8323 "bison_parser.cpp"
    break;

  case 422:
#line 2992 "bison.y"
                               {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE0;
		(yyval.character_conflicta_t)->opt_varying_ = (yyvsp[0].opt_varying_t);
		
	}
#line 8334 "bison_parser.cpp"
    break;

  case 423:
#line 2998 "bison.y"
                          {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE1;
		(yyval.character_conflicta_t)->opt_varying_ = (yyvsp[0].opt_varying_t);
		
	}
#line 8345 "bison_parser.cpp"
    break;

  case 424:
#line 3004 "bison.y"
                 {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE2;
		
	}
#line 8355 "bison_parser.cpp"
    break;

  case 425:
#line 3009 "bison.y"
              {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE3;
		
	}
#line 8365 "bison_parser.cpp"
    break;

  case 426:
#line 3014 "bison.y"
                                        {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE4;
		(yyval.character_conflicta_t)->opt_varying_ = (yyvsp[0].opt_varying_t);
		
	}
#line 8376 "bison_parser.cpp"
    break;

  case 427:
#line 3020 "bison.y"
                                   {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE5;
		(yyval.character_conflicta_t)->opt_varying_ = (yyvsp[0].opt_varying_t);
		
	}
#line 8387 "bison_parser.cpp"
    break;

  case 428:
#line 3026 "bison.y"
                           {
		(yyval.character_conflicta_t) = new CharacterConflicta();
		(yyval.character_conflicta_t)->case_idx_ = CASE6;
		(yyval.character_conflicta_t)->opt_varying_ = (yyvsp[0].opt_varying_t);
		
	}
#line 8398 "bison_parser.cpp"
    break;

  case 429:
#line 3035 "bison.y"
                      { (yyval.opt_varying_t) = (yyvsp[0].opt_varying_t); }
#line 8404 "bison_parser.cpp"
    break;

  case 430:
#line 3036 "bison.y"
                 {
		(yyval.opt_varying_t) = new OptVarying();
		(yyval.opt_varying_t)->case_idx_ = CASE0;
		
	}
#line 8414 "bison_parser.cpp"
    break;

  case 431:
#line 3041 "bison.y"
          {
		(yyval.opt_varying_t) = new OptVarying();
		(yyval.opt_varying_t)->case_idx_ = CASE1;
		
	}
#line 8424 "bison_parser.cpp"
    break;

  case 432:
#line 3049 "bison.y"
                       { (yyval.numeric_type_t) = (yyvsp[0].numeric_type_t); }
#line 8430 "bison_parser.cpp"
    break;

  case 433:
#line 3050 "bison.y"
             {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE0;
		
	}
#line 8440 "bison_parser.cpp"
    break;

  case 434:
#line 3055 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE1;
		
	}
#line 8450 "bison_parser.cpp"
    break;

  case 435:
#line 3060 "bison.y"
                  {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE2;
		
	}
#line 8460 "bison_parser.cpp"
    break;

  case 436:
#line 3065 "bison.y"
                {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE3;
		
	}
#line 8470 "bison_parser.cpp"
    break;

  case 437:
#line 3070 "bison.y"
              {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE4;
		
	}
#line 8480 "bison_parser.cpp"
    break;

  case 438:
#line 3075 "bison.y"
               {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE5;
		
	}
#line 8490 "bison_parser.cpp"
    break;

  case 439:
#line 3080 "bison.y"
                          {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE6;
		
	}
#line 8500 "bison_parser.cpp"
    break;

  case 440:
#line 3085 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE7;
		
	}
#line 8510 "bison_parser.cpp"
    break;

  case 441:
#line 3090 "bison.y"
             {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE8;
		
	}
#line 8520 "bison_parser.cpp"
    break;

  case 442:
#line 3095 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE9;
		
	}
#line 8530 "bison_parser.cpp"
    break;

  case 443:
#line 3100 "bison.y"
                 {
		(yyval.numeric_type_t) = new NumericType();
		(yyval.numeric_type_t)->case_idx_ = CASE10;
		
	}
#line 8540 "bison_parser.cpp"
    break;

  case 444:
#line 3108 "bison.y"
                                    { (yyval.opt_table_constraint_list_t) = (yyvsp[0].opt_table_constraint_list_t); }
#line 8546 "bison_parser.cpp"
    break;

  case 445:
#line 3109 "bison.y"
                               {
		(yyval.opt_table_constraint_list_t) = new OptTableConstraintList();
		(yyval.opt_table_constraint_list_t)->case_idx_ = CASE0;
		(yyval.opt_table_constraint_list_t)->table_constraint_list_ = (yyvsp[0].table_constraint_list_t);
		
	}
#line 8557 "bison_parser.cpp"
    break;

  case 446:
#line 3115 "bison.y"
          {
		(yyval.opt_table_constraint_list_t) = new OptTableConstraintList();
		(yyval.opt_table_constraint_list_t)->case_idx_ = CASE1;
		
	}
#line 8567 "bison_parser.cpp"
    break;

  case 447:
#line 3123 "bison.y"
                                { (yyval.table_constraint_list_t) = (yyvsp[0].table_constraint_list_t); }
#line 8573 "bison_parser.cpp"
    break;

  case 448:
#line 3124 "bison.y"
                          {
		(yyval.table_constraint_list_t) = new TableConstraintList();
		(yyval.table_constraint_list_t)->case_idx_ = CASE0;
		(yyval.table_constraint_list_t)->table_constraint_ = (yyvsp[0].table_constraint_t);
		
	}
#line 8584 "bison_parser.cpp"
    break;

  case 449:
#line 3130 "bison.y"
                                                         {
		(yyval.table_constraint_list_t) = new TableConstraintList();
		(yyval.table_constraint_list_t)->case_idx_ = CASE1;
		(yyval.table_constraint_list_t)->table_constraint_ = (yyvsp[-2].table_constraint_t);
		(yyval.table_constraint_list_t)->table_constraint_list_ = (yyvsp[0].table_constraint_list_t);
		
	}
#line 8596 "bison_parser.cpp"
    break;

  case 450:
#line 3140 "bison.y"
                           { (yyval.table_constraint_t) = (yyvsp[0].table_constraint_t); }
#line 8602 "bison_parser.cpp"
    break;

  case 451:
#line 3141 "bison.y"
                                                                     {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE0;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-5].constraint_name_t);
		(yyval.table_constraint_t)->indexed_column_list_ = (yyvsp[-1].indexed_column_list_t);
		
	}
#line 8614 "bison_parser.cpp"
    break;

  case 452:
#line 3148 "bison.y"
                                                                {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE1;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-4].constraint_name_t);
		(yyval.table_constraint_t)->indexed_column_list_ = (yyvsp[-1].indexed_column_list_t);
		
	}
#line 8626 "bison_parser.cpp"
    break;

  case 453:
#line 3155 "bison.y"
                                                {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE2;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-4].constraint_name_t);
		(yyval.table_constraint_t)->expr_ = (yyvsp[-1].expr_t);
		
	}
#line 8638 "bison_parser.cpp"
    break;

  case 454:
#line 3162 "bison.y"
                                                                                 {
		(yyval.table_constraint_t) = new TableConstraint();
		(yyval.table_constraint_t)->case_idx_ = CASE3;
		(yyval.table_constraint_t)->constraint_name_ = (yyvsp[-6].constraint_name_t);
		(yyval.table_constraint_t)->column_name_list_ = (yyvsp[-2].column_name_list_t);
		(yyval.table_constraint_t)->foreign_clause_ = (yyvsp[0].foreign_clause_t);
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
#line 8667 "bison_parser.cpp"
    break;


#line 8671 "bison_parser.cpp"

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
#line 3188 "bison.y"

