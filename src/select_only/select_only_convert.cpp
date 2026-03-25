/**
 * @file select_only_convert.cpp
 * @brief Implementation of SQL-to-SQL converter
 */

#include "select_only/select_only_convert.hh"

namespace {

string toLowerCopy(string value) {
  transform(value.begin(), value.end(), value.begin(),
            [](unsigned char ch) { return static_cast<char>(tolower(ch)); });
  return value;
}

string collapseWhitespace(string value) {
  istringstream iss(value);
  string part;
  string result;
  while (iss >> part) {
    if (!result.empty()) {
      result += " ";
    }
    result += part;
  }
  return result;
}

string normalizeDialectName(const string &sqlDialect) {
  string normalized = toLowerCopy(StringUtils::trim(sqlDialect));
  if (normalized.empty() || normalized == "standard") {
    return "standard";
  }
  if (normalized == "mysql") {
    return "mysql";
  }
  if (normalized == "postgres" || normalized == "postgresql") {
    return "postgresql";
  }

  throw invalid_argument("unsupported dialect '" + sqlDialect +
                         "' (expected: standard, mysql, postgresql)");
}

bool isIdentifierChar(char ch) {
  return isalnum(static_cast<unsigned char>(ch)) || ch == '_';
}

bool isIdentifierStartChar(char ch) {
  return isalpha(static_cast<unsigned char>(ch)) || ch == '_';
}

bool isAllDigits(const string &value, size_t start = 0) {
  if (start >= value.size()) {
    return false;
  }

  for (size_t i = start; i < value.size(); ++i) {
    if (!isdigit(static_cast<unsigned char>(value[i]))) {
      return false;
    }
  }

  return true;
}

string normalizeIdentifierForStructureCompare(const string &token) {
  if (token.size() > 1 && token[0] == 'Q' && isAllDigits(token, 1)) {
    return "Q";
  }

  size_t underscore = token.rfind('_');
  if (underscore != string::npos && underscore > 0 &&
      isAllDigits(token, underscore + 1)) {
    return token.substr(0, underscore);
  }

  size_t trim_pos = token.size();
  while (trim_pos > 0 && isdigit(static_cast<unsigned char>(token[trim_pos - 1]))) {
    --trim_pos;
  }
  if (trim_pos > 0 && trim_pos < token.size()) {
    return token.substr(0, trim_pos);
  }

  return token;
}

string normalizeSqlForStructureCompare(const string &sql) {
  string normalized;
  normalized.reserve(sql.size());

  size_t i = 0;
  while (i < sql.size()) {
    char ch = sql[i];

    if (ch == '\'' || ch == '"' || ch == '`') {
      char quote = ch;
      normalized.push_back(ch);
      ++i;
      while (i < sql.size()) {
        char inner = sql[i];
        normalized.push_back(inner);
        ++i;
        if (inner != quote) {
          continue;
        }
        if (i < sql.size() && sql[i] == quote) {
          normalized.push_back(sql[i]);
          ++i;
          continue;
        }
        break;
      }
      continue;
    }

    if (isIdentifierStartChar(ch)) {
      size_t begin = i;
      ++i;
      while (i < sql.size() && isIdentifierChar(sql[i])) {
        ++i;
      }
      normalized += normalizeIdentifierForStructureCompare(sql.substr(begin, i - begin));
      continue;
    }

    normalized.push_back(ch);
    ++i;
  }

  return collapseWhitespace(normalized);
}

bool containsIdentifierToken(const string &text, const string &token) {
  if (token.empty()) {
    return false;
  }

  size_t pos = text.find(token);
  while (pos != string::npos) {
    const bool left_ok = pos == 0 || !isIdentifierChar(text[pos - 1]);
    const size_t end = pos + token.size();
    const bool right_ok = end >= text.size() || !isIdentifierChar(text[end]);
    if (left_ok && right_ok) {
      return true;
    }
    pos = text.find(token, pos + 1);
  }

  return false;
}

bool isConstraintStarter(const string &token) {
  // Table-level constraints appear in the same comma-separated list as column
  // definitions. We only need a cheap lexical filter here: normalize the
  // leading identifier and treat tokens such as "FULLTEXT(" or "INDEX(" as
  // non-column starters so CREATE TABLE snapshots do not invent fake columns.
  string normalized;
  normalized.reserve(token.size());
  for (char ch : token) {
    if (isalnum(static_cast<unsigned char>(ch)) || ch == '_') {
      normalized.push_back(static_cast<char>(toupper(static_cast<unsigned char>(ch))));
      continue;
    }
    break;
  }

  static const unordered_set<string> starters = {
      "PRIMARY",       "KEY",       "UNIQUE",       "NOT",
      "NULL",          "DEFAULT",   "AUTO_INCREMENT", "IDENTITY",
      "GENERATED",     "ALWAYS",    "STORED",       "VIRTUAL",
      "CHECK",         "REFERENCES","FOREIGN",      "CONSTRAINT",
      "INDEX",         "COLLATE",   "ASC",          "DESC",
      "COMMENT",       "SRID",      "VISIBLE",      "INVISIBLE",
      "COLUMN_FORMAT", "STORAGE",   "ENGINE",       "ON",
      "UPDATE",        "FULLTEXT",  "SPATIAL",      "PARTITION",
      "WITH",          "COMPRESSION","EXCLUDE",     "USING",
      "TABLESPACE",    "DEFERRABLE","INITIALLY"
  };
  return starters.count(normalized) > 0;
}

vector<string> getColumnNames(const vector<TableColumn> &columns) {
  vector<string> names;
  names.reserve(columns.size());
  for (const auto &column : columns) {
    names.push_back(column.name);
  }
  return names;
}

bool containsColumnName(const vector<TableColumn> &columns, const string &name) {
  return any_of(columns.begin(), columns.end(), [&](const TableColumn &column) {
    return column.name == name;
  });
}

vector<string> splitTuplesTopLevel(const string &values) {
  // INSERT ... VALUES payloads can contain nested function calls such as
  // GeometryCollection(...), so regexes that stop at the first ')' truncate
  // tuples. Keep this as a single linear scan so mutation throughput stays
  // high on large corpora.
  vector<string> tuples;
  size_t i = 0;

  while (i < values.size()) {
    while (i < values.size() && isspace(static_cast<unsigned char>(values[i]))) {
      ++i;
    }
    if (i >= values.size()) {
      break;
    }
    if (values[i] != '(') {
      break;
    }

    ++i; // skip '('
    size_t tuple_start = i;
    int paren = 1;
    bool in_sq = false;
    bool in_dq = false;

    while (i < values.size() && paren > 0) {
      const char c = values[i];
      const char next = (i + 1 < values.size()) ? values[i + 1] : '\0';

      if (c == '\'' && !in_dq) {
        if (in_sq && next == '\'') {
          i += 2;
          continue;
        }
        in_sq = !in_sq;
        ++i;
        continue;
      }
      if (c == '"' && !in_sq) {
        in_dq = !in_dq;
        ++i;
        continue;
      }
      if (!in_sq && !in_dq) {
        if (c == '(') {
          ++paren;
        } else if (c == ')') {
          --paren;
          if (paren == 0) {
            tuples.push_back(StringUtils::trim(
                values.substr(tuple_start, i - tuple_start)));
            ++i; // consume ')'
            break;
          }
        }
      }
      ++i;
    }

    while (i < values.size() && isspace(static_cast<unsigned char>(values[i]))) {
      ++i;
    }
    if (i < values.size() && values[i] == ',') {
      ++i;
    }
  }

  return tuples;
}

size_t findMatchingParen(const string &text, size_t openPos) {
  if (openPos >= text.size() || text[openPos] != '(') {
    return string::npos;
  }

  int depth = 0;
  bool inSQ = false;
  bool inDQ = false;

  for (size_t i = openPos; i < text.size(); ++i) {
    const char c = text[i];
    const char next = (i + 1 < text.size()) ? text[i + 1] : '\0';

    if (c == '\'' && !inDQ) {
      if (inSQ && next == '\'') {
        ++i;
        continue;
      }
      inSQ = !inSQ;
      continue;
    }
    if (c == '"' && !inSQ) {
      inDQ = !inDQ;
      continue;
    }

    if (inSQ || inDQ) {
      continue;
    }

    if (c == '(') {
      ++depth;
      continue;
    }
    if (c == ')') {
      --depth;
      if (depth == 0) {
        return i;
      }
    }
  }

  return string::npos;
}

} // namespace

