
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

std::vector<tokenname_content_p> tokenname_content_list;
std::vector<tokenname_content_p> tokenname_content_list_inner;
void end_token_record();

/* end by fuboat */

// #define TOKEN(name) { return SQL_##name; }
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
%x singlequotedstring
%x C_COMMENT

%x hint
%x in_c_comment
%x log_level
%x sq
%x dq
%x bt

U  [\x80-\xbf]
U_2  [\xc2-\xdf]
U_3  [\xe0-\xef]
U_4  [\xf0-\xf4]
GB_1 [\x81-\xfe]
GB_2 [\x40-\xfe]
GB_3 [\x30-\x39]
UTF8_GB_CHAR ({U_2}{U}|{U_3}{U}{U}|{U_4}{U}{U}{U}|{GB_1}{GB_2}|{GB_1}{GB_3}{GB_1}{GB_3})
space            [ \t\n\r\f]
non_newline      [^\n\r]
sql_comment      ("--"{space}+{non_newline}*)|(#{non_newline}*)
whitespace       ({space}+|{sql_comment})
select_hint_begin       (select{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
update_hint_begin       (update{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
delete_hint_begin       (delete{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
insert_hint_begin       (insert{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
replace_hint_begin      (replace{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
load_data_hint_begin    (load{space}+data{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
hint_hint_begin      (hint{space}*(\/\*([^+*]|\*+[^*\/])*\*+\/{space}*)*(\/\*\+({space}*hint{space}+)?))
common_hint_begin (\/\*\+({space}*hint{space}+)?)
c_cmt_begin      \/\*
c_cmt_end        \*+\/
comment          ({sql_comment})
identifier        (([A-Za-z0-9$_]|{UTF8_GB_CHAR})*)
log_level_stmt   ([A-Za-z][A-Za-z0-9_,\.:\* ]*)
system_variable  (@@[A-Za-z_][A-Za-z0-9_]*)
user_variable    (@[A-Za-z0-9_\.$]*)|(@[`'\"][`'\"A-Za-z0-9_\.$/%]*)
version_num      ([0-9]+\.+[0-9]*)
int_num          [0-9]+
client_version   \([0-9]+(\.[0-9]+)*\)

quote         '
sqbegin       {quote}
sqend         {quote}
sqdouble      {quote}{quote}
sqcontent     [^\\\n\r']+
qescape       [\\](.|\n)
sqnewline     {quote}{whitespace}{quote}

dquote         \"
dqbegin       {dquote}
dqend         {dquote}
dqdouble      {dquote}{dquote}
dqcontent     [^\\\n\r"]+
dqnewline     {dquote}{whitespace}{dquote}

backtick      `
btbegin       {backtick}
btend         {backtick}
btdouble      {backtick}{backtick}
btcontent     [^`]+

rowidPattern  (WITH{whitespace}ROWID)


%%

--				      { TOKEN_VIRTUAL(line_comment); BEGIN(COMMENT); }
#               { TOKEN_VIRTUAL(line_comment); BEGIN(COMMENT); }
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

ACCESSIBLE     TOKEN(ACCESSIBLE) 
ACCOUNT         TOKEN(ACCOUNT) 
ACTION         TOKEN(ACTION) 
ADD         TOKEN(ADD) 
ADMIN             TOKEN(ADMIN) 
AFTER         TOKEN(AFTER) 
AGAINST           TOKEN(AGAINST) 
AGGREGATE     TOKEN(AGGREGATE) 
ALL         TOKEN(ALL) 
ALGORITHM     TOKEN(ALGORITHM) 
ALTER         TOKEN(ALTER) 
ALWAYS            TOKEN(ALWAYS) 
ANALYZE         TOKEN(ANALYZE) 
AND         TOKEN(AND) 
ANY               TOKEN(ANY) 
AS         TOKEN(AS) 
ASC         TOKEN(ASC) 
ASCII         TOKEN(ASCII) 
ASENSITIVE        TOKEN(ASENSITIVE) 
AT         TOKEN(AT) 
ATOMIC         TOKEN(ATOMIC) 
AUTHORS             TOKEN(AUTHORS) 
AUTO_INCREMENT     TOKEN(AUTO_INC) 
AUTOEXTEND_SIZE     TOKEN(AUTOEXTEND_SIZE) 
AUTO             TOKEN(AUTO) 
AVG         TOKEN(AVG) 
AVG_ROW_LENGTH     TOKEN(AVG_ROW_LENGTH) 
BACKUP             TOKEN(BACKUP) 
BEFORE             TOKEN(BEFORE) 
BEGIN             TOKEN(BEGIN_MARIADB) 
BETWEEN         TOKEN(BETWEEN) 
BIGINT         TOKEN(BIGINT) 
BINARY         TOKEN(BINARY) 
BINLOG         TOKEN(BINLOG) 
BIT         TOKEN(BIT) 
BLOB         TOKEN(BLOB_MARIADB) 
BLOCK   TOKEN(BLOCK) 
BODY              TOKEN(BODY_MARIADB) 
BOOL         TOKEN(BOOL) 
BOOLEAN         TOKEN(BOOLEAN) 
BOTH         TOKEN(BOTH) 
BTREE         TOKEN(BTREE) 
BY         TOKEN(BY) 
BYTE         TOKEN(BYTE) 
CACHE         TOKEN(CACHE) 
CALL              TOKEN(CALL) 
CASCADE         TOKEN(CASCADE) 
CASCADED          TOKEN(CASCADED) 
CASE         TOKEN(CASE) 
CATALOG_NAME      TOKEN(CATALOG_NAME) 
CHAIN         TOKEN(CHAIN) 
CHANGE         TOKEN(CHANGE) 
CHANGED         TOKEN(CHANGED) 
CHAR         TOKEN(CHAR) 
CHARACTER     TOKEN(CHAR) 
CHARSET         TOKEN(CHARSET) 
CHECK         TOKEN(CHECK) 
CHECKPOINT     TOKEN(CHECKPOINT) 
CHECKSUM         TOKEN(CHECKSUM) 
CIPHER         TOKEN(CIPHER) 
CLASS_ORIGIN      TOKEN(CLASS_ORIGIN) 
CLIENT         TOKEN(CLIENT) 
CLOB              TOKEN(CLOB_MARIADB) 
CLOSE         TOKEN(CLOSE) 
COALESCE         TOKEN(COALESCE) 
CODE              TOKEN(CODE) 
COLLATE         TOKEN(COLLATE) 
COLLATION     TOKEN(COLLATION) 
COLUMN         TOKEN(COLUMN) 
COLUMN_NAME       TOKEN(COLUMN_NAME) 
COLUMNS         TOKEN(COLUMNS) 
COLUMN_ADD        TOKEN(COLUMN_ADD) 
COLUMN_CHECK      TOKEN(COLUMN_CHECK) 
COLUMN_CREATE     TOKEN(COLUMN_CREATE) 
COLUMN_DELETE     TOKEN(COLUMN_DELETE) 
COLUMN_GET        TOKEN(COLUMN_GET) 
COMMENT         TOKEN(COMMENT) 
COMMIT         TOKEN(COMMIT) 
COMMITTED     TOKEN(COMMITTED) 
COMPACT         TOKEN(COMPACT) 
COMPLETION     TOKEN(COMPLETION) 
COMPRESSED     TOKEN(COMPRESSED) 
CONCURRENT     TOKEN(CONCURRENT) 
CONDITION         TOKEN(CONDITION) 
CONNECTION        TOKEN(CONNECTION) 
CONSISTENT     TOKEN(CONSISTENT) 
CONSTRAINT     TOKEN(CONSTRAINT) 
CONSTRAINT_CATALOG  TOKEN(CONSTRAINT_CATALOG) 
CONSTRAINT_NAME   TOKEN(CONSTRAINT_NAME) 
CONSTRAINT_SCHEMA  TOKEN(CONSTRAINT_SCHEMA) 
CONTAINS          TOKEN(CONTAINS) 
CONTEXT     TOKEN(CONTEXT) 
CONTINUE          TOKEN(CONTINUE_MARIADB) 
CONTRIBUTORS      TOKEN(CONTRIBUTORS) 
CONVERT         TOKEN(CONVERT) 
CPU         TOKEN(CPU) 
CREATE         TOKEN(CREATE) 
CROSS         TOKEN(CROSS) 
CUBE         TOKEN(CUBE) 
CURRENT           TOKEN(CURRENT) 
CURRENT_DATE     TOKEN(CURDATE) 
CURRENT_POS       TOKEN(CURRENT_POS) 
CURRENT_ROLE     TOKEN(CURRENT_ROLE) 
CURRENT_TIME     TOKEN(CURTIME) 
CURRENT_TIMESTAMP  TOKEN(NOW) 
CURRENT_USER     TOKEN(CURRENT_USER) 
CURSOR            TOKEN(CURSOR) 
CURSOR_NAME       TOKEN(CURSOR_NAME) 
CYCLE             TOKEN(CYCLE) 
DATA         TOKEN(DATA) 
DATABASE         TOKEN(DATABASE) 
DATABASES     TOKEN(DATABASES) 
DATAFILE      TOKEN(DATAFILE) 
DATE         TOKEN(DATE) 
DATETIME         TOKEN(DATETIME) 
DAY         TOKEN(DAY) 
DAY_HOUR         TOKEN(DAY_HOUR) 
DAY_MICROSECOND     TOKEN(DAY_MICROSECOND) 
DAY_MINUTE     TOKEN(DAY_MINUTE) 
DAY_SECOND     TOKEN(DAY_SECOND) 
DEALLOCATE        TOKEN(DEALLOCATE) 
DEC         TOKEN(DECIMAL) 
DECIMAL         TOKEN(DECIMAL) 
DECLARE           TOKEN(DECLARE_MARIADB) 
DEFAULT         TOKEN(DEFAULT) 
DEFINER           TOKEN(DEFINER) 
DELAYED         TOKEN(DELAYED) 
DELAY_KEY_WRITE     TOKEN(DELAY_KEY_WRITE) 
DELETE         TOKEN(DELETE) 
DELETE_DOMAIN_ID  TOKEN(DELETE_DOMAIN_ID) 
DESC         TOKEN(DESC) 
DESCRIBE         TOKEN(DESCRIBE) 
DES_KEY_FILE     TOKEN(DES_KEY_FILE) 
DETERMINISTIC     TOKEN(DETERMINISTIC) 
DIAGNOSTICS       TOKEN(DIAGNOSTICS) 
DIRECTORY     TOKEN(DIRECTORY) 
DISABLE         TOKEN(DISABLE) 
DISCARD         TOKEN(DISCARD) 
DISK         TOKEN(DISK) 
DISTINCT         TOKEN(DISTINCT) 
DISTINCTROW     TOKEN(DISTINCT)     
DIV         TOKEN(DIV) 
DO         TOKEN(DO) 
DOUBLE         TOKEN(DOUBLE) 
DO_DOMAIN_IDS     TOKEN(DO_DOMAIN_IDS) 
DROP         TOKEN(DROP) 
DUAL         TOKEN(DUAL) 
DUMPFILE         TOKEN(DUMPFILE) 
DUPLICATE     TOKEN(DUPLICATE) 
DYNAMIC         TOKEN(DYNAMIC) 
EACH              TOKEN(EACH) 
ELSE              TOKEN(ELSE) 
ELSEIF            TOKEN(ELSEIF_MARIADB) 
ELSIF             TOKEN(ELSIF_MARIADB) 
EMPTY         TOKEN(EMPTY) 
ENABLE         TOKEN(ENABLE) 
ENCLOSED         TOKEN(ENCLOSED) 
END         TOKEN(END) 
ENDS         TOKEN(ENDS) 
ENGINE         TOKEN(ENGINE) 
ENGINES         TOKEN(ENGINES) 
ENUM         TOKEN(ENUM) 
ERROR             TOKEN(ERROR) 
ERRORS         TOKEN(ERRORS) 
ESCAPE         TOKEN(ESCAPE) 
ESCAPED         TOKEN(ESCAPED) 
EVENT         TOKEN(EVENT) 
EVENTS         TOKEN(EVENTS) 
EVERY         TOKEN(EVERY) 
EXAMINED          TOKEN(EXAMINED) 
EXCEPT            TOKEN(EXCEPT) 
EXCHANGE          TOKEN(EXCHANGE) 
EXCLUDE           TOKEN(EXCLUDE) 
EXECUTE         TOKEN(EXECUTE) 
EXCEPTION     TOKEN(EXCEPTION_MARIADB) 
EXISTS         TOKEN(EXISTS) 
EXIT              TOKEN(EXIT_MARIADB) 
EXPANSION     TOKEN(EXPANSION) 
EXPIRE         TOKEN(EXPIRE) 
EXPORT            TOKEN(EXPORT) 
EXPLAIN         TOKEN(DESCRIBE) 
EXTENDED         TOKEN(EXTENDED) 
EXTENT_SIZE     TOKEN(EXTENT_SIZE) 
FALSE         TOKEN(FALSE) 
FAST         TOKEN(FAST) 
FAULTS   TOKEN(FAULTS) 
FEDERATED  TOKEN(FEDERATED) 
FETCH             TOKEN(FETCH) 
FIELDS         TOKEN(COLUMNS) 
FILE         TOKEN(FILE) 
FIRST         TOKEN(FIRST) 
FIXED         TOKEN(FIXED) 
FLOAT         TOKEN(FLOAT) 
FLOAT4         TOKEN(FLOAT) 
FLOAT8         TOKEN(DOUBLE) 
FLUSH         TOKEN(FLUSH) 
FOLLOWING         TOKEN(FOLLOWING) 
FOLLOWS           TOKEN(FOLLOWS) 
FOR         TOKEN(FOR) 
FORCE         TOKEN(FORCE) 
FOREIGN         TOKEN(FOREIGN) 
FORMAT         TOKEN(FORMAT) 
FOUND             TOKEN(FOUND) 
FROM         TOKEN(FROM) 
FULL         TOKEN(FULL) 
FULLTEXT         TOKEN(FULLTEXT) 
FUNCTION         TOKEN(FUNCTION) 
GENERAL           TOKEN(GENERAL) 
GENERATED         TOKEN(GENERATED) 
GET_FORMAT        TOKEN(GET_FORMAT) 
GET               TOKEN(GET) 
GLOBAL         TOKEN(GLOBAL) 
GOTO              TOKEN(GOTO_MARIADB) 
GRANT         TOKEN(GRANT) 
GRANTS             TOKEN(GRANTS) 
GROUP         TOKEN(GROUP) 
HANDLER         TOKEN(HANDLER) 
HARD         TOKEN(HARD) 
HASH         TOKEN(HASH) 
HAVING         TOKEN(HAVING) 
HELP         TOKEN(HELP) 
HIGH_PRIORITY     TOKEN(HIGH_PRIORITY) 
HISTORY           TOKEN(HISTORY) 
HOST         TOKEN(HOST) 
HOSTS         TOKEN(HOSTS) 
HOUR         TOKEN(HOUR) 
HOUR_MICROSECOND     TOKEN(HOUR_MICROSECOND) 
HOUR_MINUTE     TOKEN(HOUR_MINUTE) 
HOUR_SECOND     TOKEN(HOUR_SECOND) 
ID                TOKEN(ID) 
IDENTIFIED     TOKEN(IDENTIFIED) 
IF         TOKEN(IF) 
IGNORE         TOKEN(IGNORE) 
IGNORED         TOKEN(IGNORED) 
IGNORE_DOMAIN_IDS  TOKEN(IGNORE_DOMAIN_IDS) 
IGNORE_SERVER_IDS  TOKEN(IGNORE_SERVER_IDS) 
IMMEDIATE     TOKEN(IMMEDIATE) 
IMPORT         TOKEN(IMPORT) 
INTERSECT         TOKEN(INTERSECT) 
IN         TOKEN(IN) 
INCREMENT         TOKEN(INCREMENT) 
INDEX         TOKEN(INDEX) 
INDEXES         TOKEN(INDEXES) 
INFILE         TOKEN(INFILE) 
INITIAL_SIZE     TOKEN(INITIAL_SIZE) 
INNER         TOKEN(INNER) 
INOUT             TOKEN(INOUT) 
INSENSITIVE       TOKEN(INSENSITIVE) 
INSERT         TOKEN(INSERT) 
INSERT_METHOD     TOKEN(INSERT_METHOD) 
INSTALL           TOKEN(INSTALL) 
INT         TOKEN(INT) 
INT1         TOKEN(TINYINT) 
INT2         TOKEN(SMALLINT) 
INT3         TOKEN(MEDIUMINT) 
INT4         TOKEN(INT) 
INT8         TOKEN(BIGINT) 
INTEGER         TOKEN(INT) 
INTERVAL         TOKEN(INTERVAL) 
INVISIBLE         TOKEN(INVISIBLE) 
INTO         TOKEN(INTO) 
IO      TOKEN(IO) 
IO_THREAD         TOKEN(RELAY_THREAD) 
IPC     TOKEN(IPC) 
IS         TOKEN(IS) 
ISOLATION     TOKEN(ISOLATION) 
ISOPEN            TOKEN(ISOPEN) 
ISSUER         TOKEN(ISSUER) 
ITERATE           TOKEN(ITERATE) 
INVOKER           TOKEN(INVOKER) 
JOIN         TOKEN(JOIN) 
JSON         TOKEN(JSON) 
JSON_TABLE     TOKEN(JSON_TABLE) 
KEY         TOKEN(KEY) 
KEYS         TOKEN(KEYS) 
KEY_BLOCK_SIZE     TOKEN(KEY_BLOCK_SIZE) 
KILL         TOKEN(KILL) 
LANGUAGE          TOKEN(LANGUAGE) 
LAST         TOKEN(LAST) 
LAST_VALUE     TOKEN(LAST_VALUE) 
LASTVAL         TOKEN(LASTVAL) 
LEADING         TOKEN(LEADING) 
LEAVE             TOKEN(LEAVE) 
LEAVES         TOKEN(LEAVES) 
LEFT         TOKEN(LEFT) 
LESS              TOKEN(LESS) 
LEVEL         TOKEN(LEVEL) 
LIKE         TOKEN(LIKE) 
LIMIT         TOKEN(LIMIT) 
LINEAR         TOKEN(LINEAR) 
LINES         TOKEN(LINES) 
LIST              TOKEN(LIST) 
LOAD         TOKEN(LOAD) 
LOCAL         TOKEN(LOCAL) 
LOCALTIME     TOKEN(NOW) 
LOCALTIMESTAMP     TOKEN(NOW) 
LOCK         TOKEN(LOCK) 
LOCKED         TOKEN(LOCKED) 
LOCKS         TOKEN(LOCKS) 
LOGFILE         TOKEN(LOGFILE) 
LOGS         TOKEN(LOGS) 
LONG         TOKEN(LONG) 
LONGBLOB         TOKEN(LONGBLOB) 
LONGTEXT         TOKEN(LONGTEXT) 
LOOP              TOKEN(LOOP) 
LOW_PRIORITY     TOKEN(LOW_PRIORITY) 
MASTER            TOKEN(MASTER) 
MASTER_CONNECT_RETRY            TOKEN(MASTER_CONNECT_RETRY) 
MASTER_DELAY      TOKEN(MASTER_DELAY) 
MASTER_GTID_POS   TOKEN(MASTER_GTID_POS) 
MASTER_HOST            TOKEN(MASTER_HOST) 
MASTER_LOG_FILE            TOKEN(MASTER_LOG_FILE) 
MASTER_LOG_POS            TOKEN(MASTER_LOG_POS) 
MASTER_PASSWORD            TOKEN(MASTER_PASSWORD) 
MASTER_PORT            TOKEN(MASTER_PORT) 
MASTER_SERVER_ID            TOKEN(MASTER_SERVER_ID) 
MASTER_SSL        TOKEN(MASTER_SSL) 
MASTER_SSL_CA     TOKEN(MASTER_SSL_CA) 
MASTER_SSL_CAPATH TOKEN(MASTER_SSL_CAPATH) 
MASTER_SSL_CERT   TOKEN(MASTER_SSL_CERT) 
MASTER_SSL_CIPHER TOKEN(MASTER_SSL_CIPHER) 
MASTER_SSL_CRL    TOKEN(MASTER_SSL_CRL) 
MASTER_SSL_CRLPATH TOKEN(MASTER_SSL_CRLPATH) 
MASTER_SSL_KEY    TOKEN(MASTER_SSL_KEY) 
MASTER_SSL_VERIFY_SERVER_CERT  TOKEN(MASTER_SSL_VERIFY_SERVER_CERT) 
MASTER_USER            TOKEN(MASTER_USER) 
MASTER_USE_GTID   TOKEN(MASTER_USE_GTID) 
MASTER_HEARTBEAT_PERIOD  TOKEN(MASTER_HEARTBEAT_PERIOD) 
MATCH         TOKEN(MATCH) 
MAX_CONNECTIONS_PER_HOUR  TOKEN(MAX_CONNECTIONS_PER_HOUR) 
MAX_QUERIES_PER_HOUR  TOKEN(MAX_QUERIES_PER_HOUR) 
MAX_ROWS         TOKEN(MAX_ROWS) 
MAX_SIZE         TOKEN(MAX_SIZE) 
MAX_STATEMENT_TIME    TOKEN(MAX_STATEMENT_TIME) 
MAX_UPDATES_PER_HOUR  TOKEN(MAX_UPDATES_PER_HOUR) 
MAX_USER_CONNECTIONS  TOKEN(MAX_USER_CONNECTIONS) 
MAXVALUE          TOKEN(MAXVALUE) 
MEDIUM         TOKEN(MEDIUM) 
MEDIUMBLOB     TOKEN(MEDIUMBLOB) 
MEDIUMINT     TOKEN(MEDIUMINT) 
MEDIUMTEXT     TOKEN(MEDIUMTEXT) 
MEMORY         TOKEN(MEMORY) 
MERGE         TOKEN(MERGE) 
MESSAGE_TEXT      TOKEN(MESSAGE_TEXT) 
MICROSECOND     TOKEN(MICROSECOND) 
MIDDLEINT     TOKEN(MEDIUMINT)     /* For powerbuilder */
MIGRATE           TOKEN(MIGRATE) 
MINUS             TOKEN(MINUS_ORACLE) 
MINUTE         TOKEN(MINUTE) 
MINUTE_MICROSECOND  TOKEN(MINUTE_MICROSECOND) 
MINUTE_SECOND     TOKEN(MINUTE_SECOND) 
MINVALUE         TOKEN(MINVALUE) 
MIN_ROWS         TOKEN(MIN_ROWS) 
MOD         TOKEN(MOD) 
MODE         TOKEN(MODE) 
MODIFIES         TOKEN(MODIFIES) 
MODIFY         TOKEN(MODIFY) 
MONITOR           TOKEN(MONITOR) 
MONTH         TOKEN(MONTH) 
MUTEX   TOKEN(MUTEX) 
MYSQL             TOKEN(MYSQL) 
MYSQL_ERRNO       TOKEN(MYSQL_ERRNO) 
NAME              TOKEN(NAME) 
NAMES         TOKEN(NAMES) 
NATIONAL         TOKEN(NATIONAL) 
NATURAL         TOKEN(NATURAL) 
NCHAR         TOKEN(NCHAR) 
NESTED         TOKEN(NESTED) 
NEVER         TOKEN(NEVER) 
NEW               TOKEN(NEW) 
NEXT         TOKEN(NEXT) 
NEXTVAL         TOKEN(NEXTVAL) 
NO         TOKEN(NO) 
NOMAXVALUE     TOKEN(NOMAXVALUE) 
NOMINVALUE     TOKEN(NOMINVALUE) 
NOCACHE           TOKEN(NOCACHE) 
NOCYCLE           TOKEN(NOCYCLE) 
NO_WAIT         TOKEN(NO_WAIT) 
NOWAIT         TOKEN(NOWAIT) 
NODEGROUP     TOKEN(NODEGROUP) 
NONE         TOKEN(NONE) 
NOT         TOKEN(NOT) 
NOTFOUND          TOKEN(NOTFOUND) 
NO_WRITE_TO_BINLOG   TOKEN(NO_WRITE_TO_BINLOG) 
NULL         TOKEN(NULL) 
NUMBER            TOKEN(NUMBER_MARIADB) 
NUMERIC         TOKEN(NUMERIC) 
NVARCHAR         TOKEN(NVARCHAR) 
OF         TOKEN(OF) 
OFFSET         TOKEN(OFFSET) 
OLD_PASSWORD     TOKEN(OLD_PASSWORD) 
ON         TOKEN(ON) 
ONE               TOKEN(ONE) 
ONLINE         TOKEN(ONLINE) 
ONLY              TOKEN(ONLY) 
OPEN         TOKEN(OPEN) 
OPTIMIZE         TOKEN(OPTIMIZE) 
OPTIONS         TOKEN(OPTIONS) 
OPTION         TOKEN(OPTION) 
OPTIONALLY     TOKEN(OPTIONALLY) 
OR         TOKEN(OR) 
ORDER         TOKEN(ORDER) 
ORDINALITY     TOKEN(ORDINALITY) 
OTHERS            TOKEN(OTHERS_MARIADB) 
OUT               TOKEN(OUT) 
OUTER         TOKEN(OUTER) 
OUTFILE         TOKEN(OUTFILE) 
OVER              TOKEN(OVER) 
OVERLAPS          TOKEN(OVERLAPS) 
OWNER         TOKEN(OWNER) 
PACKAGE           TOKEN(PACKAGE_MARIADB) 
PACK_KEYS     TOKEN(PACK_KEYS) 
PAGE             TOKEN(PAGE) 
PAGE_CHECKSUM     TOKEN(PAGE_CHECKSUM) 
PARSER            TOKEN(PARSER) 
PARSE_VCOL_EXPR   TOKEN(PARSE_VCOL_EXPR) 
PATH         TOKEN(PATH) 
PERIOD         TOKEN(PERIOD) 
PARTIAL         TOKEN(PARTIAL) 
PARTITION         TOKEN(PARTITION) 
PARTITIONING      TOKEN(PARTITIONING) 
PARTITIONS        TOKEN(PARTITIONS) 
PASSWORD         TOKEN(PASSWORD) 
PERSISTENT     TOKEN(PERSISTENT) 
PHASE             TOKEN(PHASE) 
PLUGIN            TOKEN(PLUGIN) 
PLUGINS           TOKEN(PLUGINS) 
PORT         TOKEN(PORT) 
PORTION         TOKEN(PORTION) 
PRECEDES          TOKEN(PRECEDES) 
PRECEDING         TOKEN(PRECEDING) 
PRECISION     TOKEN(PRECISION) 
PREPARE           TOKEN(PREPARE) 
PRESERVE         TOKEN(PRESERVE) 
PREV         TOKEN(PREV) 
PREVIOUS         TOKEN(PREVIOUS) 
PRIMARY         TOKEN(PRIMARY) 
PRIVILEGES     TOKEN(PRIVILEGES) 
PROCEDURE     TOKEN(PROCEDURE) 
PROCESS     TOKEN(PROCESS) 
PROCESSLIST     TOKEN(PROCESSLIST) 
PROFILE           TOKEN(PROFILE) 
PROFILES          TOKEN(PROFILES) 
PROXY             TOKEN(PROXY) 
PURGE         TOKEN(PURGE) 
QUARTER           TOKEN(QUARTER) 
QUERY         TOKEN(QUERY) 
QUICK             TOKEN(QUICK) 
RAISE             TOKEN(RAISE_MARIADB) 
RANGE             TOKEN(RANGE) 
RAW               TOKEN(RAW_MARIADB) 
READ         TOKEN(READ) 
READ_ONLY     TOKEN(READ_ONLY) 
READ_WRITE     TOKEN(READ_WRITE) 
READS         TOKEN(READS) 
REAL         TOKEN(REAL) 
REBUILD         TOKEN(REBUILD) 
RECOVER           TOKEN(RECOVER) 
RECURSIVE         TOKEN(RECURSIVE) 
REDO_BUFFER_SIZE     TOKEN(REDO_BUFFER_SIZE) 
REDOFILE          TOKEN(REDOFILE) 
REDUNDANT     TOKEN(REDUNDANT) 
REFERENCES     TOKEN(REFERENCES) 
REGEXP         TOKEN(REGEXP) 
RELAY             TOKEN(RELAY) 
RELAYLOG          TOKEN(RELAYLOG) 
RELAY_LOG_FILE    TOKEN(RELAY_LOG_FILE) 
RELAY_LOG_POS     TOKEN(RELAY_LOG_POS) 
RELAY_THREAD      TOKEN(RELAY_THREAD) 
RELEASE         TOKEN(RELEASE) 
RELOAD         TOKEN(RELOAD) 
REMOVE         TOKEN(REMOVE) 
RENAME         TOKEN(RENAME) 
REORGANIZE     TOKEN(REORGANIZE) 
REPAIR         TOKEN(REPAIR) 
REPEATABLE     TOKEN(REPEATABLE) 
REPLACE         TOKEN(REPLACE) 
REPLAY            TOKEN(REPLAY) 
REPLICA       TOKEN(SLAVE) 
REPLICAS      TOKEN(SLAVES) 
REPLICA_POS   TOKEN(SLAVE_POS) 
REPLICATION     TOKEN(REPLICATION) 
REPEAT            TOKEN(REPEAT) 
REQUIRE             TOKEN(REQUIRE) 
RESET         TOKEN(RESET) 
RESIGNAL          TOKEN(RESIGNAL) 
RESTART         TOKEN(RESTART) 
RESTORE         TOKEN(RESTORE) 
RESTRICT         TOKEN(RESTRICT) 
RESUME            TOKEN(RESUME) 
RETURNED_SQLSTATE TOKEN(RETURNED_SQLSTATE) 
RETURN            TOKEN(RETURN_MARIADB) 
RETURNING         TOKEN(RETURNING) 
RETURNS         TOKEN(RETURNS) 
REUSE             TOKEN(REUSE) 
REVERSE         TOKEN(REVERSE) 
REVOKE         TOKEN(REVOKE) 
RIGHT         TOKEN(RIGHT) 
RLIKE         TOKEN(REGEXP) 
ROLE              TOKEN(ROLE) 
ROLLBACK         TOKEN(ROLLBACK) 
ROLLUP         TOKEN(ROLLUP) 
ROUTINE         TOKEN(ROUTINE) 
ROW         TOKEN(ROW) 
ROWCOUNT          TOKEN(ROWCOUNT) 
ROWNUM            TOKEN(ROWNUM) 
ROWS         TOKEN(ROWS) 
ROWTYPE           TOKEN(ROWTYPE_MARIADB) 
ROW_COUNT         TOKEN(ROW_COUNT) 
ROW_FORMAT     TOKEN(ROW_FORMAT) 
RTREE         TOKEN(RTREE) 
SAVEPOINT     TOKEN(SAVEPOINT) 
SCHEDULE         TOKEN(SCHEDULE) 
SCHEMA         TOKEN(DATABASE) 
SCHEMA_NAME       TOKEN(SCHEMA_NAME) 
SCHEMAS           TOKEN(DATABASES) 
SECOND         TOKEN(SECOND) 
SECOND_MICROSECOND  TOKEN(SECOND_MICROSECOND) 
SECURITY          TOKEN(SECURITY) 
SELECT         TOKEN(SELECT) 
SENSITIVE         TOKEN(SENSITIVE) 
SEPARATOR     TOKEN(SEPARATOR) 
SEQUENCE         TOKEN(SEQUENCE) 
SERIAL         TOKEN(SERIAL) 
SERIALIZABLE     TOKEN(SERIALIZABLE) 
SESSION         TOKEN(SESSION) 
SERVER            TOKEN(SERVER) 
SET         TOKEN(SET) 
SETVAL         TOKEN(SETVAL) 
SHARE         TOKEN(SHARE) 
SHOW         TOKEN(SHOW) 
SHUTDOWN         TOKEN(SHUTDOWN) 
SIGNAL            TOKEN(SIGNAL) 
SIGNED         TOKEN(SIGNED) 
SIMPLE         TOKEN(SIMPLE) 
SKIP              TOKEN(SKIP) 
SLAVE             TOKEN(SLAVE) 
SLAVES            TOKEN(SLAVES) 
SLAVE_POS         TOKEN(SLAVE_POS) 
SLOW              TOKEN(SLOW) 
SNAPSHOT          TOKEN(SNAPSHOT) 
SMALLINT         TOKEN(SMALLINT) 
SOCKET         TOKEN(SOCKET) 
SOFT              TOKEN(SOFT) 
SOME              TOKEN(ANY) 
SONAME         TOKEN(SONAME) 
SOUNDS         TOKEN(SOUNDS) 
SOURCE            TOKEN(SOURCE) 
STAGE             TOKEN(STAGE) 
STORED            TOKEN(STORED) 
SPATIAL         TOKEN(SPATIAL) 
SPECIFIC          TOKEN(SPECIFIC) 
REF_SYSTEM_ID     TOKEN(REF_SYSTEM_ID) 
SQL               TOKEN(SQL) 
SQLEXCEPTION      TOKEN(SQLEXCEPTION) 
SQLSTATE          TOKEN(SQLSTATE) 
SQLWARNING        TOKEN(SQLWARNING) 
SQL_BIG_RESULT     TOKEN(SQL_BIG_RESULT) 
SQL_BUFFER_RESULT  TOKEN(SQL_BUFFER_RESULT) 
SQL_CACHE         TOKEN(SQL_CACHE) 
SQL_CALC_FOUND_ROWS  TOKEN(SQL_CALC_FOUND_ROWS) 
SQL_NO_CACHE     TOKEN(SQL_NO_CACHE) 
SQL_SMALL_RESULT  TOKEN(SQL_SMALL_RESULT) 
SQL_THREAD     TOKEN(SQL_THREAD) 
SQL_TSI_SECOND    TOKEN(SECOND) 
SQL_TSI_MINUTE    TOKEN(MINUTE) 
SQL_TSI_HOUR      TOKEN(HOUR) 
SQL_TSI_DAY       TOKEN(DAY) 
SQL_TSI_WEEK      TOKEN(WEEK) 
SQL_TSI_MONTH     TOKEN(MONTH) 
SQL_TSI_QUARTER   TOKEN(QUARTER) 
SQL_TSI_YEAR      TOKEN(YEAR) 
SSL         TOKEN(SSL) 
START         TOKEN(START) 
STARTING         TOKEN(STARTING) 
STARTS         TOKEN(STARTS) 
STATEMENT     TOKEN(STATEMENT) 
STATS_AUTO_RECALC TOKEN(STATS_AUTO_RECALC) 
STATS_PERSISTENT     TOKEN(STATS_PERSISTENT) 
STATS_SAMPLE_PAGES TOKEN(STATS_SAMPLE_PAGES) 
STATUS         TOKEN(STATUS) 
STOP         TOKEN(STOP) 
STORAGE         TOKEN(STORAGE) 
STRAIGHT_JOIN     TOKEN(STRAIGHT_JOIN) 
STRING         TOKEN(STRING) 
SUBCLASS_ORIGIN   TOKEN(SUBCLASS_ORIGIN) 
SUBJECT         TOKEN(SUBJECT) 
SUBPARTITION      TOKEN(SUBPARTITION) 
SUBPARTITIONS     TOKEN(SUBPARTITIONS) 
SUPER         TOKEN(SUPER) 
SUSPEND           TOKEN(SUSPEND) 
SWAPS       TOKEN(SWAPS) 
SWITCHES    TOKEN(SWITCHES) 
SYSDATE         TOKEN(SYSDATE) 
SYSTEM      TOKEN(SYSTEM) 
SYSTEM_TIME       TOKEN(SYSTEM_TIME) 
TABLE         TOKEN(TABLE) 
TABLE_NAME        TOKEN(TABLE_NAME) 
TABLES         TOKEN(TABLES) 
TABLESPACE             TOKEN(TABLESPACE) 
TABLE_CHECKSUM     TOKEN(TABLE_CHECKSUM) 
TEMPORARY     TOKEN(TEMPORARY) 
TEMPTABLE     TOKEN(TEMPTABLE) 
TERMINATED     TOKEN(TERMINATED) 
TEXT         TOKEN(TEXT) 
THAN              TOKEN(THAN) 
THEN         TOKEN(THEN) 
TIES              TOKEN(TIES) 
TIME         TOKEN(TIME) 
TIMESTAMP     TOKEN(TIMESTAMP) 
TIMESTAMPADD      TOKEN(TIMESTAMP_ADD) 
TIMESTAMPDIFF     TOKEN(TIMESTAMP_DIFF) 
TINYBLOB         TOKEN(TINYBLOB) 
TINYINT         TOKEN(TINYINT) 
TINYTEXT         TOKEN(TINYTEXT) 
TO         TOKEN(TO) 
TRAILING         TOKEN(TRAILING) 
TRANSACTION     TOKEN(TRANSACTION) 
TRANSACTIONAL     TOKEN(TRANSACTIONAL) 
THREADS           TOKEN(THREADS) 
TRIGGER           TOKEN(TRIGGER) 
TRIGGERS          TOKEN(TRIGGERS) 
TRUE         TOKEN(TRUE) 
TRUNCATE         TOKEN(TRUNCATE) 
TYPE         TOKEN(TYPE) 
TYPES         TOKEN(TYPES) 
UNBOUNDED         TOKEN(UNBOUNDED) 
UNCOMMITTED     TOKEN(UNCOMMITTED) 
UNDEFINED     TOKEN(UNDEFINED) 
UNDO_BUFFER_SIZE     TOKEN(UNDO_BUFFER_SIZE) 
UNDOFILE      TOKEN(UNDOFILE) 
UNDO              TOKEN(UNDO) 
UNICODE             TOKEN(UNICODE) 
UNION             TOKEN(UNION) 
UNIQUE         TOKEN(UNIQUE) 
UNKNOWN         TOKEN(UNKNOWN) 
UNLOCK         TOKEN(UNLOCK) 
UNINSTALL         TOKEN(UNINSTALL) 
UNSIGNED         TOKEN(UNSIGNED) 
UNTIL         TOKEN(UNTIL) 
UPDATE         TOKEN(UPDATE) 
UPGRADE           TOKEN(UPGRADE) 
USAGE         TOKEN(USAGE) 
USE         TOKEN(USE) 
USER         TOKEN(USER) 
USER_RESOURCES     TOKEN(RESOURCES) 
USE_FRM         TOKEN(USE_FRM) 
USING         TOKEN(USING) 
UTC_DATE          TOKEN(UTC_DATE) 
UTC_TIME          TOKEN(UTC_TIME) 
UTC_TIMESTAMP     TOKEN(UTC_TIMESTAMP) 
VALUE         TOKEN(VALUE) 
VALUES         TOKEN(VALUES) 
VARBINARY     TOKEN(VARBINARY) 
VARCHAR         TOKEN(VARCHAR) 
VARCHARACTER     TOKEN(VARCHAR) 
VARCHAR2          TOKEN(VARCHAR2_MARIADB) 
VARIABLES     TOKEN(VARIABLES) 
VARYING         TOKEN(VARYING) 
VIA               TOKEN(VIA) 
VIEW         TOKEN(VIEW) 
VIRTUAL           TOKEN(VIRTUAL) 
VISIBLE           TOKEN(VISIBLE) 
VERSIONING        TOKEN(VERSIONING) 
WAIT         TOKEN(WAIT) 
WARNINGS         TOKEN(WARNINGS) 
WEEK         TOKEN(WEEK) 
WEIGHT_STRING     TOKEN(WEIGHT_STRING) 
WHEN         TOKEN(WHEN) 
WHERE         TOKEN(WHERE) 
WHILE             TOKEN(WHILE) 
WINDOW            TOKEN(WINDOW) 
WITH         TOKEN(WITH) 
WITHIN    TOKEN(WITHIN) 
WITHOUT           TOKEN(WITHOUT) 
WORK         TOKEN(WORK) 
WRAPPER         TOKEN(WRAPPER) 
WRITE         TOKEN(WRITE) 
X509         TOKEN(X509) 
XOR         TOKEN(XOR) 
XA                TOKEN(XA) 
XML               TOKEN(XML)  
YEAR         TOKEN(YEAR) 
YEAR_MONTH     TOKEN(YEAR_MONTH) 
ZEROFILL         TOKEN(ZEROFILL) 


ADDDATE         TOKEN(ADDDATE)
ADD_MONTHS     TOKEN(ADD_MONTHS)
BIT_AND         TOKEN(BIT_AND)
BIT_OR         TOKEN(BIT_OR)
BIT_XOR         TOKEN(BIT_XOR)
CAST         TOKEN(CAST)
COUNT         TOKEN(COUNT)
CUME_DIST         TOKEN(CUME_DIST)
CURDATE         TOKEN(CURDATE)
CURTIME         TOKEN(CURTIME)
DATE_ADD         TOKEN(DATE_ADD_INTERVAL)
DATE_SUB         TOKEN(DATE_SUB_INTERVAL)
DATE_FORMAT       TOKEN(DATE_FORMAT)
DECODE            TOKEN(DECODE_MARIADB)
DENSE_RANK        TOKEN(DENSE_RANK)
EXTRACT         TOKEN(EXTRACT)
FIRST_VALUE       TOKEN(FIRST_VALUE)
GROUP_CONCAT     TOKEN(GROUP_CONCAT)
JSON_ARRAYAGG     TOKEN(JSON_ARRAYAGG)
JSON_OBJECTAGG     TOKEN(JSON_OBJECTAGG)
LAG               TOKEN(LAG)
LEAD              TOKEN(LEAD)
MAX         TOKEN(MAX)
MEDIAN  TOKEN(MEDIAN)
MID         TOKEN(SUBSTRING)    
MIN         TOKEN(MIN)
NOW         TOKEN(NOW)
NTH_VALUE         TOKEN(NTH_VALUE)
NTILE             TOKEN(NTILE)
POSITION         TOKEN(POSITION)
PERCENT_RANK      TOKEN(PERCENT_RANK)
PERCENTILE_CONT   TOKEN(PERCENTILE_CONT)
PERCENTILE_DISC   TOKEN(PERCENTILE_DISC)
RANK              TOKEN(RANK)
ROW_NUMBER        TOKEN(ROW_NUMBER)
SESSION_USER      TOKEN(USER)
STD         TOKEN(STD)
STDDEV         TOKEN(STD)
STDDEV_POP     TOKEN(STD)
STDDEV_SAMP     TOKEN(STDDEV_SAMP)
SUBDATE         TOKEN(SUBDATE)
SUBSTR         TOKEN(SUBSTRING)
SUBSTRING     TOKEN(SUBSTRING)
SUM         TOKEN(SUM)
SYSTEM_USER       TOKEN(USER)
TRIM         TOKEN(TRIM)
TRIM_ORACLE     TOKEN(TRIM_ORACLE)
VARIANCE         TOKEN(VARIANCE)
VAR_POP         TOKEN(VARIANCE)
VAR_SAMP         TOKEN(VAR_SAMP)

"||"         TOKEN(OR2)
"&&"         TOKEN(AND_AND) 
"<="         TOKEN(LE) 
"<>"         TOKEN(NE) 
"!="         TOKEN(NE) 
">="         TOKEN(GE) 
"<<"         TOKEN(SHIFT_LEFT) 
">>"         TOKEN(SHIFT_RIGHT) 
"<=>"       TOKEN(EQUAL)
":"         TOKEN(OP_COLON)
";"            TOKEN(OP_SEMI)

"="         TOKEN(EQ)


-?[0-9]+    {
    yylval->ival = atol(yytext);
    TOKEN_VIRTUAL(val);
     return SQL_INTNUM;
}

\"[^\"\n]+\" {
    std::string s(yytext);
	yylval->sval = strdup(s.substr(1, s.size()-1).c_str());
    TOKEN_VIRTUAL(double_quote_string_literal);
    return SQL_STRING_VALUE;
}


[0-9]+E[-+]?[0-9]+ |
[0-9]+"."[0-9]*E[-+]?[0-9]+ |
"."[0-9]+E[-+]?[0-9]+ {
 yylval->fval = atof(yytext);
 TOKEN_VIRTUAL(val);
 return SQL_DECIMAL_VAL;
}

[0-9]+"."[0-9]* |
"."[0-9]+ {
 yylval->fval = atof(yytext);
 TOKEN_VIRTUAL(val);
 return SQL_DECIMAL_VAL;
}

X'([0-9A-F])*'|0X([0-9A-F])+ {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(double_quote_string_literal);
 return SQL_HEX_STRING_VALUE;
}


Date{whitespace}?'[^']*' {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

Time{whitespace}?'[^']*' {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

Timestamp{whitespace}?'[^']*' {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

Date{whitespace}?\"[^\"]*\" {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

Time{whitespace}?\"[^\"]*\" {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

Timestamp{whitespace}?\"[^\"]*\" {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(date_value);
 return SQL_DATE_VALUE;
}

[-+&~|^/%*(),.:!] {
 TOKEN_VIRTUAL_STR(std::string("'") + std::string(yytext) + "'");
 return yytext[0];
}



{system_variable} {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(system_variable);
 return SQL_SYSTEM_VARIABLE;
}

{user_variable} {
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(user_variable);
 return SQL_USER_VARIABLE;
}

{identifier} {
 std::string s(yytext);
 yylval->sval = strdup(yytext);
 TOKEN_VIRTUAL(identifier);
 return SQL_IDENT;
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
    yylval->sval = strdup(strbuf.str().c_str());
    return SQL_STRING_VALUE;
    }

        /* <singlequotedstring><<EOF>> {
            return 0;
            } */

[ \t\n]+ {
    TOKEN_VIRTUAL(whitespace);
    }

. {
    TOKEN_VIRTUAL(others);
    /*fprintf(stdout, "[SQL-Lexer-Error] Unknown Character: %c\n", yytext[0]); */
}
            
%%

void end_token_record() {
	tokenname_content_list = tokenname_content_list_inner;
	tokenname_content_list_inner.clear();
}