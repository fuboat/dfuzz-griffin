/**
 * @file select_only_convert.hh
 * @brief SQL-to-SQL converter that transforms sequences of SQL statements into
 * CTE-based queries
 *
 * This program converts a sequence of SQL DDL/DML statements (CREATE, INSERT,
 * UPDATE, DELETE, etc.) into a single SQL query using Common Table Expressions
 * (CTEs). It supports multiple SQL dialects and can process input from stdin,
 * files, or directories.
 */

#ifndef SELECT_ONLY_CONVERT_HH
#define SELECT_ONLY_CONVERT_HH

#include <bits/stdc++.h>
#include <filesystem>
#include <fstream>
#include <re2/re2.h>

using namespace std;
using namespace filesystem;

// Forward declarations
class SQLConverter;
class StatementHandler;
class TypeMapper;
class CTEManager;

/**
 * @brief Utility class for string manipulation operations
 */
class StringUtils {
public:
  /**
   * @brief Removes leading and trailing whitespace from a string
   * @param s Input string to trim
   * @return Trimmed string
   */
  static inline string trim(string s) {
    auto notSpace = [](int ch) { return !isspace(ch); };
    s.erase(s.begin(), find_if(s.begin(), s.end(), notSpace));
    s.erase(find_if(s.rbegin(), s.rend(), notSpace).base(), s.end());
    return s;
  }

  /**
   * @brief Splits a string by top-level commas (ignoring commas inside
   * quotes/parentheses)
   * @param s Input string to split
   * @return Vector of comma-separated parts
   */
  static vector<string> splitCommaTopLevel(const string &s);
};

/**
 * @brief Handles SQL comment removal while preserving string literals
 */
class CommentRemover {
public:
  /**
   * @brief Removes SQL comments (-- and |* *|) while correctly handling string
   * literals
   * @param sql Input SQL string
   * @return SQL string with comments removed
   */
  static string removeComments(const string &sql);
};

/**
 * @brief Handles splitting SQL into individual statements
 */
class StatementSplitter {
public:
  /**
   * @brief Splits SQL text into individual statements by semicolon (ignoring
   * semicolons in quotes/parentheses)
   * @param sql Input SQL text
   * @return Vector of individual SQL statements
   */
  static vector<string> splitStatements(const string &sql);
};

/**
 * @brief Manages database type mapping for different SQL dialects
 */
class TypeMapper {
public:
  /**
   * @brief Maps data types to MySQL-compatible types for CAST operations
   * @param type Original data type
   * @return MySQL-compatible type
   */
  static string mapTypeForMySQL(const string &type);

  /**
   * @brief Builds a stable MySQL expression for an empty value of the given type
   * @param type Original data type
   * @return SQL expression that type-checks in MySQL
   */
  static string buildNullExpressionForMySQL(const string &type);

  /**
   * @brief Maps data types to PostgreSQL-compatible types for CAST operations
   * @param type Original data type
   * @return PostgreSQL-compatible type
   */
  static string mapTypeForPostgreSQL(const string &type);

private:
  /**
   * @brief Extracts base data type from column definition, removing constraints
   * @param fullType Full column type definition including constraints
   * @return Base data type without constraints
   */
  static string extractBaseType(const string &fullType);
};

/**
 * @brief Represents the state of a table (name and version)
 */
struct TableState {
  string name;
  int ver = -1;
};

/**
 * @brief Represents one table column known to the converter
 */
struct TableColumn {
  string name;
  optional<string> type;
};

/**
 * @brief Represents a Common Table Expression
 */
struct CTE {
  string name;
  string sql;
  vector<string> deps;
};

/**
 * @brief Manages Common Table Expressions and table versioning
 */
class CTEManager {
private:
  map<string, TableState> tableStates; ///< Track table states and versions
  vector<CTE> ctes;                    ///< List of generated CTEs
  unordered_map<string, size_t> cteIndexByName; ///< Index of generated CTEs
  vector<string> targetRoots;          ///< Root CTE for each emitted testcase
  int queryIndex;                      ///< Counter for query numbering
  string lastSelectCTE;                ///< Name of last SELECT CTE generated
  bool has_error = false;              ///< Fatal conversion error flag
  string error_message;                ///< First fatal conversion error