// Static member initializations
const RE2 SQLRewriter::fromJoinPattern(R"((?i)(\bFROM|\bJOIN)\s+([A-Za-z_][A-Za-z0-9_]*)(\b))");

const RE2 CreateTableHandler::createTablePattern(
    R"((?i)^((?:CREATE\s+(?:TEMPORARY\s+)?TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?)([A-Za-z_][A-Za-z0-9_]*)\s*)\()");
const RE2 CreateTableHandler::columnPattern(
    R"((?i)^\s*([A-Za-z_][A-Za-z0-9_]*)\s+([A-Za-z_][A-Za-z0-9_]*)(?:\s+([A-Za-z_][A-Za-z0-9_]*))?(?:\s+([A-Za-z_][A-Za-z0-9_]*))?\s*)");
static const RE2 likeClausePattern(
    R"((?i)^LIKE\s+([A-Za-z_][A-Za-z0-9_]*)\b[\s\S]*$)");

const RE2 InsertHandler::insertWithColsPattern(
    R"((?i)^INSERT\s+INTO\s+([A-Za-z_][A-Za-z0-9_]*)\s*\(\s*([^)]+)\s*\)\s*VALUES\s*([\s\S]+)$)");
const RE2 InsertHandler::insertValuesPattern(
    R"((?i)^INSERT\s+INTO\s+([A-Za-z_][A-Za-z0-9_]*)\s+VALUES\s*([\s\S]+)$)");
const RE2 InsertHandler::insertDefaultPattern(
    R"((?i)^INSERT\s+INTO\s+([A-Za-z_][A-Za-z0-9_]*)\s+DEFAULT\s+VALUES$)");
const RE2 InsertHandler::insertSelectWithColsPattern(
    R"((?i)^INSERT\s+INTO\s+([A-Za-z_][A-Za-z0-9_]*)\s*\(\s*([^)]+)\s*\)\s+(SELECT\s+[\s\S]+)$)");
const RE2 InsertHandler::insertSelectPattern(
    R"((?i)^INSERT\s+INTO\s+([A-Za-z_][A-Za-z0-9_]*)\s+(SELECT\s+[\s\S]+)$)");
const RE2 InsertHandler::tuplePattern(R"(\(([^()]*)\))");

const RE2 DeleteHandler::deletePattern(
    R"((?i)^DELETE\s+FROM\s+([A-Za-z_][A-Za-z0-9_]*)\s+WHERE\s+([\s\S]+)$)");

const RE2 UpdateHandler::updatePattern1(
    R"((?i)^UPDATE\s+([A-Za-z_][A-Za-z0-9_]*)\s+SET\s+([\s\S]+?)\s+WHERE\s+([\s\S]+)$)");
const RE2 UpdateHandler::updatePattern2(
    R"((?i)^UPDATE\s+([A-Za-z_][A-Za-z0-9_]*)\s+SET\s+([\s\S]+)$)");
const RE2 UpdateHandler::updatePattern3(
    R"((?i)^UPDATE\s+([A-Za-z_][A-Za-z0-9_]*)\s+([A-Za-z_][A-Za-z0-9_]*)\s+SET\s+([\s\S]+?)\s+WHERE\s+([\s\S]+)$)");
const RE2 UpdateHandler::updatePattern4(
    R"((?i)^UPDATE\s+([A-Za-z_][A-Za-z0-9_]*)\s+([A-Za-z_][A-Za-z0-9_]*)\s+SET\s+([\s\S]+)$)");
const RE2 UpdateHandler::assignPattern(
    R"((?i)^\s*(?:[A-Za-z_][A-Za-z0-9_]*\.)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+)\s*$)");

const RE2 CreateTableAsSelectHandler::createAsSelectPattern(
    R"((?i)^CREATE\s+(?:TEMPORARY\s+)?TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?([A-Za-z_][A-Za-z0-9_]*)\s+AS\s+(SELECT\s+[\s\S]+)$)");

const RE2 DropTableHandler::dropTablePattern(
    R"((?i)^DROP\s+TABLE\s+(?:IF\s+EXISTS\s+)?([A-Za-z_][A-Za-z0-9_]*)$)");

const RE2 CreateViewHandler::createViewPattern(
    R"((?i)^CREATE\s+(?:OR\s+REPLACE\s+)?(?:TEMPORARY\s+)?VIEW\s+([A-Za-z_][A-Za-z0-9_]*)\s*(?:\([^)]*\))?\s*AS\s+(SELECT\s+[\s\S]+?)(?:\s+WITH\s+.*)?$)");

const RE2 SelectHandler::withPattern(R"((?i)^WITH\s+(?:RECURSIVE\s+)?[\s\S]+$)");
const RE2 SelectHandler::selectPattern(R"((?i)^SELECT\s+[\s\S]+$)");

const RE2 IgnoreDDLHandler::ddlPattern(
    R"((?i)^(CREATE\s+(?:UNIQUE\s+)?INDEX|ALTER\s+TABLE|PRAGMA|DROP\s+(?:VIEW|INDEX|TRIGGER)))");

// StringUtils implementation
vector<string> StringUtils::splitCommaTopLevel(const string &s) {
  vector<string> parts;
  string cur;
  int paren = 0;
  bool inSQ = false, inDQ = false;

  for (size_t i = 0; i < s.size(); ++i) {
    char c = s[i];
    if (c == '\'' && !inDQ)
      inSQ = !inSQ;
    if (c == '"' && !inSQ)
      inDQ = !inDQ;
    if (!inSQ && !inDQ) {
      if (c == '(')
        ++paren;
      else if (c == ')' && paren > 0)
        --paren;
      if (c == ',' && paren == 0) {
        parts.push_back(trim(cur));
        cur.clear();
        continue;
      }
    }
    cur.push_back(c);
  }
  string t = trim(cur);
  if (!t.empty())
    parts.push_back(t);
  return parts;
}

// CommentRemover implementation
string CommentRemover::removeComments(const string &sql) {
  string result;
  bool inSingleQuote = false, inDoubleQuote = false;
  bool inBlockComment = false;

  for (size_t i = 0; i < sql.length(); ++i) {
    char c = sql[i];
    char next = (i + 1 < sql.length()) ? sql[i + 1] : '\0';

    // Handle escape characters in string literals
    if ((inSingleQuote || inDoubleQuote) && c == '\\' &&
        i + 1 < sql.length()) {
      result += c;
      result += next;
      i++; // Skip next character
      continue;
    }

    // Handle string literals when not in comments
    if (!inBlockComment) {
      if (c == '\'' && !inDoubleQuote) {
        inSingleQuote = !inSingleQuote;
        result += c;
        continue;
      }
      if (c == '"' && !inSingleQuote) {
        inDoubleQuote = !inDoubleQuote;
        result += c;
        continue;
      }
    }

    // If inside string literal, add character directly
    if (inSingleQuote || inDoubleQuote) {
      result += c;
      continue;
    }

    // Handle block comment start /*
    if (c == '/' && next == '*' && !inBlockComment) {
      inBlockComment = true;
      i++; // Skip *
      continue;
    }

    // Handle block comment end */
    if (c == '*' && next == '/' && inBlockComment) {
      inBlockComment = false;
      i++;           // Skip /
      result += ' '; // Replace comment with space
      continue;
    }

    // Skip characters inside block comments
    if (inBlockComment) {
      continue;
    }

    // Handle line comments --
    if (c == '-' && next == '-') {
      // Skip to end of line
      while (i < sql.length() && sql[i] != '\n' && sql[i] != '\r') {
        i++;
      }
      if (i < sql.length() && sql[i] == '\r') {
        i++; // Skip \r
      }
      if (i < sql.length() && sql[i] == '\n') {
        result += '\n'; // Preserve line break
      }
      continue;
    }

    // Regular character
    result += c;
  }

  return result;
}

