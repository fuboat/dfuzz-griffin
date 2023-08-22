/**
 * lexer
 *
 *
 */


/***************************
 ** Section 1: Definitions
 ***************************/
%{


#include "bison_parser.h"
#include <stdio.h>
#include <vector>
#include <sstream>

/* add by fuboat */
#define TOKEN(name) { \
  tokenname_content_list_inner.push_back(tokenname_content_p(#name, yytext)); \
  return SQL_##name; }

#define TOKEN_VIRTUAL(name) {  \
  tokenname_content_list_inner.push_back(tokenname_content_p(#name, yytext)); \
}

#define TOKEN_VIRTUAL_STR(name_str) {  \
  tokenname_content_list_inner.push_back(tokenname_content_p(name_str, yytext)); \
}

#define TOKEN_CONTINUE_LAST() {\
  tokenname_content_list_inner.back().second += yytext; \
}

#define TOKEN_REPLACE_CONTENT_TO_EMPTY() { \
  tokenname_content_list_inner.back().second = std::string(tokenname_content_list_inner.back().second.size(), ' '); \
}

#define TOKEN_STRDUP(str) (lex_string_literals.push_back(str), (char*) lex_string_literals.back().data())

std::vector<std::string> lex_string_literals(100000);
std::vector<tokenname_content_p> tokenname_content_list;
std::vector<tokenname_content_p> tokenname_content_list_inner;
std::vector<Node*> lex_alloc_spaces;
void end_token_record();
/* end by fuboat */

static thread_local std::stringstream strbuf;
char* substr(const char* source, int from, int to);
%}
%x singlequotedstring

/***************************
 ** Section 2: Rules
 ***************************/

/* Define the output files */
%option header-file="flex_lexer.h"
%option outfile="flex_lexer.cpp"

/* Make reentrant */
%option reentrant
%option bison-bridge

/* performance tweeks */
%option never-interactive
%option batch

/* other flags */
%option noyywrap
%option nounput
%option warn
%option case-insensitive
%option prefix="ff_"
%option bison-locations 
/* %option nodefault */


%x COMMENT
%x C_COMMENT

/***************************
 ** Section 3: Rules
 ***************************/
%%

--				      { TOKEN_VIRTUAL(line_comment); BEGIN(COMMENT); }
<COMMENT>[^\n]*	{ TOKEN_CONTINUE_LAST(); } /* skipping comment content until a end of line is read */
<COMMENT>\n 	  { TOKEN_CONTINUE_LAST(); TOKEN_REPLACE_CONTENT_TO_EMPTY(); BEGIN(INITIAL); }

              /* add by fuboat */
<<EOF>> 		{
  end_token_record(); 
  return 0; 
}

"/*"            { TOKEN_VIRTUAL(c_comment); BEGIN(C_COMMENT); }
<C_COMMENT>{
  "*/"          { TOKEN_CONTINUE_LAST(); BEGIN(INITIAL); }
  [^*\n]*       { TOKEN_CONTINUE_LAST(); };
  "*"+[^*/\n]*  { TOKEN_CONTINUE_LAST(); };
  .|\n          { TOKEN_CONTINUE_LAST(); };
}
			  /* end by fuboat */

[ \t\n]+	{ TOKEN_VIRTUAL(whitespace); }/* skip whitespace */