  vector<string> inferDependencies(const string &sql) const;

public:
  /**
   * @brief Constructor initializes the CTE manager
   */
  CTEManager();

  /**
   * @brief Resets the CTE manager to initial state
   */
  void reset();

  /**
   * @brief Gets the latest CTE name for a given table
   * @param tableName Name of the table
   * @return Latest CTE name or empty string if table doesn't exist
   */
  string getLatestCTE(const string &tableName);

  /**
   * @brief Increments version for a table and returns new CTE name
   * @param tableName Name of the table
   * @return New CTE name with incremented version
   */
  string bumpVersion(const string &tableName);

  /**
   * @brief Adds a new CTE to the collection
   * @param cte CTE to add
   */
  void addCTE(const CTE &cte);

  /**
   * @brief Generates a SELECT CTE with automatic naming
   * @param sqlBody SQL body for the SELECT statement
   * @return Generated CTE name
   */
  string emitSelectCTE(const string &sqlBody);

  /**
   * @brief Marks a CTE as the root of an output testcase
   * @param cteName Root CTE name
   */
  void addTargetRoot(const string &cteName);

  /**
   * @brief Gets all CTEs
   * @return Vector of all CTEs
   */
  const vector<CTE> &getCTEs() const;

  /**
   * @brief Gets all testcase root CTEs
   * @return Vector of root CTE names
   */
  const vector<string> &getTargetRoots() const;

  /**
   * @brief Gets the last SELECT CTE name
   * @return Name of last SELECT CTE
   */
  const string &getLastSelectCTE() const;

  /**
   * @brief Gets all table states for final query generation
   * @return Map of table states
   */
  const map<string, TableState> &getTableStates() const;

  /**
   * @brief Returns whether a named CTE exists
   * @param cteName CTE name
   * @return true if the CTE exists
   */
  bool hasCTE(const string &cteName) const;

  /**
   * @brief Records a fatal conversion error. First error wins.
   * @param message Error message
   */
  void setError(const string &message);

  /**
   * @brief Returns whether conversion has failed fatally
   */
  bool hasError() const;

  /**
   * @brief Returns the first fatal conversion error message
   */
  const string &getErrorMessage() const;

  /**
   * @brief Returns the ordered dependency slice needed for a target root
   * @param rootCte Root CTE name
   * @return Ordered list of CTE pointers required to build the testcase
   */
  vector<const CTE *> getCTESliceForTarget(const string &rootCte) const;
};

/**
 * @brief Handles rewriting of SQL fragments for CTE compatibility
 */
class SQLRewriter {
private:
  CTEManager &cteManager;
  static const RE2 fromJoinPattern;

public:
  /**
   * @brief Constructor takes reference to CTE manager
   * @param manager CTE manager reference
   */
  SQLRewriter(CTEManager &manager);

  /**
   * @brief Rewrites FROM/JOIN clauses to use latest table snapshots
   * @param sql SQL fragment to rewrite
   * @return Rewritten SQL with snapshot table names
   */
  string rewriteFromJoinToSnapshot(string sql);

  /**
   * @brief Fixes duplicate column names in SELECT statements by adding aliases
   * @param selectBody SELECT statement body
   * @return Modified SELECT statement with unique column names
   */
  string fixDuplicateColumnNames(const string &selectBody);
};

/**
 * @brief Base class for handling different types of SQL statements
 */
class StatementHandler {
protected:
  CTEManager &cteManager;
  SQLRewriter &rewriter;
  const string &dialect;
  map<string, vector<TableColumn>>
      &schemaCols; ///< Column definitions for each table

  bool reject(const string &message) {
    cteManager.setError(message);
    return true;
  }

public:
  /**
   * @brief Constructor for statement handler
   * @param manager CTE manager reference
   * @param sqlRewriter SQL rewriter reference
   * @param sqlDialect SQL dialect string
   * @param schemas Reference to schema column map
   */
  StatementHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                   const string &sqlDialect,
                   map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Virtual destructor
   */
  virtual ~StatementHandler() = default;