// StatementSplitter implementation
vector<string> StatementSplitter::splitStatements(const string &sql) {
  vector<string> out;
  string cur;
  int paren = 0;
  bool inSQ = false, inDQ = false;

  for (size_t i = 0; i < sql.size(); ++i) {
    char c = sql[i];
    if (c == '\'' && !inDQ)
      inSQ = !inSQ;
    if (c == '"' && !inSQ)
      inDQ = !inDQ;
    if (!inSQ && !inDQ) {
      if (c == '(')
        ++paren;
      else if (c == ')' && paren > 0)
        --paren;
    }
    if (c == ';' && !inSQ && !inDQ && paren == 0) {
      string t = StringUtils::trim(cur);
      if (!t.empty())
        out.push_back(t);
      cur.clear();
    } else {
      cur.push_back(c);
    }
  }
  string t = StringUtils::trim(cur);
  if (!t.empty())
    out.push_back(t);
  return out;
}

// TypeMapper implementation
string TypeMapper::mapTypeForMySQL(const string &type) {
  // Extract base type by removing constraints and modifiers
  string baseType = extractBaseType(type);
  string upperType = baseType;
  transform(upperType.begin(), upperType.end(), upperType.begin(), ::toupper);

  // Integer types
  if (upperType == "INT" || upperType == "INTEGER" || upperType == "LONG" ||
      upperType == "BIGINT" || upperType == "SMALLINT" ||
      upperType == "TINYINT") {
    return "SIGNED";
  }

  // String types
  if (upperType == "TEXT" || upperType == "VARCHAR" ||
      upperType == "STRING" || upperType == "CHAR") {
    return "CHAR";
  }

  // Floating point types
  if (upperType == "FLOAT" || upperType == "DOUBLE" ||
      upperType.find("PRECISION") != string::npos || upperType == "REAL") {
    return "DECIMAL";
  }

  // Boolean types
  if (upperType == "BOOL" || upperType == "BOOLEAN") {
    return "SIGNED"; // MySQL stores BOOL as TINYINT
  }

  // Date/time types
  if (upperType == "DATE" || upperType == "DATETIME" || upperType == "TIME") {
    return upperType;
  }
  if (upperType == "TIMESTAMP") {
    return "DATETIME";
  }

  // Binary types
  if (upperType == "BINARY" || upperType == "VARBINARY" ||
      upperType == "BLOB" || upperType == "GEOMETRY") {
    return "BINARY";
  }

  // MySQL accepts concrete spatial subtypes as CAST targets, but not the
  // abstract GEOMETRY supertype. Keep the specific ones so UNION ALL can infer
  // a real spatial result type for snapshot rows.
  if (upperType == "POINT" || upperType == "LINESTRING" ||
      upperType == "POLYGON" || upperType == "MULTIPOINT" ||
      upperType == "MULTILINESTRING" || upperType == "MULTIPOLYGON" ||
      upperType == "GEOMETRYCOLLECTION" || upperType == "GEOMCOLLECTION") {
    return upperType;
  }

  // Numeric types
  if (upperType == "NUMERIC" || upperType == "DECIMAL") {
    return "DECIMAL";
  }

  // Already MySQL-compatible types
  if (upperType == "SIGNED" || upperType == "UNSIGNED" ||
      upperType == "CHAR" || upperType == "NCHAR") {
    return upperType;
  }

  // Default to CHAR for unknown types
  return "CHAR";
}

string TypeMapper::buildNullExpressionForMySQL(const string &type) {
  string baseType = extractBaseType(type);
  string upperType = baseType;
  transform(upperType.begin(), upperType.end(), upperType.begin(), ::toupper);

  if (upperType == "GEOMETRY") {
    // GEOMETRY itself is not a legal CAST target in MySQL. An empty geometry
    // collection is stable, cheap to construct, and unions cleanly with later
    // concrete geometry values (POINT, MULTIPOINT, GEOMETRYCOLLECTION, ...).
    return "ST_GeomFromText('GEOMETRYCOLLECTION EMPTY')";
  }

  return "CAST(NULL AS " + mapTypeForMySQL(type) + ")";
}

string TypeMapper::mapTypeForPostgreSQL(const string &type) {
  string trimmedType = StringUtils::trim(type);
  string baseType = collapseWhitespace(toLowerCopy(extractBaseType(trimmedType)));

  if (baseType == "smallserial" || baseType == "serial2") {
    return "smallint";
  }
  if (baseType == "serial" || baseType == "serial4") {
    return "integer";
  }
  if (baseType == "bigserial" || baseType == "serial8") {
    return "bigint";
  }

  return trimmedType;
}

string TypeMapper::extractBaseType(const string &fullType) {
  // Common SQL constraints and modifiers to ignore
  static const vector<string> constraints = {
    "PRIMARY", "KEY", "UNIQUE", "NOT", "NULL", "DEFAULT", "AUTO_INCREMENT",
    "IDENTITY", "GENERATED", "ALWAYS", "STORED", "VIRTUAL", "CHECK",
    "REFERENCES", "FOREIGN", "CONSTRAINT", "INDEX", "COLLATE", "ASC", "DESC"
  };
  
  string result = fullType;
  string upperResult = result;
  transform(upperResult.begin(), upperResult.end(), upperResult.begin(), ::toupper);
  
  // Remove constraint keywords and their associated values
  for (const string &constraint : constraints) {
    size_t pos = 0;
    while ((pos = upperResult.find(constraint, pos)) != string::npos) {
      // Check if this is a standalone constraint (not part of a type name)
      bool isStandalone = true;
      
      // Check if preceded by space or start of string
      if (pos > 0 && !isspace(result[pos-1]) && result[pos-1] != '(') {
        isStandalone = false;
      }
      
      // Check if followed by space, end of string, or constraint separator
      if (pos + constraint.length() < result.length() && 
          !isspace(result[pos + constraint.length()]) && 
          result[pos + constraint.length()] != '(' &&
          result[pos + constraint.length()] != ')' &&
          result[pos + constraint.length()] != ',') {
        isStandalone = false;
      }
      
      if (isStandalone) {
        // Remove the constraint and any following content until next constraint or end
        size_t endPos = pos + constraint.length();
        
        // Skip to end of line or next constraint
        while (endPos < result.length()) {
          char c = result[endPos];
          if (c == ',' || c == ';' || c == '\n' || c == '\r') {
            break;
          }
          // Check if next constraint starts
          bool nextConstraint = false;
          for (const string &nextConst : constraints) {
            if (endPos + nextConst.length() <= result.length()) {
              string nextPart = result.substr(endPos, nextConst.length());
              transform(nextPart.begin(), nextPart.end(), nextPart.begin(), ::toupper);
              if (nextPart == nextConst) {
                // Check if it's standalone
                if (endPos > 0 && !isspace(result[endPos-1]) && result[endPos-1] != '(') {
                  continue;
                }
                if (endPos + nextConst.length() < result.length() && 
                    !isspace(result[endPos + nextConst.length()]) && 
                    result[endPos + nextConst.length()] != '(' &&
                    result[endPos + nextConst.length()] != ')' &&
                    result[endPos + nextConst.length()] != ',') {
                  continue;
                }
                nextConstraint = true;
                break;
              }
            }
          }
          if (nextConstraint) break;
          endPos++;
        }
        
        result.erase(pos, endPos - pos);
        upperResult = result;
        transform(upperResult.begin(), upperResult.end(), upperResult.begin(), ::toupper);
      } else {
        pos += constraint.length();
      }
    }
  }
  
  // Trim whitespace
  return StringUtils::trim(result);
}

