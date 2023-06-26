#include "../include/ast.h"
#include "../include/statement_type.h"

const std::set<int>
dataDefinitionTypes =
  {
   kAlterDatabaseStmt
,kAlterEventStmt
,kAlterFunctionStmt
,kAlterInstanceStmt
,kAlterLogfileStmt
,kAlterProcedureStmt
,kAlterServerStmt
,kAlterTableStmt
,kAlterTablespaceStmt
,kAlterViewStmt
,kCreate
,kCreateSrsStmt
,kCreateTableStmt
,kCreateIndexStmt
,kDropDatabaseStmt
,kDropEventStmt
,kDropFunctionStmt
,kDropIndexStmt
,kDropLogfileStmt
,kDropProcedureStmt
,kDropServerStmt
,kDropSrsStmt
,kDropTableStmt
,kDropTablespaceStmt
,kDropTriggerStmt
,kDropViewStmt
,kRename
,kTruncateStmt
};


const std::set<int>
dataManipulationTypes =
  {
   kCallStmt
,kDeleteStmt
,kDoStmt
,kHandlerStmt
,kImportStmt
,kInsertStmt
,kLoadStmt
,kReplaceStmt
,kSelectStmt
   ,kUpdateStmt
  };

const std::set<int>
implicitCommitTypes =
  {
   kAlterDatabaseStmt
,kAlterEventStmt
,kAlterFunctionStmt
,kAlterInstanceStmt
,kAlterLogfileStmt
,kAlterProcedureStmt
,kAlterServerStmt
,kAlterTableStmt
,kAlterTablespaceStmt
,kAlterViewStmt
,kCreate
,kCreateSrsStmt
,kCreateIndexStmt
,kDropDatabaseStmt
,kDropEventStmt
,kDropFunctionStmt
,kDropIndexStmt
,kDropLogfileStmt
,kDropProcedureStmt
,kDropServerStmt
,kDropSrsStmt
,kDropTableStmt
,kDropTablespaceStmt
,kDropTriggerStmt
,kDropViewStmt
,kRename
,kTruncateStmt
,kAlterUserStmt
,kCreateUser
,kDropUserStmt
,kRename
,kRevoke
,kBeginStmt
,kLock
,kStart
,kUnlock
,kLoadStmt
,kAnalyzeTableStmt
,kKeycacheStmt
,kCheckTableStmt
,kFlush
,kPreloadStmt
,kOptimizeTableStmt
,kRepairTableStmt
,kReset
,kGroupReplication
,kGroupReplication
,kChange
  };
