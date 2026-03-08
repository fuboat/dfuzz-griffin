/**
 * @file select_only_convert.cpp
 * @brief Implementation of SQL-to-SQL converter
 */

#include "select_only_convert.hh"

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

} // namespace

// Static member initializations
const RE2 SQLRewriter::fromJoinPattern(R"((?i)(\bFROM|\bJOIN)\s+([A-Za-z_][A-Za-z0-9_]*)(\b))");

const RE2 CreateTableHandler::createTablePattern(
    R"((?i)^CREATE\s+(?:TEMPORARY\s+)?TABLE\s+(?:IF\s+NOT\s+EXISTS\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*\(([\s\S]*)\)\s*$)");
const RE2 CreateTableHandler::columnPattern(
    R"((?i)^\s*([A-Za-z_][A-Za-z0-9_]*)\s+([A-Za-z_][A-Za-z0-9_]*)(?:\s+([A-Za-z_][A-Za-z0-9_]*))?(?:\s+([A-Za-z_][A-Za-z0-9_]*))?\s*)");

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
  if (upperType == "DATE" || upperType == "DATETIME" || upperType == "TIME" ||
      upperType == "TIMESTAMP") {
    return upperType;
  }

  // Binary types
  if (upperType == "BINARY" || upperType == "VARBINARY" || upperType == "BLOB") {
    return "BINARY";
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
  queryIndex = 0;
  lastSelectCTE.clear();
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
  ctes.push_back(cte); 
}

void CTEManager::emitSelectCTE(const string &sqlBody) {
  string body = sqlBody;
  if (!body.empty() && body.back() == ';')
    body.pop_back();
  string queryName = "Q" + to_string(++queryIndex);
  ctes.push_back({queryName, queryName + " AS (" + body + ")"});
  lastSelectCTE = queryName;
}

const vector<CTE> &CTEManager::getCTEs() const { 
  return ctes; 
}

const string &CTEManager::getLastSelectCTE() const { 
  return lastSelectCTE; 
}

const map<string, TableState> &CTEManager::getTableStates() const { 
  return tableStates; 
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
    if (snapshot.empty())
      snapshot = string(tableName);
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
                                   map<string, vector<string>> &schemas)
    : cteManager(manager), rewriter(sqlRewriter), dialect(sqlDialect),
      schemaCols(schemas) {}

// CreateTableHandler implementation
CreateTableHandler::CreateTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                       const string &sqlDialect,
                                       map<string, vector<string>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateTableHandler::parseColumnDefinition(const string &def, string &name, string &type) {
  // Simple but effective parsing: find first word as name, second word as base type
  istringstream iss(StringUtils::trim(def));
  vector<string> parts;
  string part;
  
  while (iss >> part) {
    parts.push_back(part);
  }
  
  if (parts.size() < 2) {
    return false;
  }
  
  name = parts[0];
  
  // Start with base type
  type = parts[1];
  
  // Add size/precision if present (e.g., VARCHAR(50))
  if (parts.size() > 2 && parts[2].find('(') != string::npos) {
    type += " " + parts[2];
    // Look for closing parenthesis and any additional parts
    for (size_t i = 3; i < parts.size(); ++i) {
      if (parts[i].find(')') != string::npos) {
        type += " " + parts[i];
        break;
      }
      type += " " + parts[i];
    }
  } else {
    // Add additional type modifiers (e.g., UNSIGNED, ZEROFILL)
    for (size_t i = 2; i < parts.size(); ++i) {
      string upperPart = parts[i];
      transform(upperPart.begin(), upperPart.end(), upperPart.begin(), ::toupper);
      
      // Stop at first constraint keyword
      if (upperPart == "PRIMARY" || upperPart == "KEY" || upperPart == "UNIQUE" ||
          upperPart == "NOT" || upperPart == "NULL" || upperPart == "DEFAULT" ||
          upperPart == "AUTO_INCREMENT" || upperPart == "IDENTITY" ||
          upperPart == "GENERATED" || upperPart == "ALWAYS" || upperPart == "STORED" ||
          upperPart == "VIRTUAL" || upperPart == "CHECK" || upperPart == "REFERENCES" ||
          upperPart == "FOREIGN" || upperPart == "CONSTRAINT" || upperPart == "INDEX" ||
          upperPart == "COLLATE" || upperPart == "ASC" || upperPart == "DESC") {
        break;
      }
      
      type += " " + parts[i];
    }
  }
  
  return true;
}