// CTEManager implementation
CTEManager::CTEManager() : queryIndex(0) {}

void CTEManager::reset() {
  tableStates.clear();
  ctes.clear();
  cteIndexByName.clear();
  targetRoots.clear();
  queryIndex = 0;
  lastSelectCTE.clear();
  has_error = false;
  error_message.clear();
}

vector<string> CTEManager::inferDependencies(const string &sql) const {
  vector<string> deps;
  deps.reserve(ctes.size());

  for (const auto &existing : ctes) {
    if (containsIdentifierToken(sql, existing.name)) {
      deps.push_back(existing.name);
    }
  }

  return deps;
}

string CTEManager::getLatestCTE(const string &tableName) {
  auto it = tableStates.find(tableName);
  if (it == tableStates.end() || it->second.ver < 0)
    return "";
  return tableName + "_" + to_string(it->second.ver);
}

string CTEManager::bumpVersion(const string &tableName) {
  auto &ts = tableStates[tableName];
  ts.name = tableName;
  ts.ver++;
  return tableName + "_" + to_string(ts.ver);
}

void CTEManager::addCTE(const CTE &cte) {
  CTE enriched = cte;
  enriched.deps = inferDependencies(cte.sql);
  cteIndexByName[enriched.name] = ctes.size();
  ctes.push_back(std::move(enriched));
}

void CTEManager::setError(const string &message) {
  if (has_error) {
    return;
  }
  has_error = true;
  error_message = message;
}

bool CTEManager::hasError() const { return has_error; }

const string &CTEManager::getErrorMessage() const { return error_message; }

string CTEManager::emitSelectCTE(const string &sqlBody) {
  string body = sqlBody;
  if (!body.empty() && body.back() == ';')
    body.pop_back();
  string queryName = "Q" + to_string(++queryIndex);
  ctes.push_back({queryName, queryName + " AS (" + body + ")"});
  ctes.back().deps = inferDependencies(ctes.back().sql);
  cteIndexByName[queryName] = ctes.size() - 1;
  lastSelectCTE = queryName;
  return queryName;
}

const vector<CTE> &CTEManager::getCTEs() const { 
  return ctes; 
}

void CTEManager::addTargetRoot(const string &cteName) {
  if (!cteName.empty()) {
    targetRoots.push_back(cteName);
  }
}

const vector<string> &CTEManager::getTargetRoots() const {
  return targetRoots;
}

const string &CTEManager::getLastSelectCTE() const { 
  return lastSelectCTE; 
}

const map<string, TableState> &CTEManager::getTableStates() const { 
  return tableStates; 
}

bool CTEManager::hasCTE(const string &cteName) const {
  return cteIndexByName.find(cteName) != cteIndexByName.end();
}

vector<const CTE *> CTEManager::getCTESliceForTarget(const string &rootCte) const {
  auto it = cteIndexByName.find(rootCte);
  if (it == cteIndexByName.end()) {
    return {};
  }

  unordered_set<string> needed;
  function<void(const string &)> dfs = [&](const string &name) {
    if (!needed.insert(name).second) {
      return;
    }

    auto dep_it = cteIndexByName.find(name);
    if (dep_it == cteIndexByName.end()) {
      return;
    }

    for (const auto &dep : ctes[dep_it->second].deps) {
      dfs(dep);
    }
  };

  dfs(rootCte);

  vector<const CTE *> ordered;
  ordered.reserve(needed.size());
  for (const auto &cte : ctes) {
    if (needed.count(cte.name)) {
      ordered.push_back(&cte);
    }
  }

  return ordered;
}

// SQLRewriter implementation
SQLRewriter::SQLRewriter(CTEManager &manager) : cteManager(manager) {}

string SQLRewriter::rewriteFromJoinToSnapshot(string sql) {
  string out;
  re2::StringPiece input(sql);
  re2::StringPiece keyword, tableName;
  size_t last_end = 0;

  while (RE2::FindAndConsume(&input, fromJoinPattern, &keyword, &tableName)) {
    // Calculate position for appending unmatched text
    size_t match_start = sql.length() - input.length() - keyword.length() - tableName.length() - 1;
    out.append(sql, last_end, match_start - last_end);
    
    string snapshot = cteManager.getLatestCTE(string(tableName));
    if (snapshot.empty()) {
      cteManager.setError("SELECT references table before CREATE: " +
                          string(tableName));
      return sql;
    }
    out += string(keyword) + " " + snapshot;
    
    last_end = sql.length() - input.length();
  }
  out.append(sql, last_end, string::npos);
  return out;
}

string SQLRewriter::fixDuplicateColumnNames(const string &selectBody) {
  static const RE2 selectPattern(R"((?i)^\s*SELECT\s+(.*?)\s+FROM)");
  string columnPart, restPart;
  
  if (!RE2::PartialMatch(selectBody, selectPattern, &columnPart)) {
    return selectBody; // No standard SELECT ... FROM pattern found
  }

  // Find the end of the columnPart to extract restPart
  size_t fromPos = selectBody.find("FROM");
  if (fromPos == string::npos) {
    // Try case-insensitive search
    static const RE2 fromPattern(R"((?i)\bFROM\b)");
    re2::StringPiece input(selectBody);
    if (RE2::FindAndConsume(&input, fromPattern)) {
      fromPos = selectBody.length() - input.length() - 4; // 4 = length of "FROM"
    }
  }
  
  if (fromPos != string::npos) {
    restPart = selectBody.substr(fromPos);
  }

  // Parse column list
  vector<string> columns = StringUtils::splitCommaTopLevel(columnPart);
  map<string, int> columnCounts;
  vector<string> newColumns;

  static const RE2 aliasPattern(R"((?i)\s+AS\s+([A-Za-z_][A-Za-z0-9_]*)\s*$)");
  static const RE2 colPattern(R"((?:^|.*\.)([A-Za-z_][A-Za-z0-9_]*)\s*$)");

  for (const string &col : columns) {
    string trimmedCol = StringUtils::trim(col);
    string columnName, alias;

    if (RE2::PartialMatch(trimmedCol, aliasPattern, &alias)) {
      // Already has alias, use as-is
      columnName = alias;
      newColumns.push_back(trimmedCol);
    } else {
      if (RE2::PartialMatch(trimmedCol, colPattern, &columnName)) {
        // Check for duplicates
        columnCounts[columnName]++;
        if (columnCounts[columnName] > 1) {
          // Add alias for duplicate
          string aliasName = columnName + "_" + to_string(columnCounts[columnName] - 1);
          newColumns.push_back(trimmedCol + " AS " + aliasName);
        } else {
          newColumns.push_back(trimmedCol);
        }
      } else {
        // Unparseable column, keep as-is
        newColumns.push_back(trimmedCol);
      }
    }
  }

  // Reassemble SELECT statement
  string newSelect = "SELECT ";
  for (size_t i = 0; i < newColumns.size(); ++i) {
    if (i > 0)
      newSelect += ", ";
    newSelect += newColumns[i];
  }
  newSelect += " " + restPart;

  return newSelect;
}

// StatementHandler implementation
StatementHandler::StatementHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                   const string &sqlDialect,
                                   map<string, vector<TableColumn>> &schemas)
    : cteManager(manager), rewriter(sqlRewriter), dialect(sqlDialect),
      schemaCols(schemas) {}