DEALLOCATE	TOKEN(DEALLOCATE)
PARAMETERS	TOKEN(PARAMETERS)
INTERSECT	TOKEN(INTERSECT)
TEMPORARY	TOKEN(TEMPORARY)
TIMESTAMP	TOKEN(TIMESTAMP)
DESCRIBE	TOKEN(DESCRIBE)
DISTINCT	TOKEN(DISTINCT)
NVARCHAR	TOKEN(NVARCHAR)
RESTRICT	TOKEN(RESTRICT)
TRUNCATE	TOKEN(TRUNCATE)
ANALYZE		TOKEN(ANALYZE)
BETWEEN		TOKEN(BETWEEN)
CASCADE		TOKEN(CASCADE)
COLUMNS		TOKEN(COLUMNS)
CONTROL		TOKEN(CONTROL)
DEFAULT		TOKEN(DEFAULT)
EXECUTE		TOKEN(EXECUTE)
EXPLAIN		TOKEN(EXPLAIN)
INTEGER		TOKEN(INTEGER)
NATURAL		TOKEN(NATURAL)
PREPARE		TOKEN(PREPARE)
PRIMARY		TOKEN(PRIMARY)
SCHEMAS		TOKEN(SCHEMAS)
SPATIAL		TOKEN(SPATIAL)
VARCHAR		TOKEN(VARCHAR)
VIRTUAL		TOKEN(VIRTUAL)
BEFORE		TOKEN(BEFORE)
COLUMN		TOKEN(COLUMN)
CREATE		TOKEN(CREATE)
DELETE		TOKEN(DELETE)
DIRECT		TOKEN(DIRECT)
DOUBLE		TOKEN(DOUBLE)
ESCAPE		TOKEN(ESCAPE)
EXCEPT		TOKEN(EXCEPT)
EXISTS		TOKEN(EXISTS)
EXTRACT 	TOKEN(EXTRACT)
GLOBAL		TOKEN(GLOBAL)
HAVING		TOKEN(HAVING)
IMPORT		TOKEN(IMPORT)
INSERT		TOKEN(INSERT)
ISNULL		TOKEN(ISNULL)
OFFSET		TOKEN(OFFSET)
RENAME		TOKEN(RENAME)
SCHEMA		TOKEN(SCHEMA)
SELECT		TOKEN(SELECT)
SORTED		TOKEN(SORTED)
TABLES		TOKEN(TABLES)
UNIQUE		TOKEN(UNIQUE)
UNLOAD		TOKEN(UNLOAD)
UPDATE		TOKEN(UPDATE)
VALUES		TOKEN(VALUES)
AFTER		TOKEN(AFTER)
ALTER		TOKEN(ALTER)
ARRAY		TOKEN(ARRAY)
CROSS		TOKEN(CROSS)
DELTA		TOKEN(DELTA)
FLOAT		TOKEN(FLOAT)
GROUP		TOKEN(GROUP)
INDEX		TOKEN(INDEX)
INNER		TOKEN(INNER)
LIMIT		TOKEN(LIMIT)
LOCAL		TOKEN(LOCAL)
MERGE		TOKEN(MERGE)
MINUS		TOKEN(MINUS)
ORDER		TOKEN(ORDER)
OUTER		TOKEN(OUTER)
RIGHT		TOKEN(RIGHT)
TABLE		TOKEN(TABLE)
UNION		TOKEN(UNION)
USING		TOKEN(USING)
WHERE		TOKEN(WHERE)
CALL		TOKEN(CALL)
CASE		TOKEN(CASE)
CHAR		TOKEN(CHAR)
DATE		TOKEN(DATE)
DESC		TOKEN(DESC)
DROP		TOKEN(DROP)
ELSE		TOKEN(ELSE)
FILE		TOKEN(FILE)
FROM		TOKEN(FROM)
FULL		TOKEN(FULL)
HASH		TOKEN(HASH)
HINT		TOKEN(HINT)
INTO		TOKEN(INTO)
JOIN		TOKEN(JOIN)
LEFT		TOKEN(LEFT)
LIKE		TOKEN(LIKE)
ILIKE		TOKEN(ILIKE)
LOAD		TOKEN(LOAD)
LONG		TOKEN(LONG)
NULL		TOKEN(NULL)
PLAN		TOKEN(PLAN)
SHOW		TOKEN(SHOW)
TEXT		TOKEN(TEXT)
THEN		TOKEN(THEN)
TIME		TOKEN(TIME)
VIEW		TOKEN(VIEW)
WHEN		TOKEN(WHEN)
WITH		TOKEN(WITH)
ADD			TOKEN(ADD)
ALL			TOKEN(ALL)
AND			TOKEN(AND)
ASC			TOKEN(ASC)
CSV			TOKEN(CSV)
END			TOKEN(END)
FOR			TOKEN(FOR)
INT			TOKEN(INT)
KEY			TOKEN(KEY)
NOT			TOKEN(NOT)
OFF			TOKEN(OFF)
SET			TOKEN(SET)
TBL			TOKEN(TBL)
TOP			TOKEN(TOP)
AS			TOKEN(AS)
BY			TOKEN(BY)
IF			TOKEN(IF)
IN			TOKEN(IN)
IS			TOKEN(IS)
OF			TOKEN(OF)
ON			TOKEN(ON)
OR			TOKEN(OR)
TO			TOKEN(TO)
SECOND      TOKEN(SECOND)
MINUTE      TOKEN(MINUTE)
HOUR        TOKEN(HOUR)
DAY         TOKEN(DAY)
MONTH       TOKEN(MONTH)
YEAR        TOKEN(YEAR)

INDEXED		TOKEN(INDEXED)
PRAGMA		TOKEN(PRAGMA)
REINDEX		TOKEN(REINDEX)
GENERATED	TOKEN(GENERATED)
ALWAYS		TOKEN(ALWAYS)
CHECK		TOKEN(CHECK)
CONFLICT	TOKEN(CONFLICT)
IGNORE		TOKEN(IGNORE)
REPLACE		TOKEN(REPLACE)
ROLLBACK	TOKEN(ROLLBACK)
ABORT		TOKEN(ABORT)
FAIL		TOKEN(FAIL)
AUTOINCR	TOKEN(AUTOINCR)
BEGIN		TOKEN(BEGIN)
TRIGGER		TOKEN(TRIGGER)
TEMP		TOKEN(TEMP)
INSTEAD		TOKEN(INSTEAD)
EACH		TOKEN(EACH)
ROW			TOKEN(ROW)
OVER		TOKEN(OVER)
FILTER		TOKEN(FILTER)
CURRENT		TOKEN(CURRENT)
EXCLUDE		TOKEN(EXCLUDE)
FOLLOWING	TOKEN(FOLLOWING)
GROUPS		TOKEN(GROUPS)
NO			TOKEN(NO)
OTHERS		TOKEN(OTHERS)
PRECEDING	TOKEN(PRECEDING)
RANGE		TOKEN(RANGE)
ROWS		TOKEN(ROWS)
TIES		TOKEN(TIES)
UNBOUNDED	TOKEN(UNBOUNDED)
WINDOW		TOKEN(WINDOW)
PARTITION	TOKEN(PARTITION)
ATTACH		TOKEN(ATTACH)
DETACH		TOKEN(DETACH)
DATABASE	TOKEN(DATABASE)
CAST		TOKEN(CAST)
SAVEPOINT	TOKEN(SAVEPOINT)
RELEASE		TOKEN(RELEASE)