bool CreateTableHandler::handle(const string &statement) {
  string tableName, columnDefs;
  
  if (!RE2::FullMatch(statement, createTablePattern, &tableName, &columnDefs))
    return false;

  vector<string> defs = StringUtils::splitCommaTopLevel(columnDefs);
  vector<string> castItems, colNames;

  // Parse each column definition
  for (auto &def : defs) {
    string name = "c", type = "TEXT";
    
    // Improved column parsing that separates name, type, and constraints
    if (parseColumnDefinition(def, name, type)) {
      colNames.push_back(name);
      
      // Adjust data type based on dialect
      string finalType = type;
      if (dialect == "mysql") {
        finalType = TypeMapper::mapTypeForMySQL(type);
      } else if (dialect == "postgresql") {
        finalType = TypeMapper::mapTypeForPostgreSQL(type);
      }
      
      castItems.push_back("CAST(NULL AS " + finalType + ") " + name);
    } else {
      // Fallback: simple whitespace splitting
      istringstream iss(StringUtils::trim(def));
      vector<string> parts;
      string part;
      while (iss >> part) {
        parts.push_back(part);
      }
      if (parts.size() >= 2) {
        name = parts[0];
        type = parts[1];
        for (size_t i = 2; i < parts.size() && i < 4; ++i) {
          type += " " + parts[i];
        }
        
        colNames.push_back(name);
        
        // Adjust data type based on dialect
        string finalType = type;
        if (dialect == "mysql") {
          finalType = TypeMapper::mapTypeForMySQL(type);
        } else if (dialect == "postgresql") {
          finalType = TypeMapper::mapTypeForPostgreSQL(type);
        }
        
        castItems.push_back("CAST(NULL AS " + finalType + ") " + name);
      }
    }
  }

  // Store column schema for this table
  schemaCols[tableName] = colNames;

  // Create empty table CTE
  string cteName = cteManager.bumpVersion(tableName);
  string colsCast;
  for (size_t i = 0; i < castItems.size(); ++i) {
    if (i)
      colsCast += ", ";
    colsCast += castItems[i];
  }
  if (colsCast.empty())
    colsCast = "1";

  string body = cteName + " AS (SELECT " + colsCast + " WHERE 1=0)";
  cteManager.addCTE({cteName, body});

  return true;
}