// CreateTableHandler implementation
CreateTableHandler::CreateTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                       const string &sqlDialect,
                                       map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateTableHandler::parseColumnDefinition(const string &def, string &name, string &type) {
  const string trimmed = StringUtils::trim(def);
  if (trimmed.empty()) {
    return false;
  }

  size_t pos = 0;
  while (pos < trimmed.size() &&
         isspace(static_cast<unsigned char>(trimmed[pos]))) {
    ++pos;
  }
  if (pos >= trimmed.size()) {
    return false;
  }

  size_t name_end = pos;
  while (name_end < trimmed.size() &&
         !isspace(static_cast<unsigned char>(trimmed[name_end]))) {
    ++name_end;
  }

  name = trimmed.substr(pos, name_end - pos);
  string upper_name = name;
  transform(upper_name.begin(), upper_name.end(), upper_name.begin(), ::toupper);
  if (isConstraintStarter(upper_name)) {
    return false;
  }

  pos = name_end;
  while (pos < trimmed.size() &&
         isspace(static_cast<unsigned char>(trimmed[pos]))) {
    ++pos;
  }

  vector<string> type_parts;
  while (pos < trimmed.size()) {
    while (pos < trimmed.size() &&
           isspace(static_cast<unsigned char>(trimmed[pos]))) {
      ++pos;
    }
    if (pos >= trimmed.size()) {
      break;
    }

    size_t token_start = pos;
    int paren = 0;
    bool in_sq = false;
    bool in_dq = false;
    while (pos < trimmed.size()) {
      const char c = trimmed[pos];
      const char next = (pos + 1 < trimmed.size()) ? trimmed[pos + 1] : '\0';
      if (c == '\'' && !in_dq) {
        if (in_sq && next == '\'') {
          pos += 2;
          continue;
        }
        in_sq = !in_sq;
        ++pos;
        continue;
      }
      if (c == '"' && !in_sq) {
        in_dq = !in_dq;
        ++pos;
        continue;
      }
      if (!in_sq && !in_dq) {
        if (c == '(') {
          ++paren;
        } else if (c == ')' && paren > 0) {
          --paren;
        } else if (isspace(static_cast<unsigned char>(c)) && paren == 0) {
          break;
        }
      }
      ++pos;
    }

    string token = trimmed.substr(token_start, pos - token_start);
    string upper_token = token;
    transform(upper_token.begin(), upper_token.end(), upper_token.begin(),
              ::toupper);

    // Stop before column-level constraints so type_parts captures just the
    // minimal type expression (for example "INT UNSIGNED" or "DECIMAL(10,2)")
    // and never absorbs trailing PRIMARY KEY / REFERENCES / FULLTEXT clauses.
    if (!type_parts.empty() && isConstraintStarter(upper_token)) {
      break;
    }
    type_parts.push_back(token);
  }

  type.clear();
  for (size_t i = 0; i < type_parts.size(); ++i) {
    if (i > 0) {
      type += " ";
    }
    type += type_parts[i];
  }

  return true;
}

bool CreateTableHandler::handle(const string &statement) {
  string createPrefix, tableName;

  if (!RE2::PartialMatch(statement, createTablePattern, &createPrefix, &tableName))
    return false;

  const size_t openPos = createPrefix.size();
  const size_t closePos = findMatchingParen(statement, openPos);
  if (closePos == string::npos || closePos <= openPos + 1) {
    return false;
  }

  const string columnDefs = statement.substr(openPos + 1, closePos - openPos - 1);

  vector<string> defs = StringUtils::splitCommaTopLevel(columnDefs);
  vector<string> selectItems, likeTables;
  vector<TableColumn> columns;

  // Parse each column definition
  for (auto &def : defs) {
    const string trimmedDef = StringUtils::trim(def);
    string likeTable;
    if (dialect == "postgresql" &&
        RE2::FullMatch(trimmedDef, likeClausePattern, &likeTable)) {
      likeTables.push_back(likeTable);
      auto schemaIt = schemaCols.find(likeTable);
      if (schemaIt != schemaCols.end()) {
        columns.insert(columns.end(), schemaIt->second.begin(),
                       schemaIt->second.end());
      } else {
        return reject("CREATE TABLE ... LIKE references unknown table schema " +
                      likeTable);
      }
      continue;
    }

    string name = "c", type = "TEXT";
    
    // Improved column parsing that separates name, type, and constraints
    if (parseColumnDefinition(def, name, type)) {
      columns.push_back({name, type.empty() ? nullopt : optional<string>(type)});
      
      // Snapshot rows need a typed empty expression for each column. Most types
      // can use CAST(NULL AS ...), but a few dialect-specific families such as
      // MySQL GEOMETRY need a dedicated constructor expression instead.
      string nullExpr;
      if (type.empty()) {
        nullExpr = "NULL";
      } else if (dialect == "mysql") {
        nullExpr = TypeMapper::buildNullExpressionForMySQL(type);
      } else if (dialect == "postgresql") {
        nullExpr = "CAST(NULL AS " + TypeMapper::mapTypeForPostgreSQL(type) + ")";
      } else {
        nullExpr = "CAST(NULL AS " + type + ")";
      }

      selectItems.push_back(nullExpr + " AS " + name);
    }
  }

  // Store column schema for this table
  schemaCols[tableName] = columns;

  // Create empty table CTE
  string cteName = cteManager.bumpVersion(tableName);
  string fromClause;

  for (size_t i = 0; i < likeTables.size(); ++i) {
    const string latest = cteManager.getLatestCTE(likeTables[i]);
    if (latest.empty()) {
      continue;
    }

    const string alias = "like_src" + to_string(i);
    if (!fromClause.empty()) {
      fromClause += " CROSS JOIN ";
    }
    fromClause += latest + " " + alias;
    selectItems.push_back(alias + ".*");
  }
  string body = cteName + " AS (SELECT ";
  if (selectItems.empty()) {
    body += "1";
  } else {
    for (size_t i = 0; i < selectItems.size(); ++i) {
      if (i > 0) {
        body += ", ";
      }
      body += selectItems[i];
    }
  }
  if (!fromClause.empty()) {
    body += " FROM " + fromClause;
  }
  body += " WHERE 1=0)";
  cteManager.addCTE({cteName, body});
  cteManager.addTargetRoot(cteName);

  return true;
}

// InsertHandler implementation
InsertHandler::InsertHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool InsertHandler::handle(const string &statement) {
  // Try INSERT INTO t (cols) VALUES (...)
  if (handleInsertWithColumns(statement))
    return true;

  // Try INSERT INTO t VALUES (...)
  if (handleInsertValues(statement))
    return true;

  // Try INSERT INTO t DEFAULT VALUES
  if (handleInsertDefault(statement))
    return true;

  // Try INSERT INTO t SELECT ... or INSERT INTO t (cols) SELECT ...
  if (handleInsertSelect(statement))
    return true;

  return false;
}

bool InsertHandler::handleInsertWithColumns(const string &statement) {
  string tableName, cols, values;

  if (!RE2::FullMatch(statement, insertWithColsPattern, &tableName, &cols, &values))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("INSERT before CREATE on table " + tableName);
  }

  // Parse specified column names
  vector<string> specifiedCols = StringUtils::splitCommaTopLevel(cols);
  for (auto &col : specifiedCols)
    col = StringUtils::trim(col);

  // Get complete column definition for table
  const vector<TableColumn> &allCols = schemaCols[tableName];
  unordered_set<string> seenCols;
  for (const auto &col : specifiedCols) {
    if (col.empty()) {
      return reject("INSERT column list contains an empty column reference on table " +
                    tableName);
    }
    if (!seenCols.insert(col).second) {
      return reject("INSERT column list contains duplicate column " + col +
                    " on table " + tableName);
    }
    if (!containsColumnName(allCols, col)) {
      return reject("INSERT references unknown column " + col + " on table " +
                    tableName);
    }
  }

  // Parse VALUES tuples
  vector<string> rawTuples = splitTuplesTopLevel(values);
  vector<string> tuples;
  tuples.reserve(rawTuples.size());
  for (const auto &tuple : rawTuples) {
    vector<string> vals = StringUtils::splitCommaTopLevel(tuple);
    for (auto &val : vals)
      val = StringUtils::trim(val);
    if (vals.size() != specifiedCols.size()) {
      return reject("INSERT value count does not match column count on table " +
                    tableName);
    }

    // Build complete SELECT, filling missing columns with NULL
    string fullSelect;
    if (allCols.empty()) {
      // No schema info, insert as-is
      fullSelect = tuple;
    } else {
      vector<string> fullValues;
      for (const auto &col : allCols) {
        auto it = find(specifiedCols.begin(), specifiedCols.end(), col.name);
        if (it != specifiedCols.end()) {
          // Found corresponding column, get its value
          int idx = it - specifiedCols.begin();
          if (idx < vals.size()) {
            fullValues.push_back(vals[idx]);
          } else {
            fullValues.push_back("NULL");
          }
        } else {
          // Missing column, fill with NULL
          fullValues.push_back("NULL");
        }
      }
      for (size_t i = 0; i < fullValues.size(); ++i) {
        if (i > 0)
          fullSelect += ", ";
        fullSelect += fullValues[i];
      }
    }
    tuples.push_back(fullSelect);
  }

  // Generate new table version with inserted data
  string next = cteManager.bumpVersion(tableName);
  string body = next + " AS (SELECT * FROM " + prev;
  for (auto &tu : tuples)
    body += " UNION ALL SELECT " + tu;
  body += ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