VACUUM 		TOKEN(VACUUM)
TRANSACTION TOKEN(TRANSACTION)
DEFFERED 	TOKEN(DEFFERED)
EXCLUSIVE 	TOKEN(EXCLUSIVE)
IMEDIATE 	TOKEN(IMEDIATE)
COMMIT 		TOKEN(COMMIT)
GLOB 		TOKEN(GLOB)
MATCH 		TOKEN(MATCH)
REGEX 		TOKEN(REGEX)
NOTHING 	TOKEN(NOTHING)
NULLS 		TOKEN(NULLS)
LAST 		TOKEN(LAST)
FIRST 		TOKEN(FIRST)
DO 			TOKEN(DO)
COLLATE 	TOKEN(COLLATE)

DATETIME    TOKEN(DATETIME)
CONSTRAINT  TOKEN(CONSTRAINT)
FOREIGN     TOKEN(FOREIGN)
REFERENCES  TOKEN(REFERENCES)
DEFERRABLE  TOKEN(DEFERRABLE)
INITIALLY   TOKEN(INITIALLY)
IMMEDIATE   TOKEN(IMMEDIATE)
WITHOUT     TOKEN(WITHOUT)
ROWID       TOKEN(ROWID)
REAL        TOKEN(REAL)

TRUE		{
  TOKEN_VIRTUAL(val);
	yylval->ival = 1;
	return SQL_INTVAL;
}
FALSE		{
	yylval->ival = 0;
  TOKEN_VIRTUAL(val);
	return SQL_INTVAL;
}
                /* Allow =/== see https://sqlite.org/lang_expr.html#collateop */
"=="		TOKEN(EQUALS)
"!=" 		TOKEN(NOTEQUALS)
"<>" 		TOKEN(NOTEQUALS)
"<="		TOKEN(LESSEQ)
">="		TOKEN(GREATEREQ)
"||"		TOKEN(CONCAT)

"."0E00  TOKEN(SPEXPRESSION)

[-+*/(){},.;<>=^%:?[\]|]	{ TOKEN_VIRTUAL_STR(std::string("'") + std::string(yytext) + "'"); return yytext[0]; }

-?[0-9]+"."[0-9]* |
"."[0-9]*	{
	yylval->fval = atof(yytext);
  TOKEN_VIRTUAL(val);
	return SQL_FLOATVAL;
}

-?[0-9]+	{
	yylval->ival = atol(yytext);
  TOKEN_VIRTUAL(val);
	return SQL_INTVAL;
}

0x[0-9]+    {
    yylval->ival = strtol(yytext + 2, NULL, 16);
    TOKEN_VIRTUAL(val);
    return SQL_INTVAL;
}

\"[^\"\n]+\" {
	// Crop the leading and trailing quote char
	std::string s(yytext);
	yylval->sval = TOKEN_STRDUP(s.substr(1, s.size()-1).c_str());
  TOKEN_VIRTUAL(identifier);
	return SQL_IDENTIFIER;
}

[A-Za-z][A-Za-z0-9_]* {
	yylval->sval = TOKEN_STRDUP(yytext);
  TOKEN_VIRTUAL(identifier);
	return SQL_IDENTIFIER;
}

x?\'                        { TOKEN_VIRTUAL(single_quote_string_literal); BEGIN singlequotedstring; strbuf = std::stringstream{}; }
<singlequotedstring>\'\'    { TOKEN_CONTINUE_LAST(); strbuf << '\''; }
<singlequotedstring>[^']*   { TOKEN_CONTINUE_LAST(); strbuf << yytext; }
<singlequotedstring>\'      { TOKEN_CONTINUE_LAST(); BEGIN 0; yylval->sval = TOKEN_STRDUP(strbuf.str().c_str()); return SQL_STRING; }
  /*<singlequotedstring><<EOF>> { end_token_record(); return 0; }*/

. {
    TOKEN_VIRTUAL(others);
    /*fprintf(stdout, "[SQL-Lexer-Error] Unknown Character: %c\n", yytext[0]); */
    // return 0;
}


%%
/***************************
 ** Section 3: User code
 ***************************/

char* substr(const char* source, int from, int to) {
    int len = to - from;
    char* copy = (char*)malloc(len + 1);
    ;
    strncpy(copy, source + from, len);
    copy[len] = '\0';
    return copy;
}

int yyerror(const char *msg) {
    fprintf(stdout, "[SQL-Lexer-Error] %s\n",msg); 
	end_token_record();
	return 0;
}

void end_token_record() {
	tokenname_content_list = tokenname_content_list_inner;
	tokenname_content_list_inner.clear();
}