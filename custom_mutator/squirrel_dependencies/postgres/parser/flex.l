%{
#include "bison_parser.h"
#include <stdio.h>
#include <sstream>
#include <string>
#include <cstring>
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
%}

%option reentrant
%option bison-bridge
%option never-interactive
%option batch
%option noyywrap
%option nounput
%option warn
%option case-insensitive
%option bison-locations
%option header-file="flex_lexer.h"
%option outfile="flex_lexer.cpp"
%option prefix="ff_"
%x COMMENT
%x C_COMMENT
%x singlequotedstring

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

"!="	TOKEN(OP_NOTEQUAL)
SIMPLE	TOKEN(SIMPLE)
TEXT	TOKEN(TEXT)
OVER	TOKEN(OVER)
BETWEEN	TOKEN(BETWEEN)
";"	TOKEN(OP_SEMI)
BIGINT	TOKEN(BIGINT)
LIMIT	TOKEN(LIMIT)
WITH	TOKEN(WITH)
ORDER	TOKEN(ORDER)
LAST	TOKEN(LAST)
UNBOUNDED	TOKEN(UNBOUNDED)
PRECEDING	TOKEN(PRECEDING)
EXCEPT	TOKEN(EXCEPT)
NUMERIC	TOKEN(NUMERIC)
"<"	TOKEN(OP_LESSTHAN)
PROCEDURE	TOKEN(PROCEDURE)
ACTION	TOKEN(ACTION)
FIRST	TOKEN(FIRST)
">="	TOKEN(OP_GREATEREQ)
CHECK	TOKEN(CHECK)
FULL	TOKEN(FULL)
NATURAL	TOKEN(NATURAL)
DOUBLE	TOKEN(DOUBLE)
NATIONAL	TOKEN(NATIONAL)
"+"	TOKEN(OP_ADD)
CURRENT	TOKEN(CURRENT)
TRIGGER	TOKEN(TRIGGER)
"-"	TOKEN(OP_SUB)
FALSE	TOKEN(FALSE)
UNIQUE	TOKEN(UNIQUE)
WHERE	TOKEN(WHERE)
MINUTE	TOKEN(MINUTE)
BEFORE	TOKEN(BEFORE)
ON	TOKEN(ON)
PARTIAL	TOKEN(PARTIAL)
OF	TOKEN(OF)
AFTER	TOKEN(AFTER)
PRIMARY	TOKEN(PRIMARY)
MONTH	TOKEN(MONTH)
DEFERRED	TOKEN(DEFERRED)
"$$"	TOKEN(OP_DOUBLE_DOLLAR)
VARYING	TOKEN(VARYING)
">"	TOKEN(OP_GREATERTHAN)
OR	TOKEN(OR)
PLPGSQL	TOKEN(PLPGSQL)
DELETE	TOKEN(DELETE)
INDEX	TOKEN(INDEX)
RETURN	TOKEN(RETURN)
"*"	TOKEN(OP_MUL)
FOREIGN	TOKEN(FOREIGN)
RESTRICT	TOKEN(RESTRICT)
FOLLOWING	TOKEN(FOLLOWING)
TIES	TOKEN(TIES)
DEC	TOKEN(DEC)
SELECT	TOKEN(SELECT)
BEGIN	TOKEN(BEGIN)
LANGUAGE	TOKEN(LANGUAGE)
DISTINCT	TOKEN(DISTINCT)
TRUE	TOKEN(TRUE)
BY	TOKEN(BY)
"%"	TOKEN(OP_MOD)
VALUES	TOKEN(VALUES)
IS	TOKEN(IS)
ROW	TOKEN(ROW)
FUNCTION	TOKEN(FUNCTION)
END	TOKEN(END)
RECURSIVE	TOKEN(RECURSIVE)
FOR	TOKEN(FOR)
UNION	TOKEN(UNION)
NULLS	TOKEN(NULLS)
UPDATE	TOKEN(UPDATE)
ELSE	TOKEN(ELSE)
RANGE	TOKEN(RANGE)
OFFSET	TOKEN(OFFSET)
INDEXED	TOKEN(INDEXED)
INSTEAD	TOKEN(INSTEAD)
NCHAR	TOKEN(NCHAR)
AND	TOKEN(AND)
REINDEX	TOKEN(REINDEX)
INITIALLY	TOKEN(INITIALLY)
YEAR	TOKEN(YEAR)
PRECISION	TOKEN(PRECISION)
FILTER	TOKEN(FILTER)
NOT	TOKEN(NOT)
VIEW	TOKEN(VIEW)
DEFFERRABLE	TOKEN(DEFFERRABLE)
REAL	TOKEN(REAL)
THEN	TOKEN(THEN)
OPTION	TOKEN(OPTION)
DEFAULT	TOKEN(DEFAULT)
GLOBAL	TOKEN(GLOBAL)
CROSS	TOKEN(CROSS)
CHAR	TOKEN(CHAR)
REFERENCES	TOKEN(REFERENCES)
"^"	TOKEN(OP_XOR)
GROUP	TOKEN(GROUP)
CASE	TOKEN(CASE)
SET	TOKEN(SET)
HOUR	TOKEN(HOUR)
NO	TOKEN(NO)
COLUMN	TOKEN(COLUMN)
LOCAL	TOKEN(LOCAL)
DROP	TOKEN(DROP)
REPLACE	TOKEN(REPLACE)
ASC	TOKEN(ASC)
","	TOKEN(OP_COMMA)
TABLE	TOKEN(TABLE)
ARRAY	TOKEN(ARRAY)
IF	TOKEN(IF)
EXTRACT	TOKEN(EXTRACT)
LEFT	TOKEN(LEFT)
OUTER	TOKEN(OUTER)
DECIMAL	TOKEN(DECIMAL)
PARTITION	TOKEN(PARTITION)
CASCADE	TOKEN(CASCADE)
ADD	TOKEN(ADD)
OTHERS	TOKEN(OTHERS)
"<="	TOKEN(OP_LESSEQ)
MATCH	TOKEN(MATCH)
ALL	TOKEN(ALL)
ROWS	TOKEN(ROWS)
JOIN	TOKEN(JOIN)
LIKE	TOKEN(LIKE)
INTEGER	TOKEN(INTEGER)
")"	TOKEN(OP_RP)
INT	TOKEN(INT)
BOOLEAN	TOKEN(BOOLEAN)
KEY	TOKEN(KEY)
EACH	TOKEN(EACH)
USING	TOKEN(USING)
RENAME	TOKEN(RENAME)
DO	TOKEN(DO)
FLOAT	TOKEN(FLOAT)
"("	TOKEN(OP_LP)
CHARACTER	TOKEN(CHARACTER)
UMINUS	TOKEN(UMINUS)
CAST	TOKEN(CAST)
GROUPS	TOKEN(GROUPS)
NULL	TOKEN(NULL)
SMALLINT	TOKEN(SMALLINT)
INSERT	TOKEN(INSERT)
TEMPORARY	TOKEN(TEMPORARY)
CONSTRAINT	TOKEN(CONSTRAINT)
CREATE	TOKEN(CREATE)
"["	TOKEN(OP_LBRACKET)
WHEN	TOKEN(WHEN)
IMMEDIATE	TOKEN(IMMEDIATE)
TO	TOKEN(TO)
EXCLUDE	TOKEN(EXCLUDE)
DAY	TOKEN(DAY)
CONFLICT	TOKEN(CONFLICT)
"]"	TOKEN(OP_RBRACKET)
EXECUTE	TOKEN(EXECUTE)
EXISTS	TOKEN(EXISTS)
INTO	TOKEN(INTO)
"/"	TOKEN(OP_DIVIDE)
CASCADED	TOKEN(CASCADED)
ISNULL	TOKEN(ISNULL)
AS	TOKEN(AS)
INNER	TOKEN(INNER)
INTERSECT	TOKEN(INTERSECT)
IN	TOKEN(IN)
"="	TOKEN(OP_EQUAL)
VARCHAR	TOKEN(VARCHAR)
ALTER	TOKEN(ALTER)
DESC	TOKEN(DESC)
FROM	TOKEN(FROM)
TEMP	TOKEN(TEMP)
UNLOGGED	TOKEN(UNLOGGED)
SECOND	TOKEN(SECOND)
WINDOW	TOKEN(WINDOW)
NOTHING	TOKEN(NOTHING)
HAVING	TOKEN(HAVING)