  /**
   * @brief Attempts to handle a SQL statement
   * @param statement SQL statement to handle
   * @return true if statement was handled, false otherwise
   */
  virtual bool handle(const string &statement) = 0;
};

/**
 * @brief Handles CREATE TABLE statements
 */
class CreateTableHandler : public StatementHandler {
private:
  static const RE2 createTablePattern;
  static const RE2 columnPattern;
  
  /**
   * @brief Helper function to parse a single column definition
   * @param def The column definition string
   * @param name Output for the column name
   * @param type Output for the column type
   * @return true if parsing was successful, false otherwise
   */
  bool parseColumnDefinition(const string &def, string &name, string &type);

public:
  /**
   * @brief Constructor
   */
  CreateTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                     const string &sqlDialect,
                     map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles CREATE TABLE statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Handles INSERT statements
 */
class InsertHandler : public StatementHandler {
private:
  static const RE2 insertWithColsPattern;
  static const RE2 insertValuesPattern;
  static const RE2 insertDefaultPattern;
  static const RE2 insertSelectWithColsPattern;
  static const RE2 insertSelectPattern;
  static const RE2 tuplePattern;

public:
  /**
   * @brief Constructor
   */
  InsertHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                const string &sqlDialect, map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles various forms of INSERT statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;

private:
  /**
   * @brief Handles INSERT INTO table (columns) VALUES (...) statements
   */
  bool handleInsertWithColumns(const string &statement);

  /**
   * @brief Handles INSERT INTO table VALUES (...) statements
   */
  bool handleInsertValues(const string &statement);

  /**
   * @brief Handles INSERT INTO table DEFAULT VALUES statements
   */
  bool handleInsertDefault(const string &statement);

  /**
   * @brief Handles INSERT INTO table SELECT ... statements (with optional
   * column specification)
   */
  bool handleInsertSelect(const string &statement);

  /**
   * @brief Handles INSERT INTO table (columns) SELECT ... statements
   */
  bool handleInsertSelectWithColumns(const string &tableName,
                                     const string &cols,
                                     const string &selectStmt);

  /**
   * @brief Handles INSERT INTO table SELECT ... statements (no column
   * specification)
   */
  bool handleInsertSelectNoColumns(const string &tableName,
                                   const string &selectStmt);

  /**
   * @brief Expands SELECT statement to match complete column set
   */
  string expandSelectForColumns(const string &selectStmt,
                                const vector<string> &specifiedCols,
                                const vector<string> &allCols);
};

/**
 * @brief Handles DELETE statements
 */
class DeleteHandler : public StatementHandler {
private:
  static const RE2 deletePattern;

public:
  /**
   * @brief Constructor
   */
  DeleteHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                const string &sqlDialect, map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles DELETE FROM table WHERE predicate statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Handles UPDATE statements
 */
class UpdateHandler : public StatementHandler {
private:
  static const RE2 updatePattern1;
  static const RE2 updatePattern2;
  static const RE2 updatePattern3;
  static const RE2 updatePattern4;
  static const RE2 assignPattern;

public:
  /**
   * @brief Constructor
   */
  UpdateHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                const string &sqlDialect, map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles UPDATE statements with optional WHERE clause and table alias
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;

private:
  /**
   * @brief Handles UPDATE statement with all variants
   * @param tableName Name of table to update
   * @param aliasName Optional table alias
   * @param setClause SET clause with assignments
   * @param whereClause Optional WHERE predicate
   * @return true if handled successfully
   */
  bool handleUpdate(const string &tableName, const string &aliasName,
                    const string &setClause, const string &whereClause);
};

/**
 * @brief Handles CREATE TABLE AS SELECT statements
 */
class CreateTableAsSelectHandler : public StatementHandler {
private:
  static const RE2 createAsSelectPattern;

public:
  /**
   * @brief Constructor
   */
  CreateTableAsSelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                             const string &sqlDialect,
                             map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles CREATE [TEMPORARY] TABLE [IF NOT EXISTS] AS SELECT
   * statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Handles DROP TABLE statements
 */
class DropTableHandler : public StatementHandler {
private:
  static const RE2 dropTablePattern;

public:
  /**
   * @brief Constructor
   */
  DropTableHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                   const string &sqlDialect,
                   map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles DROP TABLE [IF EXISTS] statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Handles CREATE VIEW statements
 */
class CreateViewHandler : public StatementHandler {
private:
  static const RE2 createViewPattern;

public:
  /**
   * @brief Constructor
   */
  CreateViewHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                    const string &sqlDialect,
                    map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles CREATE [OR REPLACE] [TEMPORARY] VIEW statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Handles WITH statements and plain SELECT statements
 */
class SelectHandler : public StatementHandler {
private:
  static const RE2 withPattern;
  static const RE2 selectPattern;

public:
  /**
   * @brief Constructor
   */
  SelectHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                const string &sqlDialect, map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles WITH and SELECT statements
   * @param statement SQL statement
   * @return true if handled successfully
   */
  bool handle(const string &statement) override;

private:
  /**
   * @brief Emits a SELECT CTE with snapshot rewriting and duplicate column fix
   * @param sqlBody SQL body for the SELECT statement
   */
  void emitSelectCTE(const string &sqlBody);
};

/**
 * @brief Handles DDL statements that should be ignored
 */
class IgnoreDDLHandler : public StatementHandler {
private:
  static const RE2 ddlPattern;

public:
  /**
   * @brief Constructor
   */
  IgnoreDDLHandler(CTEManager &manager, SQLRewriter &sqlRewriter,
                   const string &sqlDialect,
                   map<string, vector<TableColumn>> &schemas);