bool InsertHandler::handleInsertValues(const string &statement) {
  string tableName, values;

  if (!RE2::FullMatch(statement, insertValuesPattern, &tableName, &values))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("INSERT before CREATE on table " + tableName);
  }

  // Parse VALUES tuples
  vector<string> tuples = splitTuplesTopLevel(values);

  string next = cteManager.bumpVersion(tableName);
  string body = next + " AS (SELECT * FROM " + prev;
  for (auto &tu : tuples)
    body += " UNION ALL SELECT " + tu;
  body += ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

bool InsertHandler::handleInsertDefault(const string &statement) {
  string tableName;

  if (!RE2::FullMatch(statement, insertDefaultPattern, &tableName))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("INSERT before CREATE on table " + tableName);
  }

  // Insert row with default values (NULL)
  const vector<TableColumn> &allCols = schemaCols[tableName];
  string nullValues;
  if (allCols.empty()) {
    nullValues = "NULL";
  } else {
    for (size_t i = 0; i < allCols.size(); ++i) {
      if (i > 0)
        nullValues += ", ";
      nullValues += "NULL";
    }
  }

  string next = cteManager.bumpVersion(tableName);
  string body = next + " AS (SELECT * FROM " + prev + " UNION ALL SELECT " +
                nullValues + ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

bool InsertHandler::handleInsertSelect(const string &statement) {
  string tableName, cols, selectStmt;

  if (RE2::FullMatch(statement, insertSelectWithColsPattern, &tableName, &cols, &selectStmt)) {
    // INSERT INTO t (col1, col2) SELECT ...
    return handleInsertSelectWithColumns(tableName, cols, selectStmt);
  } else if (RE2::FullMatch(statement, insertSelectPattern, &tableName, &selectStmt)) {
    // INSERT INTO t SELECT ...
    return handleInsertSelectNoColumns(tableName, selectStmt);
  }

  return false;
}

bool InsertHandler::handleInsertSelectWithColumns(const string &tableName,
                                                 const string &cols,
                                                 const string &selectStmt) {
  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("INSERT before CREATE on table " + tableName);
  }

  // Parse specified column names
  vector<string> specifiedCols = StringUtils::splitCommaTopLevel(cols);
  for (auto &col : specifiedCols)
    col = StringUtils::trim(col);

  // Get complete column definition
  vector<string> allCols = getColumnNames(schemaCols[tableName]);

  string expandedSel;
  if (allCols.empty()) {
    // No schema info, use as-is
    expandedSel = selectStmt;
  } else {
    // Need to expand SELECT to complete column set
    expandedSel = expandSelectForColumns(selectStmt, specifiedCols, allCols);
  }

  expandedSel = rewriter.rewriteFromJoinToSnapshot(expandedSel);
  string next = cteManager.bumpVersion(tableName);
  string body =
      next + " AS (SELECT * FROM " + prev + " UNION ALL " + expandedSel + ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

bool InsertHandler::handleInsertSelectNoColumns(const string &tableName,
                                               const string &selectStmt) {
  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("INSERT before CREATE on table " + tableName);
  }

  string sel = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string next = cteManager.bumpVersion(tableName);
  string body =
      next + " AS (SELECT * FROM " + prev + " UNION ALL " + sel + ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

string InsertHandler::expandSelectForColumns(const string &selectStmt,
                                            const vector<string> &specifiedCols,
                                            const vector<string> &allCols) {
  // Find SELECT expression list (before FROM/WHERE/etc.)
  static const RE2 selectPos(R"((?i)SELECT)");
  re2::StringPiece input(selectStmt);
  if (!RE2::FindAndConsume(&input, selectPos)) {
    return selectStmt;
  }

  size_t exprsStart = selectStmt.length() - input.length();
  while (exprsStart < selectStmt.length() && isspace(selectStmt[exprsStart]))
    exprsStart++;

  // Find end of expression list
  size_t exprsEnd = selectStmt.length();
  static const RE2 fromPattern(R"((?i)\bFROM\b)");
  static const RE2 wherePattern(R"((?i)\bWHERE\b)");
  static const RE2 groupPattern(R"((?i)\bGROUP\b)");
  static const RE2 orderPattern(R"((?i)\bORDER\b)");
  static const RE2 limitPattern(R"((?i)\bLIMIT\b)");
  static const RE2 havingPattern(R"((?i)\bHAVING\b)");

  vector<const RE2*> keywords = {&fromPattern, &wherePattern, &groupPattern, 
                                 &orderPattern, &limitPattern, &havingPattern};
  
  for (const RE2* pattern : keywords) {
    re2::StringPiece kwInput(selectStmt.substr(exprsStart));
    if (RE2::PartialMatch(kwInput, *pattern)) {
      // Find exact position
      re2::StringPiece temp(selectStmt.substr(exprsStart));
      if (RE2::FindAndConsume(&temp, *pattern)) {
        size_t kwPos = selectStmt.length() - temp.length() - exprsStart;
        exprsEnd = min(exprsEnd, exprsStart + kwPos);
      }
    }
  }

  string selectExprs = selectStmt.substr(exprsStart, exprsEnd - exprsStart);
  selectExprs = StringUtils::trim(selectExprs);
  vector<string> selectVals = StringUtils::splitCommaTopLevel(selectExprs);
  for (auto &val : selectVals)
    val = StringUtils::trim(val);

  // Build complete SELECT with NULL for missing columns
  vector<string> fullExprs;
  for (const string &col : allCols) {
    auto it = find(specifiedCols.begin(), specifiedCols.end(), col);
    if (it != specifiedCols.end()) {
      // Found corresponding column
      int idx = it - specifiedCols.begin();
      if (idx < selectVals.size()) {
        fullExprs.push_back(selectVals[idx]);
      } else {
        fullExprs.push_back("NULL");
      }
    } else {
      // Missing column, fill with NULL
      fullExprs.push_back("NULL");
    }
  }

  string expandedSel = "SELECT ";
  for (size_t i = 0; i < fullExprs.size(); ++i) {
    if (i > 0)
      expandedSel += ", ";
    expandedSel += fullExprs[i];
  }

  // Preserve rest of SELECT (FROM, WHERE, etc.)
  if (exprsEnd < selectStmt.length()) {
    string restOfSelect = selectStmt.substr(exprsEnd);
    expandedSel += " " + restOfSelect;
  }

  return expandedSel;
}

// DeleteHandler implementation
DeleteHandler::DeleteHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool DeleteHandler::handle(const string &statement) {
  string tableName, predicate;

  if (!RE2::FullMatch(statement, deletePattern, &tableName, &predicate))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("DELETE before CREATE on table " + tableName);
  }

  string next = cteManager.bumpVersion(tableName);
  // Keep rows where predicate is NOT TRUE (handles NULL and FALSE)
  string body = next + " AS (SELECT * FROM " + prev + " WHERE (" + predicate +
                ") IS NOT TRUE)";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