-?[0-9]+"."[0-9]* |
"."[0-9]* {
	yylval->fval = atof(yytext);
    TOKEN_VIRTUAL(val);
	return SQL_FLOATLITERAL;
	}

-?[0-9]+ {
	yylval->ival = atol(yytext);
	TOKEN_VIRTUAL(val);
	return SQL_INTLITERAL;
	}

\"[^\"\n]+\" {
	TOKEN_VIRTUAL(double_quote_string_literal);
	std::string s(yytext);
	yylval->sval = TOKEN_STRDUP(s.substr(1, s.size()-1).c_str());
	return SQL_STRINGLITERAL;
	}

[A-Za-z][A-Za-z0-9_]* {
	yylval->sval = TOKEN_STRDUP(yytext);
	TOKEN_VIRTUAL(identifier);
	return SQL_IDENTIFIER;
	}

\' {
	TOKEN_VIRTUAL(single_quote_string_literal);
	BEGIN singlequotedstring; strbuf = std::stringstream{}; strbuf << '\'';
	}

<singlequotedstring>\'\' {
	TOKEN_CONTINUE_LAST();
	strbuf << '\'';
	}

<singlequotedstring>[^']* {
	TOKEN_CONTINUE_LAST();
	strbuf << yytext;
	}

<singlequotedstring>\' {
	TOKEN_CONTINUE_LAST();
	BEGIN 0; 
	strbuf << '\'';
	yylval->sval = TOKEN_STRDUP(strbuf.str().c_str());
	return SQL_STRINGLITERAL;
	}

[ \t\n]+ {
	TOKEN_VIRTUAL(whitespace);
	}

. {
    TOKEN_VIRTUAL(others);
    /*fprintf(stdout, "[SQL-Lexer-Error] Unknown Character: %c\n", yytext[0]); */

    // return 0;
}

%%

void end_token_record() {
	tokenname_content_list = tokenname_content_list_inner;
	tokenname_content_list_inner.clear();
}