  /**
   * @brief Handles DDL statements that should be ignored (CREATE INDEX, ALTER
   * TABLE, etc.)
   * @param statement SQL statement
   * @return true if handled (ignored) successfully
   */
  bool handle(const string &statement) override;
};

/**
 * @brief Main SQL converter class that orchestrates the conversion process
 */
class SQLConverter {
private:
  string dialect; ///< SQL dialect for type mapping

public:
  /**
   * @brief Constructor initializes the converter with specified dialect
   * @param sqlDialect SQL dialect (e.g., "mysql", "postgresql", "standard")
   */
  SQLConverter(const string &sqlDialect);

  /**
   * @brief Processes a sequence of SQL statements and returns one testcase per
   * handled statement root
   * @param input Raw SQL input containing multiple statements
   * @return Vector of complete single-select SQL testcases
   */
  vector<string> processSQLSequenceToCases(const string &input,
                                           bool structureCompareMode = false);

  /**
   * @brief Processes a sequence of SQL statements and converts to CTE-based
   * queries rendered as readable text
   * @param input Raw SQL input containing multiple statements
   * @param filename Optional filename for output comments
   * @param warningOnly If true, only output warnings (no SQL)
   * @return Converted SQL queries using CTEs
   */
  string processSQLSequence(const string &input, const string &filename = "",
                            bool warningOnly = false);

private:
  /**
   * @brief Initializes statement handlers in processing order
   * @param handlers Vector to store handlers
   * @param cteManager CTE manager instance
   * @param rewriter SQL rewriter instance
   * @param schemaCols Schema columns map
   */
  void initializeHandlers(vector<unique_ptr<StatementHandler>> &handlers,
                          CTEManager &cteManager, SQLRewriter &rewriter,
                          map<string, vector<TableColumn>> &schemaCols);

  /**
   * @brief Generates a single testcase from a target root
   * @param cteManager CTE manager with accumulated CTEs
   * @param rootCte Root CTE name for the testcase
   * @return Final SQL query string
   */
  string generateQueryForTarget(const CTEManager &cteManager,
                                const string &rootCte) const;

  /**
   * @brief Formats generated testcases for CLI-style text output
   * @param cases Generated SQL testcases
   * @param filename Optional filename for comment
   * @param warningOnly If true, return empty string (warnings already output)
   * @return Human-readable SQL text output
   */
  string formatCasesAsText(const vector<string> &cases, const string &filename,
                           bool warningOnly) const;
};

#endif // SELECT_ONLY_CONVERT_HH