// UpdateHandler implementation
UpdateHandler::UpdateHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool UpdateHandler::handle(const string &statement) {
  string tableName, aliasName, setClause, whereClause;

  if (RE2::FullMatch(statement, updatePattern1, &tableName, &setClause, &whereClause)) {
    // UPDATE table SET ... WHERE ...
    return handleUpdate(tableName, "", setClause, whereClause);
  } else if (RE2::FullMatch(statement, updatePattern2, &tableName, &setClause)) {
    // UPDATE table SET ... (no WHERE)
    return handleUpdate(tableName, "", setClause, "");
  } else if (RE2::FullMatch(statement, updatePattern3, &tableName, &aliasName, &setClause, &whereClause)) {
    // UPDATE table alias SET ... WHERE ...
    return handleUpdate(tableName, aliasName, setClause, whereClause);
  } else if (RE2::FullMatch(statement, updatePattern4, &tableName, &aliasName, &setClause)) {
    // UPDATE table alias SET ... (no WHERE)
    return handleUpdate(tableName, aliasName, setClause, "");
  }

  return false;
}

bool UpdateHandler::handleUpdate(const string &tableName, const string &aliasName,
                                const string &setClause, const string &whereClause) {
  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    return reject("UPDATE before CREATE on table " + tableName);
  }

  // Parse SET assignments
  vector<string> assignments = StringUtils::splitCommaTopLevel(setClause);
  vector<pair<string, string>> columnValuePairs;

  for (auto &assignment : assignments) {
    string col, expr;
    if (RE2::FullMatch(assignment, assignPattern, &col, &expr)) {
      columnValuePairs.push_back({col, expr});
    }
  }

  // Remove alias prefix from expressions if alias exists
  string predicate = whereClause;
  if (!aliasName.empty()) {
    string aliasPattern = R"(\b)" + RE2::QuoteMeta(aliasName) + R"(\.)";
    RE2::GlobalReplace(&predicate, aliasPattern, "");
    for (auto &pair : columnValuePairs) {
      RE2::GlobalReplace(&pair.second, aliasPattern, "");
    }
  }

  // Build SELECT with CASE expressions for updates
  string next = cteManager.bumpVersion(tableName);
  vector<string> selectCols;
  vector<string> baseCols = getColumnNames(schemaCols[tableName]);

  if (baseCols.empty()) {
    // No schema info, just handle specified columns
    for (auto &pair : columnValuePairs) {
      const string &col = pair.first;
      const string &expr = pair.second;
      if (whereClause.empty()) {
        selectCols.push_back(expr + " AS " + col);
      } else {
        selectCols.push_back("CASE WHEN (" + predicate + ") IS TRUE THEN (" +
                             expr + ") ELSE " + col + " END AS " + col);
      }
    }
  } else {
    // Use schema to ensure all columns are handled
    for (auto &col : baseCols) {
      auto it = find_if(columnValuePairs.begin(), columnValuePairs.end(),
                        [&](auto &pr) { return pr.first == col; });
      if (it == columnValuePairs.end()) {
        // Column not being updated
        selectCols.push_back(col);
      } else {
        // Column being updated
        string expr = it->second;
        if (whereClause.empty()) {
          selectCols.push_back(expr + " AS " + col);
        } else {
          selectCols.push_back("CASE WHEN (" + predicate +
                               ") IS TRUE THEN (" + expr + ") ELSE " + col +
                               " END AS " + col);
        }
      }
    }
  }

  string colsJoined;
  for (size_t i = 0; i < selectCols.size(); ++i) {
    if (i)
      colsJoined += ", ";
    colsJoined += selectCols[i];
  }
  if (colsJoined.empty())
    colsJoined = "*";

  string body = next + " AS (SELECT " + colsJoined + " FROM " + prev + ")";
  cteManager.addCTE({next, body});
  cteManager.addTargetRoot(next);

  return true;
}

// CreateTableAsSelectHandler implementation
CreateTableAsSelectHandler::CreateTableAsSelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                                       const string &sqlDialect,
                                                       map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateTableAsSelectHandler::handle(const string &statement) {
  string tableName, selectStmt;

  if (!RE2::FullMatch(statement, createAsSelectPattern, &tableName, &selectStmt))
    return false;

  selectStmt = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string cteName = cteManager.bumpVersion(tableName);
  string body = cteName + " AS (" + selectStmt + ")";
  cteManager.addCTE({cteName, body});
  cteManager.addTargetRoot(cteName);

  return true;
}

// DropTableHandler implementation
DropTableHandler::DropTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                   const string &sqlDialect,
                                   map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool DropTableHandler::handle(const string &statement) {
  string tableName;
  static const RE2 ifExistsPattern(R"((?i)\bIF\s+EXISTS\b)");

  if (!RE2::FullMatch(statement, dropTablePattern, &tableName))
    return false;

  const string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    if (RE2::PartialMatch(statement, ifExistsPattern)) {
      return true;
    }
    return reject("DROP TABLE before CREATE on table " + tableName);
  }

  // In CTE environment, DROP TABLE resets table to empty
  string cteName = cteManager.bumpVersion(tableName);
  string body = cteName + " AS (SELECT 1 WHERE 1=0)";
  cteManager.addCTE({cteName, body});
  cteManager.addTargetRoot(cteName);

  return true;
}

// CreateViewHandler implementation
CreateViewHandler::CreateViewHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                     const string &sqlDialect,
                                     map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateViewHandler::handle(const string &statement) {
  string viewName, selectStmt;

  if (!RE2::FullMatch(statement, createViewPattern, &viewName, &selectStmt))
    return false;

  selectStmt = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string cteName = cteManager.bumpVersion(viewName);
  string body = cteName + " AS (" + selectStmt + ")";
  cteManager.addCTE({cteName, body});
  cteManager.addTargetRoot(cteName);

  return true;
}

// SelectHandler implementation
SelectHandler::SelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool SelectHandler::handle(const string &statement) {
  // Handle WITH statements
  if (RE2::PartialMatch(statement, withPattern)) {
    emitSelectCTE(statement);
    return true;
  }

  // Handle plain SELECT statements
  if (RE2::PartialMatch(statement, selectPattern)) {
    emitSelectCTE(statement);
    return true;
  }

  return false;
}

void SelectHandler::emitSelectCTE(const string &sqlBody) {
  string body = sqlBody;
  if (!body.empty() && body.back() == ';')
    body.pop_back();
  body = rewriter.rewriteFromJoinToSnapshot(body);
  body = rewriter.fixDuplicateColumnNames(body);
  string root = cteManager.emitSelectCTE(body);
  cteManager.addTargetRoot(root);
}

// IgnoreDDLHandler implementation
IgnoreDDLHandler::IgnoreDDLHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                   const string &sqlDialect,
                                   map<string, vector<TableColumn>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool IgnoreDDLHandler::handle(const string &statement) {
  if (RE2::PartialMatch(statement, ddlPattern)) {
    // Ignore these DDL statements
    return true;
  }
  return false;
}

// SQLConverter implementation
SQLConverter::SQLConverter(const string &sqlDialect)
    : dialect(normalizeDialectName(sqlDialect)) {}

string SQLConverter::processSQLSequence(const string &input, const string &filename,
                                        bool warningOnly) {
  auto cases = processSQLSequenceToCases(input);
  return formatCasesAsText(cases, filename, warningOnly);
}