// InsertHandler implementation
InsertHandler::InsertHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<string>> &schemas)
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
    cerr << "[warn] INSERT before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  // Parse specified column names
  vector<string> specifiedCols = StringUtils::splitCommaTopLevel(cols);
  for (auto &col : specifiedCols)
    col = StringUtils::trim(col);

  // Get complete column definition for table
  vector<string> allCols = schemaCols[tableName];

  // Parse VALUES tuples
  vector<string> tuples;
  re2::StringPiece input(values);
  string tuple;
  while (RE2::FindAndConsume(&input, tuplePattern, &tuple)) {
    vector<string> vals = StringUtils::splitCommaTopLevel(tuple);
    for (auto &val : vals)
      val = StringUtils::trim(val);

    // Build complete SELECT, filling missing columns with NULL
    string fullSelect;
    if (allCols.empty()) {
      // No schema info, insert as-is
      fullSelect = tuple;
    } else {
      vector<string> fullValues;
      for (const string &col : allCols) {
        auto it = find(specifiedCols.begin(), specifiedCols.end(), col);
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

  return true;
}

bool InsertHandler::handleInsertValues(const string &statement) {
  string tableName, values;

  if (!RE2::FullMatch(statement, insertValuesPattern, &tableName, &values))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    cerr << "[warn] INSERT before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  // Parse VALUES tuples
  vector<string> tuples;
  re2::StringPiece input(values);
  string tuple;
  while (RE2::FindAndConsume(&input, tuplePattern, &tuple)) {
    tuples.push_back(StringUtils::trim(tuple));
  }

  string next = cteManager.bumpVersion(tableName);
  string body = next + " AS (SELECT * FROM " + prev;
  for (auto &tu : tuples)
    body += " UNION ALL SELECT " + tu;
  body += ")";
  cteManager.addCTE({next, body});

  return true;
}

bool InsertHandler::handleInsertDefault(const string &statement) {
  string tableName;

  if (!RE2::FullMatch(statement, insertDefaultPattern, &tableName))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    cerr << "[warn] INSERT before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  // Insert row with default values (NULL)
  vector<string> allCols = schemaCols[tableName];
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
    cerr << "[warn] INSERT before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  // Parse specified column names
  vector<string> specifiedCols = StringUtils::splitCommaTopLevel(cols);
  for (auto &col : specifiedCols)
    col = StringUtils::trim(col);

  // Get complete column definition
  vector<string> allCols = schemaCols[tableName];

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

  return true;
}

bool InsertHandler::handleInsertSelectNoColumns(const string &tableName,
                                               const string &selectStmt) {
  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    cerr << "[warn] INSERT before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  string sel = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string next = cteManager.bumpVersion(tableName);
  string body =
      next + " AS (SELECT * FROM " + prev + " UNION ALL " + sel + ")";
  cteManager.addCTE({next, body});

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
                            const string &sqlDialect, map<string, vector<string>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool DeleteHandler::handle(const string &statement) {
  string tableName, predicate;

  if (!RE2::FullMatch(statement, deletePattern, &tableName, &predicate))
    return false;

  string prev = cteManager.getLatestCTE(tableName);
  if (prev.empty()) {
    cerr << "[warn] DELETE before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
  }

  string next = cteManager.bumpVersion(tableName);
  // Keep rows where predicate is NOT TRUE (handles NULL and FALSE)
  string body = next + " AS (SELECT * FROM " + prev + " WHERE (" + predicate +
                ") IS NOT TRUE)";
  cteManager.addCTE({next, body});

  return true;
}

// UpdateHandler implementation
UpdateHandler::UpdateHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<string>> &schemas)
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
    cerr << "[warn] UPDATE before CREATE on table " << tableName << "\n";
    prev = cteManager.bumpVersion(tableName);
    cteManager.addCTE({prev, prev + " AS (SELECT 1 WHERE 1=0)"});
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
  vector<string> baseCols = schemaCols[tableName];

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

  return true;
}

// CreateTableAsSelectHandler implementation
CreateTableAsSelectHandler::CreateTableAsSelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                                       const string &sqlDialect,
                                                       map<string, vector<string>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateTableAsSelectHandler::handle(const string &statement) {
  string tableName, selectStmt;

  if (!RE2::FullMatch(statement, createAsSelectPattern, &tableName, &selectStmt))
    return false;

  selectStmt = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string cteName = cteManager.bumpVersion(tableName);
  string body = cteName + " AS (" + selectStmt + ")";
  cteManager.addCTE({cteName, body});

  return true;
}

// DropTableHandler implementation
DropTableHandler::DropTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                   const string &sqlDialect,
                                   map<string, vector<string>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool DropTableHandler::handle(const string &statement) {
  string tableName;

  if (!RE2::FullMatch(statement, dropTablePattern, &tableName))
    return false;

  // In CTE environment, DROP TABLE resets table to empty
  string cteName = cteManager.bumpVersion(tableName);
  string body = cteName + " AS (SELECT 1 WHERE 1=0)";
  cteManager.addCTE({cteName, body});

  return true;
}

// CreateViewHandler implementation
CreateViewHandler::CreateViewHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                     const string &sqlDialect,
                                     map<string, vector<string>> &schemas)
    : StatementHandler(manager, sqlRewriter, sqlDialect, schemas) {}

bool CreateViewHandler::handle(const string &statement) {
  string viewName, selectStmt;

  if (!RE2::FullMatch(statement, createViewPattern, &viewName, &selectStmt))
    return false;

  selectStmt = rewriter.rewriteFromJoinToSnapshot(selectStmt);
  string cteName = cteManager.bumpVersion(viewName);
  string body = cteName + " AS (" + selectStmt + ")";
  cteManager.addCTE({cteName, body});

  return true;
}

// SelectHandler implementation
SelectHandler::SelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                            const string &sqlDialect, map<string, vector<string>> &schemas)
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
  cteManager.emitSelectCTE(body);
}

// IgnoreDDLHandler implementation
IgnoreDDLHandler::IgnoreDDLHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                                   const string &sqlDialect,
                                   map<string, vector<string>> &schemas)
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
  // Create fresh instances for each processing session
  CTEManager cteManager;
  SQLRewriter rewriter(cteManager);
  map<string, vector<string>> schemaCols;

  // Initialize handlers
  vector<unique_ptr<StatementHandler>> handlers;
  initializeHandlers(handlers, cteManager, rewriter, schemaCols);

  // Clean input by removing comments
  string cleanedInput = CommentRemover::removeComments(input);

  // Split into individual statements
  auto statements = StatementSplitter::splitStatements(cleanedInput);

  // Process each statement through appropriate handler
  for (const string &stmt : statements) {
    string trimmedStmt = StringUtils::trim(stmt);
    if (trimmedStmt.empty())
      continue;

    bool handled = false;
    for (auto &handler : handlers) {
      if (handler->handle(trimmedStmt)) {
        handled = true;
        break;
      }
    }

    if (!handled) {
      cerr << "[warn] Unrecognized or unsupported statement: " << trimmedStmt
           << "\n";
    }
  }

  return generateFinalQuery(cteManager, filename, warningOnly);
}

void SQLConverter::initializeHandlers(vector<unique_ptr<StatementHandler>> &handlers,
                                      CTEManager &cteManager, SQLRewriter &rewriter,
                                      map<string, vector<string>> &schemaCols) {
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

string SQLConverter::generateFinalQuery(const CTEManager &cteManager,
                                        const string &filename, bool warningOnly) {
  stringstream result;

  // If only outputting warnings, return empty (warnings already sent to cerr)
  if (warningOnly) {
    return "";
  }

  // Add filename comment if provided
  if (!filename.empty()) {
    result << "-- File: " << filename << "\n";
  }

  const auto &ctes = cteManager.getCTEs();
  if (ctes.empty()) {
    result << "SELECT 1;\n";
    return result.str();
  }

  // Generate WITH clause with all CTEs
  result << "WITH\n";
  for (size_t i = 0; i < ctes.size(); ++i) {
    result << "  " << ctes[i].sql << (i + 1 < ctes.size() ? ",\n" : "\n");
  }

  // Add final SELECT statement
  const string &lastSelectCTE = cteManager.getLastSelectCTE();
  if (!lastSelectCTE.empty()) {
    result << "SELECT * FROM " << lastSelectCTE << ";\n";
  } else {
    // Find any available table to select from
    string pickTable;
    for (auto &kv : cteManager.getTableStates()) {
      if (kv.second.ver >= 0) {
        pickTable = kv.first + "_" + to_string(kv.second.ver);
        break;
      }
    }
    if (pickTable.empty()) {
      result << "SELECT 1;\n";
    } else {
      result << "SELECT * FROM " << pickTable << ";\n";
    }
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