vector<string> SQLConverter::processSQLSequenceToCases(const string &input,
                                                    bool structureCompareMode) {
  // Create fresh instances for each processing session
  CTEManager cteManager;
  map<string, vector<TableColumn>> schemaCols;

  // Clean input by removing comments
  string cleanedInput = CommentRemover::removeComments(input);

  // Split into individual statements
  auto statements = StatementSplitter::splitStatements(cleanedInput);

  // Process each statement through appropriate handler
  for (const string &stmt : statements) {
    string trimmedStmt = StringUtils::trim(stmt);
    if (trimmedStmt.empty())
      continue;

    CTEManager stmtManager = cteManager;
    map<string, vector<TableColumn>> stmtSchemaCols = schemaCols;
    SQLRewriter stmtRewriter(stmtManager);
    vector<unique_ptr<StatementHandler>> stmtHandlers;
    initializeHandlers(stmtHandlers, stmtManager, stmtRewriter, stmtSchemaCols);

    bool handled = false;
    for (auto &handler : stmtHandlers) {
      if (handler->handle(trimmedStmt)) {
        handled = true;
        break;
      }
    }

    if (!handled) {
      stmtManager.setError("Unrecognized or unsupported statement: " + trimmedStmt);
    }

    if (stmtManager.hasError()) {
      cerr << "[error] " << stmtManager.getErrorMessage()
           << " (skip current statement)\n";
      continue;
    }

    cteManager = std::move(stmtManager);
    schemaCols = std::move(stmtSchemaCols);
  }

  vector<string> cases;
  for (const auto &root : cteManager.getTargetRoots()) {
    string sql_case = generateQueryForTarget(cteManager, root);
    if (!sql_case.empty()) {
      cases.push_back(std::move(sql_case));
    }
  }

  if (structureCompareMode) {
    for (auto &sql_case : cases) {
      sql_case = normalizeSqlForStructureCompare(sql_case);
    }
  }

  return cases;
}

void SQLConverter::initializeHandlers(vector<unique_ptr<StatementHandler>> &handlers,
                                      CTEManager &cteManager, SQLRewriter &rewriter,
                                      map<string, vector<TableColumn>> &schemaCols) {
  // Order matters: more specific handlers should come first
  handlers.push_back(make_unique<CreateTableHandler>(cteManager, rewriter,
                                                     dialect, schemaCols));
  handlers.push_back(
      make_unique<InsertHandler>(cteManager, rewriter, dialect, schemaCols));
  handlers.push_back(
      make_unique<DeleteHandler>(cteManager, rewriter, dialect, schemaCols));
  handlers.push_back(
      make_unique<UpdateHandler>(cteManager, rewriter, dialect, schemaCols));
  handlers.push_back(make_unique<CreateTableAsSelectHandler>(
      cteManager, rewriter, dialect, schemaCols));
  handlers.push_back(make_unique<DropTableHandler>(cteManager, rewriter,
                                                   dialect, schemaCols));
  handlers.push_back(make_unique<CreateViewHandler>(cteManager, rewriter,
                                                    dialect, schemaCols));
  handlers.push_back(
      make_unique<SelectHandler>(cteManager, rewriter, dialect, schemaCols));
  handlers.push_back(make_unique<IgnoreDDLHandler>(cteManager, rewriter,
                                                   dialect, schemaCols));
}

string SQLConverter::generateQueryForTarget(const CTEManager &cteManager,
                                            const string &rootCte) const {
  stringstream result;
  const auto ctes = cteManager.getCTESliceForTarget(rootCte);

  if (ctes.empty()) {
    return "";
  }

  // Generate WITH clause with all CTEs
  result << "WITH\n";
  for (size_t i = 0; i < ctes.size(); ++i) {
    result << "  " << ctes[i]->sql << (i + 1 < ctes.size() ? ",\n" : "\n");
  }
  result << "SELECT * FROM " << rootCte << ";\n";

  return result.str();
}

string SQLConverter::formatCasesAsText(const vector<string> &cases,
                                       const string &filename,
                                       bool warningOnly) const {
  stringstream result;

  if (warningOnly) {
    return "";
  }

  if (!filename.empty()) {
    result << "-- File: " << filename << "\n";
  }

  if (cases.empty()) {
    return "";
  }

  for (size_t i = 0; i < cases.size(); ++i) {
    if (i > 0) {
      result << "\n-- ========================================\n\n";
    }
    result << cases[i];
  }

  return result.str();
}

// Main function
int main_select_only(int argc, char *argv[]) {
  ios::sync_with_stdio(false);
  cin.tie(nullptr);

  // Default configuration
  string dialect = "standard"; ///< SQL dialect for type mapping
  string inputFile = "";       ///< Single file input path
  string inputDir = "";        ///< Directory input path
  bool isStdinMode = true;     ///< Read from standard input by default
  bool warningOnly = false;    ///< Only output warnings, suppress SQL output

  // Parse command line arguments
  for (int i = 1; i < argc; i++) {
    string arg = argv[i];
    if (arg == "--dialect" && i + 1 < argc) {
      dialect = argv[i + 1];
      i++; // Skip next argument
    } else if (arg.substr(0, 10) == "--dialect=") {
      dialect = arg.substr(10);
    } else if (arg == "-i" && i + 1 < argc) {
      inputFile = argv[i + 1];
      isStdinMode = false;
      i++; // Skip next argument
    } else if (arg == "-d" && i + 1 < argc) {
      inputDir = argv[i + 1];
      isStdinMode = false;
      i++; // Skip next argument
    } else if (arg == "-w") {
      warningOnly = true;
    }
  }

  try {
    // Create converter with specified dialect
    SQLConverter converter(dialect);

    if (isStdinMode) {
      // Process input from standard input
      string input((istreambuf_iterator<char>(cin)), istreambuf_iterator<char>());
      string result = converter.processSQLSequence(input, "", warningOnly);
      if (!result.empty())
        cout << result;
    } else if (!inputFile.empty()) {
      // Process single file
      ifstream file(inputFile);
      if (!file.is_open()) {
        cerr << "Error: Cannot open file " << inputFile << "\n";
        return 1;
      }
      string input((istreambuf_iterator<char>(file)),
                   istreambuf_iterator<char>());
      file.close();
      string result = converter.processSQLSequence(input, inputFile, warningOnly);
      if (!result.empty())
        cout << result;
    } else if (!inputDir.empty()) {
      // Process all files in directory
      try {
        vector<path> allFiles;
        for (const auto &entry : directory_iterator(inputDir)) {
          if (entry.is_regular_file()) {
            allFiles.push_back(entry.path());
          }
        }

        // Sort files by name for consistent ordering
        sort(allFiles.begin(), allFiles.end());

        bool firstOutput = true;
        for (size_t i = 0; i < allFiles.size(); ++i) {
          ifstream file(allFiles[i]);
          if (!file.is_open()) {
            cerr << "Warning: Cannot open file " << allFiles[i] << "\n";
            continue;
          }
          string input((istreambuf_iterator<char>(file)),
                       istreambuf_iterator<char>());
          file.close();

          string result = converter.processSQLSequence(
              input, allFiles[i].filename().string(), warningOnly);
          if (!result.empty()) {
            if (!firstOutput) {
              cout << "\n-- ========================================\n\n";
            }
            cout << result;
            firstOutput = false;
          }
        }

        if (allFiles.empty()) {
          cerr << "No files found in directory " << inputDir << "\n";
          return 1;
        }
      } catch (const filesystem_error &e) {
        cerr << "Error accessing directory " << inputDir << ": " << e.what()
             << "\n";
        return 1;
      }
    } else {
      // Show usage information
      cerr << "Usage: " << argv[0] << " [OPTIONS]\n";
      cerr << "  --dialect DIALECT  : Specify dialect (standard, mysql, postgresql)\n";
      cerr << "  -i FILE           : Process single file\n";
      cerr << "  -d DIRECTORY      : Process all files in directory\n";
      cerr << "  -w                : Only output warnings, suppress SQL output\n";
      cerr << "  (no args)         : Read from stdin\n";
      return 1;
    }
  } catch (const exception &e) {
    cerr << "Error: " << e.what() << "\n";
    return 1;
  }

  return 0;
}
