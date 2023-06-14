
%{
#include "bison_parser.h"
#include "flex_lexer.h"
#include <stdio.h>
#include <string.h>
int yyerror(YYLTYPE* llocp, SqlStmt * result, yyscan_t scanner, const char *msg) { return 0; }
%}
%code requires {
#include "../include/ast.h"
#include "parser_typedef.h"
}
%define api.prefix	{ff_}
%define parse.error	verbose
%define api.pure	full
%define api.token.prefix	{SQL_}
%locations
%initial-action {
    @$.first_column = 0;
    @$.last_column = 0;
    @$.first_line = 0;
    @$.last_line = 0;
    @$.total_column = 0;
    @$.string_length = 0;
};
%lex-param { yyscan_t scanner }
%parse-param { SqlStmt* result }
%parse-param { yyscan_t scanner }
            

%union FF_STYPE{
long ival;
char* sval;
double fval;
SpUnlabeledControl * sp_unlabeled_control_t;
AlterUndoTablespaceStmt * alter_undo_tablespace_stmt_t;
Lock * lock_t;
OptLlDefault * opt_ll_default_t;
OptNumSubparts * opt_num_subparts_t;
Predicate * predicate_t;
OptNaturalLanguageMode * opt_natural_language_mode_t;
OptAnd * opt_and_t;
AlterAlgorithmOptionValue * alter_algorithm_option_value_t;
OptTableAlias * opt_table_alias_t;
UpdateList * update_list_t;
Ascii * ascii_t;
OptWindowOrderByClause * opt_window_order_by_clause_t;
SpatialType * spatial_type_t;
DeleteStmt * delete_stmt_t;
Expr * expr_t;
DropProcedureStmt * drop_procedure_stmt_t;
IdentStringList * ident_string_list_t;
SimpleTargetSpecification * simple_target_specification_t;
ViewOrTriggerOrSpOrEvent * view_or_trigger_or_sp_or_event_t;
TsOptionWait * ts_option_wait_t;
IgnoreServerId * ignore_server_id_t;
OptNullTreatment * opt_null_treatment_t;
ResignalStmt * resignal_stmt_t;
SpOptFetchNoise * sp_opt_fetch_noise_t;
PrivilegeCheckDef * privilege_check_def_t;
OptAlterTableActions * opt_alter_table_actions_t;
QueryExpression * query_expression_t;
OptWithRoles * opt_with_roles_t;
CompOp * comp_op_t;
TrgEvent * trg_event_t;
SpDecls * sp_decls_t;
UdfExprList * udf_expr_list_t;
IdentList * ident_list_t;
SetRoleStmt * set_role_stmt_t;
SpElseifs * sp_elseifs_t;
ViewCheckOption * view_check_option_t;
LogfileGroupOption * logfile_group_option_t;
OptRefList * opt_ref_list_t;
AllOrAny * all_or_any_t;
WindowFrameBetween * window_frame_between_t;
IndexHintDefinition * index_hint_definition_t;
TriggerActionOrder * trigger_action_order_t;
And * and_t;
KeyPartWithExpression * key_part_with_expression_t;
Unlock * unlock_t;
NowOrSignedLiteral * now_or_signed_literal_t;
LvalueIdent * lvalue_ident_t;
UpdateStmt * update_stmt_t;
UdfTail * udf_tail_t;
BoolValue * bool_value_t;
FieldDef * field_def_t;
OptOnEmpty * opt_on_empty_t;
TableReferenceList * table_reference_list_t;
TsDatafile * ts_datafile_t;
Literal * literal_t;
TsOptionNodegroup * ts_option_nodegroup_t;
DoStmt * do_stmt_t;
OptDb * opt_db_t;
ColumnAttribute * column_attribute_t;
AnalyzeTableStmt * analyze_table_stmt_t;
RowTypes * row_types_t;
RequireList * require_list_t;
OrderExpr * order_expr_t;
ViewAlgorithm * view_algorithm_t;
OptLowPriority * opt_low_priority_t;
Not * not_t;
FilterDef * filter_def_t;
OptSuspend * opt_suspend_t;
FilterDbIdent * filter_db_ident_t;
SqlStmt * sql_stmt_t;
DropUserStmt * drop_user_stmt_t;
RoleIdent * role_ident_t;
SpCChistics * sp_c_chistics_t;
AlterCommandsModifier * alter_commands_modifier_t;
PartitionClause * partition_clause_t;
AlterEventStmt * alter_event_stmt_t;
OptComma * opt_comma_t;
PartOption * part_option_t;
IfExists * if_exists_t;
OuterJoinType * outer_join_type_t;
SpProcStmt * sp_proc_stmt_t;
LimitOption * limit_option_t;
ProfileDef * profile_def_t;
SignalConditionInformationItemName * signal_condition_information_item_name_t;
NameOb * name_ob_t;
OptWindowFrameExclusion * opt_window_frame_exclusion_t;
Install * install_t;
DropFunctionStmt * drop_function_stmt_t;
AlterViewStmt * alter_view_stmt_t;
SystemVariable * system_variable_t;
SearchedWhenClauseList * searched_when_clause_list_t;
OptionalBraces * optional_braces_t;
SlaveUserNameOpt * slave_user_name_opt_t;
CastType * cast_type_t;
DeallocateOrDrop * deallocate_or_drop_t;
OptionValueList * option_value_list_t;
SelectOptions * select_options_t;
Definer * definer_t;
Start * start_t;
GroupReplication * group_replication_t;
ValueOrValues * value_or_values_t;
OptKeyAlgo * opt_key_algo_t;
SpUnlabeledBlock * sp_unlabeled_block_t;
WindowDefinitionList * window_definition_list_t;
FromTables * from_tables_t;
MasterDef * master_def_t;
NumericType * numeric_type_t;
CreateTableStmt * create_table_stmt_t;
OptAclType * opt_acl_type_t;
SearchedCaseStmt * searched_case_stmt_t;
UndoTablespaceOption * undo_tablespace_option_t;
SignedNum * signed_num_t;
Execute * execute_t;
AlterInstanceStmt * alter_instance_stmt_t;
OptLimitClause * opt_limit_clause_t;
FilterTableIdent * filter_table_ident_t;
IdentKeywordsAmbiguous2Labels * ident_keywords_ambiguous_2_labels_t;
OptLoadDataCharset * opt_load_data_charset_t;
WindowDefinition * window_definition_t;
SizeNumber * size_number_t;
HandlerScanFunction * handler_scan_function_t;
SpProcStmtIterate * sp_proc_stmt_iterate_t;
TsOptionComment * ts_option_comment_t;
SpChistic * sp_chistic_t;
TextStringValidated * text_string_validated_t;
SpName * sp_name_t;
AlterOrderList * alter_order_list_t;
LoadStmt * load_stmt_t;
OptStorage * opt_storage_t;
MergeInsertTypes * merge_insert_types_t;
Uninstall * uninstall_t;
DefaultCollation * default_collation_t;
AlterProcedureStmt * alter_procedure_stmt_t;
ShowParam * show_param_t;
SpProcStmtStatement * sp_proc_stmt_statement_t;
LineTerm * line_term_t;
PartValueItem * part_value_item_t;
RepairTableStmt * repair_table_stmt_t;
BoolPri * bool_pri_t;
OptGconcatSeparator * opt_gconcat_separator_t;
PurgeOption * purge_option_t;
FlushOptions * flush_options_t;
OptAll * opt_all_t;
OptEvComment * opt_ev_comment_t;
TableToTableList * table_to_table_list_t;
FilterStringList * filter_string_list_t;
IntoDestination * into_destination_t;
OptUsePartition * opt_use_partition_t;
AlterLogfileStmt * alter_logfile_stmt_t;
OptChecksumType * opt_checksum_type_t;
InnerJoinType * inner_join_type_t;
ColumnsClause * columns_clause_t;
SimpleIdent * simple_ident_t;
SlaveConnectionOpts * slave_connection_opts_t;
BinlogIn * binlog_in_t;
GeometryFunction * geometry_function_t;
TransactionCharacteristics * transaction_characteristics_t;
FilterWildDbTableString * filter_wild_db_table_string_t;
TransactionAccessModeTypes * transaction_access_mode_types_t;
SpBlockContent * sp_block_content_t;
RoleKeyword * role_keyword_t;
OptSpatialIndexOptions * opt_spatial_index_options_t;
ConditionInformationItemName * condition_information_item_name_t;
TsOptionFileBlockSize * ts_option_file_block_size_t;
KeyCacheName * key_cache_name_t;
OptEvStatus * opt_ev_status_t;
UdfExpr * udf_expr_t;
SpOptDefault * sp_opt_default_t;
ResetOptions * reset_options_t;
UsePartition * use_partition_t;
FieldsOrVars * fields_or_vars_t;
SpProcStmtFetch * sp_proc_stmt_fetch_t;
RoleIdentOrText * role_ident_or_text_t;
QuerySpecification * query_specification_t;
LinesOrRows * lines_or_rows_t;
SpPdparamList * sp_pdparam_list_t;
FieldTermList * field_term_list_t;
SpProcStmtOpen * sp_proc_stmt_open_t;
SearchedWhenClause * searched_when_clause_t;
OptIndexTypeClause * opt_index_type_clause_t;
OptAlterCommandList * opt_alter_command_list_t;
AlterTableStmt * alter_table_stmt_t;
DefaultEncryption * default_encryption_t;
SpDecl * sp_decl_t;
Flush * flush_t;
WhereClause * where_clause_t;
OptNumParts * opt_num_parts_t;
NameList * name_list_t;
OptStartTransactionOptionList * opt_start_transaction_option_list_t;
OptOrderClause * opt_order_clause_t;
OptDatadirSsl * opt_datadir_ssl_t;
LgUndofile * lg_undofile_t;
OptTo * opt_to_t;
OptInto * opt_into_t;
OptDeleteOption * opt_delete_option_t;
OptIgnoreLines * opt_ignore_lines_t;
AlterUserCommand * alter_user_command_t;
JtOnResponse * jt_on_response_t;
Show * show_t;
Schema * schema_t;
ExecuteVarIdent * execute_var_ident_t;
OptMatchClause * opt_match_clause_t;
OptForce * opt_force_t;
LockingClauseList * locking_clause_list_t;
UserList * user_list_t;
TableIdentOptWild * table_ident_opt_wild_t;
DiagnosticsInformation * diagnostics_information_t;
ElseClauseOpt * else_clause_opt_t;
DefaultRoleClause * default_role_clause_t;
CreateIndexStmt * create_index_stmt_t;
OptValues * opt_values_t;
OptFieldTerm * opt_field_term_t;
GetDiagnostics * get_diagnostics_t;
FilterDbPairList * filter_db_pair_list_t;
SpPdparams * sp_pdparams_t;
SpOptLabel * sp_opt_label_t;
RenameList * rename_list_t;
NoDefinerTail * no_definer_tail_t;
Commit * commit_t;
ConditionInformation * condition_information_t;
SlavePluginDirOpt * slave_plugin_dir_opt_t;
OptFieldLength * opt_field_length_t;
StatementInformationItemName * statement_information_item_name_t;
KeycacheList * keycache_list_t;
OptDerivedColumnList * opt_derived_column_list_t;
LineTermList * line_term_list_t;
IndexType * index_type_t;
VariableAux * variable_aux_t;
OptKeyDefinition * opt_key_definition_t;
CharsetName * charset_name_t;
OptCacheKeyList * opt_cache_key_list_t;
CommonIndexOption * common_index_option_t;
WindowingClause * windowing_clause_t;
OptOrderingDirection * opt_ordering_direction_t;
OptVarType * opt_var_type_t;
UserVariable * user_variable_t;
OptVarIdentType * opt_var_ident_type_t;
OptPrecision * opt_precision_t;
IsolationTypes * isolation_types_t;
OptLogfileGroupName * opt_logfile_group_name_t;
QueryPrimary * query_primary_t;
Nvarchar * nvarchar_t;
ExecuteUsing * execute_using_t;
GroupingOperation * grouping_operation_t;
SubPartDefinition * sub_part_definition_t;
BitExpr * bit_expr_t;
TableConstraintDef * table_constraint_def_t;
IdentKeywordsAmbiguous3Roles * ident_keywords_ambiguous_3_roles_t;
AlterTablespaceStmt * alter_tablespace_stmt_t;
Not2 * not2_t;
OptDropTsOptions * opt_drop_ts_options_t;
IndexOptions * index_options_t;
SelectStmtWithInto * select_stmt_with_into_t;
TsOptionUndoBufferSize * ts_option_undo_buffer_size_t;
StandaloneAlterCommands * standalone_alter_commands_t;
WindowSpecDetails * window_spec_details_t;
OptIdent * opt_ident_t;
OptSavepoint * opt_savepoint_t;
Values * values_t;
IndexHintsList * index_hints_list_t;
VcpuRangeSpecList * vcpu_range_spec_list_t;
SpIf * sp_if_t;
OptEvOnCompletion * opt_ev_on_completion_t;
PrepareSrc * prepare_src_t;
SimpleStatementOrBegin * simple_statement_or_begin_t;
ServerOption * server_option_t;
OptResourceGroupVcpuList * opt_resource_group_vcpu_list_t;
KeycacheStmt * keycache_stmt_t;
DefaultCharset * default_charset_t;
OptionValue * option_value_t;
IdentKeyword * ident_keyword_t;
OptPrivileges * opt_privileges_t;
AlterList * alter_list_t;
OptPrimary * opt_primary_t;
Savepoint * savepoint_t;
OptNoWriteToBinlog * opt_no_write_to_binlog_t;
OptAlterTablespaceOptions * opt_alter_tablespace_options_t;
KeyUsageElement * key_usage_element_t;
CreateResourceGroupStmt * create_resource_group_stmt_t;
FromClause * from_clause_t;
OptSetVarIdentType * opt_set_var_ident_type_t;
OptSubPart * opt_sub_part_t;
OptMiRepairTypes * opt_mi_repair_types_t;
HexStringValue * hex_string_value_t;
OptExpr * opt_expr_t;
OptComponent * opt_component_t;
Grant * grant_t;
Subquery * subquery_t;
MiCheckTypes * mi_check_types_t;
FunctionCallGeneric * function_call_generic_t;
CheckTableStmt * check_table_stmt_t;
RoleOrPrivilegeList * role_or_privilege_list_t;
WithList * with_list_t;
TriggerFollowsPrecedesClause * trigger_follows_precedes_clause_t;
TextStringSys * text_string_sys_t;
AlterListItem * alter_list_item_t;
ServerOptionsList * server_options_list_t;
WsNumCodepoints * ws_num_codepoints_t;
OptIgnore * opt_ignore_t;
OptOuter * opt_outer_t;
OptResourceGroupEnableDisable * opt_resource_group_enable_disable_t;
TemporalLiteral * temporal_literal_t;
OptSubPartition * opt_sub_partition_t;
MiRepairType * mi_repair_type_t;
DropViewStmt * drop_view_stmt_t;
FilterTableList * filter_table_list_t;
FloatOptions * float_options_t;
Intnum * intnum_t;
OptTemporary * opt_temporary_t;
SlaveUntil * slave_until_t;
EvStarts * ev_starts_t;
OptConvertXid * opt_convert_xid_t;
OptReferences * opt_references_t;
Precision * precision_t;
InSumExpr * in_sum_expr_t;
CreateDatabaseOption * create_database_option_t;
LvalueKeyword * lvalue_keyword_t;
ShowEngineParam * show_engine_param_t;
TypeDatetimePrecision * type_datetime_precision_t;
OptFieldOrVarSpec * opt_field_or_var_spec_t;
UserIdentOrText * user_ident_or_text_t;
TableIdent * table_ident_t;
ParamMarker * param_marker_t;
LabelKeyword * label_keyword_t;
DescribeStmt * describe_stmt_t;
KeyOrIndex * key_or_index_t;
WindowFuncCall * window_func_call_t;
StandaloneAlterTableAction * standalone_alter_table_action_t;
OptFull * opt_full_t;
ViewReplace * view_replace_t;
UlongNum * ulong_num_t;
ViewSelect * view_select_t;
SpLabeledControl * sp_labeled_control_t;
DropSrsStmt * drop_srs_stmt_t;
SfTail * sf_tail_t;
OptIndexHintsList * opt_index_hints_list_t;
SignalStmt * signal_stmt_t;
OrderClause * order_clause_t;
CheckConstraint * check_constraint_t;
StringValue * string_value_t;
StartOptionValueListFollowingOptionType * start_option_value_list_following_option_type_t;
OptNumBuckets * opt_num_buckets_t;
Duplicate * duplicate_t;
EvSqlStmtInner * ev_sql_stmt_inner_t;
OptSsl * opt_ssl_t;
ConnectOption * connect_option_t;
OptFilterTableList * opt_filter_table_list_t;
SpCond * sp_cond_t;
StorageMedia * storage_media_t;
SlaveUntilOpts * slave_until_opts_t;
InsertLockOption * insert_lock_option_t;
CommonTableExpr * common_table_expr_t;
OptionValueFollowingOptionType * option_value_following_option_type_t;
User * user_t;
ThreadIdListOptions * thread_id_list_options_t;
WindowName * window_name_t;
OldOrNewCharsetName * old_or_new_charset_name_t;
Interval * interval_t;
SpCChistic * sp_c_chistic_t;
EvAlterOnScheduleCompletion * ev_alter_on_schedule_completion_t;
TriggerTail * trigger_tail_t;
AsCreateQueryExpression * as_create_query_expression_t;
PartValueList * part_value_list_t;
Create * create_t;
BeginStmt * begin_stmt_t;
OptOnePhase * opt_one_phase_t;
SpFetchList * sp_fetch_list_t;
DataOrXml * data_or_xml_t;
ViewSuid * view_suid_t;
IntoClause * into_clause_t;
TimestampValue * timestamp_value_t;
ConnectOptions * connect_options_t;
IdentListArg * ident_list_arg_t;
OptFilterStringList * opt_filter_string_list_t;
OptLocal * opt_local_t;
OptionValueNoOptionType * option_value_no_option_type_t;
AllOrAltPartNameList * all_or_alt_part_name_list_t;
AlterLockOption * alter_lock_option_t;
AlterCommandsModifierList * alter_commands_modifier_list_t;
KeyList * key_list_t;
OptColumnAttributeList * opt_column_attribute_list_t;
OptTransactionAccessMode * opt_transaction_access_mode_t;
ConditionInformationItem * condition_information_item_t;
TsOptionEncryption * ts_option_encryption_t;
DropLogfileStmt * drop_logfile_stmt_t;
Ident * ident_t;
AlterDatabaseStmt * alter_database_stmt_t;
IdentKeywordsAmbiguous4SystemVariables * ident_keywords_ambiguous_4_system_variables_t;
Or * or_t;
ColumnDef * column_def_t;
TableReference * table_reference_t;
SpTail * sp_tail_t;
OptWhereClause * opt_where_clause_t;
TsOptionMaxSize * ts_option_max_size_t;
Role * role_t;
TextString * text_string_t;
WindowFrameStart * window_frame_start_t;
FieldOptions * field_options_t;
AlterTablePartitionOptions * alter_table_partition_options_t;
TableToTable * table_to_table_t;
EvOnCompletion * ev_on_completion_t;
OrderingDirection * ordering_direction_t;
UserFunc * user_func_t;
LockStrength * lock_strength_t;
ExplainStmt * explain_stmt_t;
WithValidation * with_validation_t;
OptFulltextIndexOptions * opt_fulltext_index_options_t;
OptWithClause * opt_with_clause_t;
StatementInformationItem * statement_information_item_t;
SingleTableParens * single_table_parens_t;
WindowNameOrSpec * window_name_or_spec_t;
CollationName * collation_name_t;
OptShowCmdType * opt_show_cmd_type_t;
MiRepairTypes * mi_repair_types_t;
OptLogfileGroupOptions * opt_logfile_group_options_t;
InitLexCreateInfo * init_lex_create_info_t;
OptDeleteOptions * opt_delete_options_t;
OptLockingClauseList * opt_locking_clause_list_t;
Visibility * visibility_t;
LoadDataSetList * load_data_set_list_t;
OptWildOrWhere * opt_wild_or_where_t;
AlterInstanceAction * alter_instance_action_t;
OptColumnList * opt_column_list_t;
JoinedTableParens * joined_table_parens_t;
AlterUserStmt * alter_user_stmt_t;
SlaveUserPassOpt * slave_user_pass_opt_t;
DropUndoTablespaceStmt * drop_undo_tablespace_stmt_t;
BinlogBase64Event * binlog_base64_event_t;
OptFilterDbList * opt_filter_db_list_t;
CreateUserList * create_user_list_t;
OptionType * option_type_t;
OptLineTerm * opt_line_term_t;
KillOption * kill_option_t;
OptIndexNameAndType * opt_index_name_and_type_t;
RealUlonglongNum * real_ulonglong_num_t;
WindowFrameUnits * window_frame_units_t;
TextStringFilesystem * text_string_filesystem_t;
MasterResetOptions * master_reset_options_t;
TableElementList * table_element_list_t;
FulltextIndexOptions * fulltext_index_options_t;
SqlStatement * sql_statement_t;
WindowSpec * window_spec_t;
OptEvRenameTo * opt_ev_rename_to_t;
ImportStmt * import_stmt_t;
EventTail * event_tail_t;
OptConstraintName * opt_constraint_name_t;
LabelIdent * label_ident_t;
AlterAlgorithmOption * alter_algorithm_option_t;
TernaryOption * ternary_option_t;
LockingClause * locking_clause_t;
ConstraintEnforcement * constraint_enforcement_t;
GroupList * group_list_t;
ProfileDefs * profile_defs_t;
DropDatabaseStmt * drop_database_stmt_t;
SetExprOrDefault * set_expr_or_default_t;
OptColumn * opt_column_t;
DescribeCommand * describe_command_t;
FieldTerm * field_term_t;
TableReferenceListParens * table_reference_list_parens_t;
EmptySelectOptions * empty_select_options_t;
IdentKeywordsAmbiguous1RolesAndLabels * ident_keywords_ambiguous_1_roles_and_labels_t;
InsertQueryExpression * insert_query_expression_t;
CharacterSet * character_set_t;
VcpuNumOrRange * vcpu_num_or_range_t;
SimpleWhenClauseList * simple_when_clause_list_t;
LockOption * lock_option_t;
SimpleCaseStmt * simple_case_stmt_t;
DropTsOption * drop_ts_option_t;
FlushOptionsList * flush_options_list_t;
SpDeclIdents * sp_decl_idents_t;
UnionOption * union_option_t;
Nchar * nchar_t;
ThreadIdList * thread_id_list_t;
OptSimpleLimit * opt_simple_limit_t;
RowSubquery * row_subquery_t;
OptValue * opt_value_t;
SelectVarIdent * select_var_ident_t;
Set * set_t;
DropTriggerStmt * drop_trigger_stmt_t;
OptFromFirstLast * opt_from_first_last_t;
OptIndexLockAndAlgorithm * opt_index_lock_and_algorithm_t;
OptFilterDbPairList * opt_filter_db_pair_list_t;
Xid * xid_t;
EvEnds * ev_ends_t;
AlterLogfileGroupOption * alter_logfile_group_option_t;
FlushOption * flush_option_t;
TextStringSysNonewline * text_string_sys_nonewline_t;
OptPlace * opt_place_t;
OptCollate * opt_collate_t;
OptCreateDatabaseOptions * opt_create_database_options_t;
EvSqlStmt * ev_sql_stmt_t;
PreloadList * preload_list_t;
OptGroupClause * opt_group_clause_t;
SetResourceGroupStmt * set_resource_group_stmt_t;
WhenList * when_list_t;
OptEvSqlStmt * opt_ev_sql_stmt_t;
RestartServerStmt * restart_server_stmt_t;
SingleTable * single_table_t;
TableSubquery * table_subquery_t;
OptFromClause * opt_from_clause_t;
StartTransactionOptionList * start_transaction_option_list_t;
OptEndOfInput * opt_end_of_input_t;
LimitClause * limit_clause_t;
OptPartDefs * opt_part_defs_t;
EscTableReference * esc_table_reference_t;
Variable * variable_t;
NumLiteral * num_literal_t;
Release * release_t;
OptExprList * opt_expr_list_t;
Varchar * varchar_t;
AlterServerStmt * alter_server_stmt_t;
OldOrNewCharsetNameOrDefault * old_or_new_charset_name_or_default_t;
DataValue * data_value_t;
OptAs * opt_as_t;
ExplainableStmt * explainable_stmt_t;
Help * help_t;
IdentOrText * ident_or_text_t;
TablespaceOption * tablespace_option_t;
OptResourceGroupPriority * opt_resource_group_priority_t;
PartDefList * part_def_list_t;
SlavePluginAuthOpt * slave_plugin_auth_opt_t;
TableOrTables * table_or_tables_t;
SelectItemList * select_item_list_t;
OptHavingClause * opt_having_clause_t;
GroupingExpr * grouping_expr_t;
IdentKeywordsUnambiguous * ident_keywords_unambiguous_t;
TableLock * table_lock_t;
ExprOrDefault * expr_or_default_t;
OptNot * opt_not_t;
Change * change_t;
SignalInformationItemList * signal_information_item_list_t;
OptCharsetWithOptBinary * opt_charset_with_opt_binary_t;
Equal * equal_t;
TrgActionTime * trg_action_time_t;
OptDuplicate * opt_duplicate_t;
TsOptionAutoextendSize * ts_option_autoextend_size_t;
AlterUser * alter_user_t;
DecimalVal * decimal_val_t;
ShutdownStmt * shutdown_stmt_t;
FunctionCallKeyword * function_call_keyword_t;
CreateRoleStmt * create_role_stmt_t;
Kill * kill_t;
OptDuplicateAsQe * opt_duplicate_as_qe_t;
FulltextOptions * fulltext_options_t;
SimpleIdentList * simple_ident_list_t;
OptProfileDefs * opt_profile_defs_t;
QueryExpressionOrParens * query_expression_or_parens_t;
FilterDefs * filter_defs_t;
GorderList * gorder_list_t;
OptUndoTablespaceOptions * opt_undo_tablespace_options_t;
InsertValues * insert_values_t;
OptDescribeColumn * opt_describe_column_t;
ReplaceStmt * replace_stmt_t;
PartOptionList * part_option_list_t;
OptReplacePassword * opt_replace_password_t;
SpHcond * sp_hcond_t;
IntervalTimeStamp * interval_time_stamp_t;
BinlogFrom * binlog_from_t;
OptAccountLockPasswordExpireOption * opt_account_lock_password_expire_option_t;
OptExtended * opt_extended_t;
OptionValueListContinued * option_value_list_continued_t;
GrantIdent * grant_ident_t;
StartSlaveOpts * start_slave_opts_t;
LockedRowAction * locked_row_action_t;
OptRestrict * opt_restrict_t;
Slave * slave_t;
SelectAlias * select_alias_t;
SpFdparamList * sp_fdparam_list_t;
IndexHintType * index_hint_type_t;
UpdateElem * update_elem_t;
SpOptInout * sp_opt_inout_t;
TsOptionRedoBufferSize * ts_option_redo_buffer_size_t;
OptOnUpdateDelete * opt_on_update_delete_t;
OptWindowFrameClause * opt_window_frame_clause_t;
TableFactor * table_factor_t;
SignalAllowedExpr * signal_allowed_expr_t;
TsOptionExtentSize * ts_option_extent_size_t;
AlterLockOptionValue * alter_lock_option_value_t;
OptSetSignalInformation * opt_set_signal_information_t;
OptIgnoreLeaves * opt_ignore_leaves_t;
OptAccountLockPasswordExpireOptions * opt_account_lock_password_expire_options_t;
TableElement * table_element_t;
OptOf * opt_of_t;
SumExpr * sum_expr_t;
Deallocate * deallocate_t;
SlaveResetOptions * slave_reset_options_t;
AlterTablespaceOptionList * alter_tablespace_option_list_t;
CreateSrsStmt * create_srs_stmt_t;
SpatialIndexOptions * spatial_index_options_t;
AlterFunctionStmt * alter_function_stmt_t;
LoadDataLock * load_data_lock_t;
OptGrantOption * opt_grant_option_t;
OptBinMod * opt_bin_mod_t;
OptIndexOptions * opt_index_options_t;
WithClause * with_clause_t;
JtColumnType * jt_column_type_t;
ResetOption * reset_option_t;
OptCreateTableOptionsEtc * opt_create_table_options_etc_t;
LogfileGroupOptionList * logfile_group_option_list_t;
OptExistingWindowName * opt_existing_window_name_t;
JtColumn * jt_column_t;
OptConstraintEnforcement * opt_constraint_enforcement_t;
PartValueItemList * part_value_item_list_t;
SignalValue * signal_value_t;
TransactionAccessMode * transaction_access_mode_t;
NaturalJoinType * natural_join_type_t;
OptTsDatafileName * opt_ts_datafile_name_t;
AlterOrderItem * alter_order_item_t;
DerivedTable * derived_table_t;
Rename * rename_t;
Prepare * prepare_t;
OptWork * opt_work_t;
OptExplainFormatType * opt_explain_format_type_t;
HandlerRkeyFunction * handler_rkey_function_t;
BeginOrStart * begin_or_start_t;
DecNumError * dec_num_error_t;
HandlerStmt * handler_stmt_t;
Identifier * identifier_t;
AlterResourceGroupStmt * alter_resource_group_stmt_t;
StringList * string_list_t;
PurgeOptions * purge_options_t;
ExecuteVarList * execute_var_list_t;
RealType * real_type_t;
SpHandlerType * sp_handler_type_t;
UndoTablespaceState * undo_tablespace_state_t;
FromOrIn * from_or_in_t;
ViewReplaceOrAlgorithm * view_replace_or_algorithm_t;
SelectOptionList * select_option_list_t;
OptWild * opt_wild_t;
TableLockList * table_lock_list_t;
TextStringLiteral * text_string_literal_t;
DropServerStmt * drop_server_stmt_t;
IndexOption * index_option_t;
DefinerOpt * definer_opt_t;
StatementInformation * statement_information_t;
Reset * reset_t;
SignedLiteral * signed_literal_t;
ViewTail * view_tail_t;
TablespaceOptionList * tablespace_option_list_t;
SpHcondElement * sp_hcond_element_t;
RequireListElement * require_list_element_t;
Rollback * rollback_t;
Now * now_t;
OptAlterLogfileGroupOptions * opt_alter_logfile_group_options_t;
SimpleStatement * simple_statement_t;
OptPartValues * opt_part_values_t;
OptProfileArgs * opt_profile_args_t;
UlonglongNum * ulonglong_num_t;
SpProcStmtIf * sp_proc_stmt_if_t;
DeleteOption * delete_option_t;
OptChannel * opt_channel_t;
ColumnList * column_list_t;
OptIsolationLevel * opt_isolation_level_t;
Xa * xa_t;
IgnoreServerIdList * ignore_server_id_list_t;
SpProcStmtLeave * sp_proc_stmt_leave_t;
SimpleWhenClause * simple_when_clause_t;
SimpleIdentQ * simple_ident_q_t;
DropEventStmt * drop_event_stmt_t;
OptUdfExprList * opt_udf_expr_list_t;
RealUlongNum * real_ulong_num_t;
SelectOption * select_option_t;
RoleList * role_list_t;
FilterDbList * filter_db_list_t;
UdfType * udf_type_t;
SpProcStmtReturn * sp_proc_stmt_return_t;
InsertStmt * insert_stmt_t;
SpLabeledBlock * sp_labeled_block_t;
OptPartitionClause * opt_partition_clause_t;
TableList * table_list_t;
UsingList * using_list_t;
SpProcStmtClose * sp_proc_stmt_close_t;
SimpleExpr * simple_expr_t;
PreloadStmt * preload_stmt_t;
PreloadKeys * preload_keys_t;
KeysOrIndex * keys_or_index_t;
OptGorderClause * opt_gorder_clause_t;
InsertIdent * insert_ident_t;
MasterFileDef * master_file_def_t;
SlaveThreadOption * slave_thread_option_t;
PartValueItemListParen * part_value_item_list_paren_t;
OptAccountLockPasswordExpireOptionList * opt_account_lock_password_expire_option_list_t;
OptHistogram * opt_histogram_t;
MiCheckType * mi_check_type_t;
TextLiteral * text_literal_t;
OptGrantAs * opt_grant_as_t;
OptDistinct * opt_distinct_t;
OptXmlRowsIdentifiedBy * opt_xml_rows_identified_by_t;
OptQueryExpansion * opt_query_expansion_t;
FuncDatetimePrecision * func_datetime_precision_t;
SpFdparams * sp_fdparams_t;
ConditionNumber * condition_number_t;
CreateUser * create_user_t;
GrantOptions * grant_options_t;
IntType * int_type_t;
AlterUserList * alter_user_list_t;
OptSlaveThreadOptionList * opt_slave_thread_option_list_t;
OptCreatePartitioningEtc * opt_create_partitioning_etc_t;
IdentSys * ident_sys_t;
EvScheduleTime * ev_schedule_time_t;
ExprList * expr_list_t;
SpProcStmtUnlabeled * sp_proc_stmt_unlabeled_t;
OptStoredAttribute * opt_stored_attribute_t;
KeyUsageList * key_usage_list_t;
CreateTableOptions * create_table_options_t;
CallStmt * call_stmt_t;
Unicode * unicode_t;
MasterOrBinary * master_or_binary_t;
TsOptionEngine * ts_option_engine_t;
ResourceGroupTypes * resource_group_types_t;
OptWithValidation * opt_with_validation_t;
OptInner * opt_inner_t;
TextStringSysList * text_string_sys_list_t;
OptSignalValue * opt_signal_value_t;
OptEqual * opt_equal_t;
OptGeneratedAlways * opt_generated_always_t;
OptKeyOrIndex * opt_key_or_index_t;
SlaveThreadOptionList * slave_thread_option_list_t;
AssignToKeycache * assign_to_keycache_t;
StandardFloatOptions * standard_float_options_t;
OlapOpt * olap_opt_t;
FieldOption * field_option_t;
ConstraintKeyType * constraint_key_type_t;
QueryExpressionBody * query_expression_body_t;
OptLeadLagInfo * opt_lead_lag_info_t;
FieldLength * field_length_t;
UndoTablespaceOptionList * undo_tablespace_option_list_t;
DropTsOptionList * drop_ts_option_list_t;
FieldOrVar * field_or_var_t;
LimitOptions * limit_options_t;
OrderList * order_list_t;
PartDefinition * part_definition_t;
QueryExpressionParens * query_expression_parens_t;
SpPdparam * sp_pdparam_t;
TableFunction * table_function_t;
OptArrayCast * opt_array_cast_t;
OptLinear * opt_linear_t;
DecNum * dec_num_t;
MasterDefs * master_defs_t;
QuerySpecOption * query_spec_option_t;
ColumnFormat * column_format_t;
OptWindowingClause * opt_windowing_clause_t;
Fields * fields_t;
OptLoadDataSetSpec * opt_load_data_set_spec_t;
StartTransactionOption * start_transaction_option_t;
AdmPartition * adm_partition_t;
ValuesList * values_list_t;
LoadDataSetElem * load_data_set_elem_t;
DropResourceGroupStmt * drop_resource_group_stmt_t;
FilterString * filter_string_t;
TableLockingList * table_locking_list_t;
WindowFrameExtent * window_frame_extent_t;
FieldOptList * field_opt_list_t;
OptPartOptions * opt_part_options_t;
IndexHintClause * index_hint_clause_t;
OptTableList * opt_table_list_t;
OptLockedRowAction * opt_locked_row_action_t;
OptOnEmptyOrError * opt_on_empty_or_error_t;
SpatialIndexOption * spatial_index_option_t;
FulltextIndexOption * fulltext_index_option_t;
PartFuncMax * part_func_max_t;
UseType * use_type_t;
DateTimeType * date_time_type_t;
FunctionCallConflict * function_call_conflict_t;
ReplaceLockOption * replace_lock_option_t;
OptWindowClause * opt_window_clause_t;
CaseStmtSpecification * case_stmt_specification_t;
SpAChistics * sp_a_chistics_t;
JoinedTable * joined_table_t;
SelectItem * select_item_t;
DropRoleStmt * drop_role_stmt_t;
TableWild * table_wild_t;
SelectVarList * select_var_list_t;
SetFunctionSpecification * set_function_specification_t;
InsertFromConstructor * insert_from_constructor_t;
CreateTableOption * create_table_option_t;
AlterLogfileGroupOptionList * alter_logfile_group_option_list_t;
OptExceptRoleList * opt_except_role_list_t;
TruncateStmt * truncate_stmt_t;
OptimizeTableStmt * optimize_table_stmt_t;
DropTablespaceStmt * drop_tablespace_stmt_t;
OptTablespaceOptions * opt_tablespace_options_t;
Revoke * revoke_t;
SrsAttributes * srs_attributes_t;
OptUnique * opt_unique_t;
OptDefault * opt_default_t;
IdentOrEmpty * ident_or_empty_t;
OptKeyUsageList * opt_key_usage_list_t;
RoleOrPrivilege * role_or_privilege_t;
PartValuesIn * part_values_in_t;
WhichArea * which_area_t;
OptFlushLock * opt_flush_lock_t;
Type * type_t;
OptRetainCurrentPassword * opt_retain_current_password_t;
RequireClause * require_clause_t;
KeyPart * key_part_t;
Sqlstate * sqlstate_t;
RowValue * row_value_t;
DropTableStmt * drop_table_stmt_t;
IndexTypeClause * index_type_clause_t;
SpSuid * sp_suid_t;
ColumnAttributeList * column_attribute_list_t;
FunctionCallNonkeyword * function_call_nonkeyword_t;
OptOnError * opt_on_error_t;
OptWithAdminOption * opt_with_admin_option_t;
CloneStmt * clone_stmt_t;
SpProcStmts * sp_proc_stmts_t;
StartOptionValueList * start_option_value_list_t;
SubPartList * sub_part_list_t;
TsOptionInitialSize * ts_option_initial_size_t;
SelectStmt * select_stmt_t;
References * references_t;
WindowFrameBound * window_frame_bound_t;
OptRelease * opt_release_t;
OptParenExprList * opt_paren_expr_list_t;
OptPrecisionX * opt_precision_x_t;
OptElse * opt_else_t;
OptIfNotExists * opt_if_not_exists_t;
KeyListWithExpression * key_list_with_expression_t;
ReferenceList * reference_list_t;
OptInsertUpdateList * opt_insert_update_list_t;
StartEntry * start_entry_t;
TextStringPassword * text_string_password_t;
SpProcStmts1 * sp_proc_stmts1_t;
ConnectOptionList * connect_option_list_t;
OptIfExistsIdent * opt_if_exists_ident_t;
Purge * purge_t;
OptDiscardOldPassword * opt_discard_old_password_t;
SimpleIdentNospvar * simple_ident_nospvar_t;
ColumnsList * columns_list_t;
SpHcondList * sp_hcond_list_t;
PartTypeDef * part_type_def_t;
TextStringHash * text_string_hash_t;
OptMiCheckTypes * opt_mi_check_types_t;
CreateDatabaseOptions * create_database_options_t;
SlaveStart * slave_start_t;
DropIndexStmt * drop_index_stmt_t;
DefinerTail * definer_tail_t;
OptChain * opt_chain_t;
OptTable * opt_table_t;
OptJoinOrResume * opt_join_or_resume_t;
AlterTablespaceOption * alter_tablespace_option_t;
InternalVariableName * internal_variable_name_t;
CreateTableOptionsSpaceSeparated * create_table_options_space_separated_t;
Checksum * checksum_t;
HandlerRkeyMode * handler_rkey_mode_t;
TableAliasRefList * table_alias_ref_list_t;
SpFdparam * sp_fdparam_t;
OptNameList * opt_name_list_t;
NoDefiner * no_definer_t;
IsolationLevel * isolation_level_t;
}


%destructor{
  free( ($$) );
}  <sval>
%destructor{
}  <fval> <ival>
%destructor { if($$!=NULL)$$->deep_delete(); } <*>
%token RETURNS MASTER_PUBLIC_KEY_PATH ROW PERCENT_RANK LEFT CONTAINS EXCEPT TRAILING ENDS PRECISION IS 
NETWORK_NAMESPACE REPLICATE_DO_TABLE DELAY_KEY_WRITE MAX_SIZE DESCRIBE CASE JSON SWAPS STORED CURRENT_USER 
ASC CONDITIONLESS_JOIN PORT KILL AFTER VARCHAR STARTING X509 SQLEXCEPTION ENUM 
EXTRACT LOCKS LT MODE FORMAT BIT_OR ROWS THREAD_PRIORITY CURRENT IGNORE 
LOAD EQ BINARY STORAGE IPC REPLICATE_REWRITE_DB GRAMMAR_SELECTOR_EXPR PRECEDING DUPLICATE CROSS 
PASSWORD PARTIAL USE_FRM VAR_SAMP AT CODE LESS DECIMAL CHANGED RETAIN 
RECOVER SQL_SMALL_RESULT TO GROUP_CONCAT WITHOUT WEIGHT_STRING TABLE_NAME FETCH ENABLE DECLARE 
ESCAPE COMPACT NTH_VALUE DEFAULT MASTER_LOG_FILE SECURITY MAX_UPDATES_PER_HOUR BLOCK GENERATED ANALYZE 
UNION LOGS GLOBAL REVERSE OTHERS ENGINES ENCLOSED IN OP_SEMI GROUPS 
CHAIN REPEATABLE PROCESSLIST GE FIXED NOT2 PACK_KEYS NUMERIC SYSTEM DESCRIPTION 
MAX SHIFT_LEFT SHUTDOWN EXCHANGE OR_OR PRIMARY CASCADE RESIGNAL PLUGINS SSL 
OPTIONS WHERE LOOP INITIAL_SIZE GRAMMAR_SELECTOR_CTE SQL_AFTER_MTS_GAPS LINES CLOSE ON PHASE 
MASTER_TLS_VERSION KEYS EXTENDED BOOL PARAM_MARKER REBUILD DUMPFILE NO NO_WRITE_TO_BINLOG ERROR 
COMMITTED SECOND_MICROSECOND STATUS DEFAULT_AUTH MIN PARSER UTC_DATE YEAR_MONTH SUBCLASS_ORIGIN MULTILINESTRING 
RELAY_THREAD COALESCE FAST BIT_AND READS MEMORY MASTER_SSL_KEY EVERY JSON_TABLE WHILE 
ENGINE MODIFIES SUBPARTITIONS SUBDATE FOLLOWING INTERVAL SQL_BIG_RESULT MEDIUM FAULTS COLUMN_NAME 
XID LAST VIRTUAL PARTITIONING LEAVES SET_VAR ROTATE RELAY_LOG_POS DISTINCT AND_AND 
POINT FALSE PROFILES LOCAL MULTIPOLYGON SET REPLICATE_WILD_IGNORE_TABLE STACKED SECOND ISSUER 
CURSOR SAVEPOINT REMOVE FULL EQUAL BEFORE PERSIST_ONLY DELETE LE TEMPTABLE 
EMPTY_FROM_CLAUSE CONSTRAINT_CATALOG EMPTY GRAMMAR_SELECTOR_GCOL STARTS BYTE REPAIR DATE_SUB_INTERVAL ACTIVE SUBPARTITION 
COMPRESSED DATA ROW_COUNT CREATE SQLWARNING MYSQL_ERRNO SERIALIZABLE COMPLETION CONCURRENT EACH 
DISCARD REPLICATE_DO_DB GRAMMAR_SELECTOR_PART ROUTINE POLYGON REPLICATE_WILD_DO_TABLE CASCADED CONSISTENT CLIENT VARIABLES 
REPLICATION BUCKETS SHARE IO MAX_VALUE SUBSTRING IF TIMESTAMP CHECKSUM VARYING 
MASTER_ZSTD_COMPRESSION_LEVEL DAY_MINUTE MASTER_HOST LONGTEXT REFERENCES INVISIBLE PLUGIN_DIR FUNCTION ANY IGNORE_SERVER_IDS 
UNDERSCORE_CHARSET REPLACE WITH_ROLLUP MEDIUMINT ITERATE TERMINATED INACTIVE NUM KEY_BLOCK_SIZE INTO 
RESET HISTORY WHEN INDEXES VALIDATION COMPRESSION CONDITION UNTIL SQL_BEFORE_GTIDS MICROSECOND 
LONGBLOB PRIVILEGE_CHECKS_USER OPTIONALLY DAY PURGE SCHEDULE COMMIT REORGANIZE HANDLER MASTER_COMPRESSION_ALGORITHM 
TIME KEY REPLICATE_IGNORE_DB MASTER_PORT XA DEFINER RETURNED_SQLSTATE START EVENTS LINEAR 
SYSDATE CHANGE SLOW ROLLUP REAL JSON_OBJECTAGG NATURAL SQL_BUFFER_RESULT LEX_HOSTNAME MIN_ROWS 
SUPER RELEASE MINUTE_SECOND NONE NOT NULLS NODEGROUP MASTER_SSL_CAPATH OLD PAGE 
MASTER_SSL_CIPHER EXTENT_SIZE NVARCHAR WRITE WARNINGS EVENT AUTO_INC OWNER NO_WAIT BOOLEAN 
CHANNEL ROLE CAST PRESERVE GRANT BLOB SEPARATOR PARTITION SESSION INNER 
MASTER_HEARTBEAT_PERIOD SQL_THREAD TIMESTAMP_ADD SHOW RESTORE SERVER JSON_SEPARATOR SELECT ENCRYPTION RESOURCE 
DETERMINISTIC MAX_ROWS SKIP BOTH XML INT ORDER DELAYED USE UNBOUNDED 
UNICODE VARBINARY NE LIMIT GRANTS SUBQUERY_AS_EXPR SOURCE CHECK CONNECTION MESSAGE_TEXT 
DATE BY XOR INSTALL CONSTRAINT_NAME GEOMETRYCOLLECTION BETWEEN WRAPPER CIPHER DROP 
TRIGGER OVER STDDEV_SAMP PRECEDES SQL_NO_CACHE USAGE ALWAYS MEDIUMBLOB LOCKED NEW 
EXISTS SLAVE PARTITIONS ACCOUNT FIRST_VALUE OPTIMIZER_COSTS ZEROFILL FORCE LOGFILE AGAINST 
STRAIGHT_JOIN CATALOG_NAME DEFINITION DOUBLE STD SUSPEND UNKNOWN SONAME IMPORT REPEAT 
CONTEXT FOLLOWS UPDATE BIT_XOR CACHE RANK ACTION LIST NATIONAL SUBJECT 
ADMIN NESTED DATAFILE HOUR_MICROSECOND SHIFT_RIGHT FOR BEGIN INSERT DAY_SECOND FILTER 
UNDOFILE PROCEDURE INFILE ELSE MASTER_SSL_CRL VISIBLE QUICK USER GROUPING FILE 
MASTER_SSL MASTER_SSL_CA ADD ALGORITHM ONLY NOW FOUND DAY_HOUR WINDOW DATABASE 
GET_FORMAT DAY_MICROSECOND UPGRADE MONTH DATE_ADD_INTERVAL CURDATE JSON_ARRAYAGG RECURSIVE TABLES MASTER_BIND 
MASTER_SERVER_ID BIGINT FROM AND VARIANCE SQL_CALC_FOUND_ROWS INVOKER POSITION LEAVE PLUGIN 
CHAR RTREE SIGNAL MASTER_SSL_CRLPATH FLUSH NAMES UTC_TIME SIMPLE COLUMN_FORMAT BIT 
DATABASES AUTOEXTEND_SIZE MASTER_AUTO_POSITION MAX_QUERIES_PER_HOUR HAVING NUMBER MASTER DESC PREV RESPECT 
LANGUAGE ALTER READ LINESTRING REDUNDANT MASTER_CONNECT_RETRY AS PROFILE MASTER_RETRY_COUNT LATERAL 
SUM UNCOMMITTED TINYTEXT_SYN RELAYLOG RIGHT MULTIPOINT PREPARE REFERENCE CONSTRAINT_SCHEMA WAIT 
SRID EXPIRE GET_MASTER_PUBLIC_KEY OPTIMIZE DENSE_RANK COLUMNS DIV INDEX STATS_PERSISTENT ASCII 
NEVER CURTIME MASTER_USER CPU TYPE NULL TABLESPACE LAST_VALUE MAX_USER_CONNECTIONS PROXY 
UNLOCK DUAL UNIQUE GROUP_REPLICATION VIEW HASH THEN REDO_BUFFER_SIZE COLLATION TIES 
ORGANIZATION MUTEX TRUE CLONE SECONDARY OF TINYINT PROCESS MATCH ALL 
MODIFY GENERAL TRIM AVG SQL_AFTER_GTIDS OUTER MASTER_LOG_POS TABLE_CHECKSUM ROW_NUMBER AVG_ROW_LENGTH 
SCHEMA_NAME REGEXP ISOLATION RESTART MINUTE MASTER_PASSWORD THAN OUTFILE DYNAMIC HISTOGRAM 
ARRAY ERRORS SECONDARY_LOAD QUERY RENAME UTC_TIMESTAMP TRANSACTION OPTIONAL SMALLINT SECONDARY_UNLOAD 
WITH DATETIME CURSOR_NAME TYPES TEXT STATS_AUTO_RECALC ESCAPED MERGE ONE CUME_DIST 
RANGE UNINSTALL MINUTE_MICROSECOND EXIT CLASS_ORIGIN LAG TRIGGERS STOP VALUE NEXT 
HIGH_PRIORITY FULLTEXT SOUNDS COMMENT PERSIST ROLLBACK GEOMETRY LEADING DO EXCLUDE 
ELSEIF AGGREGATE INSTANCE RESTRICT VALUES GET COLLATE RELAY TIMESTAMP_DIFF MIGRATE 
STRING YEAR MASTER_SSL_VERIFY_SERVER_CERT FOREIGN LOCK CHARSET NAME SERIAL EXPANSION LEAD 
GROUP WORK OR2 OP_COLON IDENTIFIED SWITCHES UNDO NDBCLUSTER UNDEFINED END_OF_INPUT 
OPEN UNDO_BUFFER_SIZE HELP SQL FILE_BLOCK_SIZE TABLE HOUR_SECOND MEDIUMTEXT RELAY_LOG_FILE BACKUP 
ROW_FORMAT COMPONENT PRIVILEGES FLOAT MASTER_DELAY DIAGNOSTICS SECONDARY_ENGINE LIKE SIGNED RELOAD 
RESUME MAX_CONNECTIONS_PER_HOUR REQUIRE DISABLE LOW_PRIORITY OR CONTINUE EXECUTE OPTION MASTER_SSL_CERT 
NOWAIT SNAPSHOT OUT LONG JSON_UNQUOTED_SEPARATOR TEMPORARY INOUT COLUMN NTILE ORDINALITY 
TRUNCATE WEEK LEVEL ENFORCED CONVERT READ_ONLY DIRECTORY INSERT_METHOD HOUR OFFSET 
FIRST BINLOG STATS_SAMPLE_PAGES MOD BTREE RESOURCES RANDOM EXPORT GT OJ 
DISK PATH DATA_SYM END REUSE TINYBLOB CONSTRAINT HOST COUNT MEMBER 
VCPU CALL NCHAR SQLSTATE JOIN REVOKE RETURN HOUR_MINUTE DEALLOCATE USING 
REPLICATE_IGNORE_TABLE SPATIAL SOCKET ADDDATE QUARTER HOSTS NEG ACCESSIBLE ACCOUNT ACTION 
ADD ADMIN AFTER AGAINST AGGREGATE ALL ALGORITHM ALTER ALWAYS ANALYZE 
AND ANY AS ASC ASCII ASENSITIVE AT ATOMIC AUTHORS AUTO_INC 
AUTOEXTEND_SIZE AUTO AVG AVG_ROW_LENGTH BACKUP BEFORE BEGIN_MARIADB BETWEEN BIGINT BINARY 
BINLOG BIT BLOB_MARIADB BLOCK BODY_MARIADB BOOL BOOLEAN BOTH BTREE BY 
BYTE CACHE CALL CASCADE CASCADED CASE CATALOG_NAME CHAIN CHANGE CHANGED 
CHAR CHARSET CHECK CHECKPOINT CHECKSUM CIPHER CLASS_ORIGIN CLIENT CLOB_MARIADB CLOSE 
COALESCE CODE COLLATE COLLATION COLUMN COLUMN_NAME COLUMNS COLUMN_ADD COLUMN_CHECK COLUMN_CREATE 
COLUMN_DELETE COLUMN_GET COMMENT COMMIT COMMITTED COMPACT COMPLETION COMPRESSED CONCURRENT CONDITION 
CONNECTION CONSISTENT CONSTRAINT CONSTRAINT_CATALOG CONSTRAINT_NAME CONSTRAINT_SCHEMA CONTAINS CONTEXT CONTINUE_MARIADB CONTRIBUTORS 
CONVERT CPU CREATE CROSS CUBE CURRENT CURDATE CURRENT_POS CURRENT_ROLE CURTIME 
NOW CURRENT_USER CURSOR CURSOR_NAME CYCLE DATA DATABASE DATABASES DATAFILE DATE 
DATETIME DAY DAY_HOUR DAY_MICROSECOND DAY_MINUTE DAY_SECOND DEALLOCATE DECIMAL DECLARE_MARIADB DEFAULT 
DEFINER DELAYED DELAY_KEY_WRITE DELETE DELETE_DOMAIN_ID DESC DESCRIBE DES_KEY_FILE DETERMINISTIC DIAGNOSTICS 
DIRECTORY DISABLE DISCARD DISK DISTINCT DIV DO DOUBLE DO_DOMAIN_IDS DROP 
DUAL DUMPFILE DUPLICATE DYNAMIC EACH ELSE ELSEIF_MARIADB ELSIF_MARIADB EMPTY ENABLE 
ENCLOSED END ENDS ENGINE ENGINES ENUM ERROR ERRORS ESCAPE ESCAPED 
EVENT EVENTS EVERY EXAMINED EXCEPT EXCHANGE EXCLUDE EXECUTE EXCEPTION_MARIADB EXISTS 
EXIT_MARIADB EXPANSION EXPIRE EXPORT EXTENDED EXTENT_SIZE FALSE FAST FAULTS FEDERATED 
FETCH FILE FIRST FIXED FLOAT FLUSH FOLLOWING FOLLOWS FOR FORCE 
FOREIGN FORMAT FOUND FROM FULL FULLTEXT FUNCTION GENERAL GENERATED GET_FORMAT 
GET GLOBAL GOTO_MARIADB GRANT GRANTS GROUP HANDLER HARD HASH HAVING 
HELP HIGH_PRIORITY HISTORY HOST HOSTS HOUR HOUR_MICROSECOND HOUR_MINUTE HOUR_SECOND ID 
IDENTIFIED IF IGNORE IGNORED IGNORE_DOMAIN_IDS IGNORE_SERVER_IDS IMMEDIATE IMPORT INTERSECT IN 
INCREMENT INDEX INDEXES INFILE INITIAL_SIZE INNER INOUT INSENSITIVE INSERT INSERT_METHOD 
INSTALL INT TINYINT SMALLINT MEDIUMINT INTERVAL INVISIBLE INTO IO RELAY_THREAD 
IPC IS ISOLATION ISOPEN ISSUER ITERATE INVOKER JOIN JSON JSON_TABLE 
KEY KEYS KEY_BLOCK_SIZE KILL LANGUAGE LAST LAST_VALUE LASTVAL LEADING LEAVE 
LEAVES LEFT LESS LEVEL LIKE LIMIT LINEAR LINES LIST LOAD 
LOCAL LOCK LOCKED LOCKS LOGFILE LOGS LONG LONGBLOB LONGTEXT LOOP 
LOW_PRIORITY MASTER MASTER_CONNECT_RETRY MASTER_DELAY MASTER_GTID_POS MASTER_HOST MASTER_LOG_FILE MASTER_LOG_POS MASTER_PASSWORD MASTER_PORT 
MASTER_SERVER_ID MASTER_SSL MASTER_SSL_CA MASTER_SSL_CAPATH MASTER_SSL_CERT MASTER_SSL_CIPHER MASTER_SSL_CRL MASTER_SSL_CRLPATH MASTER_SSL_KEY MASTER_SSL_VERIFY_SERVER_CERT 
MASTER_USER MASTER_USE_GTID MASTER_HEARTBEAT_PERIOD MATCH MAX_CONNECTIONS_PER_HOUR MAX_QUERIES_PER_HOUR MAX_ROWS MAX_SIZE MAX_STATEMENT_TIME MAX_UPDATES_PER_HOUR 
MAX_USER_CONNECTIONS MAXVALUE MEDIUM MEDIUMBLOB MEDIUMTEXT MEMORY MERGE MESSAGE_TEXT MICROSECOND MIGRATE 
MINUS_ORACLE MINUTE MINUTE_MICROSECOND MINUTE_SECOND MINVALUE MIN_ROWS MOD MODE MODIFIES MODIFY 
MONITOR MONTH MUTEX MYSQL MYSQL_ERRNO NAME NAMES NATIONAL NATURAL NCHAR 
NESTED NEVER NEW NEXT NEXTVAL NO NOMAXVALUE NOMINVALUE NOCACHE NOCYCLE 
NO_WAIT NOWAIT NODEGROUP NONE NOT NOTFOUND NO_WRITE_TO_BINLOG NULL NUMBER_MARIADB NUMERIC 
NVARCHAR OF OFFSET OLD_PASSWORD ON ONE ONLINE ONLY OPEN OPTIMIZE 
OPTIONS OPTION OPTIONALLY OR ORDER ORDINALITY OTHERS_MARIADB OUT OUTER OUTFILE 
OVER OVERLAPS OWNER PACKAGE_MARIADB PACK_KEYS PAGE PAGE_CHECKSUM PARSER PARSE_VCOL_EXPR PATH 
PERIOD PARTIAL PARTITION PARTITIONING PARTITIONS PASSWORD PERSISTENT PHASE PLUGIN PLUGINS 
PORT PORTION PRECEDES PRECEDING PRECISION PREPARE PRESERVE PREV PREVIOUS PRIMARY 
PRIVILEGES PROCEDURE PROCESS PROCESSLIST PROFILE PROFILES PROXY PURGE QUARTER QUERY 
QUICK RAISE_MARIADB RANGE RAW_MARIADB READ READ_ONLY READ_WRITE READS REAL REBUILD 
RECOVER RECURSIVE REDO_BUFFER_SIZE REDOFILE REDUNDANT REFERENCES REGEXP RELAY RELAYLOG RELAY_LOG_FILE 
RELAY_LOG_POS RELEASE RELOAD REMOVE RENAME REORGANIZE REPAIR REPEATABLE REPLACE REPLAY 
SLAVE SLAVES SLAVE_POS REPLICATION REPEAT REQUIRE RESET RESIGNAL RESTART RESTORE 
RESTRICT RESUME RETURNED_SQLSTATE RETURN_MARIADB RETURNING RETURNS REUSE REVERSE REVOKE RIGHT 
ROLE ROLLBACK ROLLUP ROUTINE ROW ROWCOUNT ROWNUM ROWS ROWTYPE_MARIADB ROW_COUNT 
ROW_FORMAT RTREE SAVEPOINT SCHEDULE SCHEMA_NAME SECOND SECOND_MICROSECOND SECURITY SELECT SENSITIVE 
SEPARATOR SEQUENCE SERIAL SERIALIZABLE SESSION SERVER SET SETVAL SHARE SHOW 
SHUTDOWN SIGNAL SIGNED SIMPLE SKIP SLOW SNAPSHOT SOCKET SOFT SONAME 
SOUNDS SOURCE STAGE STORED SPATIAL SPECIFIC REF_SYSTEM_ID SQL SQLEXCEPTION SQLSTATE 
SQLWARNING SQL_BIG_RESULT SQL_BUFFER_RESULT SQL_CACHE SQL_CALC_FOUND_ROWS SQL_NO_CACHE SQL_SMALL_RESULT SQL_THREAD WEEK YEAR 
SSL START STARTING STARTS STATEMENT STATS_AUTO_RECALC STATS_PERSISTENT STATS_SAMPLE_PAGES STATUS STOP 
STORAGE STRAIGHT_JOIN STRING SUBCLASS_ORIGIN SUBJECT SUBPARTITION SUBPARTITIONS SUPER SUSPEND SWAPS 
SWITCHES SYSDATE SYSTEM SYSTEM_TIME TABLE TABLE_NAME TABLES TABLESPACE TABLE_CHECKSUM TEMPORARY 
TEMPTABLE TERMINATED TEXT THAN THEN TIES TIME TIMESTAMP TIMESTAMP_ADD TIMESTAMP_DIFF 
TINYBLOB TINYTEXT TO TRAILING TRANSACTION TRANSACTIONAL THREADS TRIGGER TRIGGERS TRUE 
TRUNCATE TYPE TYPES UNBOUNDED UNCOMMITTED UNDEFINED UNDO_BUFFER_SIZE UNDOFILE UNDO UNICODE 
UNION UNIQUE UNKNOWN UNLOCK UNINSTALL UNSIGNED UNTIL UPDATE UPGRADE USAGE 
USE USER RESOURCES USE_FRM USING UTC_DATE UTC_TIME UTC_TIMESTAMP VALUE VALUES 
VARBINARY VARCHAR VARCHAR2_MARIADB VARIABLES VARYING VIA VIEW VIRTUAL VISIBLE VERSIONING 
WAIT WARNINGS WEIGHT_STRING WHEN WHERE WHILE WINDOW WITH WITHIN WITHOUT 
WORK WRAPPER WRITE X509 XOR XA XML YEAR_MONTH ZEROFILL ADDDATE 
ADD_MONTHS BIT_AND BIT_OR BIT_XOR CAST COUNT CUME_DIST DATE_ADD_INTERVAL DATE_SUB_INTERVAL DATE_FORMAT 
DECODE_MARIADB DENSE_RANK EXTRACT FIRST_VALUE GROUP_CONCAT JSON_ARRAYAGG JSON_OBJECTAGG LAG LEAD MAX 
MEDIAN SUBSTRING MIN NTH_VALUE NTILE POSITION PERCENT_RANK PERCENTILE_CONT PERCENTILE_DISC RANK 
ROW_NUMBER STD STDDEV_SAMP SUBDATE SUM TRIM TRIM_ORACLE VARIANCE VAR_SAMP OR2 
AND_AND LE NE GE SHIFT_LEFT SHIFT_RIGHT EQUAL OP_COLON OP_SEMI 


%token <sval> IDENT 

%token <ival> INTNUM 
%token <sval> NAME_OB 
%token <sval> DATE_VALUE 
%token <sval> TIMESTAMP_VALUE 
%token <fval> DECIMAL_VAL 
%token <sval> SYSTEM_VARIABLE 
%token <sval> USER_VARIABLE 
%token <sval> HEX_STRING_VALUE
%token <sval> BOOL_VALUE
%token <sval> STRING_VALUE
%token <sval> IDENTIFIER


%type <sp_unlabeled_control_t> sp_unlabeled_control
%type <alter_undo_tablespace_stmt_t> alter_undo_tablespace_stmt
%type <lock_t> lock
%type <opt_ll_default_t> opt_ll_default
%type <opt_num_subparts_t> opt_num_subparts
%type <predicate_t> predicate
%type <opt_natural_language_mode_t> opt_natural_language_mode
%type <opt_and_t> opt_and
%type <alter_algorithm_option_value_t> alter_algorithm_option_value
%type <opt_table_alias_t> opt_table_alias
%type <update_list_t> update_list
%type <ascii_t> ascii
%type <opt_window_order_by_clause_t> opt_window_order_by_clause
%type <spatial_type_t> spatial_type
%type <delete_stmt_t> delete_stmt
%type <expr_t> expr
%type <drop_procedure_stmt_t> drop_procedure_stmt
%type <ident_string_list_t> ident_string_list
%type <simple_target_specification_t> simple_target_specification
%type <view_or_trigger_or_sp_or_event_t> view_or_trigger_or_sp_or_event
%type <ts_option_wait_t> ts_option_wait
%type <ignore_server_id_t> ignore_server_id
%type <opt_null_treatment_t> opt_null_treatment
%type <resignal_stmt_t> resignal_stmt
%type <sp_opt_fetch_noise_t> sp_opt_fetch_noise
%type <privilege_check_def_t> privilege_check_def
%type <opt_alter_table_actions_t> opt_alter_table_actions
%type <query_expression_t> query_expression
%type <opt_with_roles_t> opt_with_roles
%type <comp_op_t> comp_op
%type <trg_event_t> trg_event
%type <sp_decls_t> sp_decls
%type <udf_expr_list_t> udf_expr_list
%type <ident_list_t> ident_list
%type <set_role_stmt_t> set_role_stmt
%type <sp_elseifs_t> sp_elseifs
%type <view_check_option_t> view_check_option
%type <logfile_group_option_t> logfile_group_option
%type <opt_ref_list_t> opt_ref_list
%type <all_or_any_t> all_or_any
%type <window_frame_between_t> window_frame_between
%type <index_hint_definition_t> index_hint_definition
%type <trigger_action_order_t> trigger_action_order
%type <and_t> and
%type <key_part_with_expression_t> key_part_with_expression
%type <unlock_t> unlock
%type <now_or_signed_literal_t> now_or_signed_literal
%type <lvalue_ident_t> lvalue_ident
%type <update_stmt_t> update_stmt
%type <udf_tail_t> udf_tail
%type <bool_value_t> bool_value
%type <field_def_t> field_def
%type <opt_on_empty_t> opt_on_empty
%type <table_reference_list_t> table_reference_list
%type <ts_datafile_t> ts_datafile
%type <literal_t> literal
%type <ts_option_nodegroup_t> ts_option_nodegroup
%type <do_stmt_t> do_stmt
%type <opt_db_t> opt_db
%type <column_attribute_t> column_attribute
%type <analyze_table_stmt_t> analyze_table_stmt
%type <row_types_t> row_types
%type <require_list_t> require_list
%type <order_expr_t> order_expr
%type <view_algorithm_t> view_algorithm
%type <opt_low_priority_t> opt_low_priority
%type <not_t> not
%type <filter_def_t> filter_def
%type <opt_suspend_t> opt_suspend
%type <filter_db_ident_t> filter_db_ident
%type <sql_stmt_t> sql_stmt
%type <drop_user_stmt_t> drop_user_stmt
%type <role_ident_t> role_ident
%type <sp_c_chistics_t> sp_c_chistics
%type <alter_commands_modifier_t> alter_commands_modifier
%type <partition_clause_t> partition_clause
%type <alter_event_stmt_t> alter_event_stmt
%type <opt_comma_t> opt_comma
%type <part_option_t> part_option
%type <if_exists_t> if_exists
%type <outer_join_type_t> outer_join_type
%type <sp_proc_stmt_t> sp_proc_stmt
%type <limit_option_t> limit_option
%type <profile_def_t> profile_def
%type <signal_condition_information_item_name_t> signal_condition_information_item_name
%type <name_ob_t> name_ob
%type <opt_window_frame_exclusion_t> opt_window_frame_exclusion
%type <install_t> install
%type <drop_function_stmt_t> drop_function_stmt
%type <alter_view_stmt_t> alter_view_stmt
%type <system_variable_t> system_variable
%type <searched_when_clause_list_t> searched_when_clause_list
%type <optional_braces_t> optional_braces
%type <slave_user_name_opt_t> slave_user_name_opt
%type <cast_type_t> cast_type
%type <deallocate_or_drop_t> deallocate_or_drop
%type <option_value_list_t> option_value_list
%type <select_options_t> select_options
%type <definer_t> definer
%type <start_t> start
%type <group_replication_t> group_replication
%type <value_or_values_t> value_or_values
%type <opt_key_algo_t> opt_key_algo
%type <sp_unlabeled_block_t> sp_unlabeled_block
%type <window_definition_list_t> window_definition_list
%type <from_tables_t> from_tables
%type <master_def_t> master_def
%type <numeric_type_t> numeric_type
%type <create_table_stmt_t> create_table_stmt
%type <opt_acl_type_t> opt_acl_type
%type <searched_case_stmt_t> searched_case_stmt
%type <undo_tablespace_option_t> undo_tablespace_option
%type <signed_num_t> signed_num
%type <execute_t> execute
%type <alter_instance_stmt_t> alter_instance_stmt
%type <opt_limit_clause_t> opt_limit_clause
%type <filter_table_ident_t> filter_table_ident
%type <ident_keywords_ambiguous_2_labels_t> ident_keywords_ambiguous_2_labels
%type <opt_load_data_charset_t> opt_load_data_charset
%type <window_definition_t> window_definition
%type <size_number_t> size_number
%type <handler_scan_function_t> handler_scan_function
%type <sp_proc_stmt_iterate_t> sp_proc_stmt_iterate
%type <ts_option_comment_t> ts_option_comment
%type <sp_chistic_t> sp_chistic
%type <text_string_validated_t> text_string_validated
%type <sp_name_t> sp_name
%type <alter_order_list_t> alter_order_list
%type <load_stmt_t> load_stmt
%type <opt_storage_t> opt_storage
%type <merge_insert_types_t> merge_insert_types
%type <uninstall_t> uninstall
%type <default_collation_t> default_collation
%type <alter_procedure_stmt_t> alter_procedure_stmt
%type <show_param_t> show_param
%type <sp_proc_stmt_statement_t> sp_proc_stmt_statement
%type <line_term_t> line_term
%type <part_value_item_t> part_value_item
%type <repair_table_stmt_t> repair_table_stmt
%type <bool_pri_t> bool_pri
%type <opt_gconcat_separator_t> opt_gconcat_separator
%type <purge_option_t> purge_option
%type <flush_options_t> flush_options
%type <opt_all_t> opt_all
%type <opt_ev_comment_t> opt_ev_comment
%type <table_to_table_list_t> table_to_table_list
%type <filter_string_list_t> filter_string_list
%type <into_destination_t> into_destination
%type <opt_use_partition_t> opt_use_partition
%type <alter_logfile_stmt_t> alter_logfile_stmt
%type <opt_checksum_type_t> opt_checksum_type
%type <inner_join_type_t> inner_join_type
%type <columns_clause_t> columns_clause
%type <simple_ident_t> simple_ident
%type <slave_connection_opts_t> slave_connection_opts
%type <binlog_in_t> binlog_in
%type <geometry_function_t> geometry_function
%type <transaction_characteristics_t> transaction_characteristics
%type <filter_wild_db_table_string_t> filter_wild_db_table_string
%type <transaction_access_mode_types_t> transaction_access_mode_types
%type <sp_block_content_t> sp_block_content
%type <role_keyword_t> role_keyword
%type <opt_spatial_index_options_t> opt_spatial_index_options
%type <condition_information_item_name_t> condition_information_item_name
%type <ts_option_file_block_size_t> ts_option_file_block_size
%type <key_cache_name_t> key_cache_name
%type <opt_ev_status_t> opt_ev_status
%type <udf_expr_t> udf_expr
%type <sp_opt_default_t> sp_opt_default
%type <reset_options_t> reset_options
%type <use_partition_t> use_partition
%type <fields_or_vars_t> fields_or_vars
%type <sp_proc_stmt_fetch_t> sp_proc_stmt_fetch
%type <role_ident_or_text_t> role_ident_or_text
%type <query_specification_t> query_specification
%type <lines_or_rows_t> lines_or_rows
%type <sp_pdparam_list_t> sp_pdparam_list
%type <field_term_list_t> field_term_list
%type <sp_proc_stmt_open_t> sp_proc_stmt_open
%type <searched_when_clause_t> searched_when_clause
%type <opt_index_type_clause_t> opt_index_type_clause
%type <opt_alter_command_list_t> opt_alter_command_list
%type <alter_table_stmt_t> alter_table_stmt
%type <default_encryption_t> default_encryption
%type <sp_decl_t> sp_decl
%type <flush_t> flush
%type <where_clause_t> where_clause
%type <opt_num_parts_t> opt_num_parts
%type <name_list_t> name_list
%type <opt_start_transaction_option_list_t> opt_start_transaction_option_list
%type <opt_order_clause_t> opt_order_clause
%type <opt_datadir_ssl_t> opt_datadir_ssl
%type <lg_undofile_t> lg_undofile
%type <opt_to_t> opt_to
%type <opt_into_t> opt_into
%type <opt_delete_option_t> opt_delete_option
%type <opt_ignore_lines_t> opt_ignore_lines
%type <alter_user_command_t> alter_user_command
%type <jt_on_response_t> jt_on_response
%type <show_t> show
%type <schema_t> schema
%type <execute_var_ident_t> execute_var_ident
%type <opt_match_clause_t> opt_match_clause
%type <opt_force_t> opt_force
%type <locking_clause_list_t> locking_clause_list
%type <user_list_t> user_list
%type <table_ident_opt_wild_t> table_ident_opt_wild
%type <diagnostics_information_t> diagnostics_information
%type <else_clause_opt_t> else_clause_opt
%type <default_role_clause_t> default_role_clause
%type <create_index_stmt_t> create_index_stmt
%type <opt_values_t> opt_values
%type <opt_field_term_t> opt_field_term
%type <get_diagnostics_t> get_diagnostics
%type <filter_db_pair_list_t> filter_db_pair_list
%type <sp_pdparams_t> sp_pdparams
%type <sp_opt_label_t> sp_opt_label
%type <rename_list_t> rename_list
%type <no_definer_tail_t> no_definer_tail
%type <commit_t> commit
%type <condition_information_t> condition_information
%type <slave_plugin_dir_opt_t> slave_plugin_dir_opt
%type <opt_field_length_t> opt_field_length
%type <statement_information_item_name_t> statement_information_item_name
%type <keycache_list_t> keycache_list
%type <opt_derived_column_list_t> opt_derived_column_list
%type <line_term_list_t> line_term_list
%type <index_type_t> index_type
%type <variable_aux_t> variable_aux
%type <opt_key_definition_t> opt_key_definition
%type <charset_name_t> charset_name
%type <opt_cache_key_list_t> opt_cache_key_list
%type <common_index_option_t> common_index_option
%type <windowing_clause_t> windowing_clause
%type <opt_ordering_direction_t> opt_ordering_direction
%type <opt_var_type_t> opt_var_type
%type <user_variable_t> user_variable
%type <opt_var_ident_type_t> opt_var_ident_type
%type <opt_precision_t> opt_precision
%type <isolation_types_t> isolation_types
%type <opt_logfile_group_name_t> opt_logfile_group_name
%type <query_primary_t> query_primary
%type <nvarchar_t> nvarchar
%type <execute_using_t> execute_using
%type <grouping_operation_t> grouping_operation
%type <sub_part_definition_t> sub_part_definition
%type <bit_expr_t> bit_expr
%type <table_constraint_def_t> table_constraint_def
%type <ident_keywords_ambiguous_3_roles_t> ident_keywords_ambiguous_3_roles
%type <alter_tablespace_stmt_t> alter_tablespace_stmt
%type <not2_t> not2
%type <opt_drop_ts_options_t> opt_drop_ts_options
%type <index_options_t> index_options
%type <select_stmt_with_into_t> select_stmt_with_into
%type <ts_option_undo_buffer_size_t> ts_option_undo_buffer_size
%type <standalone_alter_commands_t> standalone_alter_commands
%type <window_spec_details_t> window_spec_details
%type <opt_ident_t> opt_ident
%type <opt_savepoint_t> opt_savepoint
%type <values_t> values
%type <index_hints_list_t> index_hints_list
%type <vcpu_range_spec_list_t> vcpu_range_spec_list
%type <sp_if_t> sp_if
%type <opt_ev_on_completion_t> opt_ev_on_completion
%type <prepare_src_t> prepare_src
%type <simple_statement_or_begin_t> simple_statement_or_begin
%type <server_option_t> server_option
%type <opt_resource_group_vcpu_list_t> opt_resource_group_vcpu_list
%type <keycache_stmt_t> keycache_stmt
%type <default_charset_t> default_charset
%type <option_value_t> option_value
%type <ident_keyword_t> ident_keyword
%type <opt_privileges_t> opt_privileges
%type <alter_list_t> alter_list
%type <opt_primary_t> opt_primary
%type <savepoint_t> savepoint
%type <opt_no_write_to_binlog_t> opt_no_write_to_binlog
%type <opt_alter_tablespace_options_t> opt_alter_tablespace_options
%type <key_usage_element_t> key_usage_element
%type <create_resource_group_stmt_t> create_resource_group_stmt
%type <from_clause_t> from_clause
%type <opt_set_var_ident_type_t> opt_set_var_ident_type
%type <opt_sub_part_t> opt_sub_part
%type <opt_mi_repair_types_t> opt_mi_repair_types
%type <hex_string_value_t> hex_string_value
%type <opt_expr_t> opt_expr
%type <opt_component_t> opt_component
%type <grant_t> grant
%type <subquery_t> subquery
%type <mi_check_types_t> mi_check_types
%type <function_call_generic_t> function_call_generic
%type <check_table_stmt_t> check_table_stmt
%type <role_or_privilege_list_t> role_or_privilege_list
%type <with_list_t> with_list
%type <trigger_follows_precedes_clause_t> trigger_follows_precedes_clause
%type <text_string_sys_t> text_string_sys
%type <alter_list_item_t> alter_list_item
%type <server_options_list_t> server_options_list
%type <ws_num_codepoints_t> ws_num_codepoints
%type <opt_ignore_t> opt_ignore
%type <opt_outer_t> opt_outer
%type <opt_resource_group_enable_disable_t> opt_resource_group_enable_disable
%type <temporal_literal_t> temporal_literal
%type <opt_sub_partition_t> opt_sub_partition
%type <mi_repair_type_t> mi_repair_type
%type <drop_view_stmt_t> drop_view_stmt
%type <filter_table_list_t> filter_table_list
%type <float_options_t> float_options
%type <intnum_t> intnum
%type <opt_temporary_t> opt_temporary
%type <slave_until_t> slave_until
%type <ev_starts_t> ev_starts
%type <opt_convert_xid_t> opt_convert_xid
%type <opt_references_t> opt_references
%type <precision_t> precision
%type <in_sum_expr_t> in_sum_expr
%type <create_database_option_t> create_database_option
%type <lvalue_keyword_t> lvalue_keyword
%type <show_engine_param_t> show_engine_param
%type <type_datetime_precision_t> type_datetime_precision
%type <opt_field_or_var_spec_t> opt_field_or_var_spec
%type <user_ident_or_text_t> user_ident_or_text
%type <table_ident_t> table_ident
%type <param_marker_t> param_marker
%type <label_keyword_t> label_keyword
%type <describe_stmt_t> describe_stmt
%type <key_or_index_t> key_or_index
%type <window_func_call_t> window_func_call
%type <standalone_alter_table_action_t> standalone_alter_table_action
%type <opt_full_t> opt_full
%type <view_replace_t> view_replace
%type <ulong_num_t> ulong_num
%type <view_select_t> view_select
%type <sp_labeled_control_t> sp_labeled_control
%type <drop_srs_stmt_t> drop_srs_stmt
%type <sf_tail_t> sf_tail
%type <opt_index_hints_list_t> opt_index_hints_list
%type <signal_stmt_t> signal_stmt
%type <order_clause_t> order_clause
%type <check_constraint_t> check_constraint
%type <string_value_t> string_value
%type <start_option_value_list_following_option_type_t> start_option_value_list_following_option_type
%type <opt_num_buckets_t> opt_num_buckets
%type <duplicate_t> duplicate
%type <ev_sql_stmt_inner_t> ev_sql_stmt_inner
%type <opt_ssl_t> opt_ssl
%type <connect_option_t> connect_option
%type <opt_filter_table_list_t> opt_filter_table_list
%type <sp_cond_t> sp_cond
%type <storage_media_t> storage_media
%type <slave_until_opts_t> slave_until_opts
%type <insert_lock_option_t> insert_lock_option
%type <common_table_expr_t> common_table_expr
%type <option_value_following_option_type_t> option_value_following_option_type
%type <user_t> user
%type <thread_id_list_options_t> thread_id_list_options
%type <window_name_t> window_name
%type <old_or_new_charset_name_t> old_or_new_charset_name
%type <interval_t> interval
%type <sp_c_chistic_t> sp_c_chistic
%type <ev_alter_on_schedule_completion_t> ev_alter_on_schedule_completion
%type <trigger_tail_t> trigger_tail
%type <as_create_query_expression_t> as_create_query_expression
%type <part_value_list_t> part_value_list
%type <create_t> create
%type <begin_stmt_t> begin_stmt
%type <opt_one_phase_t> opt_one_phase
%type <sp_fetch_list_t> sp_fetch_list
%type <data_or_xml_t> data_or_xml
%type <view_suid_t> view_suid
%type <into_clause_t> into_clause
%type <timestamp_value_t> timestamp_value
%type <connect_options_t> connect_options
%type <ident_list_arg_t> ident_list_arg
%type <opt_filter_string_list_t> opt_filter_string_list
%type <opt_local_t> opt_local
%type <option_value_no_option_type_t> option_value_no_option_type
%type <all_or_alt_part_name_list_t> all_or_alt_part_name_list
%type <alter_lock_option_t> alter_lock_option
%type <alter_commands_modifier_list_t> alter_commands_modifier_list
%type <key_list_t> key_list
%type <opt_column_attribute_list_t> opt_column_attribute_list
%type <opt_transaction_access_mode_t> opt_transaction_access_mode
%type <condition_information_item_t> condition_information_item
%type <ts_option_encryption_t> ts_option_encryption
%type <drop_logfile_stmt_t> drop_logfile_stmt
%type <ident_t> ident
%type <alter_database_stmt_t> alter_database_stmt
%type <ident_keywords_ambiguous_4_system_variables_t> ident_keywords_ambiguous_4_system_variables
%type <or_t> or
%type <column_def_t> column_def
%type <table_reference_t> table_reference
%type <sp_tail_t> sp_tail
%type <opt_where_clause_t> opt_where_clause
%type <ts_option_max_size_t> ts_option_max_size
%type <role_t> role
%type <text_string_t> text_string
%type <window_frame_start_t> window_frame_start
%type <field_options_t> field_options
%type <alter_table_partition_options_t> alter_table_partition_options
%type <table_to_table_t> table_to_table
%type <ev_on_completion_t> ev_on_completion
%type <ordering_direction_t> ordering_direction
%type <user_func_t> user_func
%type <lock_strength_t> lock_strength
%type <explain_stmt_t> explain_stmt
%type <with_validation_t> with_validation
%type <opt_fulltext_index_options_t> opt_fulltext_index_options
%type <opt_with_clause_t> opt_with_clause
%type <statement_information_item_t> statement_information_item
%type <single_table_parens_t> single_table_parens
%type <window_name_or_spec_t> window_name_or_spec
%type <collation_name_t> collation_name
%type <opt_show_cmd_type_t> opt_show_cmd_type
%type <mi_repair_types_t> mi_repair_types
%type <opt_logfile_group_options_t> opt_logfile_group_options
%type <init_lex_create_info_t> init_lex_create_info
%type <opt_delete_options_t> opt_delete_options
%type <opt_locking_clause_list_t> opt_locking_clause_list
%type <visibility_t> visibility
%type <load_data_set_list_t> load_data_set_list
%type <opt_wild_or_where_t> opt_wild_or_where
%type <alter_instance_action_t> alter_instance_action
%type <opt_column_list_t> opt_column_list
%type <joined_table_parens_t> joined_table_parens
%type <alter_user_stmt_t> alter_user_stmt
%type <slave_user_pass_opt_t> slave_user_pass_opt
%type <drop_undo_tablespace_stmt_t> drop_undo_tablespace_stmt
%type <binlog_base64_event_t> binlog_base64_event
%type <opt_filter_db_list_t> opt_filter_db_list
%type <create_user_list_t> create_user_list
%type <option_type_t> option_type
%type <opt_line_term_t> opt_line_term
%type <kill_option_t> kill_option
%type <opt_index_name_and_type_t> opt_index_name_and_type
%type <real_ulonglong_num_t> real_ulonglong_num
%type <window_frame_units_t> window_frame_units
%type <text_string_filesystem_t> text_string_filesystem
%type <master_reset_options_t> master_reset_options
%type <table_element_list_t> table_element_list
%type <fulltext_index_options_t> fulltext_index_options
%type <sql_statement_t> sql_statement
%type <window_spec_t> window_spec
%type <opt_ev_rename_to_t> opt_ev_rename_to
%type <import_stmt_t> import_stmt
%type <event_tail_t> event_tail
%type <opt_constraint_name_t> opt_constraint_name
%type <label_ident_t> label_ident
%type <alter_algorithm_option_t> alter_algorithm_option
%type <ternary_option_t> ternary_option
%type <locking_clause_t> locking_clause
%type <constraint_enforcement_t> constraint_enforcement
%type <group_list_t> group_list
%type <profile_defs_t> profile_defs
%type <drop_database_stmt_t> drop_database_stmt
%type <set_expr_or_default_t> set_expr_or_default
%type <opt_column_t> opt_column
%type <describe_command_t> describe_command
%type <field_term_t> field_term
%type <table_reference_list_parens_t> table_reference_list_parens
%type <empty_select_options_t> empty_select_options
%type <ident_keywords_ambiguous_1_roles_and_labels_t> ident_keywords_ambiguous_1_roles_and_labels
%type <insert_query_expression_t> insert_query_expression
%type <character_set_t> character_set
%type <vcpu_num_or_range_t> vcpu_num_or_range
%type <simple_when_clause_list_t> simple_when_clause_list
%type <lock_option_t> lock_option
%type <simple_case_stmt_t> simple_case_stmt
%type <drop_ts_option_t> drop_ts_option
%type <flush_options_list_t> flush_options_list
%type <sp_decl_idents_t> sp_decl_idents
%type <union_option_t> union_option
%type <nchar_t> nchar
%type <thread_id_list_t> thread_id_list
%type <opt_simple_limit_t> opt_simple_limit
%type <row_subquery_t> row_subquery
%type <opt_value_t> opt_value
%type <select_var_ident_t> select_var_ident
%type <set_t> set
%type <drop_trigger_stmt_t> drop_trigger_stmt
%type <opt_from_first_last_t> opt_from_first_last
%type <opt_index_lock_and_algorithm_t> opt_index_lock_and_algorithm
%type <opt_filter_db_pair_list_t> opt_filter_db_pair_list
%type <xid_t> xid
%type <ev_ends_t> ev_ends
%type <alter_logfile_group_option_t> alter_logfile_group_option
%type <flush_option_t> flush_option
%type <text_string_sys_nonewline_t> text_string_sys_nonewline
%type <opt_place_t> opt_place
%type <opt_collate_t> opt_collate
%type <opt_create_database_options_t> opt_create_database_options
%type <ev_sql_stmt_t> ev_sql_stmt
%type <preload_list_t> preload_list
%type <opt_group_clause_t> opt_group_clause
%type <set_resource_group_stmt_t> set_resource_group_stmt
%type <when_list_t> when_list
%type <opt_ev_sql_stmt_t> opt_ev_sql_stmt
%type <restart_server_stmt_t> restart_server_stmt
%type <single_table_t> single_table
%type <table_subquery_t> table_subquery
%type <opt_from_clause_t> opt_from_clause
%type <start_transaction_option_list_t> start_transaction_option_list
%type <opt_end_of_input_t> opt_end_of_input
%type <limit_clause_t> limit_clause
%type <opt_part_defs_t> opt_part_defs
%type <esc_table_reference_t> esc_table_reference
%type <variable_t> variable
%type <num_literal_t> num_literal
%type <release_t> release
%type <opt_expr_list_t> opt_expr_list
%type <varchar_t> varchar
%type <alter_server_stmt_t> alter_server_stmt
%type <old_or_new_charset_name_or_default_t> old_or_new_charset_name_or_default
%type <data_value_t> data_value
%type <opt_as_t> opt_as
%type <explainable_stmt_t> explainable_stmt
%type <help_t> help
%type <ident_or_text_t> ident_or_text
%type <tablespace_option_t> tablespace_option
%type <opt_resource_group_priority_t> opt_resource_group_priority
%type <part_def_list_t> part_def_list
%type <slave_plugin_auth_opt_t> slave_plugin_auth_opt
%type <table_or_tables_t> table_or_tables
%type <select_item_list_t> select_item_list
%type <opt_having_clause_t> opt_having_clause
%type <grouping_expr_t> grouping_expr
%type <ident_keywords_unambiguous_t> ident_keywords_unambiguous
%type <table_lock_t> table_lock
%type <expr_or_default_t> expr_or_default
%type <opt_not_t> opt_not
%type <change_t> change
%type <signal_information_item_list_t> signal_information_item_list
%type <opt_charset_with_opt_binary_t> opt_charset_with_opt_binary
%type <equal_t> equal
%type <trg_action_time_t> trg_action_time
%type <opt_duplicate_t> opt_duplicate
%type <ts_option_autoextend_size_t> ts_option_autoextend_size
%type <alter_user_t> alter_user
%type <decimal_val_t> decimal_val
%type <shutdown_stmt_t> shutdown_stmt
%type <function_call_keyword_t> function_call_keyword
%type <create_role_stmt_t> create_role_stmt
%type <kill_t> kill
%type <opt_duplicate_as_qe_t> opt_duplicate_as_qe
%type <fulltext_options_t> fulltext_options
%type <simple_ident_list_t> simple_ident_list
%type <opt_profile_defs_t> opt_profile_defs
%type <query_expression_or_parens_t> query_expression_or_parens
%type <filter_defs_t> filter_defs
%type <gorder_list_t> gorder_list
%type <opt_undo_tablespace_options_t> opt_undo_tablespace_options
%type <insert_values_t> insert_values
%type <opt_describe_column_t> opt_describe_column
%type <replace_stmt_t> replace_stmt
%type <part_option_list_t> part_option_list
%type <opt_replace_password_t> opt_replace_password
%type <sp_hcond_t> sp_hcond
%type <interval_time_stamp_t> interval_time_stamp
%type <binlog_from_t> binlog_from
%type <opt_account_lock_password_expire_option_t> opt_account_lock_password_expire_option
%type <opt_extended_t> opt_extended
%type <option_value_list_continued_t> option_value_list_continued
%type <grant_ident_t> grant_ident
%type <start_slave_opts_t> start_slave_opts
%type <locked_row_action_t> locked_row_action
%type <opt_restrict_t> opt_restrict
%type <slave_t> slave
%type <select_alias_t> select_alias
%type <sp_fdparam_list_t> sp_fdparam_list
%type <index_hint_type_t> index_hint_type
%type <update_elem_t> update_elem
%type <sp_opt_inout_t> sp_opt_inout
%type <ts_option_redo_buffer_size_t> ts_option_redo_buffer_size
%type <opt_on_update_delete_t> opt_on_update_delete
%type <opt_window_frame_clause_t> opt_window_frame_clause
%type <table_factor_t> table_factor
%type <signal_allowed_expr_t> signal_allowed_expr
%type <ts_option_extent_size_t> ts_option_extent_size
%type <alter_lock_option_value_t> alter_lock_option_value
%type <opt_set_signal_information_t> opt_set_signal_information
%type <opt_ignore_leaves_t> opt_ignore_leaves
%type <opt_account_lock_password_expire_options_t> opt_account_lock_password_expire_options
%type <table_element_t> table_element
%type <opt_of_t> opt_of
%type <sum_expr_t> sum_expr
%type <deallocate_t> deallocate
%type <slave_reset_options_t> slave_reset_options
%type <alter_tablespace_option_list_t> alter_tablespace_option_list
%type <create_srs_stmt_t> create_srs_stmt
%type <spatial_index_options_t> spatial_index_options
%type <alter_function_stmt_t> alter_function_stmt
%type <load_data_lock_t> load_data_lock
%type <opt_grant_option_t> opt_grant_option
%type <opt_bin_mod_t> opt_bin_mod
%type <opt_index_options_t> opt_index_options
%type <with_clause_t> with_clause
%type <jt_column_type_t> jt_column_type
%type <reset_option_t> reset_option
%type <opt_create_table_options_etc_t> opt_create_table_options_etc
%type <logfile_group_option_list_t> logfile_group_option_list
%type <opt_existing_window_name_t> opt_existing_window_name
%type <jt_column_t> jt_column
%type <opt_constraint_enforcement_t> opt_constraint_enforcement
%type <part_value_item_list_t> part_value_item_list
%type <signal_value_t> signal_value
%type <transaction_access_mode_t> transaction_access_mode
%type <natural_join_type_t> natural_join_type
%type <opt_ts_datafile_name_t> opt_ts_datafile_name
%type <alter_order_item_t> alter_order_item
%type <derived_table_t> derived_table
%type <rename_t> rename
%type <prepare_t> prepare
%type <opt_work_t> opt_work
%type <opt_explain_format_type_t> opt_explain_format_type
%type <handler_rkey_function_t> handler_rkey_function
%type <begin_or_start_t> begin_or_start
%type <dec_num_error_t> dec_num_error
%type <handler_stmt_t> handler_stmt
%type <identifier_t> identifier
%type <alter_resource_group_stmt_t> alter_resource_group_stmt
%type <string_list_t> string_list
%type <purge_options_t> purge_options
%type <execute_var_list_t> execute_var_list
%type <real_type_t> real_type
%type <sp_handler_type_t> sp_handler_type
%type <undo_tablespace_state_t> undo_tablespace_state
%type <from_or_in_t> from_or_in
%type <view_replace_or_algorithm_t> view_replace_or_algorithm
%type <select_option_list_t> select_option_list
%type <opt_wild_t> opt_wild
%type <table_lock_list_t> table_lock_list
%type <text_string_literal_t> text_string_literal
%type <drop_server_stmt_t> drop_server_stmt
%type <index_option_t> index_option
%type <definer_opt_t> definer_opt
%type <statement_information_t> statement_information
%type <reset_t> reset
%type <signed_literal_t> signed_literal
%type <view_tail_t> view_tail
%type <tablespace_option_list_t> tablespace_option_list
%type <sp_hcond_element_t> sp_hcond_element
%type <require_list_element_t> require_list_element
%type <rollback_t> rollback
%type <now_t> now
%type <opt_alter_logfile_group_options_t> opt_alter_logfile_group_options
%type <simple_statement_t> simple_statement
%type <opt_part_values_t> opt_part_values
%type <opt_profile_args_t> opt_profile_args
%type <ulonglong_num_t> ulonglong_num
%type <sp_proc_stmt_if_t> sp_proc_stmt_if
%type <delete_option_t> delete_option
%type <opt_channel_t> opt_channel
%type <column_list_t> column_list
%type <opt_isolation_level_t> opt_isolation_level
%type <xa_t> xa
%type <ignore_server_id_list_t> ignore_server_id_list
%type <sp_proc_stmt_leave_t> sp_proc_stmt_leave
%type <simple_when_clause_t> simple_when_clause
%type <simple_ident_q_t> simple_ident_q
%type <drop_event_stmt_t> drop_event_stmt
%type <opt_udf_expr_list_t> opt_udf_expr_list
%type <real_ulong_num_t> real_ulong_num
%type <select_option_t> select_option
%type <role_list_t> role_list
%type <filter_db_list_t> filter_db_list
%type <udf_type_t> udf_type
%type <sp_proc_stmt_return_t> sp_proc_stmt_return
%type <insert_stmt_t> insert_stmt
%type <sp_labeled_block_t> sp_labeled_block
%type <opt_partition_clause_t> opt_partition_clause
%type <table_list_t> table_list
%type <using_list_t> using_list
%type <sp_proc_stmt_close_t> sp_proc_stmt_close
%type <simple_expr_t> simple_expr
%type <preload_stmt_t> preload_stmt
%type <preload_keys_t> preload_keys
%type <keys_or_index_t> keys_or_index
%type <opt_gorder_clause_t> opt_gorder_clause
%type <insert_ident_t> insert_ident
%type <master_file_def_t> master_file_def
%type <slave_thread_option_t> slave_thread_option
%type <part_value_item_list_paren_t> part_value_item_list_paren
%type <opt_account_lock_password_expire_option_list_t> opt_account_lock_password_expire_option_list
%type <opt_histogram_t> opt_histogram
%type <mi_check_type_t> mi_check_type
%type <text_literal_t> text_literal
%type <opt_grant_as_t> opt_grant_as
%type <opt_distinct_t> opt_distinct
%type <opt_xml_rows_identified_by_t> opt_xml_rows_identified_by
%type <opt_query_expansion_t> opt_query_expansion
%type <func_datetime_precision_t> func_datetime_precision
%type <sp_fdparams_t> sp_fdparams
%type <condition_number_t> condition_number
%type <create_user_t> create_user
%type <grant_options_t> grant_options
%type <int_type_t> int_type
%type <alter_user_list_t> alter_user_list
%type <opt_slave_thread_option_list_t> opt_slave_thread_option_list
%type <opt_create_partitioning_etc_t> opt_create_partitioning_etc
%type <ident_sys_t> ident_sys
%type <ev_schedule_time_t> ev_schedule_time
%type <expr_list_t> expr_list
%type <sp_proc_stmt_unlabeled_t> sp_proc_stmt_unlabeled
%type <opt_stored_attribute_t> opt_stored_attribute
%type <key_usage_list_t> key_usage_list
%type <create_table_options_t> create_table_options
%type <call_stmt_t> call_stmt
%type <unicode_t> unicode
%type <master_or_binary_t> master_or_binary
%type <ts_option_engine_t> ts_option_engine
%type <resource_group_types_t> resource_group_types
%type <opt_with_validation_t> opt_with_validation
%type <opt_inner_t> opt_inner
%type <text_string_sys_list_t> text_string_sys_list
%type <opt_signal_value_t> opt_signal_value
%type <opt_equal_t> opt_equal
%type <opt_generated_always_t> opt_generated_always
%type <opt_key_or_index_t> opt_key_or_index
%type <slave_thread_option_list_t> slave_thread_option_list
%type <assign_to_keycache_t> assign_to_keycache
%type <standard_float_options_t> standard_float_options
%type <olap_opt_t> olap_opt
%type <field_option_t> field_option
%type <constraint_key_type_t> constraint_key_type
%type <query_expression_body_t> query_expression_body
%type <opt_lead_lag_info_t> opt_lead_lag_info
%type <field_length_t> field_length
%type <undo_tablespace_option_list_t> undo_tablespace_option_list
%type <drop_ts_option_list_t> drop_ts_option_list
%type <field_or_var_t> field_or_var
%type <limit_options_t> limit_options
%type <order_list_t> order_list
%type <part_definition_t> part_definition
%type <query_expression_parens_t> query_expression_parens
%type <sp_pdparam_t> sp_pdparam
%type <table_function_t> table_function
%type <opt_array_cast_t> opt_array_cast
%type <opt_linear_t> opt_linear
%type <dec_num_t> dec_num
%type <master_defs_t> master_defs
%type <query_spec_option_t> query_spec_option
%type <column_format_t> column_format
%type <opt_windowing_clause_t> opt_windowing_clause
%type <fields_t> fields
%type <opt_load_data_set_spec_t> opt_load_data_set_spec
%type <start_transaction_option_t> start_transaction_option
%type <adm_partition_t> adm_partition
%type <values_list_t> values_list
%type <load_data_set_elem_t> load_data_set_elem
%type <drop_resource_group_stmt_t> drop_resource_group_stmt
%type <filter_string_t> filter_string
%type <table_locking_list_t> table_locking_list
%type <window_frame_extent_t> window_frame_extent
%type <field_opt_list_t> field_opt_list
%type <opt_part_options_t> opt_part_options
%type <index_hint_clause_t> index_hint_clause
%type <opt_table_list_t> opt_table_list
%type <opt_locked_row_action_t> opt_locked_row_action
%type <opt_on_empty_or_error_t> opt_on_empty_or_error
%type <spatial_index_option_t> spatial_index_option
%type <fulltext_index_option_t> fulltext_index_option
%type <part_func_max_t> part_func_max
%type <use_type_t> use_type
%type <date_time_type_t> date_time_type
%type <function_call_conflict_t> function_call_conflict
%type <replace_lock_option_t> replace_lock_option
%type <opt_window_clause_t> opt_window_clause
%type <case_stmt_specification_t> case_stmt_specification
%type <sp_a_chistics_t> sp_a_chistics
%type <joined_table_t> joined_table
%type <select_item_t> select_item
%type <drop_role_stmt_t> drop_role_stmt
%type <table_wild_t> table_wild
%type <select_var_list_t> select_var_list
%type <set_function_specification_t> set_function_specification
%type <insert_from_constructor_t> insert_from_constructor
%type <create_table_option_t> create_table_option
%type <alter_logfile_group_option_list_t> alter_logfile_group_option_list
%type <opt_except_role_list_t> opt_except_role_list
%type <truncate_stmt_t> truncate_stmt
%type <optimize_table_stmt_t> optimize_table_stmt
%type <drop_tablespace_stmt_t> drop_tablespace_stmt
%type <opt_tablespace_options_t> opt_tablespace_options
%type <revoke_t> revoke
%type <srs_attributes_t> srs_attributes
%type <opt_unique_t> opt_unique
%type <opt_default_t> opt_default
%type <ident_or_empty_t> ident_or_empty
%type <opt_key_usage_list_t> opt_key_usage_list
%type <role_or_privilege_t> role_or_privilege
%type <part_values_in_t> part_values_in
%type <which_area_t> which_area
%type <opt_flush_lock_t> opt_flush_lock
%type <type_t> type
%type <opt_retain_current_password_t> opt_retain_current_password
%type <require_clause_t> require_clause
%type <key_part_t> key_part
%type <sqlstate_t> sqlstate
%type <row_value_t> row_value
%type <drop_table_stmt_t> drop_table_stmt
%type <index_type_clause_t> index_type_clause
%type <sp_suid_t> sp_suid
%type <column_attribute_list_t> column_attribute_list
%type <function_call_nonkeyword_t> function_call_nonkeyword
%type <opt_on_error_t> opt_on_error
%type <opt_with_admin_option_t> opt_with_admin_option
%type <clone_stmt_t> clone_stmt
%type <sp_proc_stmts_t> sp_proc_stmts
%type <start_option_value_list_t> start_option_value_list
%type <sub_part_list_t> sub_part_list
%type <ts_option_initial_size_t> ts_option_initial_size
%type <select_stmt_t> select_stmt
%type <references_t> references
%type <window_frame_bound_t> window_frame_bound
%type <opt_release_t> opt_release
%type <opt_paren_expr_list_t> opt_paren_expr_list
%type <opt_precision_x_t> opt_precision_x
%type <opt_else_t> opt_else
%type <opt_if_not_exists_t> opt_if_not_exists
%type <key_list_with_expression_t> key_list_with_expression
%type <reference_list_t> reference_list
%type <opt_insert_update_list_t> opt_insert_update_list
%type <start_entry_t> start_entry
%type <text_string_password_t> text_string_password
%type <sp_proc_stmts1_t> sp_proc_stmts1
%type <connect_option_list_t> connect_option_list
%type <opt_if_exists_ident_t> opt_if_exists_ident
%type <purge_t> purge
%type <opt_discard_old_password_t> opt_discard_old_password
%type <simple_ident_nospvar_t> simple_ident_nospvar
%type <columns_list_t> columns_list
%type <sp_hcond_list_t> sp_hcond_list
%type <part_type_def_t> part_type_def
%type <text_string_hash_t> text_string_hash
%type <opt_mi_check_types_t> opt_mi_check_types
%type <create_database_options_t> create_database_options
%type <slave_start_t> slave_start
%type <drop_index_stmt_t> drop_index_stmt
%type <definer_tail_t> definer_tail
%type <opt_chain_t> opt_chain
%type <opt_table_t> opt_table
%type <opt_join_or_resume_t> opt_join_or_resume
%type <alter_tablespace_option_t> alter_tablespace_option
%type <internal_variable_name_t> internal_variable_name
%type <create_table_options_space_separated_t> create_table_options_space_separated
%type <checksum_t> checksum
%type <handler_rkey_mode_t> handler_rkey_mode
%type <table_alias_ref_list_t> table_alias_ref_list
%type <sp_fdparam_t> sp_fdparam
%type <opt_name_list_t> opt_name_list
%type <no_definer_t> no_definer
%type <isolation_level_t> isolation_level

%right UNIQUE KEY
%left CONDITIONLESS_JOIN
%left   JOIN INNER CROSS STRAIGHT_JOIN NATURAL LEFT RIGHT ON USING
%left   SET_VAR
%left   OR OR2
%left   XOR
%left   AND AND_AND
%left   BETWEEN CASE WHEN THEN ELSE
%left   EQ EQUAL GE GT LE LT NE IS LIKE REGEXP IN
%left   '|'
%left   '&'
%left   SHIFT_LEFT SHIFT_RIGHT
%left   '-' '+'
%left   '*' '/' '%' DIV MOD
%left   '^'
%left   OR_OR
%left   NEG '~'
%right  NOT NOT2
%right  BINARY COLLATE
%left  INTERVAL
%left SUBQUERY_AS_EXPR
%left '(' ')'
%left EMPTY_FROM_CLAUSE
%right INTO


%%
sql_stmt:
    error sql_stmt { $$ = $2; } |
start_entry {
    $$ = result;
    $$->case_idx_ = CASE0;
    $$->start_entry_ = $1;
    $$ = NULL;
} 
 ;

start_entry:
    error start_entry { $$ = $2; } |
sql_statement {
    $$ = new StartEntry();
    $$->case_idx_ = CASE0;
    $$->sql_statement_ = $1;
} 
 | GRAMMAR_SELECTOR_EXPR bit_expr END_OF_INPUT {
    $$ = new StartEntry();
    $$->case_idx_ = CASE1;
    $$->bit_expr_ = $2;
} 
 | GRAMMAR_SELECTOR_PART partition_clause END_OF_INPUT {
    $$ = new StartEntry();
    $$->case_idx_ = CASE2;
    $$->partition_clause_ = $2;
} 
 | GRAMMAR_SELECTOR_GCOL ident_sys  '('  expr  ')'  END_OF_INPUT {
    $$ = new StartEntry();
    $$->case_idx_ = CASE3;
    $$->ident_sys_ = $2;
    $$->expr_ = $4;
} 
 | GRAMMAR_SELECTOR_CTE table_subquery END_OF_INPUT {
    $$ = new StartEntry();
    $$->case_idx_ = CASE4;
    $$->table_subquery_ = $2;
} 
 ;

sql_statement:
    error sql_statement { $$ = $2; } |
END_OF_INPUT {
    $$ = new SqlStatement();
    $$->case_idx_ = CASE0;
} 
 | simple_statement_or_begin  OP_SEMI opt_end_of_input {
    $$ = new SqlStatement();
    $$->case_idx_ = CASE1;
    $$->simple_statement_or_begin_ = $1;
    $$->opt_end_of_input_ = $3;
} 
 | simple_statement_or_begin END_OF_INPUT {
    $$ = new SqlStatement();
    $$->case_idx_ = CASE2;
    $$->simple_statement_or_begin_ = $1;
} 
 | simple_statement_or_begin OP_SEMI sql_statement {
    $$ = new SqlStatement();
    $$->case_idx_ = CASE3;
    $$->simple_statement_or_begin_ = $1;
    $$->sql_statement_ = $3;
} 
 ;

opt_end_of_input:
    error opt_end_of_input { $$ = $2; } |
 {
    $$ = new OptEndOfInput();
    $$->case_idx_ = CASE0;
} 
 | END_OF_INPUT {
    $$ = new OptEndOfInput();
    $$->case_idx_ = CASE1;
} 
 ;

simple_statement_or_begin:
    error simple_statement_or_begin { $$ = $2; } |
simple_statement {
    $$ = new SimpleStatementOrBegin();
    $$->case_idx_ = CASE0;
    $$->simple_statement_ = $1;
} 
 | begin_stmt {
    $$ = new SimpleStatementOrBegin();
    $$->case_idx_ = CASE1;
    $$->begin_stmt_ = $1;
} 
 ;

simple_statement:
    error simple_statement { $$ = $2; } |
alter_database_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE0;
    $$->alter_database_stmt_ = $1;
} 
 | alter_event_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE1;
    $$->alter_event_stmt_ = $1;
} 
 | alter_function_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE2;
    $$->alter_function_stmt_ = $1;
} 
 | alter_instance_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE3;
    $$->alter_instance_stmt_ = $1;
} 
 | alter_logfile_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE4;
    $$->alter_logfile_stmt_ = $1;
} 
 | alter_procedure_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE5;
    $$->alter_procedure_stmt_ = $1;
} 
 | alter_resource_group_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE6;
    $$->alter_resource_group_stmt_ = $1;
} 
 | alter_server_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE7;
    $$->alter_server_stmt_ = $1;
} 
 | alter_tablespace_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE8;
    $$->alter_tablespace_stmt_ = $1;
} 
 | alter_undo_tablespace_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE9;
    $$->alter_undo_tablespace_stmt_ = $1;
} 
 | alter_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE10;
    $$->alter_table_stmt_ = $1;
} 
/*  | alter_user_stmt { */
/*     $$ = new SimpleStatement(); */
/*     $$->case_idx_ = CASE11; */
/*     $$->alter_user_stmt_ = $1; */
/* }  */
 | alter_view_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE12;
    $$->alter_view_stmt_ = $1;
} 
 | analyze_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE13;
    $$->analyze_table_stmt_ = $1;
} 
 | binlog_base64_event {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE14;
    $$->binlog_base64_event_ = $1;
} 
 | call_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE15;
    $$->call_stmt_ = $1;
} 
 | change {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE16;
    $$->change_ = $1;
} 
 | check_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE17;
    $$->check_table_stmt_ = $1;
} 
 | checksum {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE18;
    $$->checksum_ = $1;
} 
 | clone_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE19;
    $$->clone_stmt_ = $1;
} 
 | commit {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE20;
    $$->commit_ = $1;
} 
 | create {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE21;
    $$->create_ = $1;
}
 | create_index_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE22;
    $$->create_index_stmt_ = $1;
} 
 | create_resource_group_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE23;
    $$->create_resource_group_stmt_ = $1;
} 
 | create_role_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE24;
    $$->create_role_stmt_ = $1;
} 
 | create_srs_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE25;
    $$->create_srs_stmt_ = $1;
} 
 | create_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE26;
    $$->create_table_stmt_ = $1;
} 
 | deallocate {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE27;
    $$->deallocate_ = $1;
} 
 | delete_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE28;
    $$->delete_stmt_ = $1;
} 
 | describe_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE29;
    $$->describe_stmt_ = $1;
} 
 | do_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE30;
    $$->do_stmt_ = $1;
} 
/*  | drop_database_stmt { */
/*     $$ = new SimpleStatement(); */
/*     $$->case_idx_ = CASE31; */
/*     $$->drop_database_stmt_ = $1; */
/* }  */
 | drop_event_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE32;
    $$->drop_event_stmt_ = $1;
} 
 | drop_function_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE33;
    $$->drop_function_stmt_ = $1;
} 
 | drop_index_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE34;
    $$->drop_index_stmt_ = $1;
} 
 | drop_logfile_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE35;
    $$->drop_logfile_stmt_ = $1;
} 
 | drop_procedure_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE36;
    $$->drop_procedure_stmt_ = $1;
} 
 | drop_resource_group_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE37;
    $$->drop_resource_group_stmt_ = $1;
} 
 | drop_role_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE38;
    $$->drop_role_stmt_ = $1;
} 
 | drop_server_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE39;
    $$->drop_server_stmt_ = $1;
} 
 | drop_srs_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE40;
    $$->drop_srs_stmt_ = $1;
} 
 | drop_tablespace_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE41;
    $$->drop_tablespace_stmt_ = $1;
} 
 | drop_undo_tablespace_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE42;
    $$->drop_undo_tablespace_stmt_ = $1;
} 
 | drop_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE43;
    $$->drop_table_stmt_ = $1;
} 
 | drop_trigger_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE44;
    $$->drop_trigger_stmt_ = $1;
} 
/*  | drop_user_stmt { */
/*     $$ = new SimpleStatement(); */
/*     $$->case_idx_ = CASE45; */
/*     $$->drop_user_stmt_ = $1; */
/* }  */
 | drop_view_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE46;
    $$->drop_view_stmt_ = $1;
} 
 | execute {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE47;
    $$->execute_ = $1;
} 
 | explain_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE48;
    $$->explain_stmt_ = $1;
} 
 | flush {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE49;
    $$->flush_ = $1;
} 
 | get_diagnostics {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE50;
    $$->get_diagnostics_ = $1;
} 
 | group_replication {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE51;
    $$->group_replication_ = $1;
} 
/*  | grant { */
/*     $$ = new SimpleStatement(); */
/*     $$->case_idx_ = CASE52; */
/*     $$->grant_ = $1; */
/* }  */
 | handler_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE53;
    $$->handler_stmt_ = $1;
} 
 | help {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE54;
    $$->help_ = $1;
} 
 | import_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE55;
    $$->import_stmt_ = $1;
} 
 | insert_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE56;
    $$->insert_stmt_ = $1;
} 
 | install {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE57;
    $$->install_ = $1;
} 
 | kill {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE58;
    $$->kill_ = $1;
} 
 | load_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE59;
    $$->load_stmt_ = $1;
} 
 | lock {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE60;
    $$->lock_ = $1;
} 
 | optimize_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE61;
    $$->optimize_table_stmt_ = $1;
} 
 | keycache_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE62;
    $$->keycache_stmt_ = $1;
} 
 | preload_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE63;
    $$->preload_stmt_ = $1;
} 
 | prepare {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE64;
    $$->prepare_ = $1;
} 
 | purge {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE65;
    $$->purge_ = $1;
} 
 | release {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE66;
    $$->release_ = $1;
} 
 | rename {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE67;
    $$->rename_ = $1;
} 
 | repair_table_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE68;
    $$->repair_table_stmt_ = $1;
} 
 | replace_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE69;
    $$->replace_stmt_ = $1;
} 
 | reset {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE70;
    $$->reset_ = $1;
} 
 | resignal_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE71;
    $$->resignal_stmt_ = $1;
} 
 | restart_server_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE72;
    $$->restart_server_stmt_ = $1;
} 
/*  | revoke { */
/*     $$ = new SimpleStatement(); */
/*     $$->case_idx_ = CASE73; */
/*     $$->revoke_ = $1; */
/* }  */
 | rollback {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE74;
    $$->rollback_ = $1;
} 
 | savepoint {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE75;
    $$->savepoint_ = $1;
} 
 | select_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE76;
    $$->select_stmt_ = $1;
} 
 | set {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE77;
    $$->set_ = $1;
} 
 | set_resource_group_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE78;
    $$->set_resource_group_stmt_ = $1;
} 
 | set_role_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE79;
    $$->set_role_stmt_ = $1;
} 
 | signal_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE80;
    $$->signal_stmt_ = $1;
} 
 | show {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE81;
    $$->show_ = $1;
} 
// | shutdown_stmt {
//    $$ = new SimpleStatement();
//    $$->case_idx_ = CASE82;
//    $$->shutdown_stmt_ = $1;
//}
 | slave {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE83;
    $$->slave_ = $1;
} 
 | start {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE84;
    $$->start_ = $1;
} 
 | truncate_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE85;
    $$->truncate_stmt_ = $1;
} 
 | uninstall {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE86;
    $$->uninstall_ = $1;
} 
 | unlock {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE87;
    $$->unlock_ = $1;
} 
 | update_stmt {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE88;
    $$->update_stmt_ = $1;
} 
 | use_type {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE89;
    $$->use_type_ = $1;
}
 | xa {
    $$ = new SimpleStatement();
    $$->case_idx_ = CASE90;
    $$->xa_ = $1;
} 
 ;

deallocate:
    error deallocate { $$ = $2; } |
deallocate_or_drop PREPARE ident {
    $$ = new Deallocate();
    $$->case_idx_ = CASE0;
    $$->deallocate_or_drop_ = $1;
    $$->ident_ = $3;
} 
 ;

deallocate_or_drop:
    error deallocate_or_drop { $$ = $2; } |
DEALLOCATE {
    $$ = new DeallocateOrDrop();
    $$->case_idx_ = CASE0;
} 
 | DROP {
    $$ = new DeallocateOrDrop();
    $$->case_idx_ = CASE1;
} 
 ;

prepare:
    error prepare { $$ = $2; } |
PREPARE ident FROM prepare_src {
    $$ = new Prepare();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
    $$->prepare_src_ = $4;
} 
 ;

prepare_src:
    error prepare_src { $$ = $2; } |
text_string_sys {
    $$ = new PrepareSrc();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $1;
} 
 | '@'  ident_or_text {
    $$ = new PrepareSrc();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $2;
} 
 ;

execute:
    error execute { $$ = $2; } |
EXECUTE ident  execute_using {
    $$ = new Execute();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
    $$->execute_using_ = $3;
} 
 ;

execute_using:
    error execute_using { $$ = $2; } |
 {
    $$ = new ExecuteUsing();
    $$->case_idx_ = CASE0;
} 
 | USING execute_var_list {
    $$ = new ExecuteUsing();
    $$->case_idx_ = CASE1;
    $$->execute_var_list_ = $2;
} 
 ;

execute_var_list:
    error execute_var_list { $$ = $2; } |
execute_var_list  ','  execute_var_ident {
    $$ = new ExecuteVarList();
    $$->case_idx_ = CASE0;
    $$->execute_var_list_ = $1;
    $$->execute_var_ident_ = $3;
} 
 | execute_var_ident {
    $$ = new ExecuteVarList();
    $$->case_idx_ = CASE1;
    $$->execute_var_ident_ = $1;
} 
 ;

execute_var_ident:
    error execute_var_ident { $$ = $2; } |
'@'  ident_or_text {
    $$ = new ExecuteVarIdent();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $2;
} 
 ;

help:
    error help { $$ = $2; } |
HELP  ident_or_text {
    $$ = new Help();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $2;
} 
 ;

change:
    error change { $$ = $2; } |
CHANGE MASTER TO  master_defs opt_channel {
    $$ = new Change();
    $$->case_idx_ = CASE0;
    $$->master_defs_ = $4;
    $$->opt_channel_ = $5;
} 
 | CHANGE REPLICATION FILTER  filter_defs opt_channel {
    $$ = new Change();
    $$->case_idx_ = CASE1;
    $$->filter_defs_ = $4;
    $$->opt_channel_ = $5;
} 
 ;

filter_defs:
    error filter_defs { $$ = $2; } |
filter_def {
    $$ = new FilterDefs();
    $$->case_idx_ = CASE0;
    $$->filter_def_ = $1;
} 
 | filter_defs  ','  filter_def {
    $$ = new FilterDefs();
    $$->case_idx_ = CASE1;
    $$->filter_defs_ = $1;
    $$->filter_def_ = $3;
} 
 ;

filter_def:
    error filter_def { $$ = $2; } |
REPLICATE_DO_DB EQ opt_filter_db_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE0;
    $$->opt_filter_db_list_ = $3;
} 
 | REPLICATE_IGNORE_DB EQ opt_filter_db_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE1;
    $$->opt_filter_db_list_ = $3;
} 
 | REPLICATE_DO_TABLE EQ opt_filter_table_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE2;
    $$->opt_filter_table_list_ = $3;
} 
 | REPLICATE_IGNORE_TABLE EQ opt_filter_table_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE3;
    $$->opt_filter_table_list_ = $3;
} 
 | REPLICATE_WILD_DO_TABLE EQ opt_filter_string_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE4;
    $$->opt_filter_string_list_ = $3;
} 
 | REPLICATE_WILD_IGNORE_TABLE EQ opt_filter_string_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE5;
    $$->opt_filter_string_list_ = $3;
} 
 | REPLICATE_REWRITE_DB EQ opt_filter_db_pair_list {
    $$ = new FilterDef();
    $$->case_idx_ = CASE6;
    $$->opt_filter_db_pair_list_ = $3;
} 
 ;

opt_filter_db_list:
    error opt_filter_db_list { $$ = $2; } |
'('   ')' {
    $$ = new OptFilterDbList();
    $$->case_idx_ = CASE0;
} 
 | '('  filter_db_list  ')' {
    $$ = new OptFilterDbList();
    $$->case_idx_ = CASE1;
    $$->filter_db_list_ = $2;
} 
 ;

filter_db_list:
    error filter_db_list { $$ = $2; } |
filter_db_ident {
    $$ = new FilterDbList();
    $$->case_idx_ = CASE0;
    $$->filter_db_ident_ = $1;
} 
 | filter_db_list  ','  filter_db_ident {
    $$ = new FilterDbList();
    $$->case_idx_ = CASE1;
    $$->filter_db_list_ = $1;
    $$->filter_db_ident_ = $3;
} 
 ;

filter_db_ident:
    error filter_db_ident { $$ = $2; } |
ident {
    $$ = new FilterDbIdent();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 ;

opt_filter_db_pair_list:
    error opt_filter_db_pair_list { $$ = $2; } |
'('   ')' {
    $$ = new OptFilterDbPairList();
    $$->case_idx_ = CASE0;
} 
 | '('  filter_db_pair_list  ')' {
    $$ = new OptFilterDbPairList();
    $$->case_idx_ = CASE1;
    $$->filter_db_pair_list_ = $2;
} 
 ;

filter_db_pair_list:
    error filter_db_pair_list { $$ = $2; } |
'('  filter_db_ident  ','  filter_db_ident  ')' {
    $$ = new FilterDbPairList();
    $$->case_idx_ = CASE0;
    $$->filter_db_ident_1_ = $2;
    $$->filter_db_ident_2_ = $4;
} 
 | filter_db_pair_list  ','   '('  filter_db_ident  ','  filter_db_ident  ')' {
    $$ = new FilterDbPairList();
    $$->case_idx_ = CASE1;
    $$->filter_db_pair_list_ = $1;
    $$->filter_db_ident_1_ = $4;
    $$->filter_db_ident_2_ = $6;
} 
 ;

opt_filter_table_list:
    error opt_filter_table_list { $$ = $2; } |
'('   ')' {
    $$ = new OptFilterTableList();
    $$->case_idx_ = CASE0;
} 
 | '('  filter_table_list  ')' {
    $$ = new OptFilterTableList();
    $$->case_idx_ = CASE1;
    $$->filter_table_list_ = $2;
} 
 ;

filter_table_list:
    error filter_table_list { $$ = $2; } |
filter_table_ident {
    $$ = new FilterTableList();
    $$->case_idx_ = CASE0;
    $$->filter_table_ident_ = $1;
} 
 | filter_table_list  ','  filter_table_ident {
    $$ = new FilterTableList();
    $$->case_idx_ = CASE1;
    $$->filter_table_list_ = $1;
    $$->filter_table_ident_ = $3;
} 
 ;

filter_table_ident:
    error filter_table_ident { $$ = $2; } |
schema  '.'  ident {
    $$ = new FilterTableIdent();
    $$->case_idx_ = CASE0;
    $$->schema_ = $1;
    $$->ident_ = $3;
} 
 ;

opt_filter_string_list:
    error opt_filter_string_list { $$ = $2; } |
'('   ')' {
    $$ = new OptFilterStringList();
    $$->case_idx_ = CASE0;
} 
 | '('  filter_string_list  ')' {
    $$ = new OptFilterStringList();
    $$->case_idx_ = CASE1;
    $$->filter_string_list_ = $2;
} 
 ;

filter_string_list:
    error filter_string_list { $$ = $2; } |
filter_string {
    $$ = new FilterStringList();
    $$->case_idx_ = CASE0;
    $$->filter_string_ = $1;
} 
 | filter_string_list  ','  filter_string {
    $$ = new FilterStringList();
    $$->case_idx_ = CASE1;
    $$->filter_string_list_ = $1;
    $$->filter_string_ = $3;
} 
 ;

filter_string:
    error filter_string { $$ = $2; } |
filter_wild_db_table_string {
    $$ = new FilterString();
    $$->case_idx_ = CASE0;
    $$->filter_wild_db_table_string_ = $1;
} 
 ;

master_defs:
    error master_defs { $$ = $2; } |
master_def {
    $$ = new MasterDefs();
    $$->case_idx_ = CASE0;
    $$->master_def_ = $1;
} 
 | master_defs  ','  master_def {
    $$ = new MasterDefs();
    $$->case_idx_ = CASE1;
    $$->master_defs_ = $1;
    $$->master_def_ = $3;
} 
 ;

master_def:
    error master_def { $$ = $2; } |
MASTER_HOST EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_nonewline_ = $3;
} 
 | NETWORK_NAMESPACE EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_BIND EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_USER EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE3;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_PASSWORD EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE4;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_PORT EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE5;
    $$->ulong_num_ = $3;
} 
 | MASTER_CONNECT_RETRY EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE6;
    $$->ulong_num_ = $3;
} 
 | MASTER_RETRY_COUNT EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE7;
    $$->ulong_num_ = $3;
} 
 | MASTER_DELAY EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE8;
    $$->ulong_num_ = $3;
} 
 | MASTER_SSL EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE9;
    $$->ulong_num_ = $3;
} 
 | MASTER_SSL_CA EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE10;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_CAPATH EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE11;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_TLS_VERSION EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE12;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_CERT EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE13;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_CIPHER EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE14;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_KEY EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE15;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_VERIFY_SERVER_CERT EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE16;
    $$->ulong_num_ = $3;
} 
 | MASTER_SSL_CRL EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE17;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_SSL_CRLPATH EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE18;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_PUBLIC_KEY_PATH EQ text_string_sys_nonewline {
    $$ = new MasterDef();
    $$->case_idx_ = CASE19;
    $$->text_string_sys_nonewline_ = $3;
} 
 | GET_MASTER_PUBLIC_KEY EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE20;
    $$->ulong_num_ = $3;
} 
 | MASTER_HEARTBEAT_PERIOD EQ num_literal {
    $$ = new MasterDef();
    $$->case_idx_ = CASE21;
    $$->num_literal_ = $3;
} 
 | IGNORE_SERVER_IDS EQ  '('  ignore_server_id_list  ')' {
    $$ = new MasterDef();
    $$->case_idx_ = CASE22;
    $$->ignore_server_id_list_ = $4;
} 
 | MASTER_COMPRESSION_ALGORITHM EQ text_string_sys {
    $$ = new MasterDef();
    $$->case_idx_ = CASE23;
    $$->text_string_sys_ = $3;
} 
 | MASTER_ZSTD_COMPRESSION_LEVEL EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE24;
    $$->ulong_num_ = $3;
} 
 | MASTER_AUTO_POSITION EQ ulong_num {
    $$ = new MasterDef();
    $$->case_idx_ = CASE25;
    $$->ulong_num_ = $3;
} 
 | PRIVILEGE_CHECKS_USER EQ privilege_check_def {
    $$ = new MasterDef();
    $$->case_idx_ = CASE26;
    $$->privilege_check_def_ = $3;
} 
 | master_file_def {
    $$ = new MasterDef();
    $$->case_idx_ = CASE27;
    $$->master_file_def_ = $1;
} 
 ;

ignore_server_id_list:
    error ignore_server_id_list { $$ = $2; } |
 {
    $$ = new IgnoreServerIdList();
    $$->case_idx_ = CASE0;
} 
 | ignore_server_id {
    $$ = new IgnoreServerIdList();
    $$->case_idx_ = CASE1;
    $$->ignore_server_id_ = $1;
} 
 | ignore_server_id_list  ','  ignore_server_id {
    $$ = new IgnoreServerIdList();
    $$->case_idx_ = CASE2;
    $$->ignore_server_id_list_ = $1;
    $$->ignore_server_id_ = $3;
} 
 ;

ignore_server_id:
    error ignore_server_id { $$ = $2; } |
ulong_num {
    $$ = new IgnoreServerId();
    $$->case_idx_ = CASE0;
    $$->ulong_num_ = $1;
} 
 ;

privilege_check_def:
    error privilege_check_def { $$ = $2; } |
user_ident_or_text {
    $$ = new PrivilegeCheckDef();
    $$->case_idx_ = CASE0;
    $$->user_ident_or_text_ = $1;
} 
 | NULL {
    $$ = new PrivilegeCheckDef();
    $$->case_idx_ = CASE1;
} 
 ;

master_file_def:
    error master_file_def { $$ = $2; } |
MASTER_LOG_FILE EQ text_string_sys_nonewline {
    $$ = new MasterFileDef();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_nonewline_ = $3;
} 
 | MASTER_LOG_POS EQ ulonglong_num {
    $$ = new MasterFileDef();
    $$->case_idx_ = CASE1;
    $$->ulonglong_num_ = $3;
} 
 | RELAY_LOG_FILE EQ text_string_sys_nonewline {
    $$ = new MasterFileDef();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_nonewline_ = $3;
} 
 | RELAY_LOG_POS EQ ulong_num {
    $$ = new MasterFileDef();
    $$->case_idx_ = CASE3;
    $$->ulong_num_ = $3;
} 
 ;

opt_channel:
    error opt_channel { $$ = $2; } |
 {
    $$ = new OptChannel();
    $$->case_idx_ = CASE0;
} 
 | FOR CHANNEL text_string_sys_nonewline {
    $$ = new OptChannel();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_nonewline_ = $3;
} 
 ;

create_table_stmt:
    error create_table_stmt { $$ = $2; } |
CREATE opt_temporary TABLE opt_if_not_exists table_ident  '('  table_element_list  ')'  opt_create_table_options_etc {
    $$ = new CreateTableStmt();
    $$->case_idx_ = CASE0;
    $$->opt_temporary_ = $2;
    $$->opt_if_not_exists_ = $4;
    $$->table_ident_1_ = $5;
    $$->table_element_list_ = $7;
    $$->opt_create_table_options_etc_ = $9;

    if($$){
        auto tmp1= $$->table_ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_temporary TABLE opt_if_not_exists table_ident opt_create_table_options_etc {
    $$ = new CreateTableStmt();
    $$->case_idx_ = CASE1;
    $$->opt_temporary_ = $2;
    $$->opt_if_not_exists_ = $4;
    $$->table_ident_1_ = $5;
    $$->opt_create_table_options_etc_ = $6;

    if($$){
        auto tmp1= $$->table_ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_temporary TABLE opt_if_not_exists table_ident LIKE table_ident {
    $$ = new CreateTableStmt();
    $$->case_idx_ = CASE2;
    $$->opt_temporary_ = $2;
    $$->opt_if_not_exists_ = $4;
    $$->table_ident_1_ = $5;
    $$->table_ident_2_ = $7;

    if($$){
        auto tmp1= $$->table_ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->table_ident_2_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)8;
                }
            }
        }
    }

} 
 | CREATE opt_temporary TABLE opt_if_not_exists table_ident  '('  LIKE table_ident  ')' {
    $$ = new CreateTableStmt();
    $$->case_idx_ = CASE3;
    $$->opt_temporary_ = $2;
    $$->opt_if_not_exists_ = $4;
    $$->table_ident_1_ = $5;
    $$->table_ident_2_ = $8;
    if($$){
        auto tmp1= $$->table_ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->table_ident_2_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)8;
                }
            }
        }
    }


} 
 ;

create_role_stmt:
    error create_role_stmt { $$ = $2; } |
CREATE ROLE opt_if_not_exists role_list {
    $$ = new CreateRoleStmt();
    $$->case_idx_ = CASE0;
    $$->opt_if_not_exists_ = $3;
    $$->role_list_ = $4;
} 
 ;

create_resource_group_stmt:
    error create_resource_group_stmt { $$ = $2; } |
CREATE RESOURCE GROUP ident TYPE opt_equal resource_group_types opt_resource_group_vcpu_list opt_resource_group_priority opt_resource_group_enable_disable {
    $$ = new CreateResourceGroupStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->opt_equal_ = $6;
    $$->resource_group_types_ = $7;
    $$->opt_resource_group_vcpu_list_ = $8;
    $$->opt_resource_group_priority_ = $9;
    $$->opt_resource_group_enable_disable_ = $10;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }


} 
 ;

create:
    error create { $$ = $2; } |
//CREATE DATABASE opt_if_not_exists ident  opt_create_database_options {
//    $$ = new Create();
//    $$->case_idx_ = CASE0;
//    $$->opt_if_not_exists_ = $3;
//    $$->ident_ = $4;
//    $$->opt_create_database_options_ = $5;
//
//    if($$){
//        auto tmp1= $$->ident_;
//        if(tmp1){
//            auto tmp2= tmp1->ident_sys_;
//            if(tmp2){
//                tmp2->data_type__ = kDataTableName;
//                tmp2->scope_ = 1;
//                tmp2->data_flag_ = (DATAFLAG)1;
//            }
//        }
//    }
//
//}
// |
 CREATE view_or_trigger_or_sp_or_event {
    $$ = new Create();
    $$->case_idx_ = CASE1;
    $$->view_or_trigger_or_sp_or_event_ = $2;

    if ($$->view_or_trigger_or_sp_or_event_ != NULL) {
          auto tmp0 = $$->view_or_trigger_or_sp_or_event_->no_definer_tail_;
          if(tmp0){
              auto tmp4 = tmp0->view_tail_;
              if (tmp4) {
                  auto tmp5 = tmp4->table_ident_;
                  if (tmp5) {
			  auto tmp2= tmp5->ident_1_;
			  if(tmp2){
			      auto tmp3= tmp2->ident_sys_;
			      if(tmp3){
				  tmp3->data_type__ = kDataTableName;
				  tmp3->scope_ = 1;
				  tmp3->data_flag_ = (DATAFLAG)1;
			      }
			  }
	          }
              }
          }
    }
} 
 | CREATE USER opt_if_not_exists create_user_list default_role_clause require_clause connect_options opt_account_lock_password_expire_options {
    $$ = new Create();
    $$->case_idx_ = CASE2;
    $$->opt_if_not_exists_ = $3;
    $$->create_user_list_ = $4;
    $$->default_role_clause_ = $5;
    $$->require_clause_ = $6;
    $$->connect_options_ = $7;
    $$->opt_account_lock_password_expire_options_ = $8;
} 
 | CREATE LOGFILE GROUP ident ADD lg_undofile opt_logfile_group_options {
    $$ = new Create();
    $$->case_idx_ = CASE3;
    $$->ident_ = $4;
    $$->lg_undofile_ = $6;
    $$->opt_logfile_group_options_ = $7;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | CREATE TABLESPACE ident opt_ts_datafile_name opt_logfile_group_name opt_tablespace_options {
    $$ = new Create();
    $$->case_idx_ = CASE4;
    $$->ident_ = $3;
    $$->opt_ts_datafile_name_ = $4;
    $$->opt_logfile_group_name_ = $5;
    $$->opt_tablespace_options_ = $6;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | CREATE UNDO TABLESPACE ident ADD ts_datafile opt_undo_tablespace_options {
    $$ = new Create();
    $$->case_idx_ = CASE5;
    $$->ident_ = $4;
    $$->ts_datafile_ = $6;
    $$->opt_undo_tablespace_options_ = $7;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | CREATE SERVER ident_or_text FOREIGN DATA WRAPPER ident_or_text OPTIONS  '('  server_options_list  ')' {
    $$ = new Create();
    $$->case_idx_ = CASE6;
    $$->ident_or_text_1_ = $3;
    $$->ident_or_text_2_ = $7;
    $$->server_options_list_ = $10;
    if($$){
        auto tmp1= $$->ident_or_text_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }


} 
 ;

create_srs_stmt:
    error create_srs_stmt { $$ = $2; } |
CREATE OR REPLACE SPATIAL REFERENCE SYSTEM real_ulonglong_num srs_attributes {
    $$ = new CreateSrsStmt();
    $$->case_idx_ = CASE0;
    $$->real_ulonglong_num_ = $7;
    $$->srs_attributes_ = $8;
} 
 | CREATE SPATIAL REFERENCE SYSTEM opt_if_not_exists real_ulonglong_num srs_attributes {
    $$ = new CreateSrsStmt();
    $$->case_idx_ = CASE1;
    $$->opt_if_not_exists_ = $5;
    $$->real_ulonglong_num_ = $6;
    $$->srs_attributes_ = $7;
} 
 ;

srs_attributes:
    error srs_attributes { $$ = $2; } |
 {
    $$ = new SrsAttributes();
    $$->case_idx_ = CASE0;
} 
 | srs_attributes NAME text_string_sys_nonewline {
    $$ = new SrsAttributes();
    $$->case_idx_ = CASE1;
    $$->srs_attributes_ = $1;
    $$->text_string_sys_nonewline_ = $3;
} 
 | srs_attributes DEFINITION text_string_sys_nonewline {
    $$ = new SrsAttributes();
    $$->case_idx_ = CASE2;
    $$->srs_attributes_ = $1;
    $$->text_string_sys_nonewline_ = $3;
} 
 | srs_attributes ORGANIZATION text_string_sys_nonewline IDENTIFIED BY real_ulonglong_num {
    $$ = new SrsAttributes();
    $$->case_idx_ = CASE3;
    $$->srs_attributes_ = $1;
    $$->text_string_sys_nonewline_ = $3;
    $$->real_ulonglong_num_ = $6;
} 
 | srs_attributes DESCRIPTION text_string_sys_nonewline {
    $$ = new SrsAttributes();
    $$->case_idx_ = CASE4;
    $$->srs_attributes_ = $1;
    $$->text_string_sys_nonewline_ = $3;
} 
 ;

default_role_clause:
    error default_role_clause { $$ = $2; } |
 {
    $$ = new DefaultRoleClause();
    $$->case_idx_ = CASE0;
} 
 | DEFAULT ROLE role_list {
    $$ = new DefaultRoleClause();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $3;
} 
 ;

create_index_stmt:
    error create_index_stmt { $$ = $2; } |
CREATE opt_unique INDEX ident opt_index_type_clause ON table_ident  '('  key_list_with_expression  ')'  opt_index_options opt_index_lock_and_algorithm {
    $$ = new CreateIndexStmt();
    $$->case_idx_ = CASE0;
    $$->opt_unique_ = $2;
    $$->ident_ = $4;
    $$->opt_index_type_clause_ = $5;
    $$->table_ident_ = $7;
    $$->key_list_with_expression_ = $9;
    $$->opt_index_options_ = $11;
    $$->opt_index_lock_and_algorithm_ = $12;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | CREATE FULLTEXT INDEX ident ON table_ident  '('  key_list_with_expression  ')'  opt_fulltext_index_options opt_index_lock_and_algorithm {
    $$ = new CreateIndexStmt();
    $$->case_idx_ = CASE1;
    $$->ident_ = $4;
    $$->table_ident_ = $6;
    $$->key_list_with_expression_ = $8;
    $$->opt_fulltext_index_options_ = $10;
    $$->opt_index_lock_and_algorithm_ = $11;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | CREATE SPATIAL INDEX ident ON table_ident  '('  key_list_with_expression  ')'  opt_spatial_index_options opt_index_lock_and_algorithm {
    $$ = new CreateIndexStmt();
    $$->case_idx_ = CASE2;
    $$->ident_ = $4;
    $$->table_ident_ = $6;
    $$->key_list_with_expression_ = $8;
    $$->opt_spatial_index_options_ = $10;
    $$->opt_index_lock_and_algorithm_ = $11;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }


} 
 ;

server_options_list:
    error server_options_list { $$ = $2; } |
server_option {
    $$ = new ServerOptionsList();
    $$->case_idx_ = CASE0;
    $$->server_option_ = $1;
} 
 | server_options_list  ','  server_option {
    $$ = new ServerOptionsList();
    $$->case_idx_ = CASE1;
    $$->server_options_list_ = $1;
    $$->server_option_ = $3;
} 
 ;

server_option:
    error server_option { $$ = $2; } |
USER text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 | HOST text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $2;
} 
 | DATABASE text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_ = $2;
} 
 | OWNER text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE3;
    $$->text_string_sys_ = $2;
} 
 | PASSWORD text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE4;
    $$->text_string_sys_ = $2;
} 
 | SOCKET text_string_sys {
    $$ = new ServerOption();
    $$->case_idx_ = CASE5;
    $$->text_string_sys_ = $2;
} 
 | PORT ulong_num {
    $$ = new ServerOption();
    $$->case_idx_ = CASE6;
    $$->ulong_num_ = $2;
} 
 ;

event_tail:
    error event_tail { $$ = $2; } |
EVENT opt_if_not_exists sp_name  ON SCHEDULE ev_schedule_time opt_ev_on_completion opt_ev_status opt_ev_comment DO ev_sql_stmt {
    $$ = new EventTail();
    $$->case_idx_ = CASE0;
    $$->opt_if_not_exists_ = $2;
    $$->sp_name_ = $3;
    $$->ev_schedule_time_ = $6;
    $$->opt_ev_on_completion_ = $7;
    $$->opt_ev_status_ = $8;
    $$->opt_ev_comment_ = $9;
    $$->ev_sql_stmt_ = $11;
} 
 ;

ev_schedule_time:
    error ev_schedule_time { $$ = $2; } |
EVERY expr interval  ev_starts ev_ends {
    $$ = new EvScheduleTime();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
    $$->interval_ = $3;
    $$->ev_starts_ = $4;
    $$->ev_ends_ = $5;
} 
 | AT expr {
    $$ = new EvScheduleTime();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

opt_ev_status:
    error opt_ev_status { $$ = $2; } |
 {
    $$ = new OptEvStatus();
    $$->case_idx_ = CASE0;
} 
 | ENABLE {
    $$ = new OptEvStatus();
    $$->case_idx_ = CASE1;
} 
 | DISABLE ON SLAVE {
    $$ = new OptEvStatus();
    $$->case_idx_ = CASE2;
} 
 | DISABLE {
    $$ = new OptEvStatus();
    $$->case_idx_ = CASE3;
} 
 ;

ev_starts:
    error ev_starts { $$ = $2; } |
 {
    $$ = new EvStarts();
    $$->case_idx_ = CASE0;
} 
 | STARTS expr {
    $$ = new EvStarts();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

ev_ends:
    error ev_ends { $$ = $2; } |
 {
    $$ = new EvEnds();
    $$->case_idx_ = CASE0;
} 
 | ENDS expr {
    $$ = new EvEnds();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

opt_ev_on_completion:
    error opt_ev_on_completion { $$ = $2; } |
 {
    $$ = new OptEvOnCompletion();
    $$->case_idx_ = CASE0;
} 
 | ev_on_completion {
    $$ = new OptEvOnCompletion();
    $$->case_idx_ = CASE1;
    $$->ev_on_completion_ = $1;
} 
 ;

ev_on_completion:
    error ev_on_completion { $$ = $2; } |
ON COMPLETION PRESERVE {
    $$ = new EvOnCompletion();
    $$->case_idx_ = CASE0;
} 
 | ON COMPLETION NOT PRESERVE {
    $$ = new EvOnCompletion();
    $$->case_idx_ = CASE1;
} 
 ;

opt_ev_comment:
    error opt_ev_comment { $$ = $2; } |
 {
    $$ = new OptEvComment();
    $$->case_idx_ = CASE0;
} 
 | COMMENT text_string_sys {
    $$ = new OptEvComment();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $2;
} 
 ;

ev_sql_stmt:
    error ev_sql_stmt { $$ = $2; } |
ev_sql_stmt_inner {
    $$ = new EvSqlStmt();
    $$->case_idx_ = CASE0;
    $$->ev_sql_stmt_inner_ = $1;
} 
 ;

ev_sql_stmt_inner:
    error ev_sql_stmt_inner { $$ = $2; } |
sp_proc_stmt_statement {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE0;
    $$->sp_proc_stmt_statement_ = $1;
} 
 | sp_proc_stmt_return {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE1;
    $$->sp_proc_stmt_return_ = $1;
} 
 | sp_proc_stmt_if {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE2;
    $$->sp_proc_stmt_if_ = $1;
} 
 | case_stmt_specification {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE3;
    $$->case_stmt_specification_ = $1;
} 
 | sp_labeled_block {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE4;
    $$->sp_labeled_block_ = $1;
} 
 | sp_unlabeled_block {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE5;
    $$->sp_unlabeled_block_ = $1;
} 
 | sp_labeled_control {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE6;
    $$->sp_labeled_control_ = $1;
} 
 | sp_proc_stmt_unlabeled {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE7;
    $$->sp_proc_stmt_unlabeled_ = $1;
} 
 | sp_proc_stmt_leave {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE8;
    $$->sp_proc_stmt_leave_ = $1;
} 
 | sp_proc_stmt_iterate {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE9;
    $$->sp_proc_stmt_iterate_ = $1;
} 
 | sp_proc_stmt_open {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE10;
    $$->sp_proc_stmt_open_ = $1;
} 
 | sp_proc_stmt_fetch {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE11;
    $$->sp_proc_stmt_fetch_ = $1;
} 
 | sp_proc_stmt_close {
    $$ = new EvSqlStmtInner();
    $$->case_idx_ = CASE12;
    $$->sp_proc_stmt_close_ = $1;
} 
 ;

sp_name:
    error sp_name { $$ = $2; } |
ident  '.'  ident {
    $$ = new SpName();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
} 
 | ident {
    $$ = new SpName();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

sp_a_chistics:
    error sp_a_chistics { $$ = $2; } |
 {
    $$ = new SpAChistics();
    $$->case_idx_ = CASE0;
} 
 | sp_a_chistics sp_chistic {
    $$ = new SpAChistics();
    $$->case_idx_ = CASE1;
    $$->sp_a_chistics_ = $1;
    $$->sp_chistic_ = $2;
} 
 ;

sp_c_chistics:
    error sp_c_chistics { $$ = $2; } |
 {
    $$ = new SpCChistics();
    $$->case_idx_ = CASE0;
} 
 | sp_c_chistics sp_c_chistic {
    $$ = new SpCChistics();
    $$->case_idx_ = CASE1;
    $$->sp_c_chistics_ = $1;
    $$->sp_c_chistic_ = $2;
} 
 ;

sp_chistic:
    error sp_chistic { $$ = $2; } |
COMMENT text_string_sys {
    $$ = new SpChistic();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 | LANGUAGE SQL {
    $$ = new SpChistic();
    $$->case_idx_ = CASE1;
} 
 | NO SQL {
    $$ = new SpChistic();
    $$->case_idx_ = CASE2;
} 
 | CONTAINS SQL {
    $$ = new SpChistic();
    $$->case_idx_ = CASE3;
} 
 | READS SQL DATA {
    $$ = new SpChistic();
    $$->case_idx_ = CASE4;
} 
 | MODIFIES SQL DATA {
    $$ = new SpChistic();
    $$->case_idx_ = CASE5;
} 
 | sp_suid {
    $$ = new SpChistic();
    $$->case_idx_ = CASE6;
    $$->sp_suid_ = $1;
} 
 ;

sp_c_chistic:
    error sp_c_chistic { $$ = $2; } |
sp_chistic {
    $$ = new SpCChistic();
    $$->case_idx_ = CASE0;
    $$->sp_chistic_ = $1;
} 
 | DETERMINISTIC {
    $$ = new SpCChistic();
    $$->case_idx_ = CASE1;
} 
 | not DETERMINISTIC {
    $$ = new SpCChistic();
    $$->case_idx_ = CASE2;
    $$->not_ = $1;
} 
 ;

sp_suid:
    error sp_suid { $$ = $2; } |
SQL SECURITY DEFINER {
    $$ = new SpSuid();
    $$->case_idx_ = CASE0;
} 
 | SQL SECURITY INVOKER {
    $$ = new SpSuid();
    $$->case_idx_ = CASE1;
} 
 ;

call_stmt:
    error call_stmt { $$ = $2; } |
CALL sp_name opt_paren_expr_list {
    $$ = new CallStmt();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $2;
    $$->opt_paren_expr_list_ = $3;
} 
 ;

opt_paren_expr_list:
    error opt_paren_expr_list { $$ = $2; } |
 {
    $$ = new OptParenExprList();
    $$->case_idx_ = CASE0;
} 
 | '('  opt_expr_list  ')' {
    $$ = new OptParenExprList();
    $$->case_idx_ = CASE1;
    $$->opt_expr_list_ = $2;
} 
 ;

sp_fdparam_list:
    error sp_fdparam_list { $$ = $2; } |
 {
    $$ = new SpFdparamList();
    $$->case_idx_ = CASE0;
} 
 | sp_fdparams {
    $$ = new SpFdparamList();
    $$->case_idx_ = CASE1;
    $$->sp_fdparams_ = $1;
} 
 ;

sp_fdparams:
    error sp_fdparams { $$ = $2; } |
sp_fdparams  ','  sp_fdparam {
    $$ = new SpFdparams();
    $$->case_idx_ = CASE0;
    $$->sp_fdparams_ = $1;
    $$->sp_fdparam_ = $3;
} 
 | sp_fdparam {
    $$ = new SpFdparams();
    $$->case_idx_ = CASE1;
    $$->sp_fdparam_ = $1;
} 
 ;

sp_fdparam:
    error sp_fdparam { $$ = $2; } |
ident type opt_collate {
    $$ = new SpFdparam();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->type_ = $2;
    $$->opt_collate_ = $3;
} 
 ;

sp_pdparam_list:
    error sp_pdparam_list { $$ = $2; } |
 {
    $$ = new SpPdparamList();
    $$->case_idx_ = CASE0;
} 
 | sp_pdparams {
    $$ = new SpPdparamList();
    $$->case_idx_ = CASE1;
    $$->sp_pdparams_ = $1;
} 
 ;

sp_pdparams:
    error sp_pdparams { $$ = $2; } |
sp_pdparams  ','  sp_pdparam {
    $$ = new SpPdparams();
    $$->case_idx_ = CASE0;
    $$->sp_pdparams_ = $1;
    $$->sp_pdparam_ = $3;
} 
 | sp_pdparam {
    $$ = new SpPdparams();
    $$->case_idx_ = CASE1;
    $$->sp_pdparam_ = $1;
} 
 ;

sp_pdparam:
    error sp_pdparam { $$ = $2; } |
sp_opt_inout ident type opt_collate {
    $$ = new SpPdparam();
    $$->case_idx_ = CASE0;
    $$->sp_opt_inout_ = $1;
    $$->ident_ = $2;
    $$->type_ = $3;
    $$->opt_collate_ = $4;
} 
 ;

sp_opt_inout:
    error sp_opt_inout { $$ = $2; } |
 {
    $$ = new SpOptInout();
    $$->case_idx_ = CASE0;
} 
 | IN {
    $$ = new SpOptInout();
    $$->case_idx_ = CASE1;
} 
 | OUT {
    $$ = new SpOptInout();
    $$->case_idx_ = CASE2;
} 
 | INOUT {
    $$ = new SpOptInout();
    $$->case_idx_ = CASE3;
} 
 ;

sp_proc_stmts:
    error sp_proc_stmts { $$ = $2; } |
 {
    $$ = new SpProcStmts();
    $$->case_idx_ = CASE0;
} 
 | sp_proc_stmts  sp_proc_stmt OP_SEMI {
    $$ = new SpProcStmts();
    $$->case_idx_ = CASE1;
    $$->sp_proc_stmts_ = $1;
    $$->sp_proc_stmt_ = $2;
} 
 ;

sp_proc_stmts1:
sp_proc_stmt OP_SEMI {
    $$ = new SpProcStmts1();
    $$->case_idx_ = CASE0;
    $$->sp_proc_stmt_ = $1;
} 
 | sp_proc_stmts1  sp_proc_stmt OP_SEMI {
    $$ = new SpProcStmts1();
    $$->case_idx_ = CASE1;
    $$->sp_proc_stmts1_ = $1;
    $$->sp_proc_stmt_ = $2;
} 
 ;

sp_decls:
    error sp_decls { $$ = $2; } |
 {
    $$ = new SpDecls();
    $$->case_idx_ = CASE0;
} 
 | sp_decls sp_decl OP_SEMI {
    $$ = new SpDecls();
    $$->case_idx_ = CASE1;
    $$->sp_decls_ = $1;
    $$->sp_decl_ = $2;
} 
 ;

sp_decl:
    error sp_decl { $$ = $2; } |
DECLARE sp_decl_idents type opt_collate sp_opt_default {
    $$ = new SpDecl();
    $$->case_idx_ = CASE0;
    $$->sp_decl_idents_ = $2;
    $$->type_ = $3;
    $$->opt_collate_ = $4;
    $$->sp_opt_default_ = $5;
} 
 | DECLARE ident CONDITION FOR sp_cond {
    $$ = new SpDecl();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;
    $$->sp_cond_ = $5;
} 
 | DECLARE sp_handler_type HANDLER FOR  sp_hcond_list sp_proc_stmt {
    $$ = new SpDecl();
    $$->case_idx_ = CASE2;
    $$->sp_handler_type_ = $2;
    $$->sp_hcond_list_ = $5;
    $$->sp_proc_stmt_ = $6;
} 
 | DECLARE ident CURSOR FOR  select_stmt {
    $$ = new SpDecl();
    $$->case_idx_ = CASE3;
    $$->ident_ = $2;
    $$->select_stmt_ = $5;
} 
 ;

sp_handler_type:
    error sp_handler_type { $$ = $2; } |
EXIT {
    $$ = new SpHandlerType();
    $$->case_idx_ = CASE0;
} 
 | CONTINUE {
    $$ = new SpHandlerType();
    $$->case_idx_ = CASE1;
} 
 ;

sp_hcond_list:
    error sp_hcond_list { $$ = $2; } |
sp_hcond_element {
    $$ = new SpHcondList();
    $$->case_idx_ = CASE0;
    $$->sp_hcond_element_ = $1;
} 
 | sp_hcond_list  ','  sp_hcond_element {
    $$ = new SpHcondList();
    $$->case_idx_ = CASE1;
    $$->sp_hcond_list_ = $1;
    $$->sp_hcond_element_ = $3;
} 
 ;

sp_hcond_element:
    error sp_hcond_element { $$ = $2; } |
sp_hcond {
    $$ = new SpHcondElement();
    $$->case_idx_ = CASE0;
    $$->sp_hcond_ = $1;
} 
 ;

sp_cond:
    error sp_cond { $$ = $2; } |
ulong_num {
    $$ = new SpCond();
    $$->case_idx_ = CASE0;
    $$->ulong_num_ = $1;
} 
 | sqlstate {
    $$ = new SpCond();
    $$->case_idx_ = CASE1;
    $$->sqlstate_ = $1;
} 
 ;

sqlstate:
    error sqlstate { $$ = $2; } |
SQLSTATE opt_value text_string_literal {
    $$ = new Sqlstate();
    $$->case_idx_ = CASE0;
    $$->opt_value_ = $2;
    $$->text_string_literal_ = $3;
} 
 ;

opt_value:
    error opt_value { $$ = $2; } |
 {
    $$ = new OptValue();
    $$->case_idx_ = CASE0;
} 
 | VALUE {
    $$ = new OptValue();
    $$->case_idx_ = CASE1;
} 
 ;

sp_hcond:
    error sp_hcond { $$ = $2; } |
sp_cond {
    $$ = new SpHcond();
    $$->case_idx_ = CASE0;
    $$->sp_cond_ = $1;
} 
 | ident {
    $$ = new SpHcond();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 | SQLWARNING {
    $$ = new SpHcond();
    $$->case_idx_ = CASE2;
} 
 | not FOUND {
    $$ = new SpHcond();
    $$->case_idx_ = CASE3;
    $$->not_ = $1;
} 
 | SQLEXCEPTION {
    $$ = new SpHcond();
    $$->case_idx_ = CASE4;
} 
 ;

signal_stmt:
    error signal_stmt { $$ = $2; } |
SIGNAL signal_value opt_set_signal_information {
    $$ = new SignalStmt();
    $$->case_idx_ = CASE0;
    $$->signal_value_ = $2;
    $$->opt_set_signal_information_ = $3;
} 
 ;

signal_value:
    error signal_value { $$ = $2; } |
ident {
    $$ = new SignalValue();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | sqlstate {
    $$ = new SignalValue();
    $$->case_idx_ = CASE1;
    $$->sqlstate_ = $1;
} 
 ;

opt_signal_value:
    error opt_signal_value { $$ = $2; } |
 {
    $$ = new OptSignalValue();
    $$->case_idx_ = CASE0;
} 
 | signal_value {
    $$ = new OptSignalValue();
    $$->case_idx_ = CASE1;
    $$->signal_value_ = $1;
} 
 ;

opt_set_signal_information:
    error opt_set_signal_information { $$ = $2; } |
 {
    $$ = new OptSetSignalInformation();
    $$->case_idx_ = CASE0;
} 
 | SET signal_information_item_list {
    $$ = new OptSetSignalInformation();
    $$->case_idx_ = CASE1;
    $$->signal_information_item_list_ = $2;
} 
 ;

signal_information_item_list:
    error signal_information_item_list { $$ = $2; } |
signal_condition_information_item_name EQ signal_allowed_expr {
    $$ = new SignalInformationItemList();
    $$->case_idx_ = CASE0;
    $$->signal_condition_information_item_name_ = $1;
    $$->signal_allowed_expr_ = $3;
} 
 | signal_information_item_list  ','  signal_condition_information_item_name EQ signal_allowed_expr {
    $$ = new SignalInformationItemList();
    $$->case_idx_ = CASE1;
    $$->signal_information_item_list_ = $1;
    $$->signal_condition_information_item_name_ = $3;
    $$->signal_allowed_expr_ = $5;
} 
 ;

signal_allowed_expr:
    error signal_allowed_expr { $$ = $2; } |
literal {
    $$ = new SignalAllowedExpr();
    $$->case_idx_ = CASE0;
    $$->literal_ = $1;
} 
 | variable {
    $$ = new SignalAllowedExpr();
    $$->case_idx_ = CASE1;
    $$->variable_ = $1;
} 
 | simple_ident {
    $$ = new SignalAllowedExpr();
    $$->case_idx_ = CASE2;
    $$->simple_ident_ = $1;
} 
 ;

signal_condition_information_item_name:
    error signal_condition_information_item_name { $$ = $2; } |
CLASS_ORIGIN {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE0;
} 
 | SUBCLASS_ORIGIN {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE1;
} 
 | CONSTRAINT_CATALOG {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE2;
} 
 | CONSTRAINT_SCHEMA {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE3;
} 
 | CONSTRAINT_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE4;
} 
 | CATALOG_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE5;
} 
 | SCHEMA_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE6;
} 
 | TABLE_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE7;
} 
 | COLUMN_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE8;
} 
 | CURSOR_NAME {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE9;
} 
 | MESSAGE_TEXT {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE10;
} 
 | MYSQL_ERRNO {
    $$ = new SignalConditionInformationItemName();
    $$->case_idx_ = CASE11;
} 
 ;

resignal_stmt:
    error resignal_stmt { $$ = $2; } |
RESIGNAL opt_signal_value opt_set_signal_information {
    $$ = new ResignalStmt();
    $$->case_idx_ = CASE0;
    $$->opt_signal_value_ = $2;
    $$->opt_set_signal_information_ = $3;
} 
 ;

get_diagnostics:
    error get_diagnostics { $$ = $2; } |
GET which_area DIAGNOSTICS diagnostics_information {
    $$ = new GetDiagnostics();
    $$->case_idx_ = CASE0;
    $$->which_area_ = $2;
    $$->diagnostics_information_ = $4;
} 
 ;

which_area:
    error which_area { $$ = $2; } |
 {
    $$ = new WhichArea();
    $$->case_idx_ = CASE0;
} 
 | CURRENT {
    $$ = new WhichArea();
    $$->case_idx_ = CASE1;
} 
 | STACKED {
    $$ = new WhichArea();
    $$->case_idx_ = CASE2;
} 
 ;

diagnostics_information:
    error diagnostics_information { $$ = $2; } |
statement_information {
    $$ = new DiagnosticsInformation();
    $$->case_idx_ = CASE0;
    $$->statement_information_ = $1;
} 
 | CONDITION condition_number condition_information {
    $$ = new DiagnosticsInformation();
    $$->case_idx_ = CASE1;
    $$->condition_number_ = $2;
    $$->condition_information_ = $3;
} 
 ;

statement_information:
    error statement_information { $$ = $2; } |
statement_information_item {
    $$ = new StatementInformation();
    $$->case_idx_ = CASE0;
    $$->statement_information_item_ = $1;
} 
 | statement_information  ','  statement_information_item {
    $$ = new StatementInformation();
    $$->case_idx_ = CASE1;
    $$->statement_information_ = $1;
    $$->statement_information_item_ = $3;
} 
 ;

statement_information_item:
    error statement_information_item { $$ = $2; } |
simple_target_specification EQ statement_information_item_name {
    $$ = new StatementInformationItem();
    $$->case_idx_ = CASE0;
    $$->simple_target_specification_ = $1;
    $$->statement_information_item_name_ = $3;
} 
 ;

simple_target_specification:
    error simple_target_specification { $$ = $2; } |
ident {
    $$ = new SimpleTargetSpecification();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | '@'  ident_or_text {
    $$ = new SimpleTargetSpecification();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $2;
} 
 ;

statement_information_item_name:
    error statement_information_item_name { $$ = $2; } |
NUMBER {
    $$ = new StatementInformationItemName();
    $$->case_idx_ = CASE0;
} 
 | ROW_COUNT {
    $$ = new StatementInformationItemName();
    $$->case_idx_ = CASE1;
} 
 ;

condition_number:
    error condition_number { $$ = $2; } |
signal_allowed_expr {
    $$ = new ConditionNumber();
    $$->case_idx_ = CASE0;
    $$->signal_allowed_expr_ = $1;
} 
 ;

condition_information:
    error condition_information { $$ = $2; } |
condition_information_item {
    $$ = new ConditionInformation();
    $$->case_idx_ = CASE0;
    $$->condition_information_item_ = $1;
} 
 | condition_information  ','  condition_information_item {
    $$ = new ConditionInformation();
    $$->case_idx_ = CASE1;
    $$->condition_information_ = $1;
    $$->condition_information_item_ = $3;
} 
 ;

condition_information_item:
    error condition_information_item { $$ = $2; } |
simple_target_specification EQ condition_information_item_name {
    $$ = new ConditionInformationItem();
    $$->case_idx_ = CASE0;
    $$->simple_target_specification_ = $1;
    $$->condition_information_item_name_ = $3;
} 
 ;

condition_information_item_name:
    error condition_information_item_name { $$ = $2; } |
CLASS_ORIGIN {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE0;
} 
 | SUBCLASS_ORIGIN {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE1;
} 
 | CONSTRAINT_CATALOG {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE2;
} 
 | CONSTRAINT_SCHEMA {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE3;
} 
 | CONSTRAINT_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE4;
} 
 | CATALOG_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE5;
} 
 | SCHEMA_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE6;
} 
 | TABLE_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE7;
} 
 | COLUMN_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE8;
} 
 | CURSOR_NAME {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE9;
} 
 | MESSAGE_TEXT {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE10;
} 
 | MYSQL_ERRNO {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE11;
} 
 | RETURNED_SQLSTATE {
    $$ = new ConditionInformationItemName();
    $$->case_idx_ = CASE12;
} 
 ;

sp_decl_idents:
    error sp_decl_idents { $$ = $2; } |
ident {
    $$ = new SpDeclIdents();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | sp_decl_idents  ','  ident {
    $$ = new SpDeclIdents();
    $$->case_idx_ = CASE1;
    $$->sp_decl_idents_ = $1;
    $$->ident_ = $3;
} 
 ;

sp_opt_default:
    error sp_opt_default { $$ = $2; } |
 {
    $$ = new SpOptDefault();
    $$->case_idx_ = CASE0;
} 
 | DEFAULT expr {
    $$ = new SpOptDefault();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

sp_proc_stmt:
    error sp_proc_stmt { $$ = $2; } |
sp_proc_stmt_statement {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE0;
    $$->sp_proc_stmt_statement_ = $1;
} 
 | sp_proc_stmt_return {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE1;
    $$->sp_proc_stmt_return_ = $1;
} 
 | sp_proc_stmt_if {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE2;
    $$->sp_proc_stmt_if_ = $1;
} 
 | case_stmt_specification {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE3;
    $$->case_stmt_specification_ = $1;
} 
 | sp_labeled_block {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE4;
    $$->sp_labeled_block_ = $1;
} 
 | sp_unlabeled_block {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE5;
    $$->sp_unlabeled_block_ = $1;
} 
 | sp_labeled_control {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE6;
    $$->sp_labeled_control_ = $1;
} 
 | sp_proc_stmt_unlabeled {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE7;
    $$->sp_proc_stmt_unlabeled_ = $1;
} 
 | sp_proc_stmt_leave {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE8;
    $$->sp_proc_stmt_leave_ = $1;
} 
 | sp_proc_stmt_iterate {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE9;
    $$->sp_proc_stmt_iterate_ = $1;
} 
 | sp_proc_stmt_open {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE10;
    $$->sp_proc_stmt_open_ = $1;
} 
 | sp_proc_stmt_fetch {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE11;
    $$->sp_proc_stmt_fetch_ = $1;
} 
 | sp_proc_stmt_close {
    $$ = new SpProcStmt();
    $$->case_idx_ = CASE12;
    $$->sp_proc_stmt_close_ = $1;
} 
 ;

sp_proc_stmt_if:
    error sp_proc_stmt_if { $$ = $2; } |
IF  sp_if END IF {
    $$ = new SpProcStmtIf();
    $$->case_idx_ = CASE0;
    $$->sp_if_ = $2;
} 
 ;

sp_proc_stmt_statement:
    error sp_proc_stmt_statement { $$ = $2; } |
simple_statement {
    $$ = new SpProcStmtStatement();
    $$->case_idx_ = CASE0;
    $$->simple_statement_ = $1;
} 
 ;

sp_proc_stmt_return:
    error sp_proc_stmt_return { $$ = $2; } |
RETURN  expr {
    $$ = new SpProcStmtReturn();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
} 
 ;

sp_proc_stmt_unlabeled:
    error sp_proc_stmt_unlabeled { $$ = $2; } |
sp_unlabeled_control {
    $$ = new SpProcStmtUnlabeled();
    $$->case_idx_ = CASE0;
    $$->sp_unlabeled_control_ = $1;
} 
 ;

sp_proc_stmt_leave:
    error sp_proc_stmt_leave { $$ = $2; } |
LEAVE label_ident {
    $$ = new SpProcStmtLeave();
    $$->case_idx_ = CASE0;
    $$->label_ident_ = $2;
} 
 ;

sp_proc_stmt_iterate:
    error sp_proc_stmt_iterate { $$ = $2; } |
ITERATE label_ident {
    $$ = new SpProcStmtIterate();
    $$->case_idx_ = CASE0;
    $$->label_ident_ = $2;
} 
 ;

sp_proc_stmt_open:
    error sp_proc_stmt_open { $$ = $2; } |
OPEN ident {
    $$ = new SpProcStmtOpen();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
} 
 ;

sp_proc_stmt_fetch:
    error sp_proc_stmt_fetch { $$ = $2; } |
FETCH sp_opt_fetch_noise ident INTO  sp_fetch_list {
    $$ = new SpProcStmtFetch();
    $$->case_idx_ = CASE0;
    $$->sp_opt_fetch_noise_ = $2;
    $$->ident_ = $3;
    $$->sp_fetch_list_ = $5;
} 
 ;

sp_proc_stmt_close:
    error sp_proc_stmt_close { $$ = $2; } |
CLOSE ident {
    $$ = new SpProcStmtClose();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
} 
 ;

sp_opt_fetch_noise:
    error sp_opt_fetch_noise { $$ = $2; } |
 {
    $$ = new SpOptFetchNoise();
    $$->case_idx_ = CASE0;
} 
 | NEXT FROM {
    $$ = new SpOptFetchNoise();
    $$->case_idx_ = CASE1;
} 
 | FROM {
    $$ = new SpOptFetchNoise();
    $$->case_idx_ = CASE2;
} 
 ;

sp_fetch_list:
    error sp_fetch_list { $$ = $2; } |
ident {
    $$ = new SpFetchList();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | sp_fetch_list  ','  ident {
    $$ = new SpFetchList();
    $$->case_idx_ = CASE1;
    $$->sp_fetch_list_ = $1;
    $$->ident_ = $3;
} 
 ;

sp_if:
    error sp_if { $$ = $2; } |
expr  THEN sp_proc_stmts1  sp_elseifs {
    $$ = new SpIf();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
    $$->sp_proc_stmts1_ = $3;
    $$->sp_elseifs_ = $4;
} 
 ;

sp_elseifs:
    error sp_elseifs { $$ = $2; } |
 {
    $$ = new SpElseifs();
    $$->case_idx_ = CASE0;
} 
 | ELSEIF sp_if {
    $$ = new SpElseifs();
    $$->case_idx_ = CASE1;
    $$->sp_if_ = $2;
} 
 | ELSE sp_proc_stmts1 {
    $$ = new SpElseifs();
    $$->case_idx_ = CASE2;
    $$->sp_proc_stmts1_ = $2;
} 
 ;

case_stmt_specification:
    error case_stmt_specification { $$ = $2; } |
simple_case_stmt {
    $$ = new CaseStmtSpecification();
    $$->case_idx_ = CASE0;
    $$->simple_case_stmt_ = $1;
} 
 | searched_case_stmt {
    $$ = new CaseStmtSpecification();
    $$->case_idx_ = CASE1;
    $$->searched_case_stmt_ = $1;
} 
 ;

simple_case_stmt:
    error simple_case_stmt { $$ = $2; } |
CASE  expr  simple_when_clause_list else_clause_opt END CASE {
    $$ = new SimpleCaseStmt();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
    $$->simple_when_clause_list_ = $3;
    $$->else_clause_opt_ = $4;
} 
 ;

searched_case_stmt:
    error searched_case_stmt { $$ = $2; } |
CASE  searched_when_clause_list else_clause_opt END CASE {
    $$ = new SearchedCaseStmt();
    $$->case_idx_ = CASE0;
    $$->searched_when_clause_list_ = $2;
    $$->else_clause_opt_ = $3;
} 
 ;

simple_when_clause_list:
    error simple_when_clause_list { $$ = $2; } |
simple_when_clause {
    $$ = new SimpleWhenClauseList();
    $$->case_idx_ = CASE0;
    $$->simple_when_clause_ = $1;
} 
 | simple_when_clause_list simple_when_clause {
    $$ = new SimpleWhenClauseList();
    $$->case_idx_ = CASE1;
    $$->simple_when_clause_list_ = $1;
    $$->simple_when_clause_ = $2;
} 
 ;

searched_when_clause_list:
    error searched_when_clause_list { $$ = $2; } |
searched_when_clause {
    $$ = new SearchedWhenClauseList();
    $$->case_idx_ = CASE0;
    $$->searched_when_clause_ = $1;
} 
 | searched_when_clause_list searched_when_clause {
    $$ = new SearchedWhenClauseList();
    $$->case_idx_ = CASE1;
    $$->searched_when_clause_list_ = $1;
    $$->searched_when_clause_ = $2;
} 
 ;

simple_when_clause:
    error simple_when_clause { $$ = $2; } |
WHEN  expr  THEN sp_proc_stmts1 {
    $$ = new SimpleWhenClause();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
    $$->sp_proc_stmts1_ = $4;
} 
 ;

searched_when_clause:
    error searched_when_clause { $$ = $2; } |
WHEN  expr  THEN sp_proc_stmts1 {
    $$ = new SearchedWhenClause();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
    $$->sp_proc_stmts1_ = $4;
} 
 ;

else_clause_opt:
    error else_clause_opt { $$ = $2; } |
 {
    $$ = new ElseClauseOpt();
    $$->case_idx_ = CASE0;
} 
 | ELSE sp_proc_stmts1 {
    $$ = new ElseClauseOpt();
    $$->case_idx_ = CASE1;
    $$->sp_proc_stmts1_ = $2;
} 
 ;

sp_labeled_control:
    error sp_labeled_control { $$ = $2; } |
label_ident OP_COLON  sp_unlabeled_control sp_opt_label {
    $$ = new SpLabeledControl();
    $$->case_idx_ = CASE0;
    $$->label_ident_ = $1;
    $$->sp_unlabeled_control_ = $3;
    $$->sp_opt_label_ = $4;
} 
 ;

sp_opt_label:
    error sp_opt_label { $$ = $2; } |
 {
    $$ = new SpOptLabel();
    $$->case_idx_ = CASE0;
} 
 | label_ident {
    $$ = new SpOptLabel();
    $$->case_idx_ = CASE1;
    $$->label_ident_ = $1;
} 
 ;

sp_labeled_block:
    error sp_labeled_block { $$ = $2; } |
label_ident OP_COLON  sp_block_content sp_opt_label {
    $$ = new SpLabeledBlock();
    $$->case_idx_ = CASE0;
    $$->label_ident_ = $1;
    $$->sp_block_content_ = $3;
    $$->sp_opt_label_ = $4;
} 
 ;

sp_unlabeled_block:
    error sp_unlabeled_block { $$ = $2; } |
sp_block_content {
    $$ = new SpUnlabeledBlock();
    $$->case_idx_ = CASE0;
    $$->sp_block_content_ = $1;
} 
 ;

sp_block_content:
    error sp_block_content { $$ = $2; } |
BEGIN  sp_decls sp_proc_stmts END {
    $$ = new SpBlockContent();
    $$->case_idx_ = CASE0;
    $$->sp_decls_ = $2;
    $$->sp_proc_stmts_ = $3;
} 
 ;

sp_unlabeled_control:
    error sp_unlabeled_control { $$ = $2; } |
LOOP sp_proc_stmts1 END LOOP {
    $$ = new SpUnlabeledControl();
    $$->case_idx_ = CASE0;
    $$->sp_proc_stmts1_ = $2;
} 
 | WHILE  expr  DO sp_proc_stmts1 END WHILE {
    $$ = new SpUnlabeledControl();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
    $$->sp_proc_stmts1_ = $4;
} 
 | REPEAT sp_proc_stmts1 UNTIL  expr  END REPEAT {
    $$ = new SpUnlabeledControl();
    $$->case_idx_ = CASE2;
    $$->sp_proc_stmts1_ = $2;
    $$->expr_ = $4;
} 
 ;

trg_action_time:
    error trg_action_time { $$ = $2; } |
BEFORE {
    $$ = new TrgActionTime();
    $$->case_idx_ = CASE0;
} 
 | AFTER {
    $$ = new TrgActionTime();
    $$->case_idx_ = CASE1;
} 
 ;

trg_event:
    error trg_event { $$ = $2; } |
INSERT {
    $$ = new TrgEvent();
    $$->case_idx_ = CASE0;
} 
 | UPDATE {
    $$ = new TrgEvent();
    $$->case_idx_ = CASE1;
} 
 | DELETE {
    $$ = new TrgEvent();
    $$->case_idx_ = CASE2;
} 
 ;

opt_ts_datafile_name:
    error opt_ts_datafile_name { $$ = $2; } |
 {
    $$ = new OptTsDatafileName();
    $$->case_idx_ = CASE0;
} 
 | ADD ts_datafile {
    $$ = new OptTsDatafileName();
    $$->case_idx_ = CASE1;
    $$->ts_datafile_ = $2;
} 
 ;

opt_logfile_group_name:
    error opt_logfile_group_name { $$ = $2; } |
 {
    $$ = new OptLogfileGroupName();
    $$->case_idx_ = CASE0;
} 
 | USE LOGFILE GROUP ident {
    $$ = new OptLogfileGroupName();
    $$->case_idx_ = CASE1;
    $$->ident_ = $4;
} 
 ;

opt_tablespace_options:
    error opt_tablespace_options { $$ = $2; } |
 {
    $$ = new OptTablespaceOptions();
    $$->case_idx_ = CASE0;
} 
 | tablespace_option_list {
    $$ = new OptTablespaceOptions();
    $$->case_idx_ = CASE1;
    $$->tablespace_option_list_ = $1;
} 
 ;

tablespace_option_list:
    error tablespace_option_list { $$ = $2; } |
tablespace_option {
    $$ = new TablespaceOptionList();
    $$->case_idx_ = CASE0;
    $$->tablespace_option_ = $1;
} 
 | tablespace_option_list opt_comma tablespace_option {
    $$ = new TablespaceOptionList();
    $$->case_idx_ = CASE1;
    $$->tablespace_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->tablespace_option_ = $3;
} 
 ;

tablespace_option:
    error tablespace_option { $$ = $2; } |
ts_option_initial_size {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_initial_size_ = $1;
} 
 | ts_option_autoextend_size {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE1;
    $$->ts_option_autoextend_size_ = $1;
} 
 | ts_option_max_size {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE2;
    $$->ts_option_max_size_ = $1;
} 
 | ts_option_extent_size {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE3;
    $$->ts_option_extent_size_ = $1;
} 
 | ts_option_nodegroup {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE4;
    $$->ts_option_nodegroup_ = $1;
} 
 | ts_option_engine {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE5;
    $$->ts_option_engine_ = $1;
} 
 | ts_option_wait {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE6;
    $$->ts_option_wait_ = $1;
} 
 | ts_option_comment {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE7;
    $$->ts_option_comment_ = $1;
} 
 | ts_option_file_block_size {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE8;
    $$->ts_option_file_block_size_ = $1;
} 
 | ts_option_encryption {
    $$ = new TablespaceOption();
    $$->case_idx_ = CASE9;
    $$->ts_option_encryption_ = $1;
} 
 ;

opt_alter_tablespace_options:
    error opt_alter_tablespace_options { $$ = $2; } |
 {
    $$ = new OptAlterTablespaceOptions();
    $$->case_idx_ = CASE0;
} 
 | alter_tablespace_option_list {
    $$ = new OptAlterTablespaceOptions();
    $$->case_idx_ = CASE1;
    $$->alter_tablespace_option_list_ = $1;
} 
 ;

alter_tablespace_option_list:
    error alter_tablespace_option_list { $$ = $2; } |
alter_tablespace_option {
    $$ = new AlterTablespaceOptionList();
    $$->case_idx_ = CASE0;
    $$->alter_tablespace_option_ = $1;
} 
 | alter_tablespace_option_list opt_comma alter_tablespace_option {
    $$ = new AlterTablespaceOptionList();
    $$->case_idx_ = CASE1;
    $$->alter_tablespace_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->alter_tablespace_option_ = $3;
} 
 ;

alter_tablespace_option:
    error alter_tablespace_option { $$ = $2; } |
ts_option_initial_size {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_initial_size_ = $1;
} 
 | ts_option_autoextend_size {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE1;
    $$->ts_option_autoextend_size_ = $1;
} 
 | ts_option_max_size {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE2;
    $$->ts_option_max_size_ = $1;
} 
 | ts_option_engine {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE3;
    $$->ts_option_engine_ = $1;
} 
 | ts_option_wait {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE4;
    $$->ts_option_wait_ = $1;
} 
 | ts_option_encryption {
    $$ = new AlterTablespaceOption();
    $$->case_idx_ = CASE5;
    $$->ts_option_encryption_ = $1;
} 
 ;

opt_undo_tablespace_options:
    error opt_undo_tablespace_options { $$ = $2; } |
 {
    $$ = new OptUndoTablespaceOptions();
    $$->case_idx_ = CASE0;
} 
 | undo_tablespace_option_list {
    $$ = new OptUndoTablespaceOptions();
    $$->case_idx_ = CASE1;
    $$->undo_tablespace_option_list_ = $1;
} 
 ;

undo_tablespace_option_list:
    error undo_tablespace_option_list { $$ = $2; } |
undo_tablespace_option {
    $$ = new UndoTablespaceOptionList();
    $$->case_idx_ = CASE0;
    $$->undo_tablespace_option_ = $1;
} 
 | undo_tablespace_option_list opt_comma undo_tablespace_option {
    $$ = new UndoTablespaceOptionList();
    $$->case_idx_ = CASE1;
    $$->undo_tablespace_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->undo_tablespace_option_ = $3;
} 
 ;

undo_tablespace_option:
    error undo_tablespace_option { $$ = $2; } |
ts_option_engine {
    $$ = new UndoTablespaceOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_engine_ = $1;
} 
 ;

opt_logfile_group_options:
    error opt_logfile_group_options { $$ = $2; } |
 {
    $$ = new OptLogfileGroupOptions();
    $$->case_idx_ = CASE0;
} 
 | logfile_group_option_list {
    $$ = new OptLogfileGroupOptions();
    $$->case_idx_ = CASE1;
    $$->logfile_group_option_list_ = $1;
} 
 ;

logfile_group_option_list:
    error logfile_group_option_list { $$ = $2; } |
logfile_group_option {
    $$ = new LogfileGroupOptionList();
    $$->case_idx_ = CASE0;
    $$->logfile_group_option_ = $1;
} 
 | logfile_group_option_list opt_comma logfile_group_option {
    $$ = new LogfileGroupOptionList();
    $$->case_idx_ = CASE1;
    $$->logfile_group_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->logfile_group_option_ = $3;
} 
 ;

logfile_group_option:
    error logfile_group_option { $$ = $2; } |
ts_option_initial_size {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_initial_size_ = $1;
} 
 | ts_option_undo_buffer_size {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE1;
    $$->ts_option_undo_buffer_size_ = $1;
} 
 | ts_option_redo_buffer_size {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE2;
    $$->ts_option_redo_buffer_size_ = $1;
} 
 | ts_option_nodegroup {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE3;
    $$->ts_option_nodegroup_ = $1;
} 
 | ts_option_engine {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE4;
    $$->ts_option_engine_ = $1;
} 
 | ts_option_wait {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE5;
    $$->ts_option_wait_ = $1;
} 
 | ts_option_comment {
    $$ = new LogfileGroupOption();
    $$->case_idx_ = CASE6;
    $$->ts_option_comment_ = $1;
} 
 ;

opt_alter_logfile_group_options:
    error opt_alter_logfile_group_options { $$ = $2; } |
 {
    $$ = new OptAlterLogfileGroupOptions();
    $$->case_idx_ = CASE0;
} 
 | alter_logfile_group_option_list {
    $$ = new OptAlterLogfileGroupOptions();
    $$->case_idx_ = CASE1;
    $$->alter_logfile_group_option_list_ = $1;
} 
 ;

alter_logfile_group_option_list:
    error alter_logfile_group_option_list { $$ = $2; } |
alter_logfile_group_option {
    $$ = new AlterLogfileGroupOptionList();
    $$->case_idx_ = CASE0;
    $$->alter_logfile_group_option_ = $1;
} 
 | alter_logfile_group_option_list opt_comma alter_logfile_group_option {
    $$ = new AlterLogfileGroupOptionList();
    $$->case_idx_ = CASE1;
    $$->alter_logfile_group_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->alter_logfile_group_option_ = $3;
} 
 ;

alter_logfile_group_option:
    error alter_logfile_group_option { $$ = $2; } |
ts_option_initial_size {
    $$ = new AlterLogfileGroupOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_initial_size_ = $1;
} 
 | ts_option_engine {
    $$ = new AlterLogfileGroupOption();
    $$->case_idx_ = CASE1;
    $$->ts_option_engine_ = $1;
} 
 | ts_option_wait {
    $$ = new AlterLogfileGroupOption();
    $$->case_idx_ = CASE2;
    $$->ts_option_wait_ = $1;
} 
 ;

ts_datafile:
    error ts_datafile { $$ = $2; } |
DATAFILE text_string_sys {
    $$ = new TsDatafile();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 ;

undo_tablespace_state:
    error undo_tablespace_state { $$ = $2; } |
ACTIVE {
    $$ = new UndoTablespaceState();
    $$->case_idx_ = CASE0;
} 
 | INACTIVE {
    $$ = new UndoTablespaceState();
    $$->case_idx_ = CASE1;
} 
 ;

lg_undofile:
    error lg_undofile { $$ = $2; } |
UNDOFILE text_string_sys {
    $$ = new LgUndofile();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 ;

ts_option_initial_size:
    error ts_option_initial_size { $$ = $2; } |
INITIAL_SIZE opt_equal size_number {
    $$ = new TsOptionInitialSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_autoextend_size:
    error ts_option_autoextend_size { $$ = $2; } |
AUTOEXTEND_SIZE opt_equal size_number {
    $$ = new TsOptionAutoextendSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_max_size:
    error ts_option_max_size { $$ = $2; } |
MAX_SIZE opt_equal size_number {
    $$ = new TsOptionMaxSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_extent_size:
    error ts_option_extent_size { $$ = $2; } |
EXTENT_SIZE opt_equal size_number {
    $$ = new TsOptionExtentSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_undo_buffer_size:
    error ts_option_undo_buffer_size { $$ = $2; } |
UNDO_BUFFER_SIZE opt_equal size_number {
    $$ = new TsOptionUndoBufferSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_redo_buffer_size:
    error ts_option_redo_buffer_size { $$ = $2; } |
REDO_BUFFER_SIZE opt_equal size_number {
    $$ = new TsOptionRedoBufferSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_nodegroup:
    error ts_option_nodegroup { $$ = $2; } |
NODEGROUP opt_equal real_ulong_num {
    $$ = new TsOptionNodegroup();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->real_ulong_num_ = $3;
} 
 ;

ts_option_comment:
    error ts_option_comment { $$ = $2; } |
COMMENT opt_equal text_string_sys {
    $$ = new TsOptionComment();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 ;

ts_option_engine:
    error ts_option_engine { $$ = $2; } |
opt_storage ENGINE opt_equal ident_or_text {
    $$ = new TsOptionEngine();
    $$->case_idx_ = CASE0;
    $$->opt_storage_ = $1;
    $$->opt_equal_ = $3;
    $$->ident_or_text_ = $4;
} 
 ;

ts_option_file_block_size:
    error ts_option_file_block_size { $$ = $2; } |
FILE_BLOCK_SIZE opt_equal size_number {
    $$ = new TsOptionFileBlockSize();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->size_number_ = $3;
} 
 ;

ts_option_wait:
    error ts_option_wait { $$ = $2; } |
WAIT {
    $$ = new TsOptionWait();
    $$->case_idx_ = CASE0;
} 
 | NO_WAIT {
    $$ = new TsOptionWait();
    $$->case_idx_ = CASE1;
} 
 ;

ts_option_encryption:
    error ts_option_encryption { $$ = $2; } |
ENCRYPTION opt_equal text_string_sys {
    $$ = new TsOptionEncryption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 ;

size_number:
    error size_number { $$ = $2; } |
real_ulonglong_num {
    $$ = new SizeNumber();
    $$->case_idx_ = CASE0;
    $$->real_ulonglong_num_ = $1;
} 
 | ident_sys {
    $$ = new SizeNumber();
    $$->case_idx_ = CASE1;
    $$->ident_sys_ = $1;
} 
 ;

opt_create_table_options_etc:
    error opt_create_table_options_etc { $$ = $2; } |
create_table_options opt_create_partitioning_etc {
    $$ = new OptCreateTableOptionsEtc();
    $$->case_idx_ = CASE0;
    $$->create_table_options_ = $1;
    $$->opt_create_partitioning_etc_ = $2;
} 
 | opt_create_partitioning_etc {
    $$ = new OptCreateTableOptionsEtc();
    $$->case_idx_ = CASE1;
    $$->opt_create_partitioning_etc_ = $1;
} 
 ;

opt_create_partitioning_etc:
    error opt_create_partitioning_etc { $$ = $2; } |
partition_clause opt_duplicate_as_qe {
    $$ = new OptCreatePartitioningEtc();
    $$->case_idx_ = CASE0;
    $$->partition_clause_ = $1;
    $$->opt_duplicate_as_qe_ = $2;
} 
 | opt_duplicate_as_qe {
    $$ = new OptCreatePartitioningEtc();
    $$->case_idx_ = CASE1;
    $$->opt_duplicate_as_qe_ = $1;
} 
 ;

opt_duplicate_as_qe:
    error opt_duplicate_as_qe { $$ = $2; } |
 {
    $$ = new OptDuplicateAsQe();
    $$->case_idx_ = CASE0;
} 
 | duplicate as_create_query_expression {
    $$ = new OptDuplicateAsQe();
    $$->case_idx_ = CASE1;
    $$->duplicate_ = $1;
    $$->as_create_query_expression_ = $2;
} 
 | as_create_query_expression {
    $$ = new OptDuplicateAsQe();
    $$->case_idx_ = CASE2;
    $$->as_create_query_expression_ = $1;
} 
 ;

as_create_query_expression:
    error as_create_query_expression { $$ = $2; } |
AS query_expression_or_parens {
    $$ = new AsCreateQueryExpression();
    $$->case_idx_ = CASE0;
    $$->query_expression_or_parens_ = $2;
} 
 | query_expression_or_parens {
    $$ = new AsCreateQueryExpression();
    $$->case_idx_ = CASE1;
    $$->query_expression_or_parens_ = $1;
} 
 ;

partition_clause:
    error partition_clause { $$ = $2; } |
PARTITION BY part_type_def opt_num_parts opt_sub_part opt_part_defs {
    $$ = new PartitionClause();
    $$->case_idx_ = CASE0;
    $$->part_type_def_ = $3;
    $$->opt_num_parts_ = $4;
    $$->opt_sub_part_ = $5;
    $$->opt_part_defs_ = $6;
} 
 ;

part_type_def:
    error part_type_def { $$ = $2; } |
opt_linear KEY opt_key_algo  '('  opt_name_list  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE0;
    $$->opt_linear_ = $1;
    $$->opt_key_algo_ = $3;
    $$->opt_name_list_ = $5;
} 
 | opt_linear HASH  '('  bit_expr  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE1;
    $$->opt_linear_ = $1;
    $$->bit_expr_ = $4;
} 
 | RANGE  '('  bit_expr  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE2;
    $$->bit_expr_ = $3;
} 
 | RANGE COLUMNS  '('  name_list  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE3;
    $$->name_list_ = $4;
} 
 | LIST  '('  bit_expr  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE4;
    $$->bit_expr_ = $3;
} 
 | LIST COLUMNS  '('  name_list  ')' {
    $$ = new PartTypeDef();
    $$->case_idx_ = CASE5;
    $$->name_list_ = $4;
} 
 ;

opt_linear:
    error opt_linear { $$ = $2; } |
 {
    $$ = new OptLinear();
    $$->case_idx_ = CASE0;
} 
 | LINEAR {
    $$ = new OptLinear();
    $$->case_idx_ = CASE1;
} 
 ;

opt_key_algo:
    error opt_key_algo { $$ = $2; } |
 {
    $$ = new OptKeyAlgo();
    $$->case_idx_ = CASE0;
} 
 | ALGORITHM EQ real_ulong_num {
    $$ = new OptKeyAlgo();
    $$->case_idx_ = CASE1;
    $$->real_ulong_num_ = $3;
} 
 ;

opt_num_parts:
    error opt_num_parts { $$ = $2; } |
 {
    $$ = new OptNumParts();
    $$->case_idx_ = CASE0;
} 
 | PARTITIONS real_ulong_num {
    $$ = new OptNumParts();
    $$->case_idx_ = CASE1;
    $$->real_ulong_num_ = $2;
} 
 ;

opt_sub_part:
    error opt_sub_part { $$ = $2; } |
 {
    $$ = new OptSubPart();
    $$->case_idx_ = CASE0;
} 
 | SUBPARTITION BY opt_linear HASH  '('  bit_expr  ')'  opt_num_subparts {
    $$ = new OptSubPart();
    $$->case_idx_ = CASE1;
    $$->opt_linear_ = $3;
    $$->bit_expr_ = $6;
    $$->opt_num_subparts_ = $8;
} 
 | SUBPARTITION BY opt_linear KEY opt_key_algo  '('  name_list  ')'  opt_num_subparts {
    $$ = new OptSubPart();
    $$->case_idx_ = CASE2;
    $$->opt_linear_ = $3;
    $$->opt_key_algo_ = $5;
    $$->name_list_ = $7;
    $$->opt_num_subparts_ = $9;
} 
 ;

opt_name_list:
    error opt_name_list { $$ = $2; } |
 {
    $$ = new OptNameList();
    $$->case_idx_ = CASE0;
} 
 | name_list {
    $$ = new OptNameList();
    $$->case_idx_ = CASE1;
    $$->name_list_ = $1;
} 
 ;

name_list:
    error name_list { $$ = $2; } |
ident {
    $$ = new NameList();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | name_list  ','  ident {
    $$ = new NameList();
    $$->case_idx_ = CASE1;
    $$->name_list_ = $1;
    $$->ident_ = $3;
} 
 ;

opt_num_subparts:
    error opt_num_subparts { $$ = $2; } |
 {
    $$ = new OptNumSubparts();
    $$->case_idx_ = CASE0;
} 
 | SUBPARTITIONS real_ulong_num {
    $$ = new OptNumSubparts();
    $$->case_idx_ = CASE1;
    $$->real_ulong_num_ = $2;
} 
 ;

opt_part_defs:
    error opt_part_defs { $$ = $2; } |
 {
    $$ = new OptPartDefs();
    $$->case_idx_ = CASE0;
} 
 | '('  part_def_list  ')' {
    $$ = new OptPartDefs();
    $$->case_idx_ = CASE1;
    $$->part_def_list_ = $2;
} 
 ;

part_def_list:
    error part_def_list { $$ = $2; } |
part_definition {
    $$ = new PartDefList();
    $$->case_idx_ = CASE0;
    $$->part_definition_ = $1;
} 
 | part_def_list  ','  part_definition {
    $$ = new PartDefList();
    $$->case_idx_ = CASE1;
    $$->part_def_list_ = $1;
    $$->part_definition_ = $3;
} 
 ;

part_definition:
    error part_definition { $$ = $2; } |
PARTITION ident opt_part_values opt_part_options opt_sub_partition {
    $$ = new PartDefinition();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
    $$->opt_part_values_ = $3;
    $$->opt_part_options_ = $4;
    $$->opt_sub_partition_ = $5;
} 
 ;

opt_part_values:
    error opt_part_values { $$ = $2; } |
 {
    $$ = new OptPartValues();
    $$->case_idx_ = CASE0;
} 
 | VALUES LESS THAN part_func_max {
    $$ = new OptPartValues();
    $$->case_idx_ = CASE1;
    $$->part_func_max_ = $4;
} 
 | VALUES IN part_values_in {
    $$ = new OptPartValues();
    $$->case_idx_ = CASE2;
    $$->part_values_in_ = $3;
} 
 ;

part_func_max:
    error part_func_max { $$ = $2; } |
MAX_VALUE {
    $$ = new PartFuncMax();
    $$->case_idx_ = CASE0;
} 
 | part_value_item_list_paren {
    $$ = new PartFuncMax();
    $$->case_idx_ = CASE1;
    $$->part_value_item_list_paren_ = $1;
} 
 ;

part_values_in:
    error part_values_in { $$ = $2; } |
part_value_item_list_paren {
    $$ = new PartValuesIn();
    $$->case_idx_ = CASE0;
    $$->part_value_item_list_paren_ = $1;
} 
 | '('  part_value_list  ')' {
    $$ = new PartValuesIn();
    $$->case_idx_ = CASE1;
    $$->part_value_list_ = $2;
} 
 ;

part_value_list:
    error part_value_list { $$ = $2; } |
part_value_item_list_paren {
    $$ = new PartValueList();
    $$->case_idx_ = CASE0;
    $$->part_value_item_list_paren_ = $1;
} 
 | part_value_list  ','  part_value_item_list_paren {
    $$ = new PartValueList();
    $$->case_idx_ = CASE1;
    $$->part_value_list_ = $1;
    $$->part_value_item_list_paren_ = $3;
} 
 ;

part_value_item_list_paren:
    error part_value_item_list_paren { $$ = $2; } |
'('   part_value_item_list  ')' {
    $$ = new PartValueItemListParen();
    $$->case_idx_ = CASE0;
    $$->part_value_item_list_ = $2;
} 
 ;

part_value_item_list:
    error part_value_item_list { $$ = $2; } |
part_value_item {
    $$ = new PartValueItemList();
    $$->case_idx_ = CASE0;
    $$->part_value_item_ = $1;
} 
 | part_value_item_list  ','  part_value_item {
    $$ = new PartValueItemList();
    $$->case_idx_ = CASE1;
    $$->part_value_item_list_ = $1;
    $$->part_value_item_ = $3;
} 
 ;

part_value_item:
    error part_value_item { $$ = $2; } |
MAX_VALUE {
    $$ = new PartValueItem();
    $$->case_idx_ = CASE0;
} 
 | bit_expr {
    $$ = new PartValueItem();
    $$->case_idx_ = CASE1;
    $$->bit_expr_ = $1;
} 
 ;

opt_sub_partition:
    error opt_sub_partition { $$ = $2; } |
 {
    $$ = new OptSubPartition();
    $$->case_idx_ = CASE0;
} 
 | '('  sub_part_list  ')' {
    $$ = new OptSubPartition();
    $$->case_idx_ = CASE1;
    $$->sub_part_list_ = $2;
} 
 ;

sub_part_list:
    error sub_part_list { $$ = $2; } |
sub_part_definition {
    $$ = new SubPartList();
    $$->case_idx_ = CASE0;
    $$->sub_part_definition_ = $1;
} 
 | sub_part_list  ','  sub_part_definition {
    $$ = new SubPartList();
    $$->case_idx_ = CASE1;
    $$->sub_part_list_ = $1;
    $$->sub_part_definition_ = $3;
} 
 ;

sub_part_definition:
    error sub_part_definition { $$ = $2; } |
SUBPARTITION ident_or_text opt_part_options {
    $$ = new SubPartDefinition();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $2;
    $$->opt_part_options_ = $3;
} 
 ;

opt_part_options:
    error opt_part_options { $$ = $2; } |
 {
    $$ = new OptPartOptions();
    $$->case_idx_ = CASE0;
} 
 | part_option_list {
    $$ = new OptPartOptions();
    $$->case_idx_ = CASE1;
    $$->part_option_list_ = $1;
} 
 ;

part_option_list:
    error part_option_list { $$ = $2; } |
part_option_list part_option {
    $$ = new PartOptionList();
    $$->case_idx_ = CASE0;
    $$->part_option_list_ = $1;
    $$->part_option_ = $2;
} 
 | part_option {
    $$ = new PartOptionList();
    $$->case_idx_ = CASE1;
    $$->part_option_ = $1;
} 
 ;

part_option:
    error part_option { $$ = $2; } |
TABLESPACE opt_equal ident {
    $$ = new PartOption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->ident_ = $3;
} 
 | opt_storage ENGINE opt_equal ident_or_text {
    $$ = new PartOption();
    $$->case_idx_ = CASE1;
    $$->opt_storage_ = $1;
    $$->opt_equal_ = $3;
    $$->ident_or_text_ = $4;
} 
 | NODEGROUP opt_equal real_ulong_num {
    $$ = new PartOption();
    $$->case_idx_ = CASE2;
    $$->opt_equal_ = $2;
    $$->real_ulong_num_ = $3;
} 
 | MAX_ROWS opt_equal real_ulonglong_num {
    $$ = new PartOption();
    $$->case_idx_ = CASE3;
    $$->opt_equal_ = $2;
    $$->real_ulonglong_num_ = $3;
} 
 | MIN_ROWS opt_equal real_ulonglong_num {
    $$ = new PartOption();
    $$->case_idx_ = CASE4;
    $$->opt_equal_ = $2;
    $$->real_ulonglong_num_ = $3;
} 
 | DATA DIRECTORY opt_equal text_string_sys {
    $$ = new PartOption();
    $$->case_idx_ = CASE5;
    $$->opt_equal_ = $3;
    $$->text_string_sys_ = $4;
} 
 | INDEX DIRECTORY opt_equal text_string_sys {
    $$ = new PartOption();
    $$->case_idx_ = CASE6;
    $$->opt_equal_ = $3;
    $$->text_string_sys_ = $4;
} 
 | COMMENT opt_equal text_string_sys {
    $$ = new PartOption();
    $$->case_idx_ = CASE7;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 ;

opt_create_database_options:
    error opt_create_database_options { $$ = $2; } |
 {
    $$ = new OptCreateDatabaseOptions();
    $$->case_idx_ = CASE0;
} 
 | create_database_options {
    $$ = new OptCreateDatabaseOptions();
    $$->case_idx_ = CASE1;
    $$->create_database_options_ = $1;
} 
 ;

create_database_options:
    error create_database_options { $$ = $2; } |
create_database_option {
    $$ = new CreateDatabaseOptions();
    $$->case_idx_ = CASE0;
    $$->create_database_option_ = $1;
} 
 | create_database_options create_database_option {
    $$ = new CreateDatabaseOptions();
    $$->case_idx_ = CASE1;
    $$->create_database_options_ = $1;
    $$->create_database_option_ = $2;
} 
 ;

create_database_option:
    error create_database_option { $$ = $2; } |
default_collation {
    $$ = new CreateDatabaseOption();
    $$->case_idx_ = CASE0;
    $$->default_collation_ = $1;
} 
 | default_charset {
    $$ = new CreateDatabaseOption();
    $$->case_idx_ = CASE1;
    $$->default_charset_ = $1;
} 
 | default_encryption {
    $$ = new CreateDatabaseOption();
    $$->case_idx_ = CASE2;
    $$->default_encryption_ = $1;
} 
 ;

opt_if_not_exists:
    error opt_if_not_exists { $$ = $2; } |
 {
    $$ = new OptIfNotExists();
    $$->case_idx_ = CASE0;
} 
 | IF not EXISTS {
    $$ = new OptIfNotExists();
    $$->case_idx_ = CASE1;
    $$->not_ = $2;
} 
 ;

create_table_options_space_separated:
    error create_table_options_space_separated { $$ = $2; } |
create_table_option {
    $$ = new CreateTableOptionsSpaceSeparated();
    $$->case_idx_ = CASE0;
    $$->create_table_option_ = $1;
} 
 | create_table_options_space_separated create_table_option {
    $$ = new CreateTableOptionsSpaceSeparated();
    $$->case_idx_ = CASE1;
    $$->create_table_options_space_separated_ = $1;
    $$->create_table_option_ = $2;
} 
 ;

create_table_options:
    error create_table_options { $$ = $2; } |
create_table_option {
    $$ = new CreateTableOptions();
    $$->case_idx_ = CASE0;
    $$->create_table_option_ = $1;
} 
 | create_table_options opt_comma create_table_option {
    $$ = new CreateTableOptions();
    $$->case_idx_ = CASE1;
    $$->create_table_options_ = $1;
    $$->opt_comma_ = $2;
    $$->create_table_option_ = $3;
} 
 ;

opt_comma:
    error opt_comma { $$ = $2; } |
 {
    $$ = new OptComma();
    $$->case_idx_ = CASE0;
} 
 | ',' {
    $$ = new OptComma();
    $$->case_idx_ = CASE1;
} 
 ;

create_table_option:
    error create_table_option { $$ = $2; } |
ENGINE opt_equal ident_or_text {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->ident_or_text_ = $3;
} 
 | SECONDARY_ENGINE opt_equal NULL {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE1;
    $$->opt_equal_ = $2;
} 
 | SECONDARY_ENGINE opt_equal ident_or_text {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE2;
    $$->opt_equal_ = $2;
    $$->ident_or_text_ = $3;
} 
 | MAX_ROWS opt_equal ulonglong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE3;
    $$->opt_equal_ = $2;
    $$->ulonglong_num_ = $3;
} 
 | MIN_ROWS opt_equal ulonglong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE4;
    $$->opt_equal_ = $2;
    $$->ulonglong_num_ = $3;
} 
 | AVG_ROW_LENGTH opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE5;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | PASSWORD opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE6;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 | COMMENT opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE7;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 | COMPRESSION opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE8;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 | ENCRYPTION opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE9;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 | AUTO_INC opt_equal ulonglong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE10;
    $$->opt_equal_ = $2;
    $$->ulonglong_num_ = $3;
} 
 | PACK_KEYS opt_equal ternary_option {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE11;
    $$->opt_equal_ = $2;
    $$->ternary_option_ = $3;
} 
 | STATS_AUTO_RECALC opt_equal ternary_option {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE12;
    $$->opt_equal_ = $2;
    $$->ternary_option_ = $3;
} 
 | STATS_PERSISTENT opt_equal ternary_option {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE13;
    $$->opt_equal_ = $2;
    $$->ternary_option_ = $3;
} 
 | STATS_SAMPLE_PAGES opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE14;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | STATS_SAMPLE_PAGES opt_equal DEFAULT {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE15;
    $$->opt_equal_ = $2;
} 
 | CHECKSUM opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE16;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | TABLE_CHECKSUM opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE17;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | DELAY_KEY_WRITE opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE18;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | ROW_FORMAT opt_equal row_types {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE19;
    $$->opt_equal_ = $2;
    $$->row_types_ = $3;
} 
 | UNION opt_equal  '('  opt_table_list  ')' {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE20;
    $$->opt_equal_ = $2;
    $$->opt_table_list_ = $4;
} 
 | default_charset {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE21;
    $$->default_charset_ = $1;
} 
 | default_collation {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE22;
    $$->default_collation_ = $1;
} 
 | INSERT_METHOD opt_equal merge_insert_types {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE23;
    $$->opt_equal_ = $2;
    $$->merge_insert_types_ = $3;
} 
 | DATA DIRECTORY opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE24;
    $$->opt_equal_ = $3;
    $$->text_string_sys_ = $4;
} 
 | INDEX DIRECTORY opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE25;
    $$->opt_equal_ = $3;
    $$->text_string_sys_ = $4;
} 
 | TABLESPACE opt_equal ident {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE26;
    $$->opt_equal_ = $2;
    $$->ident_ = $3;
} 
 | STORAGE DISK {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE27;
} 
 | STORAGE MEMORY {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE28;
} 
 | CONNECTION opt_equal text_string_sys {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE29;
    $$->opt_equal_ = $2;
    $$->text_string_sys_ = $3;
} 
 | KEY_BLOCK_SIZE opt_equal ulong_num {
    $$ = new CreateTableOption();
    $$->case_idx_ = CASE30;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 ;

ternary_option:
    error ternary_option { $$ = $2; } |
ulong_num {
    $$ = new TernaryOption();
    $$->case_idx_ = CASE0;
    $$->ulong_num_ = $1;
} 
 | DEFAULT {
    $$ = new TernaryOption();
    $$->case_idx_ = CASE1;
} 
 ;

default_charset:
    error default_charset { $$ = $2; } |
opt_default character_set opt_equal charset_name {
    $$ = new DefaultCharset();
    $$->case_idx_ = CASE0;
    $$->opt_default_ = $1;
    $$->character_set_ = $2;
    $$->opt_equal_ = $3;
    $$->charset_name_ = $4;
} 
 ;

default_collation:
    error default_collation { $$ = $2; } |
opt_default COLLATE opt_equal collation_name {
    $$ = new DefaultCollation();
    $$->case_idx_ = CASE0;
    $$->opt_default_ = $1;
    $$->opt_equal_ = $3;
    $$->collation_name_ = $4;
} 
 ;

default_encryption:
    error default_encryption { $$ = $2; } |
opt_default ENCRYPTION opt_equal text_string_sys {
    $$ = new DefaultEncryption();
    $$->case_idx_ = CASE0;
    $$->opt_default_ = $1;
    $$->opt_equal_ = $3;
    $$->text_string_sys_ = $4;
} 
 ;

row_types:
    error row_types { $$ = $2; } |
DEFAULT {
    $$ = new RowTypes();
    $$->case_idx_ = CASE0;
} 
 | FIXED {
    $$ = new RowTypes();
    $$->case_idx_ = CASE1;
} 
 | DYNAMIC {
    $$ = new RowTypes();
    $$->case_idx_ = CASE2;
} 
 | COMPRESSED {
    $$ = new RowTypes();
    $$->case_idx_ = CASE3;
} 
 | REDUNDANT {
    $$ = new RowTypes();
    $$->case_idx_ = CASE4;
} 
 | COMPACT {
    $$ = new RowTypes();
    $$->case_idx_ = CASE5;
} 
 ;

merge_insert_types:
    error merge_insert_types { $$ = $2; } |
NO {
    $$ = new MergeInsertTypes();
    $$->case_idx_ = CASE0;
} 
 | FIRST {
    $$ = new MergeInsertTypes();
    $$->case_idx_ = CASE1;
} 
 | LAST {
    $$ = new MergeInsertTypes();
    $$->case_idx_ = CASE2;
} 
 ;

udf_type:
    error udf_type { $$ = $2; } |
STRING {
    $$ = new UdfType();
    $$->case_idx_ = CASE0;
} 
 | REAL {
    $$ = new UdfType();
    $$->case_idx_ = CASE1;
} 
 | DECIMAL {
    $$ = new UdfType();
    $$->case_idx_ = CASE2;
} 
 | INT {
    $$ = new UdfType();
    $$->case_idx_ = CASE3;
} 
 ;

table_element_list:
    error table_element_list { $$ = $2; } |
table_element {
    $$ = new TableElementList();
    $$->case_idx_ = CASE0;
    $$->table_element_ = $1;
} 
 | table_element_list  ','  table_element {
    $$ = new TableElementList();
    $$->case_idx_ = CASE1;
    $$->table_element_list_ = $1;
    $$->table_element_ = $3;
} 
 ;

table_element:
    error table_element { $$ = $2; } |
column_def {
    $$ = new TableElement();
    $$->case_idx_ = CASE0;
    $$->column_def_ = $1;
} 
 | table_constraint_def {
    $$ = new TableElement();
    $$->case_idx_ = CASE1;
    $$->table_constraint_def_ = $1;
} 
 ;

column_def:
    error column_def { $$ = $2; } |
ident field_def opt_references {
    $$ = new ColumnDef();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->field_def_ = $2;
    $$->opt_references_ = $3;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }


} 
 ;

opt_references:
    error opt_references { $$ = $2; } |
 {
    $$ = new OptReferences();
    $$->case_idx_ = CASE0;
} 
 | references {
    $$ = new OptReferences();
    $$->case_idx_ = CASE1;
    $$->references_ = $1;
} 
 ;

table_constraint_def:
    error table_constraint_def { $$ = $2; } |
key_or_index opt_index_name_and_type  '('  key_list_with_expression  ')'  opt_index_options {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE0;
    $$->key_or_index_ = $1;
    $$->opt_index_name_and_type_ = $2;
    $$->key_list_with_expression_ = $4;
    $$->opt_index_options_ = $6;
} 
 | FULLTEXT opt_key_or_index opt_ident  '('  key_list_with_expression  ')'  opt_fulltext_index_options {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE1;
    $$->opt_key_or_index_ = $2;
    $$->opt_ident_ = $3;
    $$->key_list_with_expression_ = $5;
    $$->opt_fulltext_index_options_ = $7;
} 
 | SPATIAL opt_key_or_index opt_ident  '('  key_list_with_expression  ')'  opt_spatial_index_options {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE2;
    $$->opt_key_or_index_ = $2;
    $$->opt_ident_ = $3;
    $$->key_list_with_expression_ = $5;
    $$->opt_spatial_index_options_ = $7;
} 
 | opt_constraint_name constraint_key_type opt_index_name_and_type  '('  key_list_with_expression  ')'  opt_index_options {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE3;
    $$->opt_constraint_name_ = $1;
    $$->constraint_key_type_ = $2;
    $$->opt_index_name_and_type_ = $3;
    $$->key_list_with_expression_ = $5;
    $$->opt_index_options_ = $7;
} 
 | opt_constraint_name FOREIGN KEY opt_ident  '('  key_list  ')'  references {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE4;
    $$->opt_constraint_name_ = $1;
    $$->opt_ident_ = $4;
    $$->key_list_ = $6;
    $$->references_ = $8;
} 
 | opt_constraint_name check_constraint opt_constraint_enforcement {
    $$ = new TableConstraintDef();
    $$->case_idx_ = CASE5;
    $$->opt_constraint_name_ = $1;
    $$->check_constraint_ = $2;
    $$->opt_constraint_enforcement_ = $3;
} 
 ;

check_constraint:
    error check_constraint { $$ = $2; } |
CHECK  '('  expr  ')' {
    $$ = new CheckConstraint();
    $$->case_idx_ = CASE0;
    $$->expr_ = $3;
} 
 ;

opt_constraint_name:
    error opt_constraint_name { $$ = $2; } |
 {
    $$ = new OptConstraintName();
    $$->case_idx_ = CASE0;
} 
 | CONSTRAINT opt_ident {
    $$ = new OptConstraintName();
    $$->case_idx_ = CASE1;
    $$->opt_ident_ = $2;
} 
 ;

opt_not:
    error opt_not { $$ = $2; } |
 {
    $$ = new OptNot();
    $$->case_idx_ = CASE0;
} 
 | NOT {
    $$ = new OptNot();
    $$->case_idx_ = CASE1;
} 
 ;

opt_constraint_enforcement:
    error opt_constraint_enforcement { $$ = $2; } |
 {
    $$ = new OptConstraintEnforcement();
    $$->case_idx_ = CASE0;
} 
 | constraint_enforcement {
    $$ = new OptConstraintEnforcement();
    $$->case_idx_ = CASE1;
    $$->constraint_enforcement_ = $1;
} 
 ;

constraint_enforcement:
    error constraint_enforcement { $$ = $2; } |
opt_not ENFORCED {
    $$ = new ConstraintEnforcement();
    $$->case_idx_ = CASE0;
    $$->opt_not_ = $1;
} 
 ;

field_def:
    error field_def { $$ = $2; } |
type opt_column_attribute_list {
    $$ = new FieldDef();
    $$->case_idx_ = CASE0;
    $$->type_ = $1;
    $$->opt_column_attribute_list_ = $2;
} 
 | type opt_collate opt_generated_always AS  '('  expr  ')'  opt_stored_attribute opt_column_attribute_list {
    $$ = new FieldDef();
    $$->case_idx_ = CASE1;
    $$->type_ = $1;
    $$->opt_collate_ = $2;
    $$->opt_generated_always_ = $3;
    $$->expr_ = $6;
    $$->opt_stored_attribute_ = $8;
    $$->opt_column_attribute_list_ = $9;
} 
 ;

opt_generated_always:
    error opt_generated_always { $$ = $2; } |
 {
    $$ = new OptGeneratedAlways();
    $$->case_idx_ = CASE0;
} 
 | GENERATED ALWAYS {
    $$ = new OptGeneratedAlways();
    $$->case_idx_ = CASE1;
} 
 ;

opt_stored_attribute:
    error opt_stored_attribute { $$ = $2; } |
 {
    $$ = new OptStoredAttribute();
    $$->case_idx_ = CASE0;
} 
 | VIRTUAL {
    $$ = new OptStoredAttribute();
    $$->case_idx_ = CASE1;
} 
 | STORED {
    $$ = new OptStoredAttribute();
    $$->case_idx_ = CASE2;
} 
 ;

type:
    error type { $$ = $2; } |
int_type opt_field_length field_options {
    $$ = new Type();
    $$->case_idx_ = CASE0;
    $$->int_type_ = $1;
    $$->opt_field_length_ = $2;
    $$->field_options_ = $3;
} 
 | real_type opt_precision field_options {
    $$ = new Type();
    $$->case_idx_ = CASE1;
    $$->real_type_ = $1;
    $$->opt_precision_ = $2;
    $$->field_options_ = $3;
} 
 | numeric_type float_options field_options {
    $$ = new Type();
    $$->case_idx_ = CASE2;
    $$->numeric_type_ = $1;
    $$->float_options_ = $2;
    $$->field_options_ = $3;
} 
 | BIT {
    $$ = new Type();
    $$->case_idx_ = CASE3;
} 
 | BIT field_length {
    $$ = new Type();
    $$->case_idx_ = CASE4;
    $$->field_length_ = $2;
} 
 | BOOL {
    $$ = new Type();
    $$->case_idx_ = CASE5;
} 
 | BOOLEAN {
    $$ = new Type();
    $$->case_idx_ = CASE6;
} 
 | CHAR field_length opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE7;
    $$->field_length_ = $2;
    $$->opt_charset_with_opt_binary_ = $3;
} 
 | CHAR opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE8;
    $$->opt_charset_with_opt_binary_ = $2;
} 
 | nchar field_length opt_bin_mod {
    $$ = new Type();
    $$->case_idx_ = CASE9;
    $$->nchar_ = $1;
    $$->field_length_ = $2;
    $$->opt_bin_mod_ = $3;
} 
 | nchar opt_bin_mod {
    $$ = new Type();
    $$->case_idx_ = CASE10;
    $$->nchar_ = $1;
    $$->opt_bin_mod_ = $2;
} 
 | BINARY field_length {
    $$ = new Type();
    $$->case_idx_ = CASE11;
    $$->field_length_ = $2;
} 
 | BINARY {
    $$ = new Type();
    $$->case_idx_ = CASE12;
} 
 | varchar field_length opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE13;
    $$->varchar_ = $1;
    $$->field_length_ = $2;
    $$->opt_charset_with_opt_binary_ = $3;
} 
 | nvarchar field_length opt_bin_mod {
    $$ = new Type();
    $$->case_idx_ = CASE14;
    $$->nvarchar_ = $1;
    $$->field_length_ = $2;
    $$->opt_bin_mod_ = $3;
} 
 | VARBINARY field_length {
    $$ = new Type();
    $$->case_idx_ = CASE15;
    $$->field_length_ = $2;
} 
 | YEAR opt_field_length field_options {
    $$ = new Type();
    $$->case_idx_ = CASE16;
    $$->opt_field_length_ = $2;
    $$->field_options_ = $3;
} 
 | DATE {
    $$ = new Type();
    $$->case_idx_ = CASE17;
} 
 | TIME type_datetime_precision {
    $$ = new Type();
    $$->case_idx_ = CASE18;
    $$->type_datetime_precision_ = $2;
} 
 | TIMESTAMP type_datetime_precision {
    $$ = new Type();
    $$->case_idx_ = CASE19;
    $$->type_datetime_precision_ = $2;
} 
 | DATETIME type_datetime_precision {
    $$ = new Type();
    $$->case_idx_ = CASE20;
    $$->type_datetime_precision_ = $2;
} 
 | TINYBLOB {
    $$ = new Type();
    $$->case_idx_ = CASE21;
} 
 | BLOB opt_field_length {
    $$ = new Type();
    $$->case_idx_ = CASE22;
    $$->opt_field_length_ = $2;
} 
 | spatial_type {
    $$ = new Type();
    $$->case_idx_ = CASE23;
    $$->spatial_type_ = $1;
} 
 | MEDIUMBLOB {
    $$ = new Type();
    $$->case_idx_ = CASE24;
} 
 | LONGBLOB {
    $$ = new Type();
    $$->case_idx_ = CASE25;
} 
 | LONG VARBINARY {
    $$ = new Type();
    $$->case_idx_ = CASE26;
} 
 | LONG varchar opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE27;
    $$->varchar_ = $2;
    $$->opt_charset_with_opt_binary_ = $3;
} 
 | TINYTEXT_SYN opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE28;
    $$->opt_charset_with_opt_binary_ = $2;
} 
 | TEXT opt_field_length opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE29;
    $$->opt_field_length_ = $2;
    $$->opt_charset_with_opt_binary_ = $3;
} 
 | MEDIUMTEXT opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE30;
    $$->opt_charset_with_opt_binary_ = $2;
} 
 | LONGTEXT opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE31;
    $$->opt_charset_with_opt_binary_ = $2;
} 
 | ENUM  '('  string_list  ')'  opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE32;
    $$->string_list_ = $3;
    $$->opt_charset_with_opt_binary_ = $5;
} 
 | SET  '('  string_list  ')'  opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE33;
    $$->string_list_ = $3;
    $$->opt_charset_with_opt_binary_ = $5;
} 
 | LONG opt_charset_with_opt_binary {
    $$ = new Type();
    $$->case_idx_ = CASE34;
    $$->opt_charset_with_opt_binary_ = $2;
} 
 | SERIAL {
    $$ = new Type();
    $$->case_idx_ = CASE35;
} 
 | JSON {
    $$ = new Type();
    $$->case_idx_ = CASE36;
} 
 ;

spatial_type:
    error spatial_type { $$ = $2; } |
GEOMETRY {
    $$ = new SpatialType();
    $$->case_idx_ = CASE0;
} 
 | GEOMETRYCOLLECTION {
    $$ = new SpatialType();
    $$->case_idx_ = CASE1;
} 
 | POINT {
    $$ = new SpatialType();
    $$->case_idx_ = CASE2;
} 
 | MULTIPOINT {
    $$ = new SpatialType();
    $$->case_idx_ = CASE3;
} 
 | LINESTRING {
    $$ = new SpatialType();
    $$->case_idx_ = CASE4;
} 
 | MULTILINESTRING {
    $$ = new SpatialType();
    $$->case_idx_ = CASE5;
} 
 | POLYGON {
    $$ = new SpatialType();
    $$->case_idx_ = CASE6;
} 
 | MULTIPOLYGON {
    $$ = new SpatialType();
    $$->case_idx_ = CASE7;
} 
 ;

nchar:
    error nchar { $$ = $2; } |
NCHAR {
    $$ = new Nchar();
    $$->case_idx_ = CASE0;
} 
 | NATIONAL CHAR {
    $$ = new Nchar();
    $$->case_idx_ = CASE1;
} 
 ;

varchar:
    error varchar { $$ = $2; } |
CHAR VARYING {
    $$ = new Varchar();
    $$->case_idx_ = CASE0;
} 
 | VARCHAR {
    $$ = new Varchar();
    $$->case_idx_ = CASE1;
} 
 ;

nvarchar:
    error nvarchar { $$ = $2; } |
NATIONAL VARCHAR {
    $$ = new Nvarchar();
    $$->case_idx_ = CASE0;
} 
 | NVARCHAR {
    $$ = new Nvarchar();
    $$->case_idx_ = CASE1;
} 
 | NCHAR VARCHAR {
    $$ = new Nvarchar();
    $$->case_idx_ = CASE2;
} 
 | NATIONAL CHAR VARYING {
    $$ = new Nvarchar();
    $$->case_idx_ = CASE3;
} 
 | NCHAR VARYING {
    $$ = new Nvarchar();
    $$->case_idx_ = CASE4;
} 
 ;

int_type:
    error int_type { $$ = $2; } |
INT {
    $$ = new IntType();
    $$->case_idx_ = CASE0;
} 
 | TINYINT {
    $$ = new IntType();
    $$->case_idx_ = CASE1;
} 
 | SMALLINT {
    $$ = new IntType();
    $$->case_idx_ = CASE2;
} 
 | MEDIUMINT {
    $$ = new IntType();
    $$->case_idx_ = CASE3;
} 
 | BIGINT {
    $$ = new IntType();
    $$->case_idx_ = CASE4;
} 
 ;

real_type:
    error real_type { $$ = $2; } |
REAL {
    $$ = new RealType();
    $$->case_idx_ = CASE0;
} 
 | DOUBLE opt_precision_x {
    $$ = new RealType();
    $$->case_idx_ = CASE1;
    $$->opt_precision_x_ = $2;
} 
 ;

opt_precision_x:
    error opt_precision_x { $$ = $2; } |
 {
    $$ = new OptPrecisionX();
    $$->case_idx_ = CASE0;
} 
 | PRECISION {
    $$ = new OptPrecisionX();
    $$->case_idx_ = CASE1;
} 
 ;

numeric_type:
    error numeric_type { $$ = $2; } |
FLOAT {
    $$ = new NumericType();
    $$->case_idx_ = CASE0;
} 
 | DECIMAL {
    $$ = new NumericType();
    $$->case_idx_ = CASE1;
} 
 | NUMERIC {
    $$ = new NumericType();
    $$->case_idx_ = CASE2;
} 
 | FIXED {
    $$ = new NumericType();
    $$->case_idx_ = CASE3;
} 
 ;

standard_float_options:
    error standard_float_options { $$ = $2; } |
 {
    $$ = new StandardFloatOptions();
    $$->case_idx_ = CASE0;
} 
 | field_length {
    $$ = new StandardFloatOptions();
    $$->case_idx_ = CASE1;
    $$->field_length_ = $1;
} 
 ;

float_options:
    error float_options { $$ = $2; } |
 {
    $$ = new FloatOptions();
    $$->case_idx_ = CASE0;
} 
 | field_length {
    $$ = new FloatOptions();
    $$->case_idx_ = CASE1;
    $$->field_length_ = $1;
} 
 | precision {
    $$ = new FloatOptions();
    $$->case_idx_ = CASE2;
    $$->precision_ = $1;
} 
 ;

precision:
    error precision { $$ = $2; } |
'('  intnum  ','  intnum  ')' {
    $$ = new Precision();
    $$->case_idx_ = CASE0;
    $$->intnum_1_ = $2;
    $$->intnum_2_ = $4;
} 
 ;

type_datetime_precision:
    error type_datetime_precision { $$ = $2; } |
 {
    $$ = new TypeDatetimePrecision();
    $$->case_idx_ = CASE0;
} 
 | '('  intnum  ')' {
    $$ = new TypeDatetimePrecision();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $2;
} 
 ;

func_datetime_precision:
    error func_datetime_precision { $$ = $2; } |
 {
    $$ = new FuncDatetimePrecision();
    $$->case_idx_ = CASE0;
} 
 | '('   ')' {
    $$ = new FuncDatetimePrecision();
    $$->case_idx_ = CASE1;
} 
 | '('  intnum  ')' {
    $$ = new FuncDatetimePrecision();
    $$->case_idx_ = CASE2;
    $$->intnum_ = $2;
} 
 ;

field_options:
    error field_options { $$ = $2; } |
 {
    $$ = new FieldOptions();
    $$->case_idx_ = CASE0;
} 
 | field_opt_list {
    $$ = new FieldOptions();
    $$->case_idx_ = CASE1;
    $$->field_opt_list_ = $1;
} 
 ;

field_opt_list:
    error field_opt_list { $$ = $2; } |
field_opt_list field_option {
    $$ = new FieldOptList();
    $$->case_idx_ = CASE0;
    $$->field_opt_list_ = $1;
    $$->field_option_ = $2;
} 
 | field_option {
    $$ = new FieldOptList();
    $$->case_idx_ = CASE1;
    $$->field_option_ = $1;
} 
 ;

field_option:
    error field_option { $$ = $2; } |
ZEROFILL {
    $$ = new FieldOption();
    $$->case_idx_ = CASE0;
} 
 ;

field_length:
    error field_length { $$ = $2; } |
'('  intnum  ')' {
    $$ = new FieldLength();
    $$->case_idx_ = CASE0;
    $$->intnum_ = $2;
} 
 | '('  decimal_val  ')' {
    $$ = new FieldLength();
    $$->case_idx_ = CASE1;
    $$->decimal_val_ = $2;
} 
 ;

opt_field_length:
    error opt_field_length { $$ = $2; } |
 {
    $$ = new OptFieldLength();
    $$->case_idx_ = CASE0;
} 
 | field_length {
    $$ = new OptFieldLength();
    $$->case_idx_ = CASE1;
    $$->field_length_ = $1;
} 
 ;

opt_precision:
    error opt_precision { $$ = $2; } |
 {
    $$ = new OptPrecision();
    $$->case_idx_ = CASE0;
} 
 | precision {
    $$ = new OptPrecision();
    $$->case_idx_ = CASE1;
    $$->precision_ = $1;
} 
 ;

opt_column_attribute_list:
    error opt_column_attribute_list { $$ = $2; } |
 {
    $$ = new OptColumnAttributeList();
    $$->case_idx_ = CASE0;
} 
 | column_attribute_list {
    $$ = new OptColumnAttributeList();
    $$->case_idx_ = CASE1;
    $$->column_attribute_list_ = $1;
} 
 ;

column_attribute_list:
    error column_attribute_list { $$ = $2; } |
column_attribute_list column_attribute {
    $$ = new ColumnAttributeList();
    $$->case_idx_ = CASE0;
    $$->column_attribute_list_ = $1;
    $$->column_attribute_ = $2;
} 
 | column_attribute {
    $$ = new ColumnAttributeList();
    $$->case_idx_ = CASE1;
    $$->column_attribute_ = $1;
} 
 ;

column_attribute:
    error column_attribute { $$ = $2; } |
NULL {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE0;
} 
 | not NULL {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE1;
    $$->not_ = $1;
} 
 | not SECONDARY {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE2;
    $$->not_ = $1;
} 
 | DEFAULT now_or_signed_literal {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE3;
    $$->now_or_signed_literal_ = $2;
} 
 | DEFAULT  '('  expr  ')' {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE4;
    $$->expr_ = $3;
} 
 | ON UPDATE now {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE5;
    $$->now_ = $3;
} 
 | AUTO_INC {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE6;
} 
 | SERIAL DEFAULT VALUE {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE7;
} 
 | opt_primary KEY {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE8;
    $$->opt_primary_ = $1;
} 
 | UNIQUE {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE9;
} 
 | UNIQUE KEY {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE10;
} 
 | COMMENT text_string_sys {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE11;
    $$->text_string_sys_ = $2;
} 
 | COLLATE collation_name {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE12;
    $$->collation_name_ = $2;
} 
 | COLUMN_FORMAT column_format {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE13;
    $$->column_format_ = $2;
} 
 | STORAGE storage_media {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE14;
    $$->storage_media_ = $2;
} 
 | SRID real_ulonglong_num {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE15;
    $$->real_ulonglong_num_ = $2;
} 
 | opt_constraint_name check_constraint {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE16;
    $$->opt_constraint_name_ = $1;
    $$->check_constraint_ = $2;
} 
 | constraint_enforcement {
    $$ = new ColumnAttribute();
    $$->case_idx_ = CASE17;
    $$->constraint_enforcement_ = $1;
} 
 ;

column_format:
    error column_format { $$ = $2; } |
DEFAULT {
    $$ = new ColumnFormat();
    $$->case_idx_ = CASE0;
} 
 | FIXED {
    $$ = new ColumnFormat();
    $$->case_idx_ = CASE1;
} 
 | DYNAMIC {
    $$ = new ColumnFormat();
    $$->case_idx_ = CASE2;
} 
 ;

storage_media:
    error storage_media { $$ = $2; } |
DEFAULT {
    $$ = new StorageMedia();
    $$->case_idx_ = CASE0;
} 
 | DISK {
    $$ = new StorageMedia();
    $$->case_idx_ = CASE1;
} 
 | MEMORY {
    $$ = new StorageMedia();
    $$->case_idx_ = CASE2;
} 
 ;

now:
    error now { $$ = $2; } |
NOW func_datetime_precision {
    $$ = new Now();
    $$->case_idx_ = CASE0;
    $$->func_datetime_precision_ = $2;
} 
 ;

now_or_signed_literal:
    error now_or_signed_literal { $$ = $2; } |
now {
    $$ = new NowOrSignedLiteral();
    $$->case_idx_ = CASE0;
    $$->now_ = $1;
} 
 | signed_literal {
    $$ = new NowOrSignedLiteral();
    $$->case_idx_ = CASE1;
    $$->signed_literal_ = $1;
} 
 ;

character_set:
    error character_set { $$ = $2; } |
CHAR SET {
    $$ = new CharacterSet();
    $$->case_idx_ = CASE0;
} 
 | CHARSET {
    $$ = new CharacterSet();
    $$->case_idx_ = CASE1;
} 
 ;

charset_name:
    error charset_name { $$ = $2; } |
ident_or_text {
    $$ = new CharsetName();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $1;
} 
 | BINARY {
    $$ = new CharsetName();
    $$->case_idx_ = CASE1;
} 
 ;

opt_load_data_charset:
    error opt_load_data_charset { $$ = $2; } |
 {
    $$ = new OptLoadDataCharset();
    $$->case_idx_ = CASE0;
} 
 | character_set charset_name {
    $$ = new OptLoadDataCharset();
    $$->case_idx_ = CASE1;
    $$->character_set_ = $1;
    $$->charset_name_ = $2;
} 
 ;

old_or_new_charset_name:
    error old_or_new_charset_name { $$ = $2; } |
ident_or_text {
    $$ = new OldOrNewCharsetName();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $1;
} 
 | BINARY {
    $$ = new OldOrNewCharsetName();
    $$->case_idx_ = CASE1;
} 
 ;

old_or_new_charset_name_or_default:
    error old_or_new_charset_name_or_default { $$ = $2; } |
old_or_new_charset_name {
    $$ = new OldOrNewCharsetNameOrDefault();
    $$->case_idx_ = CASE0;
    $$->old_or_new_charset_name_ = $1;
} 
 | DEFAULT {
    $$ = new OldOrNewCharsetNameOrDefault();
    $$->case_idx_ = CASE1;
} 
 ;

collation_name:
    error collation_name { $$ = $2; } |
ident_or_text {
    $$ = new CollationName();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $1;
} 
 | BINARY {
    $$ = new CollationName();
    $$->case_idx_ = CASE1;
} 
 ;

opt_collate:
    error opt_collate { $$ = $2; } |
 {
    $$ = new OptCollate();
    $$->case_idx_ = CASE0;
} 
 | COLLATE collation_name {
    $$ = new OptCollate();
    $$->case_idx_ = CASE1;
    $$->collation_name_ = $2;
} 
 ;

opt_default:
    error opt_default { $$ = $2; } |
 {
    $$ = new OptDefault();
    $$->case_idx_ = CASE0;
} 
 | DEFAULT {
    $$ = new OptDefault();
    $$->case_idx_ = CASE1;
} 
 ;

ascii:
    error ascii { $$ = $2; } |
ASCII {
    $$ = new Ascii();
    $$->case_idx_ = CASE0;
} 
 | BINARY ASCII {
    $$ = new Ascii();
    $$->case_idx_ = CASE1;
} 
 | ASCII BINARY {
    $$ = new Ascii();
    $$->case_idx_ = CASE2;
} 
 ;

unicode:
    error unicode { $$ = $2; } |
UNICODE {
    $$ = new Unicode();
    $$->case_idx_ = CASE0;
} 
 | UNICODE BINARY {
    $$ = new Unicode();
    $$->case_idx_ = CASE1;
} 
 | BINARY UNICODE {
    $$ = new Unicode();
    $$->case_idx_ = CASE2;
} 
 ;

opt_charset_with_opt_binary:
    error opt_charset_with_opt_binary { $$ = $2; } |
 {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE0;
} 
 | ascii {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE1;
    $$->ascii_ = $1;
} 
 | unicode {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE2;
    $$->unicode_ = $1;
} 
 | BYTE {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE3;
} 
 | character_set charset_name opt_bin_mod {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE4;
    $$->character_set_ = $1;
    $$->charset_name_ = $2;
    $$->opt_bin_mod_ = $3;
} 
 | BINARY {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE5;
} 
 | BINARY character_set charset_name {
    $$ = new OptCharsetWithOptBinary();
    $$->case_idx_ = CASE6;
    $$->character_set_ = $2;
    $$->charset_name_ = $3;
} 
 ;

opt_bin_mod:
    error opt_bin_mod { $$ = $2; } |
 {
    $$ = new OptBinMod();
    $$->case_idx_ = CASE0;
} 
 | BINARY {
    $$ = new OptBinMod();
    $$->case_idx_ = CASE1;
} 
 ;

ws_num_codepoints:
    error ws_num_codepoints { $$ = $2; } |
'('  real_ulong_num   ')' {
    $$ = new WsNumCodepoints();
    $$->case_idx_ = CASE0;
    $$->real_ulong_num_ = $2;
} 
 ;

opt_primary:
    error opt_primary { $$ = $2; } |
 {
    $$ = new OptPrimary();
    $$->case_idx_ = CASE0;
} 
 | PRIMARY {
    $$ = new OptPrimary();
    $$->case_idx_ = CASE1;
} 
 ;

references:
    error references { $$ = $2; } |
REFERENCES table_ident opt_ref_list opt_match_clause opt_on_update_delete {
    $$ = new References();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $2;
    $$->opt_ref_list_ = $3;
    $$->opt_match_clause_ = $4;
    $$->opt_on_update_delete_ = $5;
} 
 ;

opt_ref_list:
    error opt_ref_list { $$ = $2; } |
 {
    $$ = new OptRefList();
    $$->case_idx_ = CASE0;
} 
 | '('  reference_list  ')' {
    $$ = new OptRefList();
    $$->case_idx_ = CASE1;
    $$->reference_list_ = $2;
} 
 ;

reference_list:
    error reference_list { $$ = $2; } |
reference_list  ','  ident {
    $$ = new ReferenceList();
    $$->case_idx_ = CASE0;
    $$->reference_list_ = $1;
    $$->ident_ = $3;
} 
 | ident {
    $$ = new ReferenceList();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 ;

opt_match_clause:
    error opt_match_clause { $$ = $2; } |
 {
    $$ = new OptMatchClause();
    $$->case_idx_ = CASE0;
} 
 | MATCH FULL {
    $$ = new OptMatchClause();
    $$->case_idx_ = CASE1;
} 
 | MATCH PARTIAL {
    $$ = new OptMatchClause();
    $$->case_idx_ = CASE2;
} 
 | MATCH SIMPLE {
    $$ = new OptMatchClause();
    $$->case_idx_ = CASE3;
} 
 ;

opt_on_update_delete:
    error opt_on_update_delete { $$ = $2; } |
 {
    $$ = new OptOnUpdateDelete();
    $$->case_idx_ = CASE0;
} 
 | ON UPDATE delete_option {
    $$ = new OptOnUpdateDelete();
    $$->case_idx_ = CASE1;
    $$->delete_option_1_ = $3;
} 
 | ON DELETE delete_option {
    $$ = new OptOnUpdateDelete();
    $$->case_idx_ = CASE2;
    $$->delete_option_1_ = $3;
} 
 | ON UPDATE delete_option ON DELETE delete_option {
    $$ = new OptOnUpdateDelete();
    $$->case_idx_ = CASE3;
    $$->delete_option_1_ = $3;
    $$->delete_option_2_ = $6;
} 
 | ON DELETE delete_option ON UPDATE delete_option {
    $$ = new OptOnUpdateDelete();
    $$->case_idx_ = CASE4;
    $$->delete_option_1_ = $3;
    $$->delete_option_2_ = $6;
} 
 ;

delete_option:
    error delete_option { $$ = $2; } |
RESTRICT {
    $$ = new DeleteOption();
    $$->case_idx_ = CASE0;
} 
 | CASCADE {
    $$ = new DeleteOption();
    $$->case_idx_ = CASE1;
} 
 | SET NULL {
    $$ = new DeleteOption();
    $$->case_idx_ = CASE2;
} 
 | NO ACTION {
    $$ = new DeleteOption();
    $$->case_idx_ = CASE3;
} 
 | SET DEFAULT {
    $$ = new DeleteOption();
    $$->case_idx_ = CASE4;
} 
 ;

constraint_key_type:
    error constraint_key_type { $$ = $2; } |
PRIMARY KEY {
    $$ = new ConstraintKeyType();
    $$->case_idx_ = CASE0;
} 
 | UNIQUE opt_key_or_index {
    $$ = new ConstraintKeyType();
    $$->case_idx_ = CASE1;
    $$->opt_key_or_index_ = $2;
} 
 ;

key_or_index:
    error key_or_index { $$ = $2; } |
KEY {
    $$ = new KeyOrIndex();
    $$->case_idx_ = CASE0;
} 
 | INDEX {
    $$ = new KeyOrIndex();
    $$->case_idx_ = CASE1;
} 
 ;

opt_key_or_index:
    error opt_key_or_index { $$ = $2; } |
 {
    $$ = new OptKeyOrIndex();
    $$->case_idx_ = CASE0;
} 
 | key_or_index {
    $$ = new OptKeyOrIndex();
    $$->case_idx_ = CASE1;
    $$->key_or_index_ = $1;
} 
 ;

keys_or_index:
    error keys_or_index { $$ = $2; } |
KEYS {
    $$ = new KeysOrIndex();
    $$->case_idx_ = CASE0;
} 
 | INDEX {
    $$ = new KeysOrIndex();
    $$->case_idx_ = CASE1;
} 
 | INDEXES {
    $$ = new KeysOrIndex();
    $$->case_idx_ = CASE2;
} 
 ;

opt_unique:
    error opt_unique { $$ = $2; } |
 {
    $$ = new OptUnique();
    $$->case_idx_ = CASE0;
} 
 | UNIQUE {
    $$ = new OptUnique();
    $$->case_idx_ = CASE1;
} 
 ;

opt_fulltext_index_options:
    error opt_fulltext_index_options { $$ = $2; } |
 {
    $$ = new OptFulltextIndexOptions();
    $$->case_idx_ = CASE0;
} 
 | fulltext_index_options {
    $$ = new OptFulltextIndexOptions();
    $$->case_idx_ = CASE1;
    $$->fulltext_index_options_ = $1;
} 
 ;

fulltext_index_options:
    error fulltext_index_options { $$ = $2; } |
fulltext_index_option {
    $$ = new FulltextIndexOptions();
    $$->case_idx_ = CASE0;
    $$->fulltext_index_option_ = $1;
} 
 | fulltext_index_options fulltext_index_option {
    $$ = new FulltextIndexOptions();
    $$->case_idx_ = CASE1;
    $$->fulltext_index_options_ = $1;
    $$->fulltext_index_option_ = $2;
} 
 ;

fulltext_index_option:
    error fulltext_index_option { $$ = $2; } |
common_index_option {
    $$ = new FulltextIndexOption();
    $$->case_idx_ = CASE0;
    $$->common_index_option_ = $1;
} 
 | WITH PARSER ident_sys {
    $$ = new FulltextIndexOption();
    $$->case_idx_ = CASE1;
    $$->ident_sys_ = $3;
} 
 ;

opt_spatial_index_options:
    error opt_spatial_index_options { $$ = $2; } |
 {
    $$ = new OptSpatialIndexOptions();
    $$->case_idx_ = CASE0;
} 
 | spatial_index_options {
    $$ = new OptSpatialIndexOptions();
    $$->case_idx_ = CASE1;
    $$->spatial_index_options_ = $1;
} 
 ;

spatial_index_options:
    error spatial_index_options { $$ = $2; } |
spatial_index_option {
    $$ = new SpatialIndexOptions();
    $$->case_idx_ = CASE0;
    $$->spatial_index_option_ = $1;
} 
 | spatial_index_options spatial_index_option {
    $$ = new SpatialIndexOptions();
    $$->case_idx_ = CASE1;
    $$->spatial_index_options_ = $1;
    $$->spatial_index_option_ = $2;
} 
 ;

spatial_index_option:
    error spatial_index_option { $$ = $2; } |
common_index_option {
    $$ = new SpatialIndexOption();
    $$->case_idx_ = CASE0;
    $$->common_index_option_ = $1;
} 
 ;

opt_index_options:
    error opt_index_options { $$ = $2; } |
 {
    $$ = new OptIndexOptions();
    $$->case_idx_ = CASE0;
} 
 | index_options {
    $$ = new OptIndexOptions();
    $$->case_idx_ = CASE1;
    $$->index_options_ = $1;
} 
 ;

index_options:
    error index_options { $$ = $2; } |
index_option {
    $$ = new IndexOptions();
    $$->case_idx_ = CASE0;
    $$->index_option_ = $1;
} 
 | index_options index_option {
    $$ = new IndexOptions();
    $$->case_idx_ = CASE1;
    $$->index_options_ = $1;
    $$->index_option_ = $2;
} 
 ;

index_option:
    error index_option { $$ = $2; } |
common_index_option {
    $$ = new IndexOption();
    $$->case_idx_ = CASE0;
    $$->common_index_option_ = $1;
} 
 | index_type_clause {
    $$ = new IndexOption();
    $$->case_idx_ = CASE1;
    $$->index_type_clause_ = $1;
} 
 ;

common_index_option:
    error common_index_option { $$ = $2; } |
KEY_BLOCK_SIZE opt_equal ulong_num {
    $$ = new CommonIndexOption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->ulong_num_ = $3;
} 
 | COMMENT text_string_sys {
    $$ = new CommonIndexOption();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $2;
} 
 | visibility {
    $$ = new CommonIndexOption();
    $$->case_idx_ = CASE2;
    $$->visibility_ = $1;
} 
 ;

opt_index_name_and_type:
    error opt_index_name_and_type { $$ = $2; } |
opt_ident {
    $$ = new OptIndexNameAndType();
    $$->case_idx_ = CASE0;
    $$->opt_ident_ = $1;
} 
 | opt_ident USING index_type {
    $$ = new OptIndexNameAndType();
    $$->case_idx_ = CASE1;
    $$->opt_ident_ = $1;
    $$->index_type_ = $3;
} 
 | ident TYPE index_type {
    $$ = new OptIndexNameAndType();
    $$->case_idx_ = CASE2;
    $$->ident_ = $1;
    $$->index_type_ = $3;
} 
 ;

opt_index_type_clause:
    error opt_index_type_clause { $$ = $2; } |
 {
    $$ = new OptIndexTypeClause();
    $$->case_idx_ = CASE0;
} 
 | index_type_clause {
    $$ = new OptIndexTypeClause();
    $$->case_idx_ = CASE1;
    $$->index_type_clause_ = $1;
} 
 ;

index_type_clause:
    error index_type_clause { $$ = $2; } |
USING index_type {
    $$ = new IndexTypeClause();
    $$->case_idx_ = CASE0;
    $$->index_type_ = $2;
} 
 | TYPE index_type {
    $$ = new IndexTypeClause();
    $$->case_idx_ = CASE1;
    $$->index_type_ = $2;
} 
 ;

visibility:
    error visibility { $$ = $2; } |
VISIBLE {
    $$ = new Visibility();
    $$->case_idx_ = CASE0;
} 
 | INVISIBLE {
    $$ = new Visibility();
    $$->case_idx_ = CASE1;
} 
 ;

index_type:
    error index_type { $$ = $2; } |
BTREE {
    $$ = new IndexType();
    $$->case_idx_ = CASE0;
} 
 | RTREE {
    $$ = new IndexType();
    $$->case_idx_ = CASE1;
} 
 | HASH {
    $$ = new IndexType();
    $$->case_idx_ = CASE2;
} 
 ;

key_list:
    error key_list { $$ = $2; } |
key_list  ','  key_part {
    $$ = new KeyList();
    $$->case_idx_ = CASE0;
    $$->key_list_ = $1;
    $$->key_part_ = $3;
} 
 | key_part {
    $$ = new KeyList();
    $$->case_idx_ = CASE1;
    $$->key_part_ = $1;
} 
 ;

key_part:
    error key_part { $$ = $2; } |
ident opt_ordering_direction {
    $$ = new KeyPart();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->opt_ordering_direction_ = $2;
} 
 | ident  '('  intnum  ')'  opt_ordering_direction {
    $$ = new KeyPart();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
    $$->intnum_ = $3;
    $$->opt_ordering_direction_ = $5;
} 
 ;

key_list_with_expression:
    error key_list_with_expression { $$ = $2; } |
key_list_with_expression  ','  key_part_with_expression {
    $$ = new KeyListWithExpression();
    $$->case_idx_ = CASE0;
    $$->key_list_with_expression_ = $1;
    $$->key_part_with_expression_ = $3;
} 
 | key_part_with_expression {
    $$ = new KeyListWithExpression();
    $$->case_idx_ = CASE1;
    $$->key_part_with_expression_ = $1;
} 
 ;

key_part_with_expression:
    error key_part_with_expression { $$ = $2; } |
key_part {
    $$ = new KeyPartWithExpression();
    $$->case_idx_ = CASE0;
    $$->key_part_ = $1;
} 
 | '('  expr  ')'  opt_ordering_direction {
    $$ = new KeyPartWithExpression();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
    $$->opt_ordering_direction_ = $4;
} 
 ;

opt_ident:
    error opt_ident { $$ = $2; } |
 {
    $$ = new OptIdent();
    $$->case_idx_ = CASE0;
} 
 | ident {
    $$ = new OptIdent();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 ;

opt_component:
    error opt_component { $$ = $2; } |
 {
    $$ = new OptComponent();
    $$->case_idx_ = CASE0;
} 
 | '.'  ident {
    $$ = new OptComponent();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;
} 
 ;

string_list:
    error string_list { $$ = $2; } |
text_string {
    $$ = new StringList();
    $$->case_idx_ = CASE0;
    $$->text_string_ = $1;
} 
 | string_list  ','  text_string {
    $$ = new StringList();
    $$->case_idx_ = CASE1;
    $$->string_list_ = $1;
    $$->text_string_ = $3;
} 
 ;

alter_table_stmt:
    error alter_table_stmt { $$ = $2; } |
ALTER TABLE table_ident opt_alter_table_actions {
    $$ = new AlterTableStmt();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $3;
    $$->opt_alter_table_actions_ = $4;
} 
 | ALTER TABLE table_ident standalone_alter_table_action {
    $$ = new AlterTableStmt();
    $$->case_idx_ = CASE1;
    $$->table_ident_ = $3;
    $$->standalone_alter_table_action_ = $4;
} 
 ;

alter_database_stmt:
    error alter_database_stmt { $$ = $2; } |
ALTER DATABASE ident_or_empty  create_database_options {
    $$ = new AlterDatabaseStmt();
    $$->case_idx_ = CASE0;
    $$->ident_or_empty_ = $3;
    $$->create_database_options_ = $4;
} 
 ;

alter_procedure_stmt:
    error alter_procedure_stmt { $$ = $2; } |
ALTER PROCEDURE sp_name  sp_a_chistics {
    $$ = new AlterProcedureStmt();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $3;
    $$->sp_a_chistics_ = $4;
} 
 ;

alter_function_stmt:
    error alter_function_stmt { $$ = $2; } |
ALTER FUNCTION sp_name  sp_a_chistics {
    $$ = new AlterFunctionStmt();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $3;
    $$->sp_a_chistics_ = $4;
} 
 ;

alter_view_stmt:
    error alter_view_stmt { $$ = $2; } |
ALTER view_algorithm definer_opt  view_tail {
    $$ = new AlterViewStmt();
    $$->case_idx_ = CASE0;
    $$->view_algorithm_ = $2;
    $$->definer_opt_ = $3;
    $$->view_tail_ = $4;
} 
 | ALTER definer_opt   view_tail {
    $$ = new AlterViewStmt();
    $$->case_idx_ = CASE1;
    $$->definer_opt_ = $2;
    $$->view_tail_ = $3;
} 
 ;

alter_event_stmt:
    error alter_event_stmt { $$ = $2; } |
ALTER definer_opt EVENT sp_name  ev_alter_on_schedule_completion opt_ev_rename_to opt_ev_status opt_ev_comment opt_ev_sql_stmt {
    $$ = new AlterEventStmt();
    $$->case_idx_ = CASE0;
    $$->definer_opt_ = $2;
    $$->sp_name_ = $4;
    $$->ev_alter_on_schedule_completion_ = $5;
    $$->opt_ev_rename_to_ = $6;
    $$->opt_ev_status_ = $7;
    $$->opt_ev_comment_ = $8;
    $$->opt_ev_sql_stmt_ = $9;
} 
 ;

alter_logfile_stmt:
    error alter_logfile_stmt { $$ = $2; } |
ALTER LOGFILE GROUP ident ADD lg_undofile opt_alter_logfile_group_options {
    $$ = new AlterLogfileStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->lg_undofile_ = $6;
    $$->opt_alter_logfile_group_options_ = $7;
} 
 ;

alter_tablespace_stmt:
    error alter_tablespace_stmt { $$ = $2; } |
ALTER TABLESPACE ident ADD ts_datafile opt_alter_tablespace_options {
    $$ = new AlterTablespaceStmt();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $3;
    $$->ts_datafile_ = $5;
    $$->opt_alter_tablespace_options_ = $6;
} 
 | ALTER TABLESPACE ident DROP ts_datafile opt_alter_tablespace_options {
    $$ = new AlterTablespaceStmt();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $3;
    $$->ts_datafile_ = $5;
    $$->opt_alter_tablespace_options_ = $6;
} 
 | ALTER TABLESPACE ident RENAME TO ident {
    $$ = new AlterTablespaceStmt();
    $$->case_idx_ = CASE2;
    $$->ident_1_ = $3;
    $$->ident_2_ = $6;
} 
 | ALTER TABLESPACE ident alter_tablespace_option_list {
    $$ = new AlterTablespaceStmt();
    $$->case_idx_ = CASE3;
    $$->ident_1_ = $3;
    $$->alter_tablespace_option_list_ = $4;
} 
 ;

alter_undo_tablespace_stmt:
    error alter_undo_tablespace_stmt { $$ = $2; } |
ALTER UNDO TABLESPACE ident SET undo_tablespace_state opt_undo_tablespace_options {
    $$ = new AlterUndoTablespaceStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->undo_tablespace_state_ = $6;
    $$->opt_undo_tablespace_options_ = $7;
} 
 ;

alter_server_stmt:
    error alter_server_stmt { $$ = $2; } |
ALTER SERVER ident_or_text OPTIONS  '('  server_options_list  ')' {
    $$ = new AlterServerStmt();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $3;
    $$->server_options_list_ = $6;
} 
 ;

alter_user_stmt:
    error alter_user_stmt { $$ = $2; } |
alter_user_command alter_user_list require_clause connect_options opt_account_lock_password_expire_options {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE0;
    $$->alter_user_command_ = $1;
    $$->alter_user_list_ = $2;
    $$->require_clause_ = $3;
    $$->connect_options_ = $4;
    $$->opt_account_lock_password_expire_options_ = $5;
} 
 | alter_user_command user_func IDENTIFIED BY RANDOM PASSWORD opt_replace_password opt_retain_current_password {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE1;
    $$->alter_user_command_ = $1;
    $$->user_func_ = $2;
    $$->opt_replace_password_ = $7;
    $$->opt_retain_current_password_ = $8;
} 
 | alter_user_command user_func IDENTIFIED BY string_value opt_replace_password opt_retain_current_password {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE2;
    $$->alter_user_command_ = $1;
    $$->user_func_ = $2;
    $$->string_value_ = $5;
    $$->opt_replace_password_ = $6;
    $$->opt_retain_current_password_ = $7;
} 
 | alter_user_command user_func DISCARD OLD PASSWORD {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE3;
    $$->alter_user_command_ = $1;
    $$->user_func_ = $2;
} 
 | alter_user_command user DEFAULT ROLE ALL {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE4;
    $$->alter_user_command_ = $1;
    $$->user_ = $2;
} 
 | alter_user_command user DEFAULT ROLE NONE {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE5;
    $$->alter_user_command_ = $1;
    $$->user_ = $2;
} 
 | alter_user_command user DEFAULT ROLE role_list {
    $$ = new AlterUserStmt();
    $$->case_idx_ = CASE6;
    $$->alter_user_command_ = $1;
    $$->user_ = $2;
    $$->role_list_ = $5;
} 
 ;

opt_replace_password:
    error opt_replace_password { $$ = $2; } |
 {
    $$ = new OptReplacePassword();
    $$->case_idx_ = CASE0;
} 
 | REPLACE text_string_password {
    $$ = new OptReplacePassword();
    $$->case_idx_ = CASE1;
    $$->text_string_password_ = $2;
} 
 ;

alter_resource_group_stmt:
    error alter_resource_group_stmt { $$ = $2; } |
ALTER RESOURCE GROUP ident opt_resource_group_vcpu_list opt_resource_group_priority opt_resource_group_enable_disable opt_force {
    $$ = new AlterResourceGroupStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->opt_resource_group_vcpu_list_ = $5;
    $$->opt_resource_group_priority_ = $6;
    $$->opt_resource_group_enable_disable_ = $7;
    $$->opt_force_ = $8;
} 
 ;

alter_user_command:
    error alter_user_command { $$ = $2; } |
ALTER USER if_exists {
    $$ = new AlterUserCommand();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
} 
 ;

opt_account_lock_password_expire_options:
    error opt_account_lock_password_expire_options { $$ = $2; } |
 {
    $$ = new OptAccountLockPasswordExpireOptions();
    $$->case_idx_ = CASE0;
} 
 | opt_account_lock_password_expire_option_list {
    $$ = new OptAccountLockPasswordExpireOptions();
    $$->case_idx_ = CASE1;
    $$->opt_account_lock_password_expire_option_list_ = $1;
} 
 ;

opt_account_lock_password_expire_option_list:
    error opt_account_lock_password_expire_option_list { $$ = $2; } |
opt_account_lock_password_expire_option {
    $$ = new OptAccountLockPasswordExpireOptionList();
    $$->case_idx_ = CASE0;
    $$->opt_account_lock_password_expire_option_ = $1;
} 
 | opt_account_lock_password_expire_option_list opt_account_lock_password_expire_option {
    $$ = new OptAccountLockPasswordExpireOptionList();
    $$->case_idx_ = CASE1;
    $$->opt_account_lock_password_expire_option_list_ = $1;
    $$->opt_account_lock_password_expire_option_ = $2;
} 
 ;

opt_account_lock_password_expire_option:
    error opt_account_lock_password_expire_option { $$ = $2; } |
ACCOUNT UNLOCK {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE0;
} 
 | ACCOUNT LOCK {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE1;
} 
 | PASSWORD EXPIRE {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE2;
} 
 | PASSWORD EXPIRE INTERVAL real_ulong_num DAY {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE3;
    $$->real_ulong_num_ = $4;
} 
 | PASSWORD EXPIRE NEVER {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE4;
} 
 | PASSWORD EXPIRE DEFAULT {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE5;
} 
 | PASSWORD HISTORY real_ulong_num {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE6;
    $$->real_ulong_num_ = $3;
} 
 | PASSWORD HISTORY DEFAULT {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE7;
} 
 | PASSWORD REUSE INTERVAL real_ulong_num DAY {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE8;
    $$->real_ulong_num_ = $4;
} 
 | PASSWORD REUSE INTERVAL DEFAULT {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE9;
} 
 | PASSWORD REQUIRE CURRENT {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE10;
} 
 | PASSWORD REQUIRE CURRENT DEFAULT {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE11;
} 
 | PASSWORD REQUIRE CURRENT OPTIONAL {
    $$ = new OptAccountLockPasswordExpireOption();
    $$->case_idx_ = CASE12;
} 
 ;

connect_options:
    error connect_options { $$ = $2; } |
 {
    $$ = new ConnectOptions();
    $$->case_idx_ = CASE0;
} 
 | WITH connect_option_list {
    $$ = new ConnectOptions();
    $$->case_idx_ = CASE1;
    $$->connect_option_list_ = $2;
} 
 ;

connect_option_list:
    error connect_option_list { $$ = $2; } |
connect_option_list connect_option {
    $$ = new ConnectOptionList();
    $$->case_idx_ = CASE0;
    $$->connect_option_list_ = $1;
    $$->connect_option_ = $2;
} 
 | connect_option {
    $$ = new ConnectOptionList();
    $$->case_idx_ = CASE1;
    $$->connect_option_ = $1;
} 
 ;

connect_option:
    error connect_option { $$ = $2; } |
MAX_QUERIES_PER_HOUR ulong_num {
    $$ = new ConnectOption();
    $$->case_idx_ = CASE0;
    $$->ulong_num_ = $2;
} 
 | MAX_UPDATES_PER_HOUR ulong_num {
    $$ = new ConnectOption();
    $$->case_idx_ = CASE1;
    $$->ulong_num_ = $2;
} 
 | MAX_CONNECTIONS_PER_HOUR ulong_num {
    $$ = new ConnectOption();
    $$->case_idx_ = CASE2;
    $$->ulong_num_ = $2;
} 
/*  | MAX_USER_CONNECTIONS ulong_num { */
/*     $$ = new ConnectOption(); */
/*     $$->case_idx_ = CASE3; */
/*     $$->ulong_num_ = $2; */
/* }  */
 ;

user_func:
    error user_func { $$ = $2; } |
USER  '('   ')' {
    $$ = new UserFunc();
    $$->case_idx_ = CASE0;
} 
 ;

ev_alter_on_schedule_completion:
    error ev_alter_on_schedule_completion { $$ = $2; } |
 {
    $$ = new EvAlterOnScheduleCompletion();
    $$->case_idx_ = CASE0;
} 
 | ON SCHEDULE ev_schedule_time {
    $$ = new EvAlterOnScheduleCompletion();
    $$->case_idx_ = CASE1;
    $$->ev_schedule_time_ = $3;
} 
 | ev_on_completion {
    $$ = new EvAlterOnScheduleCompletion();
    $$->case_idx_ = CASE2;
    $$->ev_on_completion_ = $1;
} 
 | ON SCHEDULE ev_schedule_time ev_on_completion {
    $$ = new EvAlterOnScheduleCompletion();
    $$->case_idx_ = CASE3;
    $$->ev_schedule_time_ = $3;
    $$->ev_on_completion_ = $4;
} 
 ;

opt_ev_rename_to:
    error opt_ev_rename_to { $$ = $2; } |
 {
    $$ = new OptEvRenameTo();
    $$->case_idx_ = CASE0;
} 
 | RENAME TO sp_name {
    $$ = new OptEvRenameTo();
    $$->case_idx_ = CASE1;
    $$->sp_name_ = $3;
} 
 ;

opt_ev_sql_stmt:
    error opt_ev_sql_stmt { $$ = $2; } |
 {
    $$ = new OptEvSqlStmt();
    $$->case_idx_ = CASE0;
} 
 | DO ev_sql_stmt {
    $$ = new OptEvSqlStmt();
    $$->case_idx_ = CASE1;
    $$->ev_sql_stmt_ = $2;
} 
 ;

ident_or_empty:
    error ident_or_empty { $$ = $2; } |
 {
    $$ = new IdentOrEmpty();
    $$->case_idx_ = CASE0;
} 
 | ident {
    $$ = new IdentOrEmpty();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 ;

opt_alter_table_actions:
    error opt_alter_table_actions { $$ = $2; } |
opt_alter_command_list {
    $$ = new OptAlterTableActions();
    $$->case_idx_ = CASE0;
    $$->opt_alter_command_list_ = $1;
} 
 | opt_alter_command_list alter_table_partition_options {
    $$ = new OptAlterTableActions();
    $$->case_idx_ = CASE1;
    $$->opt_alter_command_list_ = $1;
    $$->alter_table_partition_options_ = $2;
} 
 ;

standalone_alter_table_action:
    error standalone_alter_table_action { $$ = $2; } |
standalone_alter_commands {
    $$ = new StandaloneAlterTableAction();
    $$->case_idx_ = CASE0;
    $$->standalone_alter_commands_ = $1;
} 
 | alter_commands_modifier_list  ','  standalone_alter_commands {
    $$ = new StandaloneAlterTableAction();
    $$->case_idx_ = CASE1;
    $$->alter_commands_modifier_list_ = $1;
    $$->standalone_alter_commands_ = $3;
} 
 ;

alter_table_partition_options:
    error alter_table_partition_options { $$ = $2; } |
partition_clause {
    $$ = new AlterTablePartitionOptions();
    $$->case_idx_ = CASE0;
    $$->partition_clause_ = $1;
} 
 | REMOVE PARTITIONING {
    $$ = new AlterTablePartitionOptions();
    $$->case_idx_ = CASE1;
} 
 ;

opt_alter_command_list:
    error opt_alter_command_list { $$ = $2; } |
 {
    $$ = new OptAlterCommandList();
    $$->case_idx_ = CASE0;
} 
 | alter_commands_modifier_list {
    $$ = new OptAlterCommandList();
    $$->case_idx_ = CASE1;
    $$->alter_commands_modifier_list_ = $1;
} 
 | alter_list {
    $$ = new OptAlterCommandList();
    $$->case_idx_ = CASE2;
    $$->alter_list_ = $1;
} 
 | alter_commands_modifier_list  ','  alter_list {
    $$ = new OptAlterCommandList();
    $$->case_idx_ = CASE3;
    $$->alter_commands_modifier_list_ = $1;
    $$->alter_list_ = $3;
} 
 ;

standalone_alter_commands:
    error standalone_alter_commands { $$ = $2; } |
DISCARD TABLESPACE {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE0;
} 
 | IMPORT TABLESPACE {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE1;
} 
 | ADD PARTITION opt_no_write_to_binlog {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE2;
    $$->opt_no_write_to_binlog_ = $3;
} 
 | ADD PARTITION opt_no_write_to_binlog  '('  part_def_list  ')' {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE3;
    $$->opt_no_write_to_binlog_ = $3;
    $$->part_def_list_ = $5;
} 
 | ADD PARTITION opt_no_write_to_binlog PARTITIONS real_ulong_num {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE4;
    $$->opt_no_write_to_binlog_ = $3;
    $$->real_ulong_num_ = $5;
} 
 | DROP PARTITION ident_string_list {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE5;
    $$->ident_string_list_ = $3;
} 
 | REBUILD PARTITION opt_no_write_to_binlog all_or_alt_part_name_list {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE6;
    $$->opt_no_write_to_binlog_ = $3;
    $$->all_or_alt_part_name_list_ = $4;
} 
 | OPTIMIZE PARTITION opt_no_write_to_binlog all_or_alt_part_name_list {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE7;
    $$->opt_no_write_to_binlog_ = $3;
    $$->all_or_alt_part_name_list_ = $4;
} 
 | ANALYZE PARTITION opt_no_write_to_binlog all_or_alt_part_name_list {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE8;
    $$->opt_no_write_to_binlog_ = $3;
    $$->all_or_alt_part_name_list_ = $4;
} 
 | CHECK PARTITION all_or_alt_part_name_list opt_mi_check_types {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE9;
    $$->all_or_alt_part_name_list_ = $3;
    $$->opt_mi_check_types_ = $4;
} 
 | REPAIR PARTITION opt_no_write_to_binlog all_or_alt_part_name_list opt_mi_repair_types {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE10;
    $$->opt_no_write_to_binlog_ = $3;
    $$->all_or_alt_part_name_list_ = $4;
    $$->opt_mi_repair_types_ = $5;
} 
 | COALESCE PARTITION opt_no_write_to_binlog real_ulong_num {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE11;
    $$->opt_no_write_to_binlog_ = $3;
    $$->real_ulong_num_ = $4;
} 
 | TRUNCATE PARTITION all_or_alt_part_name_list {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE12;
    $$->all_or_alt_part_name_list_ = $3;
} 
 | REORGANIZE PARTITION opt_no_write_to_binlog {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE13;
    $$->opt_no_write_to_binlog_ = $3;
} 
 | REORGANIZE PARTITION opt_no_write_to_binlog ident_string_list INTO  '('  part_def_list  ')' {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE14;
    $$->opt_no_write_to_binlog_ = $3;
    $$->ident_string_list_ = $4;
    $$->part_def_list_ = $7;
} 
 | EXCHANGE PARTITION ident WITH TABLE table_ident opt_with_validation {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE15;
    $$->ident_ = $3;
    $$->table_ident_ = $6;
    $$->opt_with_validation_ = $7;
} 
 | DISCARD PARTITION all_or_alt_part_name_list TABLESPACE {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE16;
    $$->all_or_alt_part_name_list_ = $3;
} 
 | IMPORT PARTITION all_or_alt_part_name_list TABLESPACE {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE17;
    $$->all_or_alt_part_name_list_ = $3;
} 
 | SECONDARY_LOAD {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE18;
} 
 | SECONDARY_UNLOAD {
    $$ = new StandaloneAlterCommands();
    $$->case_idx_ = CASE19;
} 
 ;

opt_with_validation:
    error opt_with_validation { $$ = $2; } |
 {
    $$ = new OptWithValidation();
    $$->case_idx_ = CASE0;
} 
 | with_validation {
    $$ = new OptWithValidation();
    $$->case_idx_ = CASE1;
    $$->with_validation_ = $1;
} 
 ;

with_validation:
    error with_validation { $$ = $2; } |
WITH VALIDATION {
    $$ = new WithValidation();
    $$->case_idx_ = CASE0;
} 
 | WITHOUT VALIDATION {
    $$ = new WithValidation();
    $$->case_idx_ = CASE1;
} 
 ;

all_or_alt_part_name_list:
    error all_or_alt_part_name_list { $$ = $2; } |
ALL {
    $$ = new AllOrAltPartNameList();
    $$->case_idx_ = CASE0;
} 
 | ident_string_list {
    $$ = new AllOrAltPartNameList();
    $$->case_idx_ = CASE1;
    $$->ident_string_list_ = $1;
} 
 ;

alter_list:
    error alter_list { $$ = $2; } |
alter_list_item {
    $$ = new AlterList();
    $$->case_idx_ = CASE0;
    $$->alter_list_item_ = $1;
} 
 | alter_list  ','  alter_list_item {
    $$ = new AlterList();
    $$->case_idx_ = CASE1;
    $$->alter_list_ = $1;
    $$->alter_list_item_ = $3;
} 
 | alter_list  ','  alter_commands_modifier {
    $$ = new AlterList();
    $$->case_idx_ = CASE2;
    $$->alter_list_ = $1;
    $$->alter_commands_modifier_ = $3;
} 
 | create_table_options_space_separated {
    $$ = new AlterList();
    $$->case_idx_ = CASE3;
    $$->create_table_options_space_separated_ = $1;
} 
 | alter_list  ','  create_table_options_space_separated {
    $$ = new AlterList();
    $$->case_idx_ = CASE4;
    $$->alter_list_ = $1;
    $$->create_table_options_space_separated_ = $3;
} 
 ;

alter_commands_modifier_list:
    error alter_commands_modifier_list { $$ = $2; } |
alter_commands_modifier {
    $$ = new AlterCommandsModifierList();
    $$->case_idx_ = CASE0;
    $$->alter_commands_modifier_ = $1;
} 
 | alter_commands_modifier_list  ','  alter_commands_modifier {
    $$ = new AlterCommandsModifierList();
    $$->case_idx_ = CASE1;
    $$->alter_commands_modifier_list_ = $1;
    $$->alter_commands_modifier_ = $3;
} 
 ;

alter_list_item:
    error alter_list_item { $$ = $2; } |
ADD opt_column ident field_def opt_references opt_place {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE0;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->field_def_ = $4;
    $$->opt_references_ = $5;
    $$->opt_place_ = $6;
} 
 | ADD opt_column  '('  table_element_list  ')' {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE1;
    $$->opt_column_ = $2;
    $$->table_element_list_ = $4;
} 
 | ADD table_constraint_def {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE2;
    $$->table_constraint_def_ = $2;
} 
 | CHANGE opt_column ident ident field_def opt_place {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE3;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->ident_2_ = $4;
    $$->field_def_ = $5;
    $$->opt_place_ = $6;
} 
 | MODIFY opt_column ident field_def opt_place {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE4;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->field_def_ = $4;
    $$->opt_place_ = $5;
} 
 | DROP opt_column ident opt_restrict {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE5;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->opt_restrict_ = $4;
} 
 | DROP FOREIGN KEY ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE6;
    $$->ident_1_ = $4;
} 
 | DROP PRIMARY KEY {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE7;
} 
 | DROP key_or_index ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE8;
    $$->key_or_index_ = $2;
    $$->ident_1_ = $3;
} 
 | DROP CHECK ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE9;
    $$->ident_1_ = $3;
} 
 | DISABLE KEYS {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE10;
} 
 | ENABLE KEYS {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE11;
} 
 | ALTER opt_column ident SET DEFAULT signed_literal {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE12;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->signed_literal_ = $6;
} 
 | ALTER opt_column ident SET DEFAULT  '('  expr  ')' {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE13;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
    $$->expr_ = $7;
} 
 | ALTER opt_column ident DROP DEFAULT {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE14;
    $$->opt_column_ = $2;
    $$->ident_1_ = $3;
} 
 | ALTER INDEX ident visibility {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE15;
    $$->ident_1_ = $3;
    $$->visibility_ = $4;
} 
 | ALTER CHECK ident constraint_enforcement {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE16;
    $$->ident_1_ = $3;
    $$->constraint_enforcement_ = $4;
} 
 | RENAME opt_to table_ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE17;
    $$->opt_to_ = $2;
    $$->table_ident_ = $3;
} 
 | RENAME key_or_index ident TO ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE18;
    $$->key_or_index_ = $2;
    $$->ident_1_ = $3;
    $$->ident_2_ = $5;
} 
 | RENAME COLUMN ident TO ident {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE19;
    $$->ident_1_ = $3;
    $$->ident_2_ = $5;
} 
 | CONVERT TO character_set charset_name opt_collate {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE20;
    $$->character_set_ = $3;
    $$->charset_name_ = $4;
    $$->opt_collate_ = $5;
} 
 | CONVERT TO character_set DEFAULT opt_collate {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE21;
    $$->character_set_ = $3;
    $$->opt_collate_ = $5;
} 
 | FORCE {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE22;
} 
 | ORDER BY alter_order_list {
    $$ = new AlterListItem();
    $$->case_idx_ = CASE23;
    $$->alter_order_list_ = $3;
} 
 ;

alter_commands_modifier:
    error alter_commands_modifier { $$ = $2; } |
alter_algorithm_option {
    $$ = new AlterCommandsModifier();
    $$->case_idx_ = CASE0;
    $$->alter_algorithm_option_ = $1;
} 
 | alter_lock_option {
    $$ = new AlterCommandsModifier();
    $$->case_idx_ = CASE1;
    $$->alter_lock_option_ = $1;
} 
 | with_validation {
    $$ = new AlterCommandsModifier();
    $$->case_idx_ = CASE2;
    $$->with_validation_ = $1;
} 
 ;

opt_index_lock_and_algorithm:
    error opt_index_lock_and_algorithm { $$ = $2; } |
 {
    $$ = new OptIndexLockAndAlgorithm();
    $$->case_idx_ = CASE0;
} 
 | alter_lock_option {
    $$ = new OptIndexLockAndAlgorithm();
    $$->case_idx_ = CASE1;
    $$->alter_lock_option_ = $1;
} 
 | alter_algorithm_option {
    $$ = new OptIndexLockAndAlgorithm();
    $$->case_idx_ = CASE2;
    $$->alter_algorithm_option_ = $1;
} 
 | alter_lock_option alter_algorithm_option {
    $$ = new OptIndexLockAndAlgorithm();
    $$->case_idx_ = CASE3;
    $$->alter_lock_option_ = $1;
    $$->alter_algorithm_option_ = $2;
} 
 | alter_algorithm_option alter_lock_option {
    $$ = new OptIndexLockAndAlgorithm();
    $$->case_idx_ = CASE4;
    $$->alter_algorithm_option_ = $1;
    $$->alter_lock_option_ = $2;
} 
 ;

alter_algorithm_option:
    error alter_algorithm_option { $$ = $2; } |
ALGORITHM opt_equal alter_algorithm_option_value {
    $$ = new AlterAlgorithmOption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->alter_algorithm_option_value_ = $3;
} 
 ;

alter_algorithm_option_value:
    error alter_algorithm_option_value { $$ = $2; } |
DEFAULT {
    $$ = new AlterAlgorithmOptionValue();
    $$->case_idx_ = CASE0;
} 
 | ident {
    $$ = new AlterAlgorithmOptionValue();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 ;

alter_lock_option:
    error alter_lock_option { $$ = $2; } |
LOCK opt_equal alter_lock_option_value {
    $$ = new AlterLockOption();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $2;
    $$->alter_lock_option_value_ = $3;
} 
 ;

alter_lock_option_value:
    error alter_lock_option_value { $$ = $2; } |
DEFAULT {
    $$ = new AlterLockOptionValue();
    $$->case_idx_ = CASE0;
} 
 | ident {
    $$ = new AlterLockOptionValue();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 ;

opt_column:
    error opt_column { $$ = $2; } |
 {
    $$ = new OptColumn();
    $$->case_idx_ = CASE0;
} 
 | COLUMN {
    $$ = new OptColumn();
    $$->case_idx_ = CASE1;
} 
 ;

opt_ignore:
    error opt_ignore { $$ = $2; } |
 {
    $$ = new OptIgnore();
    $$->case_idx_ = CASE0;
} 
 | IGNORE {
    $$ = new OptIgnore();
    $$->case_idx_ = CASE1;
} 
 ;

opt_restrict:
    error opt_restrict { $$ = $2; } |
 {
    $$ = new OptRestrict();
    $$->case_idx_ = CASE0;
} 
 | RESTRICT {
    $$ = new OptRestrict();
    $$->case_idx_ = CASE1;
} 
 | CASCADE {
    $$ = new OptRestrict();
    $$->case_idx_ = CASE2;
} 
 ;

opt_place:
    error opt_place { $$ = $2; } |
 {
    $$ = new OptPlace();
    $$->case_idx_ = CASE0;
} 
 | AFTER ident {
    $$ = new OptPlace();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;
} 
 | FIRST {
    $$ = new OptPlace();
    $$->case_idx_ = CASE2;
} 
 ;

opt_to:
    error opt_to { $$ = $2; } |
 {
    $$ = new OptTo();
    $$->case_idx_ = CASE0;
} 
 | TO {
    $$ = new OptTo();
    $$->case_idx_ = CASE1;
} 
 | EQ {
    $$ = new OptTo();
    $$->case_idx_ = CASE2;
} 
 | AS {
    $$ = new OptTo();
    $$->case_idx_ = CASE3;
} 
 ;

group_replication:
    error group_replication { $$ = $2; } |
START GROUP_REPLICATION {
    $$ = new GroupReplication();
    $$->case_idx_ = CASE0;
} 
 | STOP GROUP_REPLICATION {
    $$ = new GroupReplication();
    $$->case_idx_ = CASE1;
} 
 ;

slave:
    error slave { $$ = $2; } |
slave_start start_slave_opts {
    $$ = new Slave();
    $$->case_idx_ = CASE0;
    $$->slave_start_ = $1;
    $$->start_slave_opts_ = $2;
} 
 | STOP SLAVE opt_slave_thread_option_list opt_channel {
    $$ = new Slave();
    $$->case_idx_ = CASE1;
    $$->opt_slave_thread_option_list_ = $3;
    $$->opt_channel_ = $4;
} 
 ;

slave_start:
    error slave_start { $$ = $2; } |
START SLAVE opt_slave_thread_option_list {
    $$ = new SlaveStart();
    $$->case_idx_ = CASE0;
    $$->opt_slave_thread_option_list_ = $3;
} 
 ;

start_slave_opts:
    error start_slave_opts { $$ = $2; } |
slave_until slave_connection_opts  opt_channel {
    $$ = new StartSlaveOpts();
    $$->case_idx_ = CASE0;
    $$->slave_until_ = $1;
    $$->slave_connection_opts_ = $2;
    $$->opt_channel_ = $3;
} 
 ;

start:
    error start { $$ = $2; } |
START TRANSACTION opt_start_transaction_option_list {
    $$ = new Start();
    $$->case_idx_ = CASE0;
    $$->opt_start_transaction_option_list_ = $3;
} 
 ;

opt_start_transaction_option_list:
    error opt_start_transaction_option_list { $$ = $2; } |
 {
    $$ = new OptStartTransactionOptionList();
    $$->case_idx_ = CASE0;
} 
 | start_transaction_option_list {
    $$ = new OptStartTransactionOptionList();
    $$->case_idx_ = CASE1;
    $$->start_transaction_option_list_ = $1;
} 
 ;

start_transaction_option_list:
    error start_transaction_option_list { $$ = $2; } |
start_transaction_option {
    $$ = new StartTransactionOptionList();
    $$->case_idx_ = CASE0;
    $$->start_transaction_option_ = $1;
} 
 | start_transaction_option_list  ','  start_transaction_option {
    $$ = new StartTransactionOptionList();
    $$->case_idx_ = CASE1;
    $$->start_transaction_option_list_ = $1;
    $$->start_transaction_option_ = $3;
} 
 ;

start_transaction_option:
    error start_transaction_option { $$ = $2; } |
WITH CONSISTENT SNAPSHOT {
    $$ = new StartTransactionOption();
    $$->case_idx_ = CASE0;
} 
 | READ ONLY {
    $$ = new StartTransactionOption();
    $$->case_idx_ = CASE1;
} 
 | READ WRITE {
    $$ = new StartTransactionOption();
    $$->case_idx_ = CASE2;
} 
 ;

slave_connection_opts:
    error slave_connection_opts { $$ = $2; } |
slave_user_name_opt slave_user_pass_opt slave_plugin_auth_opt slave_plugin_dir_opt {
    $$ = new SlaveConnectionOpts();
    $$->case_idx_ = CASE0;
    $$->slave_user_name_opt_ = $1;
    $$->slave_user_pass_opt_ = $2;
    $$->slave_plugin_auth_opt_ = $3;
    $$->slave_plugin_dir_opt_ = $4;
} 
 ;

slave_user_name_opt:
    error slave_user_name_opt { $$ = $2; } |
 {
    $$ = new SlaveUserNameOpt();
    $$->case_idx_ = CASE0;
} 
 | USER EQ text_string_sys {
    $$ = new SlaveUserNameOpt();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $3;
} 
 ;

slave_user_pass_opt:
    error slave_user_pass_opt { $$ = $2; } |
 {
    $$ = new SlaveUserPassOpt();
    $$->case_idx_ = CASE0;
} 
 | PASSWORD EQ text_string_sys {
    $$ = new SlaveUserPassOpt();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $3;
} 
 ;

slave_plugin_auth_opt:
    error slave_plugin_auth_opt { $$ = $2; } |
 {
    $$ = new SlavePluginAuthOpt();
    $$->case_idx_ = CASE0;
} 
 | DEFAULT_AUTH EQ text_string_sys {
    $$ = new SlavePluginAuthOpt();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $3;
} 
 ;

slave_plugin_dir_opt:
    error slave_plugin_dir_opt { $$ = $2; } |
 {
    $$ = new SlavePluginDirOpt();
    $$->case_idx_ = CASE0;
} 
 | PLUGIN_DIR EQ text_string_sys {
    $$ = new SlavePluginDirOpt();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $3;
} 
 ;

opt_slave_thread_option_list:
    error opt_slave_thread_option_list { $$ = $2; } |
 {
    $$ = new OptSlaveThreadOptionList();
    $$->case_idx_ = CASE0;
} 
 | slave_thread_option_list {
    $$ = new OptSlaveThreadOptionList();
    $$->case_idx_ = CASE1;
    $$->slave_thread_option_list_ = $1;
} 
 ;

slave_thread_option_list:
    error slave_thread_option_list { $$ = $2; } |
slave_thread_option {
    $$ = new SlaveThreadOptionList();
    $$->case_idx_ = CASE0;
    $$->slave_thread_option_ = $1;
} 
 | slave_thread_option_list  ','  slave_thread_option {
    $$ = new SlaveThreadOptionList();
    $$->case_idx_ = CASE1;
    $$->slave_thread_option_list_ = $1;
    $$->slave_thread_option_ = $3;
} 
 ;

slave_thread_option:
    error slave_thread_option { $$ = $2; } |
SQL_THREAD {
    $$ = new SlaveThreadOption();
    $$->case_idx_ = CASE0;
} 
 | RELAY_THREAD {
    $$ = new SlaveThreadOption();
    $$->case_idx_ = CASE1;
} 
 ;

slave_until:
    error slave_until { $$ = $2; } |
 {
    $$ = new SlaveUntil();
    $$->case_idx_ = CASE0;
} 
 | UNTIL slave_until_opts {
    $$ = new SlaveUntil();
    $$->case_idx_ = CASE1;
    $$->slave_until_opts_ = $2;
} 
 ;

slave_until_opts:
    error slave_until_opts { $$ = $2; } |
master_file_def {
    $$ = new SlaveUntilOpts();
    $$->case_idx_ = CASE0;
    $$->master_file_def_ = $1;
} 
 | slave_until_opts  ','  master_file_def {
    $$ = new SlaveUntilOpts();
    $$->case_idx_ = CASE1;
    $$->slave_until_opts_ = $1;
    $$->master_file_def_ = $3;
} 
 | SQL_BEFORE_GTIDS EQ text_string_sys {
    $$ = new SlaveUntilOpts();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_ = $3;
} 
 | SQL_AFTER_GTIDS EQ text_string_sys {
    $$ = new SlaveUntilOpts();
    $$->case_idx_ = CASE3;
    $$->text_string_sys_ = $3;
} 
 | SQL_AFTER_MTS_GAPS {
    $$ = new SlaveUntilOpts();
    $$->case_idx_ = CASE4;
} 
 ;

checksum:
    error checksum { $$ = $2; } |
CHECKSUM table_or_tables table_list opt_checksum_type {
    $$ = new Checksum();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $2;
    $$->table_list_ = $3;
    $$->opt_checksum_type_ = $4;
} 
 ;

opt_checksum_type:
    error opt_checksum_type { $$ = $2; } |
 {
    $$ = new OptChecksumType();
    $$->case_idx_ = CASE0;
} 
 | QUICK {
    $$ = new OptChecksumType();
    $$->case_idx_ = CASE1;
} 
 | EXTENDED {
    $$ = new OptChecksumType();
    $$->case_idx_ = CASE2;
} 
 ;

repair_table_stmt:
    error repair_table_stmt { $$ = $2; } |
REPAIR opt_no_write_to_binlog table_or_tables table_list opt_mi_repair_types {
    $$ = new RepairTableStmt();
    $$->case_idx_ = CASE0;
    $$->opt_no_write_to_binlog_ = $2;
    $$->table_or_tables_ = $3;
    $$->table_list_ = $4;
    $$->opt_mi_repair_types_ = $5;
} 
 ;

opt_mi_repair_types:
    error opt_mi_repair_types { $$ = $2; } |
 {
    $$ = new OptMiRepairTypes();
    $$->case_idx_ = CASE0;
} 
 | mi_repair_types {
    $$ = new OptMiRepairTypes();
    $$->case_idx_ = CASE1;
    $$->mi_repair_types_ = $1;
} 
 ;

mi_repair_types:
    error mi_repair_types { $$ = $2; } |
mi_repair_type {
    $$ = new MiRepairTypes();
    $$->case_idx_ = CASE0;
    $$->mi_repair_type_ = $1;
} 
 | mi_repair_types mi_repair_type {
    $$ = new MiRepairTypes();
    $$->case_idx_ = CASE1;
    $$->mi_repair_types_ = $1;
    $$->mi_repair_type_ = $2;
} 
 ;

mi_repair_type:
    error mi_repair_type { $$ = $2; } |
QUICK {
    $$ = new MiRepairType();
    $$->case_idx_ = CASE0;
} 
 | EXTENDED {
    $$ = new MiRepairType();
    $$->case_idx_ = CASE1;
} 
 | USE_FRM {
    $$ = new MiRepairType();
    $$->case_idx_ = CASE2;
} 
 ;

analyze_table_stmt:
    error analyze_table_stmt { $$ = $2; } |
ANALYZE opt_no_write_to_binlog table_or_tables table_list opt_histogram {
    $$ = new AnalyzeTableStmt();
    $$->case_idx_ = CASE0;
    $$->opt_no_write_to_binlog_ = $2;
    $$->table_or_tables_ = $3;
    $$->table_list_ = $4;
    $$->opt_histogram_ = $5;
} 
 ;

opt_num_buckets:
    error opt_num_buckets { $$ = $2; } |
 {
    $$ = new OptNumBuckets();
    $$->case_idx_ = CASE0;
} 
 | WITH intnum BUCKETS {
    $$ = new OptNumBuckets();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $2;
} 
 ;

opt_histogram:
    error opt_histogram { $$ = $2; } |
 {
    $$ = new OptHistogram();
    $$->case_idx_ = CASE0;
} 
 | UPDATE HISTOGRAM ON ident_string_list opt_num_buckets {
    $$ = new OptHistogram();
    $$->case_idx_ = CASE1;
    $$->ident_string_list_ = $4;
    $$->opt_num_buckets_ = $5;
} 
 | DROP HISTOGRAM ON ident_string_list {
    $$ = new OptHistogram();
    $$->case_idx_ = CASE2;
    $$->ident_string_list_ = $4;
} 
 ;

binlog_base64_event:
BINLOG text_string_sys {
    $$ = new BinlogBase64Event();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 ;

check_table_stmt:
    error check_table_stmt { $$ = $2; } |
CHECK table_or_tables table_list opt_mi_check_types {
    $$ = new CheckTableStmt();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $2;
    $$->table_list_ = $3;
    $$->opt_mi_check_types_ = $4;
} 
 ;

opt_mi_check_types:
    error opt_mi_check_types { $$ = $2; } |
 {
    $$ = new OptMiCheckTypes();
    $$->case_idx_ = CASE0;
} 
 | mi_check_types {
    $$ = new OptMiCheckTypes();
    $$->case_idx_ = CASE1;
    $$->mi_check_types_ = $1;
} 
 ;

mi_check_types:
    error mi_check_types { $$ = $2; } |
mi_check_type {
    $$ = new MiCheckTypes();
    $$->case_idx_ = CASE0;
    $$->mi_check_type_ = $1;
} 
 | mi_check_type mi_check_types {
    $$ = new MiCheckTypes();
    $$->case_idx_ = CASE1;
    $$->mi_check_type_ = $1;
    $$->mi_check_types_ = $2;
} 
 ;

mi_check_type:
    error mi_check_type { $$ = $2; } |
QUICK {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE0;
} 
 | FAST {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE1;
} 
 | MEDIUM {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE2;
} 
 | EXTENDED {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE3;
} 
 | CHANGED {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE4;
} 
 | FOR UPGRADE {
    $$ = new MiCheckType();
    $$->case_idx_ = CASE5;
} 
 ;

optimize_table_stmt:
    error optimize_table_stmt { $$ = $2; } |
OPTIMIZE opt_no_write_to_binlog table_or_tables table_list {
    $$ = new OptimizeTableStmt();
    $$->case_idx_ = CASE0;
    $$->opt_no_write_to_binlog_ = $2;
    $$->table_or_tables_ = $3;
    $$->table_list_ = $4;
} 
 ;

opt_no_write_to_binlog:
    error opt_no_write_to_binlog { $$ = $2; } |
 {
    $$ = new OptNoWriteToBinlog();
    $$->case_idx_ = CASE0;
} 
 | NO_WRITE_TO_BINLOG {
    $$ = new OptNoWriteToBinlog();
    $$->case_idx_ = CASE1;
} 
 | LOCAL {
    $$ = new OptNoWriteToBinlog();
    $$->case_idx_ = CASE2;
} 
 ;

rename:
    error rename { $$ = $2; } |
RENAME table_or_tables  table_to_table_list {
    $$ = new Rename();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $2;
    $$->table_to_table_list_ = $3;
} 
/*  | RENAME USER rename_list { */
/*     $$ = new Rename(); */
/*     $$->case_idx_ = CASE1; */
/*     $$->rename_list_ = $3; */
/* }  */
 ;

rename_list:
    error rename_list { $$ = $2; } |
user TO user {
    $$ = new RenameList();
    $$->case_idx_ = CASE0;
    $$->user_1_ = $1;
    $$->user_2_ = $3;
} 
 | rename_list  ','  user TO user {
    $$ = new RenameList();
    $$->case_idx_ = CASE1;
    $$->rename_list_ = $1;
    $$->user_1_ = $3;
    $$->user_2_ = $5;
} 
 ;

table_to_table_list:
    error table_to_table_list { $$ = $2; } |
table_to_table {
    $$ = new TableToTableList();
    $$->case_idx_ = CASE0;
    $$->table_to_table_ = $1;
} 
 | table_to_table_list  ','  table_to_table {
    $$ = new TableToTableList();
    $$->case_idx_ = CASE1;
    $$->table_to_table_list_ = $1;
    $$->table_to_table_ = $3;
} 
 ;

table_to_table:
    error table_to_table { $$ = $2; } |
table_ident TO table_ident {
    $$ = new TableToTable();
    $$->case_idx_ = CASE0;
    $$->table_ident_1_ = $1;
    $$->table_ident_2_ = $3;
} 
 ;

keycache_stmt:
    error keycache_stmt { $$ = $2; } |
CACHE INDEX keycache_list IN key_cache_name {
    $$ = new KeycacheStmt();
    $$->case_idx_ = CASE0;
    $$->keycache_list_ = $3;
    $$->key_cache_name_ = $5;
} 
 | CACHE INDEX table_ident adm_partition opt_cache_key_list IN key_cache_name {
    $$ = new KeycacheStmt();
    $$->case_idx_ = CASE1;
    $$->table_ident_ = $3;
    $$->adm_partition_ = $4;
    $$->opt_cache_key_list_ = $5;
    $$->key_cache_name_ = $7;
} 
 ;

keycache_list:
    error keycache_list { $$ = $2; } |
assign_to_keycache {
    $$ = new KeycacheList();
    $$->case_idx_ = CASE0;
    $$->assign_to_keycache_ = $1;
} 
 | keycache_list  ','  assign_to_keycache {
    $$ = new KeycacheList();
    $$->case_idx_ = CASE1;
    $$->keycache_list_ = $1;
    $$->assign_to_keycache_ = $3;
} 
 ;

assign_to_keycache:
    error assign_to_keycache { $$ = $2; } |
table_ident opt_cache_key_list {
    $$ = new AssignToKeycache();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $1;
    $$->opt_cache_key_list_ = $2;
} 
 ;

key_cache_name:
    error key_cache_name { $$ = $2; } |
ident {
    $$ = new KeyCacheName();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | DEFAULT {
    $$ = new KeyCacheName();
    $$->case_idx_ = CASE1;
} 
 ;

preload_stmt:
    error preload_stmt { $$ = $2; } |
LOAD INDEX INTO CACHE table_ident adm_partition opt_cache_key_list opt_ignore_leaves {
    $$ = new PreloadStmt();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $5;
    $$->adm_partition_ = $6;
    $$->opt_cache_key_list_ = $7;
    $$->opt_ignore_leaves_ = $8;
} 
 | LOAD INDEX INTO CACHE preload_list {
    $$ = new PreloadStmt();
    $$->case_idx_ = CASE1;
    $$->preload_list_ = $5;
} 
 ;

preload_list:
    error preload_list { $$ = $2; } |
preload_keys {
    $$ = new PreloadList();
    $$->case_idx_ = CASE0;
    $$->preload_keys_ = $1;
} 
 | preload_list  ','  preload_keys {
    $$ = new PreloadList();
    $$->case_idx_ = CASE1;
    $$->preload_list_ = $1;
    $$->preload_keys_ = $3;
} 
 ;

preload_keys:
    error preload_keys { $$ = $2; } |
table_ident opt_cache_key_list opt_ignore_leaves {
    $$ = new PreloadKeys();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $1;
    $$->opt_cache_key_list_ = $2;
    $$->opt_ignore_leaves_ = $3;
} 
 ;

adm_partition:
    error adm_partition { $$ = $2; } |
PARTITION  '('  all_or_alt_part_name_list  ')' {
    $$ = new AdmPartition();
    $$->case_idx_ = CASE0;
    $$->all_or_alt_part_name_list_ = $3;
} 
 ;

opt_cache_key_list:
    error opt_cache_key_list { $$ = $2; } |
 {
    $$ = new OptCacheKeyList();
    $$->case_idx_ = CASE0;
} 
 | key_or_index  '('  opt_key_usage_list  ')' {
    $$ = new OptCacheKeyList();
    $$->case_idx_ = CASE1;
    $$->key_or_index_ = $1;
    $$->opt_key_usage_list_ = $3;
} 
 ;

opt_ignore_leaves:
    error opt_ignore_leaves { $$ = $2; } |
 {
    $$ = new OptIgnoreLeaves();
    $$->case_idx_ = CASE0;
} 
 | IGNORE LEAVES {
    $$ = new OptIgnoreLeaves();
    $$->case_idx_ = CASE1;
} 
 ;

select_stmt:
    error select_stmt { $$ = $2; } |
query_expression {
    $$ = new SelectStmt();
    $$->case_idx_ = CASE0;
    $$->query_expression_ = $1;
} 
 | query_expression_parens {
    $$ = new SelectStmt();
    $$->case_idx_ = CASE1;
    $$->query_expression_parens_ = $1;
} 
 | select_stmt_with_into {
    $$ = new SelectStmt();
    $$->case_idx_ = CASE2;
    $$->select_stmt_with_into_ = $1;
} 
 ;

select_stmt_with_into:
    error select_stmt_with_into { $$ = $2; } |
'('  select_stmt_with_into  ')' {
    $$ = new SelectStmtWithInto();
    $$->case_idx_ = CASE0;
    $$->select_stmt_with_into_ = $2;
} 
 | query_expression into_clause {
    $$ = new SelectStmtWithInto();
    $$->case_idx_ = CASE1;
    $$->query_expression_ = $1;
    $$->into_clause_ = $2;
} 
 ;

query_expression:
    error query_expression { $$ = $2; } |
query_expression_body opt_order_clause opt_limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE0;
    $$->query_expression_body_ = $1;
    $$->opt_order_clause_ = $2;
    $$->opt_limit_clause_ = $3;
    $$->opt_locking_clause_list_ = $4;
} 
 | with_clause query_expression_body opt_order_clause opt_limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE1;
    $$->with_clause_ = $1;
    $$->query_expression_body_ = $2;
    $$->opt_order_clause_ = $3;
    $$->opt_limit_clause_ = $4;
    $$->opt_locking_clause_list_ = $5;
} 
 | query_expression_parens order_clause opt_limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE2;
    $$->query_expression_parens_ = $1;
    $$->order_clause_ = $2;
    $$->opt_limit_clause_ = $3;
    $$->opt_locking_clause_list_ = $4;
} 
 | with_clause query_expression_parens order_clause opt_limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE3;
    $$->with_clause_ = $1;
    $$->query_expression_parens_ = $2;
    $$->order_clause_ = $3;
    $$->opt_limit_clause_ = $4;
    $$->opt_locking_clause_list_ = $5;
} 
 | query_expression_parens limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE4;
    $$->query_expression_parens_ = $1;
    $$->limit_clause_ = $2;
    $$->opt_locking_clause_list_ = $3;
} 
 | with_clause query_expression_parens limit_clause opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE5;
    $$->with_clause_ = $1;
    $$->query_expression_parens_ = $2;
    $$->limit_clause_ = $3;
    $$->opt_locking_clause_list_ = $4;
} 
 | with_clause query_expression_parens opt_locking_clause_list {
    $$ = new QueryExpression();
    $$->case_idx_ = CASE6;
    $$->with_clause_ = $1;
    $$->query_expression_parens_ = $2;
    $$->opt_locking_clause_list_ = $3;
} 
 ;

query_expression_body:
    error query_expression_body { $$ = $2; } |
query_primary {
    $$ = new QueryExpressionBody();
    $$->case_idx_ = CASE0;
    $$->query_primary_ = $1;
} 
 | query_expression_body UNION union_option query_primary {
    $$ = new QueryExpressionBody();
    $$->case_idx_ = CASE1;
    $$->query_expression_body_ = $1;
    $$->union_option_ = $3;
    $$->query_primary_ = $4;
} 
 | query_expression_parens UNION union_option query_primary {
    $$ = new QueryExpressionBody();
    $$->case_idx_ = CASE2;
    $$->query_expression_parens_1_ = $1;
    $$->union_option_ = $3;
    $$->query_primary_ = $4;
} 
 | query_expression_body UNION union_option query_expression_parens {
    $$ = new QueryExpressionBody();
    $$->case_idx_ = CASE3;
    $$->query_expression_body_ = $1;
    $$->union_option_ = $3;
    $$->query_expression_parens_1_ = $4;
} 
 | query_expression_parens UNION union_option query_expression_parens {
    $$ = new QueryExpressionBody();
    $$->case_idx_ = CASE4;
    $$->query_expression_parens_1_ = $1;
    $$->union_option_ = $3;
    $$->query_expression_parens_2_ = $4;
} 
 ;

query_expression_parens:
    error query_expression_parens { $$ = $2; } |
'('  query_expression_parens  ')' {
    $$ = new QueryExpressionParens();
    $$->case_idx_ = CASE0;
    $$->query_expression_parens_ = $2;
} 
 | '('  query_expression  ')' {
    $$ = new QueryExpressionParens();
    $$->case_idx_ = CASE1;
    $$->query_expression_ = $2;
} 
 ;

query_primary:
    error query_primary { $$ = $2; } |
query_specification {
    $$ = new QueryPrimary();
    $$->case_idx_ = CASE0;
    $$->query_specification_ = $1;
} 
 ;

query_specification:
    error query_specification { $$ = $2; } |
SELECT select_options select_item_list into_clause opt_from_clause opt_where_clause opt_group_clause opt_having_clause opt_window_clause {
    $$ = new QuerySpecification();
    $$->case_idx_ = CASE0;
    $$->select_options_ = $2;
    $$->select_item_list_ = $3;
    $$->into_clause_ = $4;
    $$->opt_from_clause_ = $5;
    $$->opt_where_clause_ = $6;
    $$->opt_group_clause_ = $7;
    $$->opt_having_clause_ = $8;
    $$->opt_window_clause_ = $9;
} 
 | SELECT select_options select_item_list opt_from_clause opt_where_clause opt_group_clause opt_having_clause opt_window_clause {
    $$ = new QuerySpecification();
    $$->case_idx_ = CASE1;
    $$->select_options_ = $2;
    $$->select_item_list_ = $3;
    $$->opt_from_clause_ = $4;
    $$->opt_where_clause_ = $5;
    $$->opt_group_clause_ = $6;
    $$->opt_having_clause_ = $7;
    $$->opt_window_clause_ = $8;
} 
 ;

opt_from_clause:
    error opt_from_clause { $$ = $2; } |
%prec EMPTY_FROM_CLAUSE {
    $$ = new OptFromClause();
    $$->case_idx_ = CASE0;
} 
 | from_clause {
    $$ = new OptFromClause();
    $$->case_idx_ = CASE1;
    $$->from_clause_ = $1;
} 
 ;

from_clause:
    error from_clause { $$ = $2; } |
FROM from_tables {
    $$ = new FromClause();
    $$->case_idx_ = CASE0;
    $$->from_tables_ = $2;
} 
 ;

from_tables:
    error from_tables { $$ = $2; } |
DUAL {
    $$ = new FromTables();
    $$->case_idx_ = CASE0;
} 
 | table_reference_list {
    $$ = new FromTables();
    $$->case_idx_ = CASE1;
    $$->table_reference_list_ = $1;
} 
 ;

table_reference_list:
    error table_reference_list { $$ = $2; } |
table_reference {
    $$ = new TableReferenceList();
    $$->case_idx_ = CASE0;
    $$->table_reference_ = $1;
} 
 | table_reference_list  ','  table_reference {
    $$ = new TableReferenceList();
    $$->case_idx_ = CASE1;
    $$->table_reference_list_ = $1;
    $$->table_reference_ = $3;
} 
 ;

select_options:
    error select_options { $$ = $2; } |
 {
    $$ = new SelectOptions();
    $$->case_idx_ = CASE0;
} 
 | select_option_list {
    $$ = new SelectOptions();
    $$->case_idx_ = CASE1;
    $$->select_option_list_ = $1;
} 
 ;

select_option_list:
    error select_option_list { $$ = $2; } |
select_option_list select_option {
    $$ = new SelectOptionList();
    $$->case_idx_ = CASE0;
    $$->select_option_list_ = $1;
    $$->select_option_ = $2;
} 
 | select_option {
    $$ = new SelectOptionList();
    $$->case_idx_ = CASE1;
    $$->select_option_ = $1;
} 
 ;

select_option:
    error select_option { $$ = $2; } |
query_spec_option {
    $$ = new SelectOption();
    $$->case_idx_ = CASE0;
    $$->query_spec_option_ = $1;
} 
 | SQL_NO_CACHE {
    $$ = new SelectOption();
    $$->case_idx_ = CASE1;
} 
 ;

opt_locking_clause_list:
    error opt_locking_clause_list { $$ = $2; } |
 {
    $$ = new OptLockingClauseList();
    $$->case_idx_ = CASE0;
} 
 | locking_clause_list {
    $$ = new OptLockingClauseList();
    $$->case_idx_ = CASE1;
    $$->locking_clause_list_ = $1;
} 
 ;

locking_clause_list:
    error locking_clause_list { $$ = $2; } |
locking_clause_list locking_clause {
    $$ = new LockingClauseList();
    $$->case_idx_ = CASE0;
    $$->locking_clause_list_ = $1;
    $$->locking_clause_ = $2;
} 
 | locking_clause {
    $$ = new LockingClauseList();
    $$->case_idx_ = CASE1;
    $$->locking_clause_ = $1;
} 
 ;

locking_clause:
    error locking_clause { $$ = $2; } |
FOR lock_strength opt_locked_row_action {
    $$ = new LockingClause();
    $$->case_idx_ = CASE0;
    $$->lock_strength_ = $2;
    $$->opt_locked_row_action_ = $3;
} 
 | FOR lock_strength table_locking_list opt_locked_row_action {
    $$ = new LockingClause();
    $$->case_idx_ = CASE1;
    $$->lock_strength_ = $2;
    $$->table_locking_list_ = $3;
    $$->opt_locked_row_action_ = $4;
} 
 | LOCK IN SHARE MODE {
    $$ = new LockingClause();
    $$->case_idx_ = CASE2;
} 
 ;

lock_strength:
    error lock_strength { $$ = $2; } |
UPDATE {
    $$ = new LockStrength();
    $$->case_idx_ = CASE0;
} 
 | SHARE {
    $$ = new LockStrength();
    $$->case_idx_ = CASE1;
} 
 ;

table_locking_list:
    error table_locking_list { $$ = $2; } |
OF table_alias_ref_list {
    $$ = new TableLockingList();
    $$->case_idx_ = CASE0;
    $$->table_alias_ref_list_ = $2;
} 
 ;

opt_locked_row_action:
    error opt_locked_row_action { $$ = $2; } |
 {
    $$ = new OptLockedRowAction();
    $$->case_idx_ = CASE0;
} 
 | locked_row_action {
    $$ = new OptLockedRowAction();
    $$->case_idx_ = CASE1;
    $$->locked_row_action_ = $1;
} 
 ;

locked_row_action:
    error locked_row_action { $$ = $2; } |
SKIP LOCKED {
    $$ = new LockedRowAction();
    $$->case_idx_ = CASE0;
} 
 | NOWAIT {
    $$ = new LockedRowAction();
    $$->case_idx_ = CASE1;
} 
 ;

select_item_list:
    error select_item_list { $$ = $2; } |
select_item_list  ','  select_item {
    $$ = new SelectItemList();
    $$->case_idx_ = CASE0;
    $$->select_item_list_ = $1;
    $$->select_item_ = $3;
} 
 | select_item {
    $$ = new SelectItemList();
    $$->case_idx_ = CASE1;
    $$->select_item_ = $1;
} 
 | '*' {
    $$ = new SelectItemList();
    $$->case_idx_ = CASE2;
} 
 ;

select_item:
    error select_item { $$ = $2; } |
table_wild {
    $$ = new SelectItem();
    $$->case_idx_ = CASE0;
    $$->table_wild_ = $1;
} 
 | expr select_alias {
    $$ = new SelectItem();
    $$->case_idx_ = CASE1;
    $$->expr_ = $1;
    $$->select_alias_ = $2;
} 
 ;

select_alias:
    error select_alias { $$ = $2; } |
 {
    $$ = new SelectAlias();
    $$->case_idx_ = CASE0;
} 
 | AS ident {
    $$ = new SelectAlias();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | AS text_string_validated {
    $$ = new SelectAlias();
    $$->case_idx_ = CASE2;
    $$->text_string_validated_ = $2;
} 
 | ident {
    $$ = new SelectAlias();
    $$->case_idx_ = CASE3;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | text_string_validated {
    $$ = new SelectAlias();
    $$->case_idx_ = CASE4;
    $$->text_string_validated_ = $1;
} 
 ;

optional_braces:
    error optional_braces { $$ = $2; } |
 {
    $$ = new OptionalBraces();
    $$->case_idx_ = CASE0;
} 
 | '('   ')' {
    $$ = new OptionalBraces();
    $$->case_idx_ = CASE1;
} 
 ;

expr:
    error expr { $$ = $2; } |
expr or expr %prec OR {
    $$ = new Expr();
    $$->case_idx_ = CASE0;
    $$->expr_1_ = $1;
    $$->or_ = $2;
    $$->expr_2_ = $3;
} 
 | expr XOR expr %prec XOR {
    $$ = new Expr();
    $$->case_idx_ = CASE1;
    $$->expr_1_ = $1;
    $$->expr_2_ = $3;
} 
 | expr and expr %prec AND {
    $$ = new Expr();
    $$->case_idx_ = CASE2;
    $$->expr_1_ = $1;
    $$->and_ = $2;
    $$->expr_2_ = $3;
} 
 | NOT expr %prec NOT {
    $$ = new Expr();
    $$->case_idx_ = CASE3;
    $$->expr_1_ = $2;
} 
 | bool_pri IS TRUE %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE4;
    $$->bool_pri_ = $1;
} 
 | bool_pri IS not TRUE %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE5;
    $$->bool_pri_ = $1;
    $$->not_ = $3;
} 
 | bool_pri IS FALSE %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE6;
    $$->bool_pri_ = $1;
} 
 | bool_pri IS not FALSE %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE7;
    $$->bool_pri_ = $1;
    $$->not_ = $3;
} 
 | bool_pri IS UNKNOWN %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE8;
    $$->bool_pri_ = $1;
} 
 | bool_pri IS not UNKNOWN %prec IS {
    $$ = new Expr();
    $$->case_idx_ = CASE9;
    $$->bool_pri_ = $1;
    $$->not_ = $3;
} 
 | bool_pri {
    $$ = new Expr();
    $$->case_idx_ = CASE10;
    $$->bool_pri_ = $1;
} 
 ;

bool_pri:
    error bool_pri { $$ = $2; } |
bool_pri IS NULL %prec IS {
    $$ = new BoolPri();
    $$->case_idx_ = CASE0;
    $$->bool_pri_ = $1;
} 
 | bool_pri IS not NULL %prec IS {
    $$ = new BoolPri();
    $$->case_idx_ = CASE1;
    $$->bool_pri_ = $1;
    $$->not_ = $3;
} 
 | bool_pri comp_op predicate {
    $$ = new BoolPri();
    $$->case_idx_ = CASE2;
    $$->bool_pri_ = $1;
    $$->comp_op_ = $2;
    $$->predicate_ = $3;
} 
 | bool_pri comp_op all_or_any table_subquery %prec EQ {
    $$ = new BoolPri();
    $$->case_idx_ = CASE3;
    $$->bool_pri_ = $1;
    $$->comp_op_ = $2;
    $$->all_or_any_ = $3;
    $$->table_subquery_ = $4;
} 
 | predicate {
    $$ = new BoolPri();
    $$->case_idx_ = CASE4;
    $$->predicate_ = $1;
} 
 ;

predicate:
    error predicate { $$ = $2; } |
bit_expr IN table_subquery {
    $$ = new Predicate();
    $$->case_idx_ = CASE0;
    $$->bit_expr_1_ = $1;
    $$->table_subquery_ = $3;
} 
 | bit_expr not IN table_subquery {
    $$ = new Predicate();
    $$->case_idx_ = CASE1;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->table_subquery_ = $4;
} 
 | bit_expr IN  '('  expr  ')' {
    $$ = new Predicate();
    $$->case_idx_ = CASE2;
    $$->bit_expr_1_ = $1;
    $$->expr_ = $4;
} 
 | bit_expr IN  '('  expr  ','  expr_list  ')' {
    $$ = new Predicate();
    $$->case_idx_ = CASE3;
    $$->bit_expr_1_ = $1;
    $$->expr_ = $4;
    $$->expr_list_ = $6;
} 
 | bit_expr not IN  '('  expr  ')' {
    $$ = new Predicate();
    $$->case_idx_ = CASE4;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->expr_ = $5;
} 
 | bit_expr not IN  '('  expr  ','  expr_list  ')' {
    $$ = new Predicate();
    $$->case_idx_ = CASE5;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->expr_ = $5;
    $$->expr_list_ = $7;
} 
 | bit_expr MEMBER opt_of  '('  simple_expr  ')' {
    $$ = new Predicate();
    $$->case_idx_ = CASE6;
    $$->bit_expr_1_ = $1;
    $$->opt_of_ = $3;
    $$->simple_expr_1_ = $5;
} 
 | bit_expr BETWEEN bit_expr AND predicate {
    $$ = new Predicate();
    $$->case_idx_ = CASE7;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
    $$->predicate_ = $5;
} 
 | bit_expr not BETWEEN bit_expr AND predicate {
    $$ = new Predicate();
    $$->case_idx_ = CASE8;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->bit_expr_2_ = $4;
    $$->predicate_ = $6;
} 
 | bit_expr SOUNDS LIKE bit_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE9;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $4;
} 
 | bit_expr LIKE simple_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE10;
    $$->bit_expr_1_ = $1;
    $$->simple_expr_1_ = $3;
} 
 | bit_expr LIKE simple_expr ESCAPE simple_expr %prec LIKE {
    $$ = new Predicate();
    $$->case_idx_ = CASE11;
    $$->bit_expr_1_ = $1;
    $$->simple_expr_1_ = $3;
    $$->simple_expr_2_ = $5;
} 
 | bit_expr not LIKE simple_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE12;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->simple_expr_1_ = $4;
} 
 | bit_expr not LIKE simple_expr ESCAPE simple_expr %prec LIKE {
    $$ = new Predicate();
    $$->case_idx_ = CASE13;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->simple_expr_1_ = $4;
    $$->simple_expr_2_ = $6;
} 
 | bit_expr REGEXP bit_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE14;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr not REGEXP bit_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE15;
    $$->bit_expr_1_ = $1;
    $$->not_ = $2;
    $$->bit_expr_2_ = $4;
} 
 | bit_expr {
    $$ = new Predicate();
    $$->case_idx_ = CASE16;
    $$->bit_expr_1_ = $1;
} 
 ;

opt_of:
    error opt_of { $$ = $2; } |
OF {
    $$ = new OptOf();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptOf();
    $$->case_idx_ = CASE1;
} 
 ;

bit_expr:
    error bit_expr { $$ = $2; } |
bit_expr  '|'  bit_expr %prec  '|' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE0;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '&'  bit_expr %prec  '&' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE1;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr SHIFT_LEFT bit_expr %prec SHIFT_LEFT {
    $$ = new BitExpr();
    $$->case_idx_ = CASE2;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr SHIFT_RIGHT bit_expr %prec SHIFT_RIGHT {
    $$ = new BitExpr();
    $$->case_idx_ = CASE3;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '+'  bit_expr %prec  '+' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE4;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '-'  bit_expr %prec  '-' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE5;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '+'  INTERVAL expr interval %prec  '+' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE6;
    $$->bit_expr_1_ = $1;
    $$->expr_ = $4;
    $$->interval_ = $5;
} 
 | bit_expr  '-'  INTERVAL expr interval %prec  '-' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE7;
    $$->bit_expr_1_ = $1;
    $$->expr_ = $4;
    $$->interval_ = $5;
} 
 | bit_expr  '*'  bit_expr %prec  '*' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE8;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '/'  bit_expr %prec  '/' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE9;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '%'  bit_expr %prec  '%' {
    $$ = new BitExpr();
    $$->case_idx_ = CASE10;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr DIV bit_expr %prec DIV {
    $$ = new BitExpr();
    $$->case_idx_ = CASE11;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr MOD bit_expr %prec MOD {
    $$ = new BitExpr();
    $$->case_idx_ = CASE12;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | bit_expr  '^'  bit_expr {
    $$ = new BitExpr();
    $$->case_idx_ = CASE13;
    $$->bit_expr_1_ = $1;
    $$->bit_expr_2_ = $3;
} 
 | simple_expr {
    $$ = new BitExpr();
    $$->case_idx_ = CASE14;
    $$->simple_expr_ = $1;
} 
 ;

or:
    error or { $$ = $2; } |
OR {
    $$ = new Or();
    $$->case_idx_ = CASE0;
} 
 | OR2 {
    $$ = new Or();
    $$->case_idx_ = CASE1;
} 
 ;

and:
    error and { $$ = $2; } |
AND {
    $$ = new And();
    $$->case_idx_ = CASE0;
} 
 | AND_AND {
    $$ = new And();
    $$->case_idx_ = CASE1;
} 
 ;

not:
    error not { $$ = $2; } |
NOT {
    $$ = new Not();
    $$->case_idx_ = CASE0;
} 
 | NOT2 {
    $$ = new Not();
    $$->case_idx_ = CASE1;
} 
 ;

not2:
'!' {
    $$ = new Not2();
    $$->case_idx_ = CASE0;
} 
 | NOT2 {
    $$ = new Not2();
    $$->case_idx_ = CASE1;
} 
 ;

comp_op:
    error comp_op { $$ = $2; } |
EQ {
    $$ = new CompOp();
    $$->case_idx_ = CASE0;
} 
 | EQUAL {
    $$ = new CompOp();
    $$->case_idx_ = CASE1;
} 
 | GE {
    $$ = new CompOp();
    $$->case_idx_ = CASE2;
} 
 | GT {
    $$ = new CompOp();
    $$->case_idx_ = CASE3;
} 
 | LE {
    $$ = new CompOp();
    $$->case_idx_ = CASE4;
} 
 | LT {
    $$ = new CompOp();
    $$->case_idx_ = CASE5;
} 
 | NE {
    $$ = new CompOp();
    $$->case_idx_ = CASE6;
} 
 ;

all_or_any:
    error all_or_any { $$ = $2; } |
ALL {
    $$ = new AllOrAny();
    $$->case_idx_ = CASE0;
} 
 | ANY {
    $$ = new AllOrAny();
    $$->case_idx_ = CASE1;
} 
 ;

simple_expr:
    error simple_expr { $$ = $2; } |
simple_ident {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE0;
    $$->simple_ident_ = $1;
} 
 | function_call_keyword {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE1;
    $$->function_call_keyword_ = $1;
} 
 | function_call_nonkeyword {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE2;
    $$->function_call_nonkeyword_ = $1;
} 
 | function_call_generic {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE3;
    $$->function_call_generic_ = $1;
} 
 | function_call_conflict {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE4;
    $$->function_call_conflict_ = $1;
} 
 | simple_expr COLLATE ident_or_text %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE5;
    $$->simple_expr_1_ = $1;
    $$->ident_or_text_ = $3;
} 
 | literal {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE6;
    $$->literal_ = $1;
} 
 | param_marker {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE7;
    $$->param_marker_ = $1;
} 
 | variable {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE8;
    $$->variable_ = $1;
} 
 | set_function_specification {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE9;
    $$->set_function_specification_ = $1;
} 
 | window_func_call {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE10;
    $$->window_func_call_ = $1;
} 
 | simple_expr OR_OR simple_expr {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE11;
    $$->simple_expr_1_ = $1;
    $$->simple_expr_2_ = $3;
} 
 | '+'  simple_expr %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE12;
    $$->simple_expr_1_ = $2;
} 
 | '-'  simple_expr %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE13;
    $$->simple_expr_1_ = $2;
} 
 | '~'  simple_expr %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE14;
    $$->simple_expr_1_ = $2;
} 
 | not2 simple_expr %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE15;
    $$->not2_ = $1;
    $$->simple_expr_1_ = $2;
} 
 | row_subquery {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE16;
    $$->row_subquery_ = $1;
} 
 | '('  expr  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE17;
    $$->expr_1_ = $2;
} 
 | '('  expr  ','  expr_list  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE18;
    $$->expr_1_ = $2;
    $$->expr_list_ = $4;
} 
 | ROW  '('  expr  ','  expr_list  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE19;
    $$->expr_1_ = $3;
    $$->expr_list_ = $5;
} 
 | EXISTS table_subquery {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE20;
    $$->table_subquery_ = $2;
} 
 | /* empty */ {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE21;
} 
 | MATCH ident_list_arg AGAINST  '('  bit_expr fulltext_options  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE22;
    $$->ident_list_arg_ = $2;
    $$->bit_expr_ = $5;
    $$->fulltext_options_ = $6;
} 
 | BINARY simple_expr %prec NEG {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE23;
    $$->simple_expr_1_ = $2;
} 
 | CAST  '('  expr AS cast_type opt_array_cast  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE24;
    $$->expr_1_ = $3;
    $$->cast_type_ = $5;
    $$->opt_array_cast_ = $6;
} 
 | CASE opt_expr when_list opt_else END {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE25;
    $$->opt_expr_ = $2;
    $$->when_list_ = $3;
    $$->opt_else_ = $4;
} 
 | CONVERT  '('  expr  ','  cast_type  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE26;
    $$->expr_1_ = $3;
    $$->cast_type_ = $5;
} 
 | CONVERT  '('  expr USING charset_name  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE27;
    $$->expr_1_ = $3;
    $$->charset_name_ = $5;
} 
 | DEFAULT  '('  simple_ident  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE28;
    $$->simple_ident_ = $3;
} 
 | VALUES  '('  simple_ident_nospvar  ')' {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE29;
    $$->simple_ident_nospvar_ = $3;
} 
 | INTERVAL expr interval  '+'  expr %prec INTERVAL {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE30;
    $$->expr_1_ = $2;
    $$->interval_ = $3;
    $$->expr_2_ = $5;
} 
 | simple_ident JSON_SEPARATOR text_string_literal {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE31;
    $$->simple_ident_ = $1;
    $$->text_string_literal_ = $3;
} 
 | simple_ident JSON_UNQUOTED_SEPARATOR text_string_literal {
    $$ = new SimpleExpr();
    $$->case_idx_ = CASE32;
    $$->simple_ident_ = $1;
    $$->text_string_literal_ = $3;
} 
 ;

opt_array_cast:
    error opt_array_cast { $$ = $2; } |
 {
    $$ = new OptArrayCast();
    $$->case_idx_ = CASE0;
} 
 | ARRAY {
    $$ = new OptArrayCast();
    $$->case_idx_ = CASE1;
} 
 ;

function_call_keyword:
    error function_call_keyword { $$ = $2; } |
CHAR  '('  expr_list  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 | CHAR  '('  expr_list USING charset_name  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $3;
    $$->charset_name_ = $5;
} 
 | CURRENT_USER optional_braces {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE2;
    $$->optional_braces_ = $2;
} 
 | DATE  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE3;
    $$->expr_1_ = $3;
} 
 | DAY  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE4;
    $$->expr_1_ = $3;
} 
 | HOUR  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE5;
    $$->expr_1_ = $3;
} 
 | INSERT  '('  expr  ','  expr  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE6;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
    $$->expr_4_ = $9;
} 
 | INTERVAL  '('  expr  ','  expr  ')'  %prec INTERVAL {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE7;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | INTERVAL  '('  expr  ','  expr  ','  expr_list  ')'  %prec INTERVAL {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE8;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_list_ = $7;
} 
 | LEFT  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE9;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | MINUTE  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE10;
    $$->expr_1_ = $3;
} 
 | MONTH  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE11;
    $$->expr_1_ = $3;
} 
 | RIGHT  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE12;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | SECOND  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE13;
    $$->expr_1_ = $3;
} 
 | TIME  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE14;
    $$->expr_1_ = $3;
} 
 | TIMESTAMP  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE15;
    $$->expr_1_ = $3;
} 
 | TIMESTAMP  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE16;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | TRIM  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE17;
    $$->expr_1_ = $3;
} 
 | TRIM  '('  LEADING expr FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE18;
    $$->expr_1_ = $4;
    $$->expr_2_ = $6;
} 
 | TRIM  '('  TRAILING expr FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE19;
    $$->expr_1_ = $4;
    $$->expr_2_ = $6;
} 
 | TRIM  '('  BOTH expr FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE20;
    $$->expr_1_ = $4;
    $$->expr_2_ = $6;
} 
 | TRIM  '('  LEADING FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE21;
    $$->expr_1_ = $5;
} 
 | TRIM  '('  TRAILING FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE22;
    $$->expr_1_ = $5;
} 
 | TRIM  '('  BOTH FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE23;
    $$->expr_1_ = $5;
} 
 | TRIM  '('  expr FROM expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE24;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | USER  '('   ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE25;
} 
 | YEAR  '('  expr  ')' {
    $$ = new FunctionCallKeyword();
    $$->case_idx_ = CASE26;
    $$->expr_1_ = $3;
} 
 ;

function_call_nonkeyword:
    error function_call_nonkeyword { $$ = $2; } |
ADDDATE  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE0;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | ADDDATE  '('  expr  ','  INTERVAL expr interval  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE1;
    $$->expr_1_ = $3;
    $$->expr_2_ = $6;
    $$->interval_ = $7;
} 
 | CURDATE optional_braces {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE2;
    $$->optional_braces_ = $2;
} 
 | CURTIME func_datetime_precision {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE3;
    $$->func_datetime_precision_ = $2;
} 
 | DATE_ADD_INTERVAL  '('  expr  ','  INTERVAL expr interval  ')'  %prec INTERVAL {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE4;
    $$->expr_1_ = $3;
    $$->expr_2_ = $6;
    $$->interval_ = $7;
} 
 | DATE_SUB_INTERVAL  '('  expr  ','  INTERVAL expr interval  ')'  %prec INTERVAL {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE5;
    $$->expr_1_ = $3;
    $$->expr_2_ = $6;
    $$->interval_ = $7;
} 
 | EXTRACT  '('  interval FROM expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE6;
    $$->interval_ = $3;
    $$->expr_1_ = $5;
} 
 | GET_FORMAT  '('  date_time_type   ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE7;
    $$->date_time_type_ = $3;
    $$->expr_1_ = $5;
} 
 | now {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE8;
    $$->now_ = $1;
} 
 | POSITION  '('  bit_expr IN expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE9;
    $$->bit_expr_ = $3;
    $$->expr_1_ = $5;
} 
 | SUBDATE  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE10;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | SUBDATE  '('  expr  ','  INTERVAL expr interval  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE11;
    $$->expr_1_ = $3;
    $$->expr_2_ = $6;
    $$->interval_ = $7;
} 
 | SUBSTRING  '('  expr  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE12;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
} 
 | SUBSTRING  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE13;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | SUBSTRING  '('  expr FROM expr FOR expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE14;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
} 
 | SUBSTRING  '('  expr FROM expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE15;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | SYSDATE func_datetime_precision {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE16;
    $$->func_datetime_precision_ = $2;
} 
 | TIMESTAMP_ADD  '('  interval_time_stamp  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE17;
    $$->interval_time_stamp_ = $3;
    $$->expr_1_ = $5;
    $$->expr_2_ = $7;
} 
 | TIMESTAMP_DIFF  '('  interval_time_stamp  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE18;
    $$->interval_time_stamp_ = $3;
    $$->expr_1_ = $5;
    $$->expr_2_ = $7;
} 
 | UTC_DATE optional_braces {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE19;
    $$->optional_braces_ = $2;
} 
 | UTC_TIME func_datetime_precision {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE20;
    $$->func_datetime_precision_ = $2;
} 
 | UTC_TIMESTAMP func_datetime_precision {
    $$ = new FunctionCallNonkeyword();
    $$->case_idx_ = CASE21;
    $$->func_datetime_precision_ = $2;
} 
 ;

function_call_conflict:
    error function_call_conflict { $$ = $2; } |
ASCII  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE0;
    $$->expr_1_ = $3;
} 
 | CHARSET  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE1;
    $$->expr_1_ = $3;
} 
 | COALESCE  '('  expr_list  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE2;
    $$->expr_list_ = $3;
} 
 | COLLATION  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE3;
    $$->expr_1_ = $3;
} 
 | DATABASE  '('   ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE4;
} 
 | IF  '('  expr  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE5;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
} 
 | FORMAT  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE6;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | FORMAT  '('  expr  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE7;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
} 
 | MICROSECOND  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE8;
    $$->expr_1_ = $3;
} 
 | MOD  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE9;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | QUARTER  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE10;
    $$->expr_1_ = $3;
} 
 | REPEAT  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE11;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | REPLACE  '('  expr  ','  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE12;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
    $$->expr_3_ = $7;
} 
 | REVERSE  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE13;
    $$->expr_1_ = $3;
} 
 | ROW_COUNT  '('   ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE14;
} 
 | TRUNCATE  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE15;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | WEEK  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE16;
    $$->expr_1_ = $3;
} 
 | WEEK  '('  expr  ','  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE17;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | WEIGHT_STRING  '('  expr  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE18;
    $$->expr_1_ = $3;
} 
 | WEIGHT_STRING  '('  expr AS CHAR ws_num_codepoints  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE19;
    $$->expr_1_ = $3;
    $$->ws_num_codepoints_ = $6;
} 
 | WEIGHT_STRING  '('  expr AS BINARY ws_num_codepoints  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE20;
    $$->expr_1_ = $3;
    $$->ws_num_codepoints_ = $6;
} 
 | WEIGHT_STRING  '('  expr  ','  ulong_num  ','  ulong_num  ','  ulong_num  ')' {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE21;
    $$->expr_1_ = $3;
    $$->ulong_num_1_ = $5;
    $$->ulong_num_2_ = $7;
    $$->ulong_num_3_ = $9;
} 
 | geometry_function {
    $$ = new FunctionCallConflict();
    $$->case_idx_ = CASE22;
    $$->geometry_function_ = $1;
} 
 ;

geometry_function:
    error geometry_function { $$ = $2; } |
GEOMETRYCOLLECTION  '('  opt_expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE0;
    $$->opt_expr_list_ = $3;
} 
 | LINESTRING  '('  expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $3;
} 
 | MULTILINESTRING  '('  expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE2;
    $$->expr_list_ = $3;
} 
 | MULTIPOINT  '('  expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE3;
    $$->expr_list_ = $3;
} 
 | MULTIPOLYGON  '('  expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE4;
    $$->expr_list_ = $3;
} 
 | POINT  '('  expr  ','  expr  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE5;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 | POLYGON  '('  expr_list  ')' {
    $$ = new GeometryFunction();
    $$->case_idx_ = CASE6;
    $$->expr_list_ = $3;
} 
 ;

function_call_generic:
    error function_call_generic { $$ = $2; } |
ident_sys  '('  opt_udf_expr_list  ')' {
    $$ = new FunctionCallGeneric();
    $$->case_idx_ = CASE0;
    $$->ident_sys_ = $1;
    $$->opt_udf_expr_list_ = $3;
} 
 | ident  '.'  ident  '('  opt_expr_list  ')' {
    $$ = new FunctionCallGeneric();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
    $$->opt_expr_list_ = $5;
} 
 ;

fulltext_options:
    error fulltext_options { $$ = $2; } |
opt_natural_language_mode opt_query_expansion {
    $$ = new FulltextOptions();
    $$->case_idx_ = CASE0;
    $$->opt_natural_language_mode_ = $1;
    $$->opt_query_expansion_ = $2;
} 
 | IN BOOLEAN MODE {
    $$ = new FulltextOptions();
    $$->case_idx_ = CASE1;
} 
 ;

opt_natural_language_mode:
    error opt_natural_language_mode { $$ = $2; } |
 {
    $$ = new OptNaturalLanguageMode();
    $$->case_idx_ = CASE0;
} 
 | IN NATURAL LANGUAGE MODE {
    $$ = new OptNaturalLanguageMode();
    $$->case_idx_ = CASE1;
} 
 ;

opt_query_expansion:
    error opt_query_expansion { $$ = $2; } |
 {
    $$ = new OptQueryExpansion();
    $$->case_idx_ = CASE0;
} 
 | WITH QUERY EXPANSION {
    $$ = new OptQueryExpansion();
    $$->case_idx_ = CASE1;
} 
 ;

opt_udf_expr_list:
    error opt_udf_expr_list { $$ = $2; } |
 {
    $$ = new OptUdfExprList();
    $$->case_idx_ = CASE0;
} 
 | udf_expr_list {
    $$ = new OptUdfExprList();
    $$->case_idx_ = CASE1;
    $$->udf_expr_list_ = $1;
} 
 ;

udf_expr_list:
    error udf_expr_list { $$ = $2; } |
udf_expr {
    $$ = new UdfExprList();
    $$->case_idx_ = CASE0;
    $$->udf_expr_ = $1;
} 
 | udf_expr_list  ','  udf_expr {
    $$ = new UdfExprList();
    $$->case_idx_ = CASE1;
    $$->udf_expr_list_ = $1;
    $$->udf_expr_ = $3;
} 
 ;

udf_expr:
    error udf_expr { $$ = $2; } |
expr select_alias {
    $$ = new UdfExpr();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
    $$->select_alias_ = $2;
} 
 ;

set_function_specification:
    error set_function_specification { $$ = $2; } |
sum_expr {
    $$ = new SetFunctionSpecification();
    $$->case_idx_ = CASE0;
    $$->sum_expr_ = $1;
} 
 | grouping_operation {
    $$ = new SetFunctionSpecification();
    $$->case_idx_ = CASE1;
    $$->grouping_operation_ = $1;
} 
 ;

sum_expr:
    error sum_expr { $$ = $2; } |
AVG  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE0;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | AVG  '('  DISTINCT in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE1;
    $$->in_sum_expr_1_ = $4;
    $$->opt_windowing_clause_ = $6;
} 
 | BIT_AND   '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE2;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | BIT_OR   '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE3;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | JSON_ARRAYAGG  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE4;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | JSON_OBJECTAGG  '('  in_sum_expr  ','  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE5;
    $$->in_sum_expr_1_ = $3;
    $$->in_sum_expr_2_ = $5;
    $$->opt_windowing_clause_ = $7;
} 
 | BIT_XOR   '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE6;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | COUNT  '('  opt_all  '*'   ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE7;
    $$->opt_all_ = $3;
    $$->opt_windowing_clause_ = $6;
} 
 | COUNT  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE8;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | COUNT  '('  DISTINCT expr_list  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE9;
    $$->expr_list_ = $4;
    $$->opt_windowing_clause_ = $6;
} 
 | MIN  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE10;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | MIN  '('  DISTINCT in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE11;
    $$->in_sum_expr_1_ = $4;
    $$->opt_windowing_clause_ = $6;
} 
 | MAX  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE12;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | MAX  '('  DISTINCT in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE13;
    $$->in_sum_expr_1_ = $4;
    $$->opt_windowing_clause_ = $6;
} 
 | STD  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE14;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | VARIANCE  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE15;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | STDDEV_SAMP  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE16;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | VAR_SAMP  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE17;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | SUM  '('  in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE18;
    $$->in_sum_expr_1_ = $3;
    $$->opt_windowing_clause_ = $5;
} 
 | SUM  '('  DISTINCT in_sum_expr  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE19;
    $$->in_sum_expr_1_ = $4;
    $$->opt_windowing_clause_ = $6;
} 
 | GROUP_CONCAT  '('  opt_distinct expr_list opt_gorder_clause opt_gconcat_separator  ')'  opt_windowing_clause {
    $$ = new SumExpr();
    $$->case_idx_ = CASE20;
    $$->opt_distinct_ = $3;
    $$->expr_list_ = $4;
    $$->opt_gorder_clause_ = $5;
    $$->opt_gconcat_separator_ = $6;
    $$->opt_windowing_clause_ = $8;
} 
 ;

window_func_call:
    error window_func_call { $$ = $2; } |
ROW_NUMBER  '('   ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE0;
    $$->windowing_clause_ = $4;
} 
 | RANK  '('   ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE1;
    $$->windowing_clause_ = $4;
} 
 | DENSE_RANK  '('   ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE2;
    $$->windowing_clause_ = $4;
} 
 | CUME_DIST  '('   ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE3;
    $$->windowing_clause_ = $4;
} 
 | PERCENT_RANK  '('   ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE4;
    $$->windowing_clause_ = $4;
} 
 | NTILE  '('  simple_expr  ')'  windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE5;
    $$->simple_expr_ = $3;
    $$->windowing_clause_ = $5;
} 
 | LEAD  '('  expr opt_lead_lag_info  ')'  opt_null_treatment windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE6;
    $$->expr_ = $3;
    $$->opt_lead_lag_info_ = $4;
    $$->opt_null_treatment_ = $6;
    $$->windowing_clause_ = $7;
} 
 | LAG  '('  expr opt_lead_lag_info  ')'  opt_null_treatment windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE7;
    $$->expr_ = $3;
    $$->opt_lead_lag_info_ = $4;
    $$->opt_null_treatment_ = $6;
    $$->windowing_clause_ = $7;
} 
 | FIRST_VALUE  '('  expr  ')'  opt_null_treatment windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE8;
    $$->expr_ = $3;
    $$->opt_null_treatment_ = $5;
    $$->windowing_clause_ = $6;
} 
 | LAST_VALUE   '('  expr  ')'  opt_null_treatment windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE9;
    $$->expr_ = $3;
    $$->opt_null_treatment_ = $5;
    $$->windowing_clause_ = $6;
} 
 | NTH_VALUE  '('  expr  ','  simple_expr  ')'  opt_from_first_last opt_null_treatment windowing_clause {
    $$ = new WindowFuncCall();
    $$->case_idx_ = CASE10;
    $$->expr_ = $3;
    $$->simple_expr_ = $5;
    $$->opt_from_first_last_ = $7;
    $$->opt_null_treatment_ = $8;
    $$->windowing_clause_ = $9;
} 
 ;

opt_lead_lag_info:
    error opt_lead_lag_info { $$ = $2; } |
 {
    $$ = new OptLeadLagInfo();
    $$->case_idx_ = CASE0;
} 
 | ','  num_literal opt_ll_default {
    $$ = new OptLeadLagInfo();
    $$->case_idx_ = CASE1;
    $$->num_literal_ = $2;
    $$->opt_ll_default_ = $3;
} 
 | ','  param_marker opt_ll_default {
    $$ = new OptLeadLagInfo();
    $$->case_idx_ = CASE2;
    $$->param_marker_ = $2;
    $$->opt_ll_default_ = $3;
} 
 ;

opt_ll_default:
    error opt_ll_default { $$ = $2; } |
 {
    $$ = new OptLlDefault();
    $$->case_idx_ = CASE0;
} 
 | ','  expr {
    $$ = new OptLlDefault();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

opt_null_treatment:
    error opt_null_treatment { $$ = $2; } |
 {
    $$ = new OptNullTreatment();
    $$->case_idx_ = CASE0;
} 
 | RESPECT NULLS {
    $$ = new OptNullTreatment();
    $$->case_idx_ = CASE1;
} 
 | IGNORE NULLS {
    $$ = new OptNullTreatment();
    $$->case_idx_ = CASE2;
} 
 ;

opt_from_first_last:
    error opt_from_first_last { $$ = $2; } |
 {
    $$ = new OptFromFirstLast();
    $$->case_idx_ = CASE0;
} 
 | FROM FIRST {
    $$ = new OptFromFirstLast();
    $$->case_idx_ = CASE1;
} 
 | FROM LAST {
    $$ = new OptFromFirstLast();
    $$->case_idx_ = CASE2;
} 
 ;

opt_windowing_clause:
    error opt_windowing_clause { $$ = $2; } |
 {
    $$ = new OptWindowingClause();
    $$->case_idx_ = CASE0;
} 
 | windowing_clause {
    $$ = new OptWindowingClause();
    $$->case_idx_ = CASE1;
    $$->windowing_clause_ = $1;
} 
 ;

windowing_clause:
    error windowing_clause { $$ = $2; } |
OVER window_name_or_spec {
    $$ = new WindowingClause();
    $$->case_idx_ = CASE0;
    $$->window_name_or_spec_ = $2;
} 
 ;

window_name_or_spec:
    error window_name_or_spec { $$ = $2; } |
window_name {
    $$ = new WindowNameOrSpec();
    $$->case_idx_ = CASE0;
    $$->window_name_ = $1;
} 
 | window_spec {
    $$ = new WindowNameOrSpec();
    $$->case_idx_ = CASE1;
    $$->window_spec_ = $1;
} 
 ;

window_name:
    error window_name { $$ = $2; } |
ident {
    $$ = new WindowName();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 ;

window_spec:
    error window_spec { $$ = $2; } |
'('  window_spec_details  ')' {
    $$ = new WindowSpec();
    $$->case_idx_ = CASE0;
    $$->window_spec_details_ = $2;
} 
 ;

window_spec_details:
    error window_spec_details { $$ = $2; } |
opt_existing_window_name opt_partition_clause opt_window_order_by_clause opt_window_frame_clause {
    $$ = new WindowSpecDetails();
    $$->case_idx_ = CASE0;
    $$->opt_existing_window_name_ = $1;
    $$->opt_partition_clause_ = $2;
    $$->opt_window_order_by_clause_ = $3;
    $$->opt_window_frame_clause_ = $4;
} 
 ;

opt_existing_window_name:
    error opt_existing_window_name { $$ = $2; } |
 {
    $$ = new OptExistingWindowName();
    $$->case_idx_ = CASE0;
} 
 | window_name {
    $$ = new OptExistingWindowName();
    $$->case_idx_ = CASE1;
    $$->window_name_ = $1;
} 
 ;

opt_partition_clause:
    error opt_partition_clause { $$ = $2; } |
 {
    $$ = new OptPartitionClause();
    $$->case_idx_ = CASE0;
} 
 | PARTITION BY group_list {
    $$ = new OptPartitionClause();
    $$->case_idx_ = CASE1;
    $$->group_list_ = $3;
} 
 ;

opt_window_order_by_clause:
    error opt_window_order_by_clause { $$ = $2; } |
 {
    $$ = new OptWindowOrderByClause();
    $$->case_idx_ = CASE0;
} 
 | ORDER BY order_list {
    $$ = new OptWindowOrderByClause();
    $$->case_idx_ = CASE1;
    $$->order_list_ = $3;
} 
 ;

opt_window_frame_clause:
    error opt_window_frame_clause { $$ = $2; } |
 {
    $$ = new OptWindowFrameClause();
    $$->case_idx_ = CASE0;
} 
 | window_frame_units window_frame_extent opt_window_frame_exclusion {
    $$ = new OptWindowFrameClause();
    $$->case_idx_ = CASE1;
    $$->window_frame_units_ = $1;
    $$->window_frame_extent_ = $2;
    $$->opt_window_frame_exclusion_ = $3;
} 
 ;

window_frame_extent:
    error window_frame_extent { $$ = $2; } |
window_frame_start {
    $$ = new WindowFrameExtent();
    $$->case_idx_ = CASE0;
    $$->window_frame_start_ = $1;
} 
 | window_frame_between {
    $$ = new WindowFrameExtent();
    $$->case_idx_ = CASE1;
    $$->window_frame_between_ = $1;
} 
 ;

window_frame_start:
    error window_frame_start { $$ = $2; } |
UNBOUNDED PRECEDING {
    $$ = new WindowFrameStart();
    $$->case_idx_ = CASE0;
} 
 | num_literal PRECEDING {
    $$ = new WindowFrameStart();
    $$->case_idx_ = CASE1;
    $$->num_literal_ = $1;
} 
 | param_marker PRECEDING {
    $$ = new WindowFrameStart();
    $$->case_idx_ = CASE2;
    $$->param_marker_ = $1;
} 
 | INTERVAL expr interval PRECEDING {
    $$ = new WindowFrameStart();
    $$->case_idx_ = CASE3;
    $$->expr_ = $2;
    $$->interval_ = $3;
} 
 | CURRENT ROW {
    $$ = new WindowFrameStart();
    $$->case_idx_ = CASE4;
} 
 ;

window_frame_between:
    error window_frame_between { $$ = $2; } |
BETWEEN window_frame_bound AND window_frame_bound {
    $$ = new WindowFrameBetween();
    $$->case_idx_ = CASE0;
    $$->window_frame_bound_1_ = $2;
    $$->window_frame_bound_2_ = $4;
} 
 ;

window_frame_bound:
    error window_frame_bound { $$ = $2; } |
window_frame_start {
    $$ = new WindowFrameBound();
    $$->case_idx_ = CASE0;
    $$->window_frame_start_ = $1;
} 
 | UNBOUNDED FOLLOWING {
    $$ = new WindowFrameBound();
    $$->case_idx_ = CASE1;
} 
 | num_literal FOLLOWING {
    $$ = new WindowFrameBound();
    $$->case_idx_ = CASE2;
    $$->num_literal_ = $1;
} 
 | param_marker FOLLOWING {
    $$ = new WindowFrameBound();
    $$->case_idx_ = CASE3;
    $$->param_marker_ = $1;
} 
 | INTERVAL expr interval FOLLOWING {
    $$ = new WindowFrameBound();
    $$->case_idx_ = CASE4;
    $$->expr_ = $2;
    $$->interval_ = $3;
} 
 ;

opt_window_frame_exclusion:
    error opt_window_frame_exclusion { $$ = $2; } |
 {
    $$ = new OptWindowFrameExclusion();
    $$->case_idx_ = CASE0;
} 
 | EXCLUDE CURRENT ROW {
    $$ = new OptWindowFrameExclusion();
    $$->case_idx_ = CASE1;
} 
 | EXCLUDE GROUP {
    $$ = new OptWindowFrameExclusion();
    $$->case_idx_ = CASE2;
} 
 | EXCLUDE TIES {
    $$ = new OptWindowFrameExclusion();
    $$->case_idx_ = CASE3;
} 
 | EXCLUDE NO OTHERS {
    $$ = new OptWindowFrameExclusion();
    $$->case_idx_ = CASE4;
} 
 ;

window_frame_units:
    error window_frame_units { $$ = $2; } |
ROWS {
    $$ = new WindowFrameUnits();
    $$->case_idx_ = CASE0;
} 
 | RANGE {
    $$ = new WindowFrameUnits();
    $$->case_idx_ = CASE1;
} 
 | GROUPS {
    $$ = new WindowFrameUnits();
    $$->case_idx_ = CASE2;
} 
 ;

grouping_operation:
    error grouping_operation { $$ = $2; } |
GROUPING  '('  expr_list  ')' {
    $$ = new GroupingOperation();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 ;

variable:
    error variable { $$ = $2; } |
'@'  variable_aux {
    $$ = new Variable();
    $$->case_idx_ = CASE0;
    $$->variable_aux_ = $2;
} 
 ;

variable_aux:
    error variable_aux { $$ = $2; } |
ident_or_text SET_VAR expr {
    $$ = new VariableAux();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $1;
    $$->expr_ = $3;
} 
 | ident_or_text {
    $$ = new VariableAux();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $1;
} 
 | '@'  opt_var_ident_type ident_or_text opt_component {
    $$ = new VariableAux();
    $$->case_idx_ = CASE2;
    $$->opt_var_ident_type_ = $2;
    $$->ident_or_text_ = $3;
    $$->opt_component_ = $4;
} 
 ;

opt_distinct:
    error opt_distinct { $$ = $2; } |
 {
    $$ = new OptDistinct();
    $$->case_idx_ = CASE0;
} 
 | DISTINCT {
    $$ = new OptDistinct();
    $$->case_idx_ = CASE1;
} 
 ;

opt_gconcat_separator:
    error opt_gconcat_separator { $$ = $2; } |
 {
    $$ = new OptGconcatSeparator();
    $$->case_idx_ = CASE0;
} 
 | SEPARATOR text_string {
    $$ = new OptGconcatSeparator();
    $$->case_idx_ = CASE1;
    $$->text_string_ = $2;
} 
 ;

opt_gorder_clause:
    error opt_gorder_clause { $$ = $2; } |
 {
    $$ = new OptGorderClause();
    $$->case_idx_ = CASE0;
} 
 | ORDER BY gorder_list {
    $$ = new OptGorderClause();
    $$->case_idx_ = CASE1;
    $$->gorder_list_ = $3;
} 
 ;

gorder_list:
    error gorder_list { $$ = $2; } |
gorder_list  ','  order_expr {
    $$ = new GorderList();
    $$->case_idx_ = CASE0;
    $$->gorder_list_ = $1;
    $$->order_expr_ = $3;
} 
 | order_expr {
    $$ = new GorderList();
    $$->case_idx_ = CASE1;
    $$->order_expr_ = $1;
} 
 ;

in_sum_expr:
    error in_sum_expr { $$ = $2; } |
opt_all expr {
    $$ = new InSumExpr();
    $$->case_idx_ = CASE0;
    $$->opt_all_ = $1;
    $$->expr_ = $2;
} 
 ;

cast_type:
    error cast_type { $$ = $2; } |
BINARY opt_field_length {
    $$ = new CastType();
    $$->case_idx_ = CASE0;
    $$->opt_field_length_ = $2;
} 
 | CHAR opt_field_length opt_charset_with_opt_binary {
    $$ = new CastType();
    $$->case_idx_ = CASE1;
    $$->opt_field_length_ = $2;
    $$->opt_charset_with_opt_binary_ = $3;
} 
 | nchar opt_field_length {
    $$ = new CastType();
    $$->case_idx_ = CASE2;
    $$->nchar_ = $1;
    $$->opt_field_length_ = $2;
} 
 | intnum {
    $$ = new CastType();
    $$->case_idx_ = CASE3;
    $$->intnum_ = $1;
} 
 | DATE {
    $$ = new CastType();
    $$->case_idx_ = CASE4;
} 
 | TIME type_datetime_precision {
    $$ = new CastType();
    $$->case_idx_ = CASE5;
    $$->type_datetime_precision_ = $2;
} 
 | DATETIME type_datetime_precision {
    $$ = new CastType();
    $$->case_idx_ = CASE6;
    $$->type_datetime_precision_ = $2;
} 
 | DECIMAL float_options {
    $$ = new CastType();
    $$->case_idx_ = CASE7;
    $$->float_options_ = $2;
} 
 | JSON {
    $$ = new CastType();
    $$->case_idx_ = CASE8;
} 
 | real_type {
    $$ = new CastType();
    $$->case_idx_ = CASE9;
    $$->real_type_ = $1;
} 
 | FLOAT standard_float_options {
    $$ = new CastType();
    $$->case_idx_ = CASE10;
    $$->standard_float_options_ = $2;
} 
 ;

opt_expr_list:
    error opt_expr_list { $$ = $2; } |
 {
    $$ = new OptExprList();
    $$->case_idx_ = CASE0;
} 
 | expr_list {
    $$ = new OptExprList();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $1;
} 
 ;

expr_list:
    error expr_list { $$ = $2; } |
expr {
    $$ = new ExprList();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
} 
 | expr_list  ','  expr {
    $$ = new ExprList();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $1;
    $$->expr_ = $3;
} 
 ;

ident_list_arg:
    error ident_list_arg { $$ = $2; } |
ident_list {
    $$ = new IdentListArg();
    $$->case_idx_ = CASE0;
    $$->ident_list_ = $1;
} 
 | '('  ident_list  ')' {
    $$ = new IdentListArg();
    $$->case_idx_ = CASE1;
    $$->ident_list_ = $2;
} 
 ;

ident_list:
    error ident_list { $$ = $2; } |
simple_ident {
    $$ = new IdentList();
    $$->case_idx_ = CASE0;
    $$->simple_ident_ = $1;
} 
 | ident_list  ','  simple_ident {
    $$ = new IdentList();
    $$->case_idx_ = CASE1;
    $$->ident_list_ = $1;
    $$->simple_ident_ = $3;
} 
 ;

opt_expr:
    error opt_expr { $$ = $2; } |
 {
    $$ = new OptExpr();
    $$->case_idx_ = CASE0;
} 
 | expr {
    $$ = new OptExpr();
    $$->case_idx_ = CASE1;
    $$->expr_ = $1;
} 
 ;

opt_else:
    error opt_else { $$ = $2; } |
 {
    $$ = new OptElse();
    $$->case_idx_ = CASE0;
} 
 | ELSE expr {
    $$ = new OptElse();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

when_list:
    error when_list { $$ = $2; } |
WHEN expr THEN expr {
    $$ = new WhenList();
    $$->case_idx_ = CASE0;
    $$->expr_1_ = $2;
    $$->expr_2_ = $4;
} 
 | when_list WHEN expr THEN expr {
    $$ = new WhenList();
    $$->case_idx_ = CASE1;
    $$->when_list_ = $1;
    $$->expr_1_ = $3;
    $$->expr_2_ = $5;
} 
 ;

table_reference:
    error table_reference { $$ = $2; } |
table_factor {
    $$ = new TableReference();
    $$->case_idx_ = CASE0;
    $$->table_factor_ = $1;
} 
 | joined_table {
    $$ = new TableReference();
    $$->case_idx_ = CASE1;
    $$->joined_table_ = $1;
} 
 | /* empty */ {
    $$ = new TableReference();
    $$->case_idx_ = CASE2;
} 
 ;

esc_table_reference:
    error esc_table_reference { $$ = $2; } |
table_factor {
    $$ = new EscTableReference();
    $$->case_idx_ = CASE0;
    $$->table_factor_ = $1;
} 
 | joined_table {
    $$ = new EscTableReference();
    $$->case_idx_ = CASE1;
    $$->joined_table_ = $1;
} 
 ;

joined_table:
    error joined_table { $$ = $2; } |
table_reference inner_join_type table_reference ON expr {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE0;
    $$->table_reference_1_ = $1;
    $$->inner_join_type_ = $2;
    $$->table_reference_2_ = $3;
    $$->expr_ = $5;
} 
 | table_reference inner_join_type table_reference USING  '('  using_list  ')' {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE1;
    $$->table_reference_1_ = $1;
    $$->inner_join_type_ = $2;
    $$->table_reference_2_ = $3;
    $$->using_list_ = $6;
} 
 | table_reference outer_join_type table_reference ON expr {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE2;
    $$->table_reference_1_ = $1;
    $$->outer_join_type_ = $2;
    $$->table_reference_2_ = $3;
    $$->expr_ = $5;
} 
 | table_reference outer_join_type table_reference USING  '('  using_list  ')' {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE3;
    $$->table_reference_1_ = $1;
    $$->outer_join_type_ = $2;
    $$->table_reference_2_ = $3;
    $$->using_list_ = $6;
} 
 | table_reference inner_join_type table_reference %prec CONDITIONLESS_JOIN {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE4;
    $$->table_reference_1_ = $1;
    $$->inner_join_type_ = $2;
    $$->table_reference_2_ = $3;
} 
 | table_reference natural_join_type table_factor {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE5;
    $$->table_reference_1_ = $1;
    $$->natural_join_type_ = $2;
    $$->table_factor_ = $3;
} 
 ;

natural_join_type:
    error natural_join_type { $$ = $2; } |
NATURAL opt_inner JOIN {
    $$ = new NaturalJoinType();
    $$->case_idx_ = CASE0;
    $$->opt_inner_ = $2;
} 
 | NATURAL RIGHT opt_outer JOIN {
    $$ = new NaturalJoinType();
    $$->case_idx_ = CASE1;
    $$->opt_outer_ = $3;
} 
 | NATURAL LEFT opt_outer JOIN {
    $$ = new NaturalJoinType();
    $$->case_idx_ = CASE2;
    $$->opt_outer_ = $3;
} 
 ;

inner_join_type:
    error inner_join_type { $$ = $2; } |
JOIN {
    $$ = new InnerJoinType();
    $$->case_idx_ = CASE0;
} 
 | INNER JOIN {
    $$ = new InnerJoinType();
    $$->case_idx_ = CASE1;
} 
 | CROSS JOIN {
    $$ = new InnerJoinType();
    $$->case_idx_ = CASE2;
} 
 | STRAIGHT_JOIN {
    $$ = new InnerJoinType();
    $$->case_idx_ = CASE3;
} 
 ;

outer_join_type:
    error outer_join_type { $$ = $2; } |
LEFT opt_outer JOIN {
    $$ = new OuterJoinType();
    $$->case_idx_ = CASE0;
    $$->opt_outer_ = $2;
} 
 | RIGHT opt_outer JOIN {
    $$ = new OuterJoinType();
    $$->case_idx_ = CASE1;
    $$->opt_outer_ = $2;
} 
 ;

opt_inner:
    error opt_inner { $$ = $2; } |
 {
    $$ = new OptInner();
    $$->case_idx_ = CASE0;
} 
 | INNER {
    $$ = new OptInner();
    $$->case_idx_ = CASE1;
} 
 ;

opt_outer:
    error opt_outer { $$ = $2; } |
 {
    $$ = new OptOuter();
    $$->case_idx_ = CASE0;
} 
 | OUTER {
    $$ = new OptOuter();
    $$->case_idx_ = CASE1;
} 
 ;

opt_use_partition:
    error opt_use_partition { $$ = $2; } |
 {
    $$ = new OptUsePartition();
    $$->case_idx_ = CASE0;
} 
/*  | use_partition { */
/*     $$ = new OptUsePartition(); */
/*     $$->case_idx_ = CASE1; */
/*     $$->use_partition_ = $1; */
/* }  */
 ;

use_partition:
    error use_partition { $$ = $2; } |
PARTITION  '('  using_list  ')' {
    $$ = new UsePartition();
    $$->case_idx_ = CASE0;
    $$->using_list_ = $3;
} 
 ;

table_factor:
    error table_factor { $$ = $2; } |
single_table {
    $$ = new TableFactor();
    $$->case_idx_ = CASE0;
    $$->single_table_ = $1;
} 
 | single_table_parens {
    $$ = new TableFactor();
    $$->case_idx_ = CASE1;
    $$->single_table_parens_ = $1;
} 
 | derived_table {
    $$ = new TableFactor();
    $$->case_idx_ = CASE2;
    $$->derived_table_ = $1;
} 
 | joined_table_parens {
    $$ = new TableFactor();
    $$->case_idx_ = CASE3;
    $$->joined_table_parens_ = $1;
} 
 | table_reference_list_parens {
    $$ = new TableFactor();
    $$->case_idx_ = CASE4;
    $$->table_reference_list_parens_ = $1;
} 
 | table_function {
    $$ = new TableFactor();
    $$->case_idx_ = CASE5;
    $$->table_function_ = $1;
} 
 ;

table_reference_list_parens:
    error table_reference_list_parens { $$ = $2; } |
'('  table_reference_list_parens  ')' {
    $$ = new TableReferenceListParens();
    $$->case_idx_ = CASE0;
    $$->table_reference_list_parens_ = $2;
} 
 | '('  table_reference_list  ','  table_reference  ')' {
    $$ = new TableReferenceListParens();
    $$->case_idx_ = CASE1;
    $$->table_reference_list_ = $2;
    $$->table_reference_ = $4;
} 
 ;

single_table_parens:
    error single_table_parens { $$ = $2; } |
'('  single_table_parens  ')' {
    $$ = new SingleTableParens();
    $$->case_idx_ = CASE0;
    $$->single_table_parens_ = $2;
} 
 | '('  single_table  ')' {
    $$ = new SingleTableParens();
    $$->case_idx_ = CASE1;
    $$->single_table_ = $2;
} 
 ;

single_table:
    error single_table { $$ = $2; } |
table_ident opt_use_partition opt_table_alias opt_key_definition {
    $$ = new SingleTable();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $1;
    $$->opt_use_partition_ = $2;
    $$->opt_table_alias_ = $3;
    $$->opt_key_definition_ = $4;
    if($$){
        auto tmp1= $$->table_ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_1_;
            if(tmp2){
                auto tmp3= tmp2->ident_sys_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)8;
                }
            }
        }
    }


} 
 ;

joined_table_parens:
    error joined_table_parens { $$ = $2; } |
'('  joined_table_parens  ')' {
    $$ = new JoinedTableParens();
    $$->case_idx_ = CASE0;
    $$->joined_table_parens_ = $2;
} 
 | '('  joined_table  ')' {
    $$ = new JoinedTableParens();
    $$->case_idx_ = CASE1;
    $$->joined_table_ = $2;
} 
 ;

derived_table:
    error derived_table { $$ = $2; } |
table_subquery opt_table_alias opt_derived_column_list {
    $$ = new DerivedTable();
    $$->case_idx_ = CASE0;
    $$->table_subquery_ = $1;
    $$->opt_table_alias_ = $2;
    $$->opt_derived_column_list_ = $3;
} 
 | LATERAL table_subquery opt_table_alias opt_derived_column_list {
    $$ = new DerivedTable();
    $$->case_idx_ = CASE1;
    $$->table_subquery_ = $2;
    $$->opt_table_alias_ = $3;
    $$->opt_derived_column_list_ = $4;
} 
 ;

table_function:
    error table_function { $$ = $2; } |
JSON_TABLE  '('  expr  ','  text_string_sys columns_clause  ')'  opt_table_alias {
    $$ = new TableFunction();
    $$->case_idx_ = CASE0;
    $$->expr_ = $3;
    $$->text_string_sys_ = $5;
    $$->columns_clause_ = $6;
    $$->opt_table_alias_ = $8;
} 
 ;

columns_clause:
    error columns_clause { $$ = $2; } |
COLUMNS  '('  columns_list  ')' {
    $$ = new ColumnsClause();
    $$->case_idx_ = CASE0;
    $$->columns_list_ = $3;
} 
 ;

columns_list:
    error columns_list { $$ = $2; } |
jt_column {
    $$ = new ColumnsList();
    $$->case_idx_ = CASE0;
    $$->jt_column_ = $1;
} 
 | columns_list  ','  jt_column {
    $$ = new ColumnsList();
    $$->case_idx_ = CASE1;
    $$->columns_list_ = $1;
    $$->jt_column_ = $3;
} 
 ;

jt_column:
    error jt_column { $$ = $2; } |
ident FOR ORDINALITY {
    $$ = new JtColumn();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | ident type opt_collate jt_column_type PATH text_string_sys opt_on_empty_or_error {
    $$ = new JtColumn();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
    $$->type_ = $2;
    $$->opt_collate_ = $3;
    $$->jt_column_type_ = $4;
    $$->text_string_sys_ = $6;
    $$->opt_on_empty_or_error_ = $7;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | NESTED PATH text_string_sys columns_clause {
    $$ = new JtColumn();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_ = $3;
    $$->columns_clause_ = $4;
} 
 ;

jt_column_type:
    error jt_column_type { $$ = $2; } |
 {
    $$ = new JtColumnType();
    $$->case_idx_ = CASE0;
} 
 | EXISTS {
    $$ = new JtColumnType();
    $$->case_idx_ = CASE1;
} 
 ;

opt_on_empty_or_error:
    error opt_on_empty_or_error { $$ = $2; } |
 {
    $$ = new OptOnEmptyOrError();
    $$->case_idx_ = CASE0;
} 
 | opt_on_empty {
    $$ = new OptOnEmptyOrError();
    $$->case_idx_ = CASE1;
    $$->opt_on_empty_ = $1;
} 
 | opt_on_error {
    $$ = new OptOnEmptyOrError();
    $$->case_idx_ = CASE2;
    $$->opt_on_error_ = $1;
} 
 | opt_on_empty opt_on_error {
    $$ = new OptOnEmptyOrError();
    $$->case_idx_ = CASE3;
    $$->opt_on_empty_ = $1;
    $$->opt_on_error_ = $2;
} 
 | opt_on_error opt_on_empty {
    $$ = new OptOnEmptyOrError();
    $$->case_idx_ = CASE4;
    $$->opt_on_error_ = $1;
    $$->opt_on_empty_ = $2;
} 
 ;

opt_on_empty:
    error opt_on_empty { $$ = $2; } |
jt_on_response ON EMPTY {
    $$ = new OptOnEmpty();
    $$->case_idx_ = CASE0;
    $$->jt_on_response_ = $1;
} 
 ;

opt_on_error:
    error opt_on_error { $$ = $2; } |
jt_on_response ON ERROR {
    $$ = new OptOnError();
    $$->case_idx_ = CASE0;
    $$->jt_on_response_ = $1;
} 
 ;

jt_on_response:
    error jt_on_response { $$ = $2; } |
ERROR {
    $$ = new JtOnResponse();
    $$->case_idx_ = CASE0;
} 
 | NULL {
    $$ = new JtOnResponse();
    $$->case_idx_ = CASE1;
} 
 | DEFAULT text_string_sys {
    $$ = new JtOnResponse();
    $$->case_idx_ = CASE2;
    $$->text_string_sys_ = $2;
} 
 ;

index_hint_clause:
    error index_hint_clause { $$ = $2; } |
 {
    $$ = new IndexHintClause();
    $$->case_idx_ = CASE0;
} 
 | FOR JOIN {
    $$ = new IndexHintClause();
    $$->case_idx_ = CASE1;
} 
 | FOR ORDER BY {
    $$ = new IndexHintClause();
    $$->case_idx_ = CASE2;
} 
 | FOR GROUP BY {
    $$ = new IndexHintClause();
    $$->case_idx_ = CASE3;
} 
 ;

index_hint_type:
    error index_hint_type { $$ = $2; } |
FORCE {
    $$ = new IndexHintType();
    $$->case_idx_ = CASE0;
} 
 | IGNORE {
    $$ = new IndexHintType();
    $$->case_idx_ = CASE1;
} 
 ;

index_hint_definition:
    error index_hint_definition { $$ = $2; } |
index_hint_type key_or_index index_hint_clause  '('  key_usage_list  ')' {
    $$ = new IndexHintDefinition();
    $$->case_idx_ = CASE0;
    $$->index_hint_type_ = $1;
    $$->key_or_index_ = $2;
    $$->index_hint_clause_ = $3;
    $$->key_usage_list_ = $5;
} 
 | USE key_or_index index_hint_clause  '('  opt_key_usage_list  ')' {
    $$ = new IndexHintDefinition();
    $$->case_idx_ = CASE1;
    $$->key_or_index_ = $2;
    $$->index_hint_clause_ = $3;
    $$->opt_key_usage_list_ = $5;
} 
 ;

index_hints_list:
    error index_hints_list { $$ = $2; } |
index_hint_definition {
    $$ = new IndexHintsList();
    $$->case_idx_ = CASE0;
    $$->index_hint_definition_ = $1;
} 
 | index_hints_list index_hint_definition {
    $$ = new IndexHintsList();
    $$->case_idx_ = CASE1;
    $$->index_hints_list_ = $1;
    $$->index_hint_definition_ = $2;
} 
 ;

opt_index_hints_list:
    error opt_index_hints_list { $$ = $2; } |
 {
    $$ = new OptIndexHintsList();
    $$->case_idx_ = CASE0;
} 
 | index_hints_list {
    $$ = new OptIndexHintsList();
    $$->case_idx_ = CASE1;
    $$->index_hints_list_ = $1;
} 
 ;

opt_key_definition:
    error opt_key_definition { $$ = $2; } |
opt_index_hints_list {
    $$ = new OptKeyDefinition();
    $$->case_idx_ = CASE0;
    $$->opt_index_hints_list_ = $1;
} 
 ;

opt_key_usage_list:
    error opt_key_usage_list { $$ = $2; } |
 {
    $$ = new OptKeyUsageList();
    $$->case_idx_ = CASE0;
} 
 | key_usage_list {
    $$ = new OptKeyUsageList();
    $$->case_idx_ = CASE1;
    $$->key_usage_list_ = $1;
} 
 ;

key_usage_element:
    error key_usage_element { $$ = $2; } |
ident {
    $$ = new KeyUsageElement();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | PRIMARY {
    $$ = new KeyUsageElement();
    $$->case_idx_ = CASE1;
} 
 ;

key_usage_list:
    error key_usage_list { $$ = $2; } |
key_usage_element {
    $$ = new KeyUsageList();
    $$->case_idx_ = CASE0;
    $$->key_usage_element_ = $1;
} 
 | key_usage_list  ','  key_usage_element {
    $$ = new KeyUsageList();
    $$->case_idx_ = CASE1;
    $$->key_usage_list_ = $1;
    $$->key_usage_element_ = $3;
} 
 ;

using_list:
    error using_list { $$ = $2; } |
ident_string_list {
    $$ = new UsingList();
    $$->case_idx_ = CASE0;
    $$->ident_string_list_ = $1;
} 
 ;

ident_string_list:
    error ident_string_list { $$ = $2; } |
ident {
    $$ = new IdentStringList();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | ident_string_list  ','  ident {
    $$ = new IdentStringList();
    $$->case_idx_ = CASE1;
    $$->ident_string_list_ = $1;
    $$->ident_ = $3;
} 
 ;

interval:
    error interval { $$ = $2; } |
interval_time_stamp {
    $$ = new Interval();
    $$->case_idx_ = CASE0;
    $$->interval_time_stamp_ = $1;
} 
 | DAY_HOUR {
    $$ = new Interval();
    $$->case_idx_ = CASE1;
} 
 | DAY_MICROSECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE2;
} 
 | DAY_MINUTE {
    $$ = new Interval();
    $$->case_idx_ = CASE3;
} 
 | DAY_SECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE4;
} 
 | HOUR_MICROSECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE5;
} 
 | HOUR_MINUTE {
    $$ = new Interval();
    $$->case_idx_ = CASE6;
} 
 | HOUR_SECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE7;
} 
 | MINUTE_MICROSECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE8;
} 
 | MINUTE_SECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE9;
} 
 | SECOND_MICROSECOND {
    $$ = new Interval();
    $$->case_idx_ = CASE10;
} 
 | YEAR_MONTH {
    $$ = new Interval();
    $$->case_idx_ = CASE11;
} 
 ;

interval_time_stamp:
    error interval_time_stamp { $$ = $2; } |
DAY {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE0;
} 
 | WEEK {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE1;
} 
 | HOUR {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE2;
} 
 | MINUTE {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE3;
} 
 | MONTH {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE4;
} 
 | QUARTER {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE5;
} 
 | SECOND {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE6;
} 
 | MICROSECOND {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE7;
} 
 | YEAR {
    $$ = new IntervalTimeStamp();
    $$->case_idx_ = CASE8;
} 
 ;

date_time_type:
    error date_time_type { $$ = $2; } |
DATE {
    $$ = new DateTimeType();
    $$->case_idx_ = CASE0;
} 
 | TIME {
    $$ = new DateTimeType();
    $$->case_idx_ = CASE1;
} 
 | TIMESTAMP {
    $$ = new DateTimeType();
    $$->case_idx_ = CASE2;
} 
 | DATETIME {
    $$ = new DateTimeType();
    $$->case_idx_ = CASE3;
} 
 ;

opt_as:
    error opt_as { $$ = $2; } |
 {
    $$ = new OptAs();
    $$->case_idx_ = CASE0;
} 
 | AS {
    $$ = new OptAs();
    $$->case_idx_ = CASE1;
} 
 ;

opt_table_alias:
    error opt_table_alias { $$ = $2; } |
 {
    $$ = new OptTableAlias();
    $$->case_idx_ = CASE0;
} 
 | opt_as ident {
    $$ = new OptTableAlias();
    $$->case_idx_ = CASE1;
    $$->opt_as_ = $1;
    $$->ident_ = $2;
} 
 ;

opt_all:
    error opt_all { $$ = $2; } |
 {
    $$ = new OptAll();
    $$->case_idx_ = CASE0;
} 
 | ALL {
    $$ = new OptAll();
    $$->case_idx_ = CASE1;
} 
 ;

opt_where_clause:
    error opt_where_clause { $$ = $2; } |
 {
    $$ = new OptWhereClause();
    $$->case_idx_ = CASE0;
} 
 | where_clause {
    $$ = new OptWhereClause();
    $$->case_idx_ = CASE1;
    $$->where_clause_ = $1;
} 
 ;

where_clause:
    error where_clause { $$ = $2; } |
WHERE expr {
    $$ = new WhereClause();
    $$->case_idx_ = CASE0;
    $$->expr_ = $2;
} 
 ;

opt_having_clause:
    error opt_having_clause { $$ = $2; } |
 {
    $$ = new OptHavingClause();
    $$->case_idx_ = CASE0;
} 
 | HAVING expr {
    $$ = new OptHavingClause();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

with_clause:
    error with_clause { $$ = $2; } |
WITH with_list {
    $$ = new WithClause();
    $$->case_idx_ = CASE0;
    $$->with_list_ = $2;
} 
 | WITH RECURSIVE with_list {
    $$ = new WithClause();
    $$->case_idx_ = CASE1;
    $$->with_list_ = $3;
} 
 ;

with_list:
    error with_list { $$ = $2; } |
with_list  ','  common_table_expr {
    $$ = new WithList();
    $$->case_idx_ = CASE0;
    $$->with_list_ = $1;
    $$->common_table_expr_ = $3;
} 
 | common_table_expr {
    $$ = new WithList();
    $$->case_idx_ = CASE1;
    $$->common_table_expr_ = $1;
} 
 ;

common_table_expr:
    error common_table_expr { $$ = $2; } |
ident opt_derived_column_list AS table_subquery {
    $$ = new CommonTableExpr();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->opt_derived_column_list_ = $2;
    $$->table_subquery_ = $4;
} 
 ;

opt_derived_column_list:
    error opt_derived_column_list { $$ = $2; } |
 {
    $$ = new OptDerivedColumnList();
    $$->case_idx_ = CASE0;
} 
 | '('  simple_ident_list  ')' {
    $$ = new OptDerivedColumnList();
    $$->case_idx_ = CASE1;
    $$->simple_ident_list_ = $2;
} 
 ;

simple_ident_list:
    error simple_ident_list { $$ = $2; } |
ident {
    $$ = new SimpleIdentList();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | simple_ident_list  ','  ident {
    $$ = new SimpleIdentList();
    $$->case_idx_ = CASE1;
    $$->simple_ident_list_ = $1;
    $$->ident_ = $3;
} 
 ;

opt_window_clause:
    error opt_window_clause { $$ = $2; } |
 {
    $$ = new OptWindowClause();
    $$->case_idx_ = CASE0;
} 
 | WINDOW window_definition_list {
    $$ = new OptWindowClause();
    $$->case_idx_ = CASE1;
    $$->window_definition_list_ = $2;
} 
 ;

window_definition_list:
    error window_definition_list { $$ = $2; } |
window_definition {
    $$ = new WindowDefinitionList();
    $$->case_idx_ = CASE0;
    $$->window_definition_ = $1;
} 
 | window_definition_list  ','  window_definition {
    $$ = new WindowDefinitionList();
    $$->case_idx_ = CASE1;
    $$->window_definition_list_ = $1;
    $$->window_definition_ = $3;
} 
 ;

window_definition:
    error window_definition { $$ = $2; } |
window_name AS window_spec {
    $$ = new WindowDefinition();
    $$->case_idx_ = CASE0;
    $$->window_name_ = $1;
    $$->window_spec_ = $3;
} 
 ;

opt_group_clause:
    error opt_group_clause { $$ = $2; } |
 {
    $$ = new OptGroupClause();
    $$->case_idx_ = CASE0;
} 
 | GROUP BY group_list olap_opt {
    $$ = new OptGroupClause();
    $$->case_idx_ = CASE1;
    $$->group_list_ = $3;
    $$->olap_opt_ = $4;
} 
 ;

group_list:
    error group_list { $$ = $2; } |
group_list  ','  grouping_expr {
    $$ = new GroupList();
    $$->case_idx_ = CASE0;
    $$->group_list_ = $1;
    $$->grouping_expr_ = $3;
} 
 | grouping_expr {
    $$ = new GroupList();
    $$->case_idx_ = CASE1;
    $$->grouping_expr_ = $1;
} 
 ;

olap_opt:
    error olap_opt { $$ = $2; } |
 {
    $$ = new OlapOpt();
    $$->case_idx_ = CASE0;
} 
 | WITH_ROLLUP {
    $$ = new OlapOpt();
    $$->case_idx_ = CASE1;
} 
 ;

alter_order_list:
    error alter_order_list { $$ = $2; } |
alter_order_list  ','  alter_order_item {
    $$ = new AlterOrderList();
    $$->case_idx_ = CASE0;
    $$->alter_order_list_ = $1;
    $$->alter_order_item_ = $3;
} 
 | alter_order_item {
    $$ = new AlterOrderList();
    $$->case_idx_ = CASE1;
    $$->alter_order_item_ = $1;
} 
 ;

alter_order_item:
    error alter_order_item { $$ = $2; } |
simple_ident_nospvar opt_ordering_direction {
    $$ = new AlterOrderItem();
    $$->case_idx_ = CASE0;
    $$->simple_ident_nospvar_ = $1;
    $$->opt_ordering_direction_ = $2;
} 
 ;

opt_order_clause:
    error opt_order_clause { $$ = $2; } |
 {
    $$ = new OptOrderClause();
    $$->case_idx_ = CASE0;
} 
 | order_clause {
    $$ = new OptOrderClause();
    $$->case_idx_ = CASE1;
    $$->order_clause_ = $1;
} 
 ;

order_clause:
    error order_clause { $$ = $2; } |
ORDER BY order_list {
    $$ = new OrderClause();
    $$->case_idx_ = CASE0;
    $$->order_list_ = $3;
} 
 ;

order_list:
    error order_list { $$ = $2; } |
order_list  ','  order_expr {
    $$ = new OrderList();
    $$->case_idx_ = CASE0;
    $$->order_list_ = $1;
    $$->order_expr_ = $3;
} 
 | order_expr {
    $$ = new OrderList();
    $$->case_idx_ = CASE1;
    $$->order_expr_ = $1;
} 
 ;

opt_ordering_direction:
    error opt_ordering_direction { $$ = $2; } |
 {
    $$ = new OptOrderingDirection();
    $$->case_idx_ = CASE0;
} 
 | ordering_direction {
    $$ = new OptOrderingDirection();
    $$->case_idx_ = CASE1;
    $$->ordering_direction_ = $1;
} 
 ;

ordering_direction:
    error ordering_direction { $$ = $2; } |
ASC {
    $$ = new OrderingDirection();
    $$->case_idx_ = CASE0;
} 
 | DESC {
    $$ = new OrderingDirection();
    $$->case_idx_ = CASE1;
} 
 ;

opt_limit_clause:
    error opt_limit_clause { $$ = $2; } |
 {
    $$ = new OptLimitClause();
    $$->case_idx_ = CASE0;
} 
 | limit_clause {
    $$ = new OptLimitClause();
    $$->case_idx_ = CASE1;
    $$->limit_clause_ = $1;
} 
 ;

limit_clause:
    error limit_clause { $$ = $2; } |
LIMIT limit_options {
    $$ = new LimitClause();
    $$->case_idx_ = CASE0;
    $$->limit_options_ = $2;
} 
 ;

limit_options:
    error limit_options { $$ = $2; } |
limit_option {
    $$ = new LimitOptions();
    $$->case_idx_ = CASE0;
    $$->limit_option_1_ = $1;
} 
 | limit_option  ','  limit_option {
    $$ = new LimitOptions();
    $$->case_idx_ = CASE1;
    $$->limit_option_1_ = $1;
    $$->limit_option_2_ = $3;
} 
 | limit_option OFFSET limit_option {
    $$ = new LimitOptions();
    $$->case_idx_ = CASE2;
    $$->limit_option_1_ = $1;
    $$->limit_option_2_ = $3;
} 
 ;

limit_option:
    error limit_option { $$ = $2; } |
ident {
    $$ = new LimitOption();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | param_marker {
    $$ = new LimitOption();
    $$->case_idx_ = CASE1;
    $$->param_marker_ = $1;
} 
 | intnum {
    $$ = new LimitOption();
    $$->case_idx_ = CASE2;
    $$->intnum_ = $1;
} 
 ;

opt_simple_limit:
    error opt_simple_limit { $$ = $2; } |
 {
    $$ = new OptSimpleLimit();
    $$->case_idx_ = CASE0;
} 
 | LIMIT limit_option {
    $$ = new OptSimpleLimit();
    $$->case_idx_ = CASE1;
    $$->limit_option_ = $2;
} 
 ;

ulong_num:
    error ulong_num { $$ = $2; } |
hex_string_value {
    $$ = new UlongNum();
    $$->case_idx_ = CASE0;
    $$->hex_string_value_ = $1;
} 
 | intnum {
    $$ = new UlongNum();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $1;
} 
 | decimal_val {
    $$ = new UlongNum();
    $$->case_idx_ = CASE2;
    $$->decimal_val_ = $1;
} 
 ;

real_ulong_num:
    error real_ulong_num { $$ = $2; } |
hex_string_value {
    $$ = new RealUlongNum();
    $$->case_idx_ = CASE0;
    $$->hex_string_value_ = $1;
} 
 | intnum {
    $$ = new RealUlongNum();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $1;
} 
 | dec_num_error {
    $$ = new RealUlongNum();
    $$->case_idx_ = CASE2;
    $$->dec_num_error_ = $1;
} 
 ;

ulonglong_num:
    error ulonglong_num { $$ = $2; } |
intnum {
    $$ = new UlonglongNum();
    $$->case_idx_ = CASE0;
    $$->intnum_ = $1;
} 
 | decimal_val {
    $$ = new UlonglongNum();
    $$->case_idx_ = CASE1;
    $$->decimal_val_ = $1;
} 
 ;

real_ulonglong_num:
    error real_ulonglong_num { $$ = $2; } |
hex_string_value {
    $$ = new RealUlonglongNum();
    $$->case_idx_ = CASE0;
    $$->hex_string_value_ = $1;
} 
 | intnum {
    $$ = new RealUlonglongNum();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $1;
} 
 | dec_num_error {
    $$ = new RealUlonglongNum();
    $$->case_idx_ = CASE2;
    $$->dec_num_error_ = $1;
} 
 ;

dec_num_error:
    error dec_num_error { $$ = $2; } |
dec_num {
    $$ = new DecNumError();
    $$->case_idx_ = CASE0;
    $$->dec_num_ = $1;
} 
 ;

dec_num:
    error dec_num { $$ = $2; } |
decimal_val {
    $$ = new DecNum();
    $$->case_idx_ = CASE0;
    $$->decimal_val_ = $1;
} 
 ;

select_var_list:
    error select_var_list { $$ = $2; } |
select_var_list  ','  select_var_ident {
    $$ = new SelectVarList();
    $$->case_idx_ = CASE0;
    $$->select_var_list_ = $1;
    $$->select_var_ident_ = $3;
} 
 | select_var_ident {
    $$ = new SelectVarList();
    $$->case_idx_ = CASE1;
    $$->select_var_ident_ = $1;
} 
 ;

select_var_ident:
    error select_var_ident { $$ = $2; } |
'@'  ident_or_text {
    $$ = new SelectVarIdent();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $2;
} 
 | ident_or_text {
    $$ = new SelectVarIdent();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $1;
} 
 ;

into_clause:
    error into_clause { $$ = $2; } |
INTO into_destination {
    $$ = new IntoClause();
    $$->case_idx_ = CASE0;
    $$->into_destination_ = $2;
} 
 ;

into_destination:
    error into_destination { $$ = $2; } |
OUTFILE text_string_filesystem opt_load_data_charset opt_field_term opt_line_term {
    $$ = new IntoDestination();
    $$->case_idx_ = CASE0;
    $$->text_string_filesystem_ = $2;
    $$->opt_load_data_charset_ = $3;
    $$->opt_field_term_ = $4;
    $$->opt_line_term_ = $5;
} 
 | DUMPFILE text_string_filesystem {
    $$ = new IntoDestination();
    $$->case_idx_ = CASE1;
    $$->text_string_filesystem_ = $2;
} 
 | select_var_list {
    $$ = new IntoDestination();
    $$->case_idx_ = CASE2;
    $$->select_var_list_ = $1;
} 
 ;

do_stmt:
    error do_stmt { $$ = $2; } |
DO empty_select_options select_item_list {
    $$ = new DoStmt();
    $$->case_idx_ = CASE0;
    $$->empty_select_options_ = $2;
    $$->select_item_list_ = $3;
} 
 ;

empty_select_options:
    error empty_select_options { $$ = $2; } |
 {
    $$ = new EmptySelectOptions();
    $$->case_idx_ = CASE0;
} 
 ;

drop_table_stmt:
    error drop_table_stmt { $$ = $2; } |
DROP opt_temporary table_or_tables if_exists table_list opt_restrict {
    $$ = new DropTableStmt();
    $$->case_idx_ = CASE0;
    $$->opt_temporary_ = $2;
    $$->table_or_tables_ = $3;
    $$->if_exists_ = $4;
    $$->table_list_ = $5;
    $$->opt_restrict_ = $6;
} 
 ;

drop_index_stmt:
    error drop_index_stmt { $$ = $2; } |
DROP INDEX ident ON table_ident opt_index_lock_and_algorithm {
    $$ = new DropIndexStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
    $$->table_ident_ = $5;
    $$->opt_index_lock_and_algorithm_ = $6;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

drop_database_stmt:
    error drop_database_stmt { $$ = $2; } |
DROP DATABASE if_exists ident {
    $$ = new DropDatabaseStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->ident_ = $4;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

drop_function_stmt:
    error drop_function_stmt { $$ = $2; } |
DROP FUNCTION if_exists ident  '.'  ident {
    $$ = new DropFunctionStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->ident_1_ = $4;
    $$->ident_2_ = $6;

    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }
if($$){
        auto tmp1= $$->ident_2_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | DROP FUNCTION if_exists ident {
    $$ = new DropFunctionStmt();
    $$->case_idx_ = CASE1;
    $$->if_exists_ = $3;
    $$->ident_1_ = $4;
    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

drop_resource_group_stmt:
    error drop_resource_group_stmt { $$ = $2; } |
DROP RESOURCE GROUP ident opt_force {
    $$ = new DropResourceGroupStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->opt_force_ = $5;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

drop_procedure_stmt:
    error drop_procedure_stmt { $$ = $2; } |
DROP PROCEDURE if_exists sp_name {
    $$ = new DropProcedureStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->sp_name_ = $4;
} 
 ;

drop_user_stmt:
    error drop_user_stmt { $$ = $2; } |
DROP USER if_exists user_list {
    $$ = new DropUserStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->user_list_ = $4;
} 
 ;

drop_view_stmt:
    error drop_view_stmt { $$ = $2; } |
DROP VIEW if_exists table_list opt_restrict {
    $$ = new DropViewStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->table_list_ = $4;
    $$->opt_restrict_ = $5;
} 
 ;

drop_event_stmt:
    error drop_event_stmt { $$ = $2; } |
DROP EVENT if_exists sp_name {
    $$ = new DropEventStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->sp_name_ = $4;
} 
 ;

drop_trigger_stmt:
    error drop_trigger_stmt { $$ = $2; } |
DROP TRIGGER if_exists sp_name {
    $$ = new DropTriggerStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->sp_name_ = $4;
} 
 ;

drop_tablespace_stmt:
    error drop_tablespace_stmt { $$ = $2; } |
DROP TABLESPACE ident opt_drop_ts_options {
    $$ = new DropTablespaceStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
    $$->opt_drop_ts_options_ = $4;
} 
 ;

drop_undo_tablespace_stmt:
    error drop_undo_tablespace_stmt { $$ = $2; } |
DROP UNDO TABLESPACE ident opt_undo_tablespace_options {
    $$ = new DropUndoTablespaceStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->opt_undo_tablespace_options_ = $5;
} 
 ;

drop_logfile_stmt:
    error drop_logfile_stmt { $$ = $2; } |
DROP LOGFILE GROUP ident opt_drop_ts_options {
    $$ = new DropLogfileStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
    $$->opt_drop_ts_options_ = $5;
} 
 ;

drop_server_stmt:
    error drop_server_stmt { $$ = $2; } |
DROP SERVER if_exists ident_or_text {
    $$ = new DropServerStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->ident_or_text_ = $4;
} 
 ;

drop_srs_stmt:
    error drop_srs_stmt { $$ = $2; } |
DROP SPATIAL REFERENCE SYSTEM if_exists real_ulonglong_num {
    $$ = new DropSrsStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $5;
    $$->real_ulonglong_num_ = $6;
} 
 ;

drop_role_stmt:
    error drop_role_stmt { $$ = $2; } |
DROP ROLE if_exists role_list {
    $$ = new DropRoleStmt();
    $$->case_idx_ = CASE0;
    $$->if_exists_ = $3;
    $$->role_list_ = $4;
} 
 ;

table_list:
    error table_list { $$ = $2; } |
table_ident {
    $$ = new TableList();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $1;
} 
 | table_list  ','  table_ident {
    $$ = new TableList();
    $$->case_idx_ = CASE1;
    $$->table_list_ = $1;
    $$->table_ident_ = $3;
} 
 ;

table_alias_ref_list:
    error table_alias_ref_list { $$ = $2; } |
table_ident_opt_wild {
    $$ = new TableAliasRefList();
    $$->case_idx_ = CASE0;
    $$->table_ident_opt_wild_ = $1;
} 
 | table_alias_ref_list  ','  table_ident_opt_wild {
    $$ = new TableAliasRefList();
    $$->case_idx_ = CASE1;
    $$->table_alias_ref_list_ = $1;
    $$->table_ident_opt_wild_ = $3;
} 
 ;

if_exists:
    error if_exists { $$ = $2; } |
 {
    $$ = new IfExists();
    $$->case_idx_ = CASE0;
} 
 | IF EXISTS {
    $$ = new IfExists();
    $$->case_idx_ = CASE1;
} 
 ;

opt_temporary:
    error opt_temporary { $$ = $2; } |
 {
    $$ = new OptTemporary();
    $$->case_idx_ = CASE0;
} 
 | TEMPORARY {
    $$ = new OptTemporary();
    $$->case_idx_ = CASE1;
} 
 ;

opt_drop_ts_options:
    error opt_drop_ts_options { $$ = $2; } |
 {
    $$ = new OptDropTsOptions();
    $$->case_idx_ = CASE0;
} 
 | drop_ts_option_list {
    $$ = new OptDropTsOptions();
    $$->case_idx_ = CASE1;
    $$->drop_ts_option_list_ = $1;
} 
 ;

drop_ts_option_list:
    error drop_ts_option_list { $$ = $2; } |
drop_ts_option {
    $$ = new DropTsOptionList();
    $$->case_idx_ = CASE0;
    $$->drop_ts_option_ = $1;
} 
 | drop_ts_option_list opt_comma drop_ts_option {
    $$ = new DropTsOptionList();
    $$->case_idx_ = CASE1;
    $$->drop_ts_option_list_ = $1;
    $$->opt_comma_ = $2;
    $$->drop_ts_option_ = $3;
} 
 ;

drop_ts_option:
    error drop_ts_option { $$ = $2; } |
ts_option_engine {
    $$ = new DropTsOption();
    $$->case_idx_ = CASE0;
    $$->ts_option_engine_ = $1;
} 
 | ts_option_wait {
    $$ = new DropTsOption();
    $$->case_idx_ = CASE1;
    $$->ts_option_wait_ = $1;
} 
 ;

insert_stmt:
    error insert_stmt { $$ = $2; } |
INSERT insert_lock_option opt_ignore opt_into table_ident opt_use_partition insert_from_constructor opt_insert_update_list {
    $$ = new InsertStmt();
    $$->case_idx_ = CASE0;
    $$->insert_lock_option_ = $2;
    $$->opt_ignore_ = $3;
    $$->opt_into_ = $4;
    $$->table_ident_ = $5;
    $$->opt_use_partition_ = $6;
    $$->insert_from_constructor_ = $7;
    $$->opt_insert_update_list_ = $8;
} 
 | INSERT insert_lock_option opt_ignore opt_into table_ident opt_use_partition SET update_list opt_insert_update_list {
    $$ = new InsertStmt();
    $$->case_idx_ = CASE1;
    $$->insert_lock_option_ = $2;
    $$->opt_ignore_ = $3;
    $$->opt_into_ = $4;
    $$->table_ident_ = $5;
    $$->opt_use_partition_ = $6;
    $$->update_list_ = $8;
    $$->opt_insert_update_list_ = $9;
} 
 | INSERT insert_lock_option opt_ignore opt_into table_ident opt_use_partition insert_query_expression opt_insert_update_list {
    $$ = new InsertStmt();
    $$->case_idx_ = CASE2;
    $$->insert_lock_option_ = $2;
    $$->opt_ignore_ = $3;
    $$->opt_into_ = $4;
    $$->table_ident_ = $5;
    $$->opt_use_partition_ = $6;
    $$->insert_query_expression_ = $7;
    $$->opt_insert_update_list_ = $8;
} 
 ;

replace_stmt:
    error replace_stmt { $$ = $2; } |
REPLACE replace_lock_option opt_into table_ident opt_use_partition insert_from_constructor {
    $$ = new ReplaceStmt();
    $$->case_idx_ = CASE0;
    $$->replace_lock_option_ = $2;
    $$->opt_into_ = $3;
    $$->table_ident_ = $4;
    $$->opt_use_partition_ = $5;
    $$->insert_from_constructor_ = $6;
} 
 | REPLACE replace_lock_option opt_into table_ident opt_use_partition SET update_list {
    $$ = new ReplaceStmt();
    $$->case_idx_ = CASE1;
    $$->replace_lock_option_ = $2;
    $$->opt_into_ = $3;
    $$->table_ident_ = $4;
    $$->opt_use_partition_ = $5;
    $$->update_list_ = $7;
} 
 | REPLACE replace_lock_option opt_into table_ident opt_use_partition insert_query_expression {
    $$ = new ReplaceStmt();
    $$->case_idx_ = CASE2;
    $$->replace_lock_option_ = $2;
    $$->opt_into_ = $3;
    $$->table_ident_ = $4;
    $$->opt_use_partition_ = $5;
    $$->insert_query_expression_ = $6;
} 
 ;

insert_lock_option:
    error insert_lock_option { $$ = $2; } |
 {
    $$ = new InsertLockOption();
    $$->case_idx_ = CASE0;
} 
 | LOW_PRIORITY {
    $$ = new InsertLockOption();
    $$->case_idx_ = CASE1;
} 
 | DELAYED {
    $$ = new InsertLockOption();
    $$->case_idx_ = CASE2;
} 
 | HIGH_PRIORITY {
    $$ = new InsertLockOption();
    $$->case_idx_ = CASE3;
} 
 ;

replace_lock_option:
    error replace_lock_option { $$ = $2; } |
opt_low_priority {
    $$ = new ReplaceLockOption();
    $$->case_idx_ = CASE0;
    $$->opt_low_priority_ = $1;
} 
 | DELAYED {
    $$ = new ReplaceLockOption();
    $$->case_idx_ = CASE1;
} 
 ;

opt_into:
    error opt_into { $$ = $2; } |
 {
    $$ = new OptInto();
    $$->case_idx_ = CASE0;
} 
 | INTO {
    $$ = new OptInto();
    $$->case_idx_ = CASE1;
} 
 ;

insert_from_constructor:
    error insert_from_constructor { $$ = $2; } |
insert_values {
    $$ = new InsertFromConstructor();
    $$->case_idx_ = CASE0;
    $$->insert_values_ = $1;
} 
 | '('   ')'  insert_values {
    $$ = new InsertFromConstructor();
    $$->case_idx_ = CASE1;
    $$->insert_values_ = $3;
} 
 | '('  fields  ')'  insert_values {
    $$ = new InsertFromConstructor();
    $$->case_idx_ = CASE2;
    $$->fields_ = $2;
    $$->insert_values_ = $4;
} 
 ;

insert_query_expression:
    error insert_query_expression { $$ = $2; } |
query_expression_or_parens {
    $$ = new InsertQueryExpression();
    $$->case_idx_ = CASE0;
    $$->query_expression_or_parens_ = $1;
} 
 | '('   ')'  query_expression_or_parens {
    $$ = new InsertQueryExpression();
    $$->case_idx_ = CASE1;
    $$->query_expression_or_parens_ = $3;
} 
 | '('  fields  ')'  query_expression_or_parens {
    $$ = new InsertQueryExpression();
    $$->case_idx_ = CASE2;
    $$->fields_ = $2;
    $$->query_expression_or_parens_ = $4;
} 
 ;

fields:
    error fields { $$ = $2; } |
fields  ','  insert_ident {
    $$ = new Fields();
    $$->case_idx_ = CASE0;
    $$->fields_ = $1;
    $$->insert_ident_ = $3;
} 
 | insert_ident {
    $$ = new Fields();
    $$->case_idx_ = CASE1;
    $$->insert_ident_ = $1;
} 
 ;

insert_values:
    error insert_values { $$ = $2; } |
value_or_values values_list {
    $$ = new InsertValues();
    $$->case_idx_ = CASE0;
    $$->value_or_values_ = $1;
    $$->values_list_ = $2;
} 
 ;

query_expression_or_parens:
    error query_expression_or_parens { $$ = $2; } |
query_expression {
    $$ = new QueryExpressionOrParens();
    $$->case_idx_ = CASE0;
    $$->query_expression_ = $1;
} 
 | query_expression_parens {
    $$ = new QueryExpressionOrParens();
    $$->case_idx_ = CASE1;
    $$->query_expression_parens_ = $1;
} 
 ;

value_or_values:
    error value_or_values { $$ = $2; } |
VALUE {
    $$ = new ValueOrValues();
    $$->case_idx_ = CASE0;
} 
 | VALUES {
    $$ = new ValueOrValues();
    $$->case_idx_ = CASE1;
} 
 ;

values_list:
    error values_list { $$ = $2; } |
values_list  ','   row_value {
    $$ = new ValuesList();
    $$->case_idx_ = CASE0;
    $$->values_list_ = $1;
    $$->row_value_ = $3;
} 
 | row_value {
    $$ = new ValuesList();
    $$->case_idx_ = CASE1;
    $$->row_value_ = $1;
} 
 ;

equal:
    error equal { $$ = $2; } |
EQ {
    $$ = new Equal();
    $$->case_idx_ = CASE0;
} 
 | SET_VAR {
    $$ = new Equal();
    $$->case_idx_ = CASE1;
} 
 ;

opt_equal:
    error opt_equal { $$ = $2; } |
 {
    $$ = new OptEqual();
    $$->case_idx_ = CASE0;
} 
 | equal {
    $$ = new OptEqual();
    $$->case_idx_ = CASE1;
    $$->equal_ = $1;
} 
 ;

row_value:
    error row_value { $$ = $2; } |
'('  opt_values  ')' {
    $$ = new RowValue();
    $$->case_idx_ = CASE0;
    $$->opt_values_ = $2;
} 
 ;

opt_values:
    error opt_values { $$ = $2; } |
 {
    $$ = new OptValues();
    $$->case_idx_ = CASE0;
} 
 | values {
    $$ = new OptValues();
    $$->case_idx_ = CASE1;
    $$->values_ = $1;
} 
 ;

values:
    error values { $$ = $2; } |
values  ','   expr_or_default {
    $$ = new Values();
    $$->case_idx_ = CASE0;
    $$->values_ = $1;
    $$->expr_or_default_ = $3;
} 
 | expr_or_default {
    $$ = new Values();
    $$->case_idx_ = CASE1;
    $$->expr_or_default_ = $1;
} 
 ;

expr_or_default:
    error expr_or_default { $$ = $2; } |
expr {
    $$ = new ExprOrDefault();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
} 
 | DEFAULT {
    $$ = new ExprOrDefault();
    $$->case_idx_ = CASE1;
} 
 ;

opt_insert_update_list:
    error opt_insert_update_list { $$ = $2; } |
 {
    $$ = new OptInsertUpdateList();
    $$->case_idx_ = CASE0;
} 
 | ON DUPLICATE KEY UPDATE update_list {
    $$ = new OptInsertUpdateList();
    $$->case_idx_ = CASE1;
    $$->update_list_ = $5;
} 
 ;

update_stmt:
    error update_stmt { $$ = $2; } |
opt_with_clause UPDATE opt_low_priority opt_ignore table_reference_list SET update_list opt_where_clause opt_order_clause opt_simple_limit {
    $$ = new UpdateStmt();
    $$->case_idx_ = CASE0;
    $$->opt_with_clause_ = $1;
    $$->opt_low_priority_ = $3;
    $$->opt_ignore_ = $4;
    $$->table_reference_list_ = $5;
    $$->update_list_ = $7;
    $$->opt_where_clause_ = $8;
    $$->opt_order_clause_ = $9;
    $$->opt_simple_limit_ = $10;
} 
 ;

opt_with_clause:
    error opt_with_clause { $$ = $2; } |
 {
    $$ = new OptWithClause();
    $$->case_idx_ = CASE0;
} 
 | with_clause {
    $$ = new OptWithClause();
    $$->case_idx_ = CASE1;
    $$->with_clause_ = $1;
} 
 ;

update_list:
    error update_list { $$ = $2; } |
update_list  ','  update_elem {
    $$ = new UpdateList();
    $$->case_idx_ = CASE0;
    $$->update_list_ = $1;
    $$->update_elem_ = $3;
} 
 | update_elem {
    $$ = new UpdateList();
    $$->case_idx_ = CASE1;
    $$->update_elem_ = $1;
} 
 ;

update_elem:
    error update_elem { $$ = $2; } |
simple_ident_nospvar equal expr_or_default {
    $$ = new UpdateElem();
    $$->case_idx_ = CASE0;
    $$->simple_ident_nospvar_ = $1;
    $$->equal_ = $2;
    $$->expr_or_default_ = $3;
} 
 ;

opt_low_priority:
    error opt_low_priority { $$ = $2; } |
 {
    $$ = new OptLowPriority();
    $$->case_idx_ = CASE0;
} 
 | LOW_PRIORITY {
    $$ = new OptLowPriority();
    $$->case_idx_ = CASE1;
} 
 ;

delete_stmt:
    error delete_stmt { $$ = $2; } |
opt_with_clause DELETE opt_delete_options FROM table_ident opt_table_alias opt_use_partition opt_where_clause opt_order_clause opt_simple_limit {
    $$ = new DeleteStmt();
    $$->case_idx_ = CASE0;
    $$->opt_with_clause_ = $1;
    $$->opt_delete_options_ = $3;
    $$->table_ident_ = $5;
    $$->opt_table_alias_ = $6;
    $$->opt_use_partition_ = $7;
    $$->opt_where_clause_ = $8;
    $$->opt_order_clause_ = $9;
    $$->opt_simple_limit_ = $10;
} 
 | opt_with_clause DELETE opt_delete_options table_alias_ref_list FROM table_reference_list opt_where_clause {
    $$ = new DeleteStmt();
    $$->case_idx_ = CASE1;
    $$->opt_with_clause_ = $1;
    $$->opt_delete_options_ = $3;
    $$->table_alias_ref_list_ = $4;
    $$->table_reference_list_ = $6;
    $$->opt_where_clause_ = $7;
} 
 | opt_with_clause DELETE opt_delete_options FROM table_alias_ref_list USING table_reference_list opt_where_clause {
    $$ = new DeleteStmt();
    $$->case_idx_ = CASE2;
    $$->opt_with_clause_ = $1;
    $$->opt_delete_options_ = $3;
    $$->table_alias_ref_list_ = $5;
    $$->table_reference_list_ = $7;
    $$->opt_where_clause_ = $8;
} 
 ;

opt_wild:
    error opt_wild { $$ = $2; } |
 {
    $$ = new OptWild();
    $$->case_idx_ = CASE0;
} 
 | '.'   '*' {
    $$ = new OptWild();
    $$->case_idx_ = CASE1;
} 
 ;

opt_delete_options:
    error opt_delete_options { $$ = $2; } |
 {
    $$ = new OptDeleteOptions();
    $$->case_idx_ = CASE0;
} 
 | opt_delete_option opt_delete_options {
    $$ = new OptDeleteOptions();
    $$->case_idx_ = CASE1;
    $$->opt_delete_option_ = $1;
    $$->opt_delete_options_ = $2;
} 
 ;

opt_delete_option:
    error opt_delete_option { $$ = $2; } |
QUICK {
    $$ = new OptDeleteOption();
    $$->case_idx_ = CASE0;
} 
 | LOW_PRIORITY {
    $$ = new OptDeleteOption();
    $$->case_idx_ = CASE1;
} 
 | IGNORE {
    $$ = new OptDeleteOption();
    $$->case_idx_ = CASE2;
} 
 ;

truncate_stmt:
    error truncate_stmt { $$ = $2; } |
TRUNCATE opt_table table_ident {
    $$ = new TruncateStmt();
    $$->case_idx_ = CASE0;
    $$->opt_table_ = $2;
    $$->table_ident_ = $3;
} 
 ;

opt_table:
    error opt_table { $$ = $2; } |
 {
    $$ = new OptTable();
    $$->case_idx_ = CASE0;
} 
 | TABLE {
    $$ = new OptTable();
    $$->case_idx_ = CASE1;
} 
 ;

opt_profile_defs:
    error opt_profile_defs { $$ = $2; } |
 {
    $$ = new OptProfileDefs();
    $$->case_idx_ = CASE0;
} 
 | profile_defs {
    $$ = new OptProfileDefs();
    $$->case_idx_ = CASE1;
    $$->profile_defs_ = $1;
} 
 ;

profile_defs:
    error profile_defs { $$ = $2; } |
profile_def {
    $$ = new ProfileDefs();
    $$->case_idx_ = CASE0;
    $$->profile_def_ = $1;
} 
 | profile_defs  ','  profile_def {
    $$ = new ProfileDefs();
    $$->case_idx_ = CASE1;
    $$->profile_defs_ = $1;
    $$->profile_def_ = $3;
} 
 ;

profile_def:
    error profile_def { $$ = $2; } |
CPU {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE0;
} 
 | MEMORY {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE1;
} 
 | BLOCK IO {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE2;
} 
 | CONTEXT SWITCHES {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE3;
} 
 | PAGE FAULTS {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE4;
} 
 | IPC {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE5;
} 
 | SWAPS {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE6;
} 
 | SOURCE {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE7;
} 
 | ALL {
    $$ = new ProfileDef();
    $$->case_idx_ = CASE8;
} 
 ;

opt_profile_args:
    error opt_profile_args { $$ = $2; } |
 {
    $$ = new OptProfileArgs();
    $$->case_idx_ = CASE0;
} 
 | FOR QUERY NUM {
    $$ = new OptProfileArgs();
    $$->case_idx_ = CASE1;
} 
 ;

show:
    error show { $$ = $2; } |
SHOW  show_param {
    $$ = new Show();
    $$->case_idx_ = CASE0;
    $$->show_param_ = $2;
} 
 ;

show_param:
    error show_param { $$ = $2; } |
DATABASES opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE0;
    $$->opt_wild_or_where_ = $2;
} 
 | opt_show_cmd_type TABLES opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE1;
    $$->opt_show_cmd_type_ = $1;
    $$->opt_db_ = $3;
    $$->opt_wild_or_where_ = $4;
} 
 | opt_full TRIGGERS opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE2;
    $$->opt_full_ = $1;
    $$->opt_db_ = $3;
    $$->opt_wild_or_where_ = $4;
} 
 | EVENTS opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE3;
    $$->opt_db_ = $2;
    $$->opt_wild_or_where_ = $3;
} 
 | TABLE STATUS opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE4;
    $$->opt_db_ = $3;
    $$->opt_wild_or_where_ = $4;
} 
 | OPEN TABLES opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE5;
    $$->opt_db_ = $3;
    $$->opt_wild_or_where_ = $4;
} 
 | PLUGINS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE6;
} 
 | ENGINE ident_or_text show_engine_param {
    $$ = new ShowParam();
    $$->case_idx_ = CASE7;
    $$->ident_or_text_ = $2;
    $$->show_engine_param_ = $3;
} 
 | ENGINE ALL show_engine_param {
    $$ = new ShowParam();
    $$->case_idx_ = CASE8;
    $$->show_engine_param_ = $3;
} 
 | opt_show_cmd_type COLUMNS from_or_in table_ident opt_db opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE9;
    $$->opt_show_cmd_type_ = $1;
    $$->from_or_in_ = $3;
    $$->table_ident_ = $4;
    $$->opt_db_ = $5;
    $$->opt_wild_or_where_ = $6;
} 
 | master_or_binary LOGS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE10;
    $$->master_or_binary_ = $1;
} 
 | SLAVE HOSTS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE11;
} 
 | BINLOG EVENTS binlog_in binlog_from  opt_limit_clause {
    $$ = new ShowParam();
    $$->case_idx_ = CASE12;
    $$->binlog_in_ = $3;
    $$->binlog_from_ = $4;
    $$->opt_limit_clause_ = $5;
} 
 | RELAYLOG EVENTS binlog_in binlog_from  opt_limit_clause opt_channel {
    $$ = new ShowParam();
    $$->case_idx_ = CASE13;
    $$->binlog_in_ = $3;
    $$->binlog_from_ = $4;
    $$->opt_limit_clause_ = $5;
    $$->opt_channel_ = $6;
} 
 | opt_extended keys_or_index from_or_in table_ident opt_db opt_where_clause {
    $$ = new ShowParam();
    $$->case_idx_ = CASE14;
    $$->opt_extended_ = $1;
    $$->keys_or_index_ = $2;
    $$->from_or_in_ = $3;
    $$->table_ident_ = $4;
    $$->opt_db_ = $5;
    $$->opt_where_clause_ = $6;
} 
 | opt_storage ENGINES {
    $$ = new ShowParam();
    $$->case_idx_ = CASE15;
    $$->opt_storage_ = $1;
} 
 | COUNT  '('   '*'   ')'  WARNINGS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE16;
} 
 | COUNT  '('   '*'   ')'  ERRORS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE17;
} 
 | WARNINGS opt_limit_clause {
    $$ = new ShowParam();
    $$->case_idx_ = CASE18;
    $$->opt_limit_clause_ = $2;
} 
 | ERRORS opt_limit_clause {
    $$ = new ShowParam();
    $$->case_idx_ = CASE19;
    $$->opt_limit_clause_ = $2;
} 
 | PROFILES {
    $$ = new ShowParam();
    $$->case_idx_ = CASE20;
} 
 | PROFILE opt_profile_defs opt_profile_args opt_limit_clause {
    $$ = new ShowParam();
    $$->case_idx_ = CASE21;
    $$->opt_profile_defs_ = $2;
    $$->opt_profile_args_ = $3;
    $$->opt_limit_clause_ = $4;
} 
 | opt_var_type STATUS opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE22;
    $$->opt_var_type_ = $1;
    $$->opt_wild_or_where_ = $3;
} 
 | opt_full PROCESSLIST {
    $$ = new ShowParam();
    $$->case_idx_ = CASE23;
    $$->opt_full_ = $1;
} 
 | opt_var_type VARIABLES opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE24;
    $$->opt_var_type_ = $1;
    $$->opt_wild_or_where_ = $3;
} 
 | character_set opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE25;
    $$->character_set_ = $1;
    $$->opt_wild_or_where_ = $2;
} 
 | COLLATION opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE26;
    $$->opt_wild_or_where_ = $2;
} 
 | PRIVILEGES {
    $$ = new ShowParam();
    $$->case_idx_ = CASE27;
} 
 | GRANTS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE28;
} 
 | GRANTS FOR user {
    $$ = new ShowParam();
    $$->case_idx_ = CASE29;
    $$->user_ = $3;
} 
 | GRANTS FOR user USING user_list {
    $$ = new ShowParam();
    $$->case_idx_ = CASE30;
    $$->user_ = $3;
    $$->user_list_ = $5;
} 
// | CREATE DATABASE opt_if_not_exists ident {
//    $$ = new ShowParam();
//    $$->case_idx_ = CASE31;
//    $$->opt_if_not_exists_ = $3;
//    $$->ident_ = $4;
//}
 | CREATE TABLE table_ident {
    $$ = new ShowParam();
    $$->case_idx_ = CASE32;
    $$->table_ident_ = $3;
} 
 | CREATE VIEW table_ident {
    $$ = new ShowParam();
    $$->case_idx_ = CASE33;
    $$->table_ident_ = $3;
} 
 | MASTER STATUS {
    $$ = new ShowParam();
    $$->case_idx_ = CASE34;
} 
 | SLAVE STATUS opt_channel {
    $$ = new ShowParam();
    $$->case_idx_ = CASE35;
    $$->opt_channel_ = $3;
} 
 | CREATE PROCEDURE sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE36;
    $$->sp_name_ = $3;
} 
 | CREATE FUNCTION sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE37;
    $$->sp_name_ = $3;
} 
 | CREATE TRIGGER sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE38;
    $$->sp_name_ = $3;
} 
 | PROCEDURE STATUS opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE39;
    $$->opt_wild_or_where_ = $3;
} 
 | FUNCTION STATUS opt_wild_or_where {
    $$ = new ShowParam();
    $$->case_idx_ = CASE40;
    $$->opt_wild_or_where_ = $3;
} 
 | PROCEDURE CODE sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE41;
    $$->sp_name_ = $3;
} 
 | FUNCTION CODE sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE42;
    $$->sp_name_ = $3;
} 
 | CREATE EVENT sp_name {
    $$ = new ShowParam();
    $$->case_idx_ = CASE43;
    $$->sp_name_ = $3;
} 
 | CREATE USER user {
    $$ = new ShowParam();
    $$->case_idx_ = CASE44;
    $$->user_ = $3;
} 
 ;

show_engine_param:
    error show_engine_param { $$ = $2; } |
STATUS {
    $$ = new ShowEngineParam();
    $$->case_idx_ = CASE0;
} 
 | MUTEX {
    $$ = new ShowEngineParam();
    $$->case_idx_ = CASE1;
} 
 | LOGS {
    $$ = new ShowEngineParam();
    $$->case_idx_ = CASE2;
} 
 ;

master_or_binary:
    error master_or_binary { $$ = $2; } |
MASTER {
    $$ = new MasterOrBinary();
    $$->case_idx_ = CASE0;
} 
 | BINARY {
    $$ = new MasterOrBinary();
    $$->case_idx_ = CASE1;
} 
 ;

opt_storage:
    error opt_storage { $$ = $2; } |
 {
    $$ = new OptStorage();
    $$->case_idx_ = CASE0;
} 
 | STORAGE {
    $$ = new OptStorage();
    $$->case_idx_ = CASE1;
} 
 ;

opt_db:
    error opt_db { $$ = $2; } |
 {
    $$ = new OptDb();
    $$->case_idx_ = CASE0;
} 
 | from_or_in ident {
    $$ = new OptDb();
    $$->case_idx_ = CASE1;
    $$->from_or_in_ = $1;
    $$->ident_ = $2;
} 
 ;

opt_full:
    error opt_full { $$ = $2; } |
 {
    $$ = new OptFull();
    $$->case_idx_ = CASE0;
} 
 | FULL {
    $$ = new OptFull();
    $$->case_idx_ = CASE1;
} 
 ;

opt_extended:
    error opt_extended { $$ = $2; } |
 {
    $$ = new OptExtended();
    $$->case_idx_ = CASE0;
} 
 | EXTENDED {
    $$ = new OptExtended();
    $$->case_idx_ = CASE1;
} 
 ;

opt_show_cmd_type:
    error opt_show_cmd_type { $$ = $2; } |
 {
    $$ = new OptShowCmdType();
    $$->case_idx_ = CASE0;
} 
 | FULL {
    $$ = new OptShowCmdType();
    $$->case_idx_ = CASE1;
} 
 | EXTENDED {
    $$ = new OptShowCmdType();
    $$->case_idx_ = CASE2;
} 
 | EXTENDED FULL {
    $$ = new OptShowCmdType();
    $$->case_idx_ = CASE3;
} 
 ;

from_or_in:
    error from_or_in { $$ = $2; } |
FROM {
    $$ = new FromOrIn();
    $$->case_idx_ = CASE0;
} 
 | IN {
    $$ = new FromOrIn();
    $$->case_idx_ = CASE1;
} 
 ;

binlog_in:
    error binlog_in { $$ = $2; } |
 {
    $$ = new BinlogIn();
    $$->case_idx_ = CASE0;
} 
 | IN text_string_sys {
    $$ = new BinlogIn();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $2;
} 
 ;

binlog_from:
    error binlog_from { $$ = $2; } |
 {
    $$ = new BinlogFrom();
    $$->case_idx_ = CASE0;
} 
 | FROM ulonglong_num {
    $$ = new BinlogFrom();
    $$->case_idx_ = CASE1;
    $$->ulonglong_num_ = $2;
} 
 ;

opt_wild_or_where:
    error opt_wild_or_where { $$ = $2; } |
 {
    $$ = new OptWildOrWhere();
    $$->case_idx_ = CASE0;
} 
 | LIKE text_string_literal {
    $$ = new OptWildOrWhere();
    $$->case_idx_ = CASE1;
    $$->text_string_literal_ = $2;
} 
 | where_clause {
    $$ = new OptWildOrWhere();
    $$->case_idx_ = CASE2;
    $$->where_clause_ = $1;
} 
 ;

describe_stmt:
    error describe_stmt { $$ = $2; } |
describe_command table_ident opt_describe_column {
    $$ = new DescribeStmt();
    $$->case_idx_ = CASE0;
    $$->describe_command_ = $1;
    $$->table_ident_ = $2;
    $$->opt_describe_column_ = $3;
} 
 ;

explain_stmt:
    error explain_stmt { $$ = $2; } |
describe_command opt_explain_format_type explainable_stmt {
    $$ = new ExplainStmt();
    $$->case_idx_ = CASE0;
    $$->describe_command_ = $1;
    $$->opt_explain_format_type_ = $2;
    $$->explainable_stmt_ = $3;
} 
 ;

explainable_stmt:
    error explainable_stmt { $$ = $2; } |
select_stmt {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE0;
    $$->select_stmt_ = $1;
} 
 | insert_stmt {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE1;
    $$->insert_stmt_ = $1;
} 
 | replace_stmt {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE2;
    $$->replace_stmt_ = $1;
} 
 | update_stmt {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE3;
    $$->update_stmt_ = $1;
} 
 | delete_stmt {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE4;
    $$->delete_stmt_ = $1;
} 
 | FOR CONNECTION real_ulong_num {
    $$ = new ExplainableStmt();
    $$->case_idx_ = CASE5;
    $$->real_ulong_num_ = $3;
} 
 ;

describe_command:
    error describe_command { $$ = $2; } |
DESC {
    $$ = new DescribeCommand();
    $$->case_idx_ = CASE0;
} 
 | DESCRIBE {
    $$ = new DescribeCommand();
    $$->case_idx_ = CASE1;
} 
 ;

opt_explain_format_type:
    error opt_explain_format_type { $$ = $2; } |
 {
    $$ = new OptExplainFormatType();
    $$->case_idx_ = CASE0;
} 
 | FORMAT EQ ident_or_text {
    $$ = new OptExplainFormatType();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $3;
} 
 | ANALYZE {
    $$ = new OptExplainFormatType();
    $$->case_idx_ = CASE2;
} 
 ;

opt_describe_column:
    error opt_describe_column { $$ = $2; } |
 {
    $$ = new OptDescribeColumn();
    $$->case_idx_ = CASE0;
} 
 | text_string {
    $$ = new OptDescribeColumn();
    $$->case_idx_ = CASE1;
    $$->text_string_ = $1;
} 
 | ident {
    $$ = new OptDescribeColumn();
    $$->case_idx_ = CASE2;
    $$->ident_ = $1;
} 
 ;

flush:
    error flush { $$ = $2; } |
FLUSH opt_no_write_to_binlog  flush_options {
    $$ = new Flush();
    $$->case_idx_ = CASE0;
    $$->opt_no_write_to_binlog_ = $2;
    $$->flush_options_ = $3;
} 
 ;

flush_options:
    error flush_options { $$ = $2; } |
table_or_tables opt_table_list  opt_flush_lock {
    $$ = new FlushOptions();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $1;
    $$->opt_table_list_ = $2;
    $$->opt_flush_lock_ = $3;
} 
 | flush_options_list {
    $$ = new FlushOptions();
    $$->case_idx_ = CASE1;
    $$->flush_options_list_ = $1;
} 
 ;

opt_flush_lock:
    error opt_flush_lock { $$ = $2; } |
 {
    $$ = new OptFlushLock();
    $$->case_idx_ = CASE0;
} 
 | WITH READ LOCK {
    $$ = new OptFlushLock();
    $$->case_idx_ = CASE1;
} 
 | FOR  EXPORT {
    $$ = new OptFlushLock();
    $$->case_idx_ = CASE2;
} 
 ;

flush_options_list:
    error flush_options_list { $$ = $2; } |
flush_options_list  ','  flush_option {
    $$ = new FlushOptionsList();
    $$->case_idx_ = CASE0;
    $$->flush_options_list_ = $1;
    $$->flush_option_ = $3;
} 
 | flush_option {
    $$ = new FlushOptionsList();
    $$->case_idx_ = CASE1;
    $$->flush_option_ = $1;
} 
 ;

flush_option:
    error flush_option { $$ = $2; } |
ERROR LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE0;
} 
 | ENGINE LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE1;
} 
 | GENERAL LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE2;
} 
 | SLOW LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE3;
} 
 | BINARY LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE4;
} 
 | RELAY LOGS opt_channel {
    $$ = new FlushOption();
    $$->case_idx_ = CASE5;
    $$->opt_channel_ = $3;
} 
 | HOSTS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE6;
} 
 | PRIVILEGES {
    $$ = new FlushOption();
    $$->case_idx_ = CASE7;
} 
 | LOGS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE8;
} 
 | STATUS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE9;
} 
 | RESOURCES {
    $$ = new FlushOption();
    $$->case_idx_ = CASE10;
} 
 | OPTIMIZER_COSTS {
    $$ = new FlushOption();
    $$->case_idx_ = CASE11;
} 
 ;

opt_table_list:
    error opt_table_list { $$ = $2; } |
 {
    $$ = new OptTableList();
    $$->case_idx_ = CASE0;
} 
 | table_list {
    $$ = new OptTableList();
    $$->case_idx_ = CASE1;
    $$->table_list_ = $1;
} 
 ;

reset:
    error reset { $$ = $2; } |
RESET  reset_options {
    $$ = new Reset();
    $$->case_idx_ = CASE0;
    $$->reset_options_ = $2;
} 
 | RESET PERSIST opt_if_exists_ident {
    $$ = new Reset();
    $$->case_idx_ = CASE1;
    $$->opt_if_exists_ident_ = $3;
} 
 ;

reset_options:
    error reset_options { $$ = $2; } |
reset_options  ','  reset_option {
    $$ = new ResetOptions();
    $$->case_idx_ = CASE0;
    $$->reset_options_ = $1;
    $$->reset_option_ = $3;
} 
 | reset_option {
    $$ = new ResetOptions();
    $$->case_idx_ = CASE1;
    $$->reset_option_ = $1;
} 
 ;

opt_if_exists_ident:
    error opt_if_exists_ident { $$ = $2; } |
 {
    $$ = new OptIfExistsIdent();
    $$->case_idx_ = CASE0;
} 
 | if_exists ident {
    $$ = new OptIfExistsIdent();
    $$->case_idx_ = CASE1;
    $$->if_exists_ = $1;
    $$->ident_ = $2;
} 
 ;

reset_option:
    error reset_option { $$ = $2; } |
SLAVE                slave_reset_options opt_channel {
    $$ = new ResetOption();
    $$->case_idx_ = CASE0;
    $$->slave_reset_options_ = $2;
    $$->opt_channel_ = $3;
} 
 | MASTER  master_reset_options {
    $$ = new ResetOption();
    $$->case_idx_ = CASE1;
    $$->master_reset_options_ = $2;
} 
 ;

slave_reset_options:
    error slave_reset_options { $$ = $2; } |
 {
    $$ = new SlaveResetOptions();
    $$->case_idx_ = CASE0;
} 
 | ALL {
    $$ = new SlaveResetOptions();
    $$->case_idx_ = CASE1;
} 
 ;

master_reset_options:
    error master_reset_options { $$ = $2; } |
 {
    $$ = new MasterResetOptions();
    $$->case_idx_ = CASE0;
} 
 | TO real_ulonglong_num {
    $$ = new MasterResetOptions();
    $$->case_idx_ = CASE1;
    $$->real_ulonglong_num_ = $2;
} 
 ;

purge:
    error purge { $$ = $2; } |
PURGE  purge_options {
    $$ = new Purge();
    $$->case_idx_ = CASE0;
    $$->purge_options_ = $2;
} 
 ;

purge_options:
    error purge_options { $$ = $2; } |
master_or_binary LOGS purge_option {
    $$ = new PurgeOptions();
    $$->case_idx_ = CASE0;
    $$->master_or_binary_ = $1;
    $$->purge_option_ = $3;
} 
 ;

purge_option:
    error purge_option { $$ = $2; } |
TO text_string_sys {
    $$ = new PurgeOption();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $2;
} 
 | BEFORE expr {
    $$ = new PurgeOption();
    $$->case_idx_ = CASE1;
    $$->expr_ = $2;
} 
 ;

kill:
    error kill { $$ = $2; } |
KILL kill_option expr {
    $$ = new Kill();
    $$->case_idx_ = CASE0;
    $$->kill_option_ = $2;
    $$->expr_ = $3;
} 
 ;

kill_option:
    error kill_option { $$ = $2; } |
 {
    $$ = new KillOption();
    $$->case_idx_ = CASE0;
} 
 | CONNECTION {
    $$ = new KillOption();
    $$->case_idx_ = CASE1;
} 
 | QUERY {
    $$ = new KillOption();
    $$->case_idx_ = CASE2;
} 
 ;

use_type:
    error use_type { $$ = $2; } |
USE ident {
    $$ = new UseType();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
} 
 ;

load_stmt:
    error load_stmt { $$ = $2; } |
LOAD data_or_xml load_data_lock opt_local INFILE text_string_filesystem opt_duplicate INTO TABLE table_ident opt_use_partition opt_load_data_charset opt_xml_rows_identified_by opt_field_term opt_line_term opt_ignore_lines opt_field_or_var_spec opt_load_data_set_spec {
    $$ = new LoadStmt();
    $$->case_idx_ = CASE0;
    $$->data_or_xml_ = $2;
    $$->load_data_lock_ = $3;
    $$->opt_local_ = $4;
    $$->text_string_filesystem_ = $6;
    $$->opt_duplicate_ = $7;
    $$->table_ident_ = $10;
    $$->opt_use_partition_ = $11;
    $$->opt_load_data_charset_ = $12;
    $$->opt_xml_rows_identified_by_ = $13;
    $$->opt_field_term_ = $14;
    $$->opt_line_term_ = $15;
    $$->opt_ignore_lines_ = $16;
    $$->opt_field_or_var_spec_ = $17;
    $$->opt_load_data_set_spec_ = $18;
} 
 ;

data_or_xml:
    error data_or_xml { $$ = $2; } |
DATA_SYM {
    $$ = new DataOrXml();
    $$->case_idx_ = CASE0;
} 
 | XML {
    $$ = new DataOrXml();
    $$->case_idx_ = CASE1;
} 
 ;

opt_local:
    error opt_local { $$ = $2; } |
 {
    $$ = new OptLocal();
    $$->case_idx_ = CASE0;
} 
 | LOCAL {
    $$ = new OptLocal();
    $$->case_idx_ = CASE1;
} 
 ;

load_data_lock:
    error load_data_lock { $$ = $2; } |
 {
    $$ = new LoadDataLock();
    $$->case_idx_ = CASE0;
} 
 | CONCURRENT {
    $$ = new LoadDataLock();
    $$->case_idx_ = CASE1;
} 
 | LOW_PRIORITY {
    $$ = new LoadDataLock();
    $$->case_idx_ = CASE2;
} 
 ;

opt_duplicate:
    error opt_duplicate { $$ = $2; } |
 {
    $$ = new OptDuplicate();
    $$->case_idx_ = CASE0;
} 
 | duplicate {
    $$ = new OptDuplicate();
    $$->case_idx_ = CASE1;
    $$->duplicate_ = $1;
} 
 ;

duplicate:
    error duplicate { $$ = $2; } |
REPLACE {
    $$ = new Duplicate();
    $$->case_idx_ = CASE0;
} 
 | IGNORE {
    $$ = new Duplicate();
    $$->case_idx_ = CASE1;
} 
 ;

opt_field_term:
    error opt_field_term { $$ = $2; } |
 {
    $$ = new OptFieldTerm();
    $$->case_idx_ = CASE0;
} 
 | COLUMNS field_term_list {
    $$ = new OptFieldTerm();
    $$->case_idx_ = CASE1;
    $$->field_term_list_ = $2;
} 
 ;

field_term_list:
    error field_term_list { $$ = $2; } |
field_term_list field_term {
    $$ = new FieldTermList();
    $$->case_idx_ = CASE0;
    $$->field_term_list_ = $1;
    $$->field_term_ = $2;
} 
 | field_term {
    $$ = new FieldTermList();
    $$->case_idx_ = CASE1;
    $$->field_term_ = $1;
} 
 ;

field_term:
    error field_term { $$ = $2; } |
TERMINATED BY text_string {
    $$ = new FieldTerm();
    $$->case_idx_ = CASE0;
    $$->text_string_ = $3;
} 
 | OPTIONALLY ENCLOSED BY text_string {
    $$ = new FieldTerm();
    $$->case_idx_ = CASE1;
    $$->text_string_ = $4;
} 
 | ENCLOSED BY text_string {
    $$ = new FieldTerm();
    $$->case_idx_ = CASE2;
    $$->text_string_ = $3;
} 
 | ESCAPED BY text_string {
    $$ = new FieldTerm();
    $$->case_idx_ = CASE3;
    $$->text_string_ = $3;
} 
 ;

opt_line_term:
    error opt_line_term { $$ = $2; } |
 {
    $$ = new OptLineTerm();
    $$->case_idx_ = CASE0;
} 
 | LINES line_term_list {
    $$ = new OptLineTerm();
    $$->case_idx_ = CASE1;
    $$->line_term_list_ = $2;
} 
 ;

line_term_list:
    error line_term_list { $$ = $2; } |
line_term_list line_term {
    $$ = new LineTermList();
    $$->case_idx_ = CASE0;
    $$->line_term_list_ = $1;
    $$->line_term_ = $2;
} 
 | line_term {
    $$ = new LineTermList();
    $$->case_idx_ = CASE1;
    $$->line_term_ = $1;
} 
 ;

line_term:
    error line_term { $$ = $2; } |
TERMINATED BY text_string {
    $$ = new LineTerm();
    $$->case_idx_ = CASE0;
    $$->text_string_ = $3;
} 
 | STARTING BY text_string {
    $$ = new LineTerm();
    $$->case_idx_ = CASE1;
    $$->text_string_ = $3;
} 
 ;

opt_xml_rows_identified_by:
    error opt_xml_rows_identified_by { $$ = $2; } |
 {
    $$ = new OptXmlRowsIdentifiedBy();
    $$->case_idx_ = CASE0;
} 
 | ROWS IDENTIFIED BY text_string {
    $$ = new OptXmlRowsIdentifiedBy();
    $$->case_idx_ = CASE1;
    $$->text_string_ = $4;
} 
 ;

opt_ignore_lines:
    error opt_ignore_lines { $$ = $2; } |
 {
    $$ = new OptIgnoreLines();
    $$->case_idx_ = CASE0;
} 
 | IGNORE intnum lines_or_rows {
    $$ = new OptIgnoreLines();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $2;
    $$->lines_or_rows_ = $3;
} 
 ;

lines_or_rows:
    error lines_or_rows { $$ = $2; } |
LINES {
    $$ = new LinesOrRows();
    $$->case_idx_ = CASE0;
} 
 | ROWS {
    $$ = new LinesOrRows();
    $$->case_idx_ = CASE1;
} 
 ;

opt_field_or_var_spec:
    error opt_field_or_var_spec { $$ = $2; } |
 {
    $$ = new OptFieldOrVarSpec();
    $$->case_idx_ = CASE0;
} 
 | '('  fields_or_vars  ')' {
    $$ = new OptFieldOrVarSpec();
    $$->case_idx_ = CASE1;
    $$->fields_or_vars_ = $2;
} 
 | '('   ')' {
    $$ = new OptFieldOrVarSpec();
    $$->case_idx_ = CASE2;
} 
 ;

fields_or_vars:
    error fields_or_vars { $$ = $2; } |
fields_or_vars  ','  field_or_var {
    $$ = new FieldsOrVars();
    $$->case_idx_ = CASE0;
    $$->fields_or_vars_ = $1;
    $$->field_or_var_ = $3;
} 
 | field_or_var {
    $$ = new FieldsOrVars();
    $$->case_idx_ = CASE1;
    $$->field_or_var_ = $1;
} 
 ;

field_or_var:
    error field_or_var { $$ = $2; } |
simple_ident_nospvar {
    $$ = new FieldOrVar();
    $$->case_idx_ = CASE0;
    $$->simple_ident_nospvar_ = $1;
} 
 | '@'  ident_or_text {
    $$ = new FieldOrVar();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $2;
} 
 ;

opt_load_data_set_spec:
    error opt_load_data_set_spec { $$ = $2; } |
 {
    $$ = new OptLoadDataSetSpec();
    $$->case_idx_ = CASE0;
} 
 | SET load_data_set_list {
    $$ = new OptLoadDataSetSpec();
    $$->case_idx_ = CASE1;
    $$->load_data_set_list_ = $2;
} 
 ;

load_data_set_list:
    error load_data_set_list { $$ = $2; } |
load_data_set_list  ','  load_data_set_elem {
    $$ = new LoadDataSetList();
    $$->case_idx_ = CASE0;
    $$->load_data_set_list_ = $1;
    $$->load_data_set_elem_ = $3;
} 
 | load_data_set_elem {
    $$ = new LoadDataSetList();
    $$->case_idx_ = CASE1;
    $$->load_data_set_elem_ = $1;
} 
 ;

load_data_set_elem:
    error load_data_set_elem { $$ = $2; } |
simple_ident_nospvar equal expr_or_default {
    $$ = new LoadDataSetElem();
    $$->case_idx_ = CASE0;
    $$->simple_ident_nospvar_ = $1;
    $$->equal_ = $2;
    $$->expr_or_default_ = $3;
} 
 ;

text_literal:
    error text_literal { $$ = $2; } |
string_value {
    $$ = new TextLiteral();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 | UNDERSCORE_CHARSET string_value {
    $$ = new TextLiteral();
    $$->case_idx_ = CASE1;
    $$->string_value_ = $2;
} 
 | text_literal text_string_literal {
    $$ = new TextLiteral();
    $$->case_idx_ = CASE2;
    $$->text_literal_ = $1;
    $$->text_string_literal_ = $2;
} 
 ;

text_string:
    error text_string { $$ = $2; } |
text_string_literal {
    $$ = new TextString();
    $$->case_idx_ = CASE0;
    $$->text_string_literal_ = $1;
} 
 | hex_string_value {
    $$ = new TextString();
    $$->case_idx_ = CASE1;
    $$->hex_string_value_ = $1;
} 
 ;

param_marker:
    error param_marker { $$ = $2; } |
PARAM_MARKER {
    $$ = new ParamMarker();
    $$->case_idx_ = CASE0;
} 
 ;

signed_literal:
    error signed_literal { $$ = $2; } |
literal {
    $$ = new SignedLiteral();
    $$->case_idx_ = CASE0;
    $$->literal_ = $1;
} 
 | '+'  num_literal {
    $$ = new SignedLiteral();
    $$->case_idx_ = CASE1;
    $$->num_literal_ = $2;
} 
 | '-'  num_literal {
    $$ = new SignedLiteral();
    $$->case_idx_ = CASE2;
    $$->num_literal_ = $2;
} 
 ;

literal:
    error literal { $$ = $2; } |
text_literal {
    $$ = new Literal();
    $$->case_idx_ = CASE0;
    $$->text_literal_ = $1;
} 
 | num_literal {
    $$ = new Literal();
    $$->case_idx_ = CASE1;
    $$->num_literal_ = $1;
} 
 | temporal_literal {
    $$ = new Literal();
    $$->case_idx_ = CASE2;
    $$->temporal_literal_ = $1;
} 
 | NULL {
    $$ = new Literal();
    $$->case_idx_ = CASE3;
} 
 | FALSE {
    $$ = new Literal();
    $$->case_idx_ = CASE4;
} 
 | TRUE {
    $$ = new Literal();
    $$->case_idx_ = CASE5;
} 
 | hex_string_value {
    $$ = new Literal();
    $$->case_idx_ = CASE6;
    $$->hex_string_value_ = $1;
} 
 | UNDERSCORE_CHARSET hex_string_value {
    $$ = new Literal();
    $$->case_idx_ = CASE7;
    $$->hex_string_value_ = $2;
} 
 ;

num_literal:
    error num_literal { $$ = $2; } |
intnum {
    $$ = new NumLiteral();
    $$->case_idx_ = CASE0;
    $$->intnum_ = $1;
} 
 | decimal_val {
    $$ = new NumLiteral();
    $$->case_idx_ = CASE1;
    $$->decimal_val_ = $1;
} 
 ;

temporal_literal:
    error temporal_literal { $$ = $2; } |
DATE string_value {
    $$ = new TemporalLiteral();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $2;
} 
 | TIME string_value {
    $$ = new TemporalLiteral();
    $$->case_idx_ = CASE1;
    $$->string_value_ = $2;
} 
 | TIMESTAMP string_value {
    $$ = new TemporalLiteral();
    $$->case_idx_ = CASE2;
    $$->string_value_ = $2;
} 
 ;

insert_ident:
    error insert_ident { $$ = $2; } |
simple_ident_nospvar {
    $$ = new InsertIdent();
    $$->case_idx_ = CASE0;
    $$->simple_ident_nospvar_ = $1;
} 
 | table_wild {
    $$ = new InsertIdent();
    $$->case_idx_ = CASE1;
    $$->table_wild_ = $1;
} 
 ;

table_wild:
    error table_wild { $$ = $2; } |
ident  '.'   '*' {
    $$ = new TableWild();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $1;

    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }

} 
 | ident  '.'  ident  '.'   '*' {
    $$ = new TableWild();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
} 
 ;

order_expr:
    error order_expr { $$ = $2; } |
expr opt_ordering_direction {
    $$ = new OrderExpr();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
    $$->opt_ordering_direction_ = $2;
} 
 ;

grouping_expr:
    error grouping_expr { $$ = $2; } |
expr {
    $$ = new GroupingExpr();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
} 
 ;

simple_ident:
    error simple_ident { $$ = $2; } |
ident {
    $$ = new SimpleIdent();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | simple_ident_q {
    $$ = new SimpleIdent();
    $$->case_idx_ = CASE1;
    $$->simple_ident_q_ = $1;
} 
 ;

simple_ident_nospvar:
    error simple_ident_nospvar { $$ = $2; } |
ident {
    $$ = new SimpleIdentNospvar();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | simple_ident_q {
    $$ = new SimpleIdentNospvar();
    $$->case_idx_ = CASE1;
    $$->simple_ident_q_ = $1;
} 
 ;

simple_ident_q:
    error simple_ident_q { $$ = $2; } |
ident  '.'  ident {
    $$ = new SimpleIdentQ();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;

    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }
if($$){
        auto tmp1= $$->ident_2_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | ident  '.'  ident  '.'  ident {
    $$ = new SimpleIdentQ();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
    $$->ident_3_ = $5;
} 
 ;

table_ident:
    error table_ident { $$ = $2; } |
ident {
    $$ = new TableIdent();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $1;

    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | ident  '.'  ident {
    $$ = new TableIdent();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
    if($$){
        auto tmp1= $$->ident_1_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }
if($$){
        auto tmp1= $$->ident_2_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

table_ident_opt_wild:
    error table_ident_opt_wild { $$ = $2; } |
ident opt_wild {
    $$ = new TableIdentOptWild();
    $$->case_idx_ = CASE0;
    $$->ident_1_ = $1;
    $$->opt_wild_ = $2;
} 
 | ident  '.'  ident opt_wild {
    $$ = new TableIdentOptWild();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $1;
    $$->ident_2_ = $3;
    $$->opt_wild_ = $4;
} 
 ;

ident_sys:
    error ident_sys { $$ = $2; } |
IDENT{
 $$ = new IdentSys();
 $$->string_val_ = $1;
 free($1);
} 
 ;

text_string_sys_nonewline:
    error text_string_sys_nonewline { $$ = $2; } |
text_string_sys {
    $$ = new TextStringSysNonewline();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $1;
} 
 ;

filter_wild_db_table_string:
    error filter_wild_db_table_string { $$ = $2; } |
text_string_sys_nonewline {
    $$ = new FilterWildDbTableString();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_nonewline_ = $1;
} 
 ;

text_string_sys:
    error text_string_sys { $$ = $2; } |
string_value {
    $$ = new TextStringSys();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 ;

text_string_literal:
    error text_string_literal { $$ = $2; } |
string_value {
    $$ = new TextStringLiteral();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 ;

text_string_filesystem:
    error text_string_filesystem { $$ = $2; } |
string_value {
    $$ = new TextStringFilesystem();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 ;

text_string_password:
    error text_string_password { $$ = $2; } |
string_value {
    $$ = new TextStringPassword();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 ;

text_string_hash:
    error text_string_hash { $$ = $2; } |
text_string_sys {
    $$ = new TextStringHash();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $1;
} 
 | hex_string_value {
    $$ = new TextStringHash();
    $$->case_idx_ = CASE1;
    $$->hex_string_value_ = $1;
} 
 ;

text_string_validated:
    error text_string_validated { $$ = $2; } |
string_value {
    $$ = new TextStringValidated();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $1;
} 
 ;

ident:
    error ident { $$ = $2; } |
ident_sys {
    $$ = new Ident();
    $$->case_idx_ = CASE0;
    $$->ident_sys_ = $1;

    if($$){
        auto tmp1= $$->ident_sys_;
        if(tmp1){
            tmp1->data_type__ = kDataTableName;
            tmp1->scope_ = 1;
            tmp1->data_flag_ = (DATAFLAG)8;
        }
    }

} 
 | ident_keyword {
    $$ = new Ident();
    $$->case_idx_ = CASE1;
    $$->ident_keyword_ = $1;
} 
 ;

role_ident:
    error role_ident { $$ = $2; } |
ident_sys {
    $$ = new RoleIdent();
    $$->case_idx_ = CASE0;
    $$->ident_sys_ = $1;

    if($$){
        auto tmp1= $$->ident_sys_;
        if(tmp1){
            tmp1->data_type__ = kDataTableName;
            tmp1->scope_ = 1;
            tmp1->data_flag_ = (DATAFLAG)8;
        }
    }

} 
 | role_keyword {
    $$ = new RoleIdent();
    $$->case_idx_ = CASE1;
    $$->role_keyword_ = $1;
} 
 ;

label_ident:
    error label_ident { $$ = $2; } |
ident_sys {
    $$ = new LabelIdent();
    $$->case_idx_ = CASE0;
    $$->ident_sys_ = $1;

    if($$){
        auto tmp1= $$->ident_sys_;
        if(tmp1){
            tmp1->data_type__ = kDataTableName;
            tmp1->scope_ = 1;
            tmp1->data_flag_ = (DATAFLAG)8;
        }
    }

} 
 | label_keyword {
    $$ = new LabelIdent();
    $$->case_idx_ = CASE1;
    $$->label_keyword_ = $1;
} 
 ;

lvalue_ident:
    error lvalue_ident { $$ = $2; } |
ident_sys {
    $$ = new LvalueIdent();
    $$->case_idx_ = CASE0;
    $$->ident_sys_ = $1;

    if($$){
        auto tmp1= $$->ident_sys_;
        if(tmp1){
            tmp1->data_type__ = kDataTableName;
            tmp1->scope_ = 1;
            tmp1->data_flag_ = (DATAFLAG)8;
        }
    }

} 
 | lvalue_keyword {
    $$ = new LvalueIdent();
    $$->case_idx_ = CASE1;
    $$->lvalue_keyword_ = $1;
} 
 ;

ident_or_text:
    error ident_or_text { $$ = $2; } |
ident {
    $$ = new IdentOrText();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | text_string_sys {
    $$ = new IdentOrText();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $1;
} 
 | LEX_HOSTNAME {
    $$ = new IdentOrText();
    $$->case_idx_ = CASE2;
} 
 ;

role_ident_or_text:
    error role_ident_or_text { $$ = $2; } |
role_ident {
    $$ = new RoleIdentOrText();
    $$->case_idx_ = CASE0;
    $$->role_ident_ = $1;
} 
 | text_string_sys {
    $$ = new RoleIdentOrText();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_ = $1;
} 
 | LEX_HOSTNAME {
    $$ = new RoleIdentOrText();
    $$->case_idx_ = CASE2;
} 
 ;

user_ident_or_text:
    error user_ident_or_text { $$ = $2; } |
ident_or_text {
    $$ = new UserIdentOrText();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_1_ = $1;
} 
 | ident_or_text  '@'  ident_or_text {
    $$ = new UserIdentOrText();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_1_ = $1;
    $$->ident_or_text_2_ = $3;
} 
 ;

user:
    error user { $$ = $2; } |
user_ident_or_text {
    $$ = new User();
    $$->case_idx_ = CASE0;
    $$->user_ident_or_text_ = $1;
} 
 | CURRENT_USER optional_braces {
    $$ = new User();
    $$->case_idx_ = CASE1;
    $$->optional_braces_ = $2;
} 
 ;

role:
    error role { $$ = $2; } |
role_ident_or_text {
    $$ = new Role();
    $$->case_idx_ = CASE0;
    $$->role_ident_or_text_ = $1;
} 
 | role_ident_or_text  '@'  ident_or_text {
    $$ = new Role();
    $$->case_idx_ = CASE1;
    $$->role_ident_or_text_ = $1;
    $$->ident_or_text_ = $3;
} 
 ;

schema:
    error schema { $$ = $2; } |
ident {
    $$ = new Schema();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

ident_keyword:
    error ident_keyword { $$ = $2; } |
ident_keywords_unambiguous {
    $$ = new IdentKeyword();
    $$->case_idx_ = CASE0;
    $$->ident_keywords_unambiguous_ = $1;
} 
 | ident_keywords_ambiguous_1_roles_and_labels {
    $$ = new IdentKeyword();
    $$->case_idx_ = CASE1;
    $$->ident_keywords_ambiguous_1_roles_and_labels_ = $1;
} 
 | ident_keywords_ambiguous_2_labels {
    $$ = new IdentKeyword();
    $$->case_idx_ = CASE2;
    $$->ident_keywords_ambiguous_2_labels_ = $1;
} 
 | ident_keywords_ambiguous_3_roles {
    $$ = new IdentKeyword();
    $$->case_idx_ = CASE3;
    $$->ident_keywords_ambiguous_3_roles_ = $1;
} 
 | ident_keywords_ambiguous_4_system_variables {
    $$ = new IdentKeyword();
    $$->case_idx_ = CASE4;
    $$->ident_keywords_ambiguous_4_system_variables_ = $1;
} 
 ;

ident_keywords_ambiguous_1_roles_and_labels:
EXECUTE {
    $$ = new IdentKeywordsAmbiguous1RolesAndLabels();
    $$->case_idx_ = CASE0;
} 
 | RESTART {
    $$ = new IdentKeywordsAmbiguous1RolesAndLabels();
    $$->case_idx_ = CASE1;
} 
 | SHUTDOWN {
    $$ = new IdentKeywordsAmbiguous1RolesAndLabels();
    $$->case_idx_ = CASE2;
} 
 ;

ident_keywords_ambiguous_2_labels:
ASCII {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE0;
} 
 | BEGIN {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE1;
} 
 | BYTE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE2;
} 
 | CACHE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE3;
} 
 | CHARSET {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE4;
} 
 | CHECKSUM {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE5;
} 
 | CLONE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE6;
} 
 | COMMENT {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE7;
} 
 | COMMIT {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE8;
} 
 | CONTAINS {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE9;
} 
 | DEALLOCATE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE10;
} 
 | DO {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE11;
} 
 | END {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE12;
} 
 | FLUSH {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE13;
} 
 | FOLLOWS {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE14;
} 
 | HANDLER {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE15;
} 
 | HELP {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE16;
} 
 | IMPORT {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE17;
} 
 | INSTALL {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE18;
} 
 | LANGUAGE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE19;
} 
 | NO {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE20;
} 
 | PRECEDES {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE21;
} 
 | PREPARE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE22;
} 
 | REPAIR {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE23;
} 
 | RESET {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE24;
} 
 | ROLLBACK {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE25;
} 
 | SAVEPOINT {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE26;
} 
 | SIGNED {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE27;
} 
 | SLAVE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE28;
} 
 | START {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE29;
} 
 | STOP {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE30;
} 
 | TRUNCATE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE31;
} 
 | UNICODE {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE32;
} 
 | UNINSTALL {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE33;
} 
 | XA {
    $$ = new IdentKeywordsAmbiguous2Labels();
    $$->case_idx_ = CASE34;
} 
 ;

label_keyword:
    error label_keyword { $$ = $2; } |
ident_keywords_unambiguous {
    $$ = new LabelKeyword();
    $$->case_idx_ = CASE0;
    $$->ident_keywords_unambiguous_ = $1;
} 
 | ident_keywords_ambiguous_3_roles {
    $$ = new LabelKeyword();
    $$->case_idx_ = CASE1;
    $$->ident_keywords_ambiguous_3_roles_ = $1;
} 
 | ident_keywords_ambiguous_4_system_variables {
    $$ = new LabelKeyword();
    $$->case_idx_ = CASE2;
    $$->ident_keywords_ambiguous_4_system_variables_ = $1;
} 
 ;

ident_keywords_ambiguous_3_roles:
EVENT {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE0;
} 
 | FILE {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE1;
} 
 | NONE {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE2;
} 
 | PROCESS {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE3;
} 
 | PROXY {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE4;
} 
 | RELOAD {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE5;
} 
 | REPLICATION {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE6;
} 
 | RESOURCE {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE7;
} 
 | SUPER {
    $$ = new IdentKeywordsAmbiguous3Roles();
    $$->case_idx_ = CASE8;
} 
 ;

ident_keywords_unambiguous:
    error ident_keywords_unambiguous { $$ = $2; } |
ACTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE0;
} 
 | ACCOUNT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE1;
} 
 | ACTIVE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE2;
} 
 | ADDDATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE3;
} 
 | ADMIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE4;
} 
 | AFTER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE5;
} 
 | AGAINST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE6;
} 
 | AGGREGATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE7;
} 
 | ALGORITHM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE8;
} 
 | ALWAYS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE9;
} 
 | ANY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE10;
} 
 | AT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE11;
} 
 | AUTOEXTEND_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE12;
} 
 | AUTO_INC {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE13;
} 
 | AVG_ROW_LENGTH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE14;
} 
 | AVG {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE15;
} 
 | BACKUP {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE16;
} 
 | BINLOG {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE17;
} 
 | BIT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE18;
} 
 | BLOCK {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE19;
} 
 | BOOLEAN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE20;
} 
 | BOOL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE21;
} 
 | BTREE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE22;
} 
 | BUCKETS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE23;
} 
 | CASCADED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE24;
} 
 | CATALOG_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE25;
} 
 | CHAIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE26;
} 
 | CHANGED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE27;
} 
 | CHANNEL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE28;
} 
 | CIPHER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE29;
} 
 | CLASS_ORIGIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE30;
} 
 | CLIENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE31;
} 
 | CLOSE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE32;
} 
 | COALESCE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE33;
} 
 | CODE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE34;
} 
 | COLLATION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE35;
} 
 | COLUMNS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE36;
} 
 | COLUMN_FORMAT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE37;
} 
 | COLUMN_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE38;
} 
 | COMMITTED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE39;
} 
 | COMPACT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE40;
} 
 | COMPLETION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE41;
} 
 | COMPONENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE42;
} 
 | COMPRESSED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE43;
} 
 | COMPRESSION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE44;
} 
 | CONCURRENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE45;
} 
 | CONNECTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE46;
} 
 | CONSISTENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE47;
} 
 | CONSTRAINT_CATALOG {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE48;
} 
 | CONSTRAINT_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE49;
} 
 | CONSTRAINT_SCHEMA {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE50;
} 
 | CONTEXT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE51;
} 
 | CPU {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE52;
} 
 | CURRENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE53;
} 
 | CURSOR_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE54;
} 
 | DATAFILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE55;
} 
 | DATA {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE56;
} 
 | DATETIME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE57;
} 
 | DATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE58;
} 
 | DAY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE59;
} 
 | DEFAULT_AUTH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE60;
} 
 | DEFINER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE61;
} 
 | DEFINITION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE62;
} 
 | DELAY_KEY_WRITE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE63;
} 
 | DESCRIPTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE64;
} 
 | DIAGNOSTICS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE65;
} 
 | DIRECTORY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE66;
} 
 | DISABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE67;
} 
 | DISCARD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE68;
} 
 | DISK {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE69;
} 
 | DUMPFILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE70;
} 
 | DUPLICATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE71;
} 
 | DYNAMIC {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE72;
} 
 | ENABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE73;
} 
 | ENCRYPTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE74;
} 
 | ENDS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE75;
} 
 | ENFORCED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE76;
} 
 | ENGINES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE77;
} 
 | ENGINE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE78;
} 
 | ENUM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE79;
} 
 | ERRORS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE80;
} 
 | ERROR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE81;
} 
 | ESCAPE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE82;
} 
 | EVENTS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE83;
} 
 | EVERY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE84;
} 
 | EXCHANGE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE85;
} 
 | EXCLUDE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE86;
} 
 | EXPANSION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE87;
} 
 | EXPIRE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE88;
} 
 | EXPORT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE89;
} 
 | EXTENDED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE90;
} 
 | EXTENT_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE91;
} 
 | FAST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE92;
} 
 | FAULTS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE93;
} 
 | FILE_BLOCK_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE94;
} 
 | FILTER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE95;
} 
 | FIRST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE96;
} 
 | FIXED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE97;
} 
 | FOLLOWING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE98;
} 
 | FORMAT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE99;
} 
 | FOUND {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE100;
} 
 | FULL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE101;
} 
 | GENERAL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE102;
} 
 | GEOMETRYCOLLECTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE103;
} 
 | GEOMETRY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE104;
} 
 | GET_FORMAT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE105;
} 
 | GET_MASTER_PUBLIC_KEY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE106;
} 
 | GRANTS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE107;
} 
 | GROUP_REPLICATION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE108;
} 
 | HASH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE109;
} 
 | HISTOGRAM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE110;
} 
 | HISTORY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE111;
} 
 | HOSTS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE112;
} 
 | HOST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE113;
} 
 | HOUR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE114;
} 
 | IDENTIFIED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE115;
} 
 | IGNORE_SERVER_IDS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE116;
} 
 | INACTIVE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE117;
} 
 | INDEXES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE118;
} 
 | INITIAL_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE119;
} 
 | INSERT_METHOD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE120;
} 
 | INSTANCE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE121;
} 
 | INVISIBLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE122;
} 
 | INVOKER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE123;
} 
 | IO {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE124;
} 
 | IPC {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE125;
} 
 | ISOLATION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE126;
} 
 | ISSUER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE127;
} 
 | JSON {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE128;
} 
 | KEY_BLOCK_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE129;
} 
 | LAST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE130;
} 
 | LEAVES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE131;
} 
 | LESS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE132;
} 
 | LEVEL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE133;
} 
 | LINESTRING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE134;
} 
 | LIST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE135;
} 
 | LOCKED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE136;
} 
 | LOCKS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE137;
} 
 | LOGFILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE138;
} 
 | LOGS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE139;
} 
 | MASTER_AUTO_POSITION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE140;
} 
 | MASTER_COMPRESSION_ALGORITHM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE141;
} 
 | MASTER_CONNECT_RETRY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE142;
} 
 | MASTER_DELAY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE143;
} 
 | MASTER_HEARTBEAT_PERIOD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE144;
} 
 | MASTER_HOST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE145;
} 
 | NETWORK_NAMESPACE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE146;
} 
 | MASTER_LOG_FILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE147;
} 
 | MASTER_LOG_POS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE148;
} 
 | MASTER_PASSWORD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE149;
} 
 | MASTER_PORT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE150;
} 
 | MASTER_PUBLIC_KEY_PATH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE151;
} 
 | MASTER_RETRY_COUNT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE152;
} 
 | MASTER_SERVER_ID {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE153;
} 
 | MASTER_SSL_CAPATH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE154;
} 
 | MASTER_SSL_CA {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE155;
} 
 | MASTER_SSL_CERT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE156;
} 
 | MASTER_SSL_CIPHER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE157;
} 
 | MASTER_SSL_CRLPATH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE158;
} 
 | MASTER_SSL_CRL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE159;
} 
 | MASTER_SSL_KEY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE160;
} 
 | MASTER_SSL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE161;
} 
 | MASTER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE162;
} 
 | MASTER_TLS_VERSION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE163;
} 
 | MASTER_USER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE164;
} 
 | MASTER_ZSTD_COMPRESSION_LEVEL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE165;
} 
 | MAX_CONNECTIONS_PER_HOUR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE166;
} 
 | MAX_QUERIES_PER_HOUR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE167;
} 
 | MAX_ROWS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE168;
} 
 | MAX_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE169;
} 
 | MAX_UPDATES_PER_HOUR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE170;
} 
/*  | MAX_USER_CONNECTIONS { */
/*     $$ = new IdentKeywordsUnambiguous(); */
/*     $$->case_idx_ = CASE171; */
/* }  */
 | MEDIUM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE172;
} 
 | MEMORY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE173;
} 
 | MERGE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE174;
} 
 | MESSAGE_TEXT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE175;
} 
 | MICROSECOND {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE176;
} 
 | MIGRATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE177;
} 
 | MINUTE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE178;
} 
 | MIN_ROWS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE179;
} 
 | MODE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE180;
} 
 | MODIFY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE181;
} 
 | MONTH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE182;
} 
 | MULTILINESTRING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE183;
} 
 | MULTIPOINT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE184;
} 
 | MULTIPOLYGON {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE185;
} 
 | MUTEX {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE186;
} 
 | MYSQL_ERRNO {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE187;
} 
 | NAMES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE188;
} 
 | NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE189;
} 
 | NATIONAL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE190;
} 
 | NCHAR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE191;
} 
 | NDBCLUSTER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE192;
} 
 | NESTED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE193;
} 
 | NEVER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE194;
} 
 | NEW {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE195;
} 
 | NEXT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE196;
} 
 | NODEGROUP {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE197;
} 
 | NOWAIT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE198;
} 
 | NO_WAIT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE199;
} 
 | NULLS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE200;
} 
 | NUMBER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE201;
} 
 | NVARCHAR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE202;
} 
 | OFFSET {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE203;
} 
 | OJ {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE204;
} 
 | OLD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE205;
} 
 | ONE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE206;
} 
 | ONLY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE207;
} 
 | OPEN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE208;
} 
 | OPTIONAL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE209;
} 
 | OPTIONS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE210;
} 
 | ORDINALITY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE211;
} 
 | ORGANIZATION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE212;
} 
 | OTHERS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE213;
} 
 | OWNER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE214;
} 
 | PACK_KEYS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE215;
} 
 | PAGE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE216;
} 
 | PARSER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE217;
} 
 | PARTIAL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE218;
} 
 | PARTITIONING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE219;
} 
 | PARTITIONS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE220;
} 
/*  | PASSWORD { */
/*     $$ = new IdentKeywordsUnambiguous(); */
/*     $$->case_idx_ = CASE221; */
/* }  */
 | PATH {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE222;
} 
 | PHASE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE223;
} 
 | PLUGINS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE224;
} 
 | PLUGIN_DIR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE225;
} 
 | PLUGIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE226;
} 
 | POINT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE227;
} 
 | POLYGON {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE228;
} 
 | PORT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE229;
} 
 | PRECEDING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE230;
} 
 | PRESERVE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE231;
} 
 | PREV {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE232;
} 
 | PRIVILEGES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE233;
} 
 | PRIVILEGE_CHECKS_USER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE234;
} 
 | PROCESSLIST {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE235;
} 
 | PROFILES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE236;
} 
 | PROFILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE237;
} 
 | QUARTER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE238;
} 
 | QUERY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE239;
} 
 | QUICK {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE240;
} 
 | RANDOM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE241;
} 
 | READ_ONLY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE242;
} 
 | REBUILD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE243;
} 
 | RECOVER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE244;
} 
 | REDO_BUFFER_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE245;
} 
 | REDUNDANT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE246;
} 
 | REFERENCE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE247;
} 
 | RELAY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE248;
} 
 | RELAYLOG {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE249;
} 
 | RELAY_LOG_FILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE250;
} 
 | RELAY_LOG_POS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE251;
} 
 | RELAY_THREAD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE252;
} 
 | REMOVE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE253;
} 
 | REORGANIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE254;
} 
 | REPEATABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE255;
} 
 | REPLICATE_DO_DB {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE256;
} 
 | REPLICATE_DO_TABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE257;
} 
 | REPLICATE_IGNORE_DB {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE258;
} 
 | REPLICATE_IGNORE_TABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE259;
} 
 | REPLICATE_REWRITE_DB {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE260;
} 
 | REPLICATE_WILD_DO_TABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE261;
} 
 | REPLICATE_WILD_IGNORE_TABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE262;
} 
 | RESOURCES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE263;
} 
 | RESPECT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE264;
} 
 | RESTORE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE265;
} 
 | RESUME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE266;
} 
 | RETAIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE267;
} 
 | RETURNED_SQLSTATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE268;
} 
 | RETURNS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE269;
} 
 | REUSE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE270;
} 
 | REVERSE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE271;
} 
 | ROLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE272;
} 
 | ROLLUP {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE273;
} 
 | ROTATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE274;
} 
 | ROUTINE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE275;
} 
 | ROW_COUNT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE276;
} 
 | ROW_FORMAT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE277;
} 
 | RTREE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE278;
} 
 | SCHEDULE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE279;
} 
 | SCHEMA_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE280;
} 
 | SECONDARY_ENGINE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE281;
} 
 | SECONDARY_LOAD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE282;
} 
 | SECONDARY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE283;
} 
 | SECONDARY_UNLOAD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE284;
} 
 | SECOND {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE285;
} 
 | SECURITY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE286;
} 
 | SERIALIZABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE287;
} 
 | SERIAL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE288;
} 
 | SERVER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE289;
} 
 | SHARE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE290;
} 
 | SIMPLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE291;
} 
 | SKIP {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE292;
} 
 | SLOW {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE293;
} 
 | SNAPSHOT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE294;
} 
 | SOCKET {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE295;
} 
 | SONAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE296;
} 
 | SOUNDS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE297;
} 
 | SOURCE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE298;
} 
 | SQL_AFTER_GTIDS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE299;
} 
 | SQL_AFTER_MTS_GAPS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE300;
} 
 | SQL_BEFORE_GTIDS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE301;
} 
 | SQL_BUFFER_RESULT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE302;
} 
 | SQL_NO_CACHE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE303;
} 
 | SQL_THREAD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE304;
} 
 | SRID {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE305;
} 
 | STACKED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE306;
} 
 | STARTS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE307;
} 
 | STATS_AUTO_RECALC {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE308;
} 
 | STATS_PERSISTENT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE309;
} 
 | STATS_SAMPLE_PAGES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE310;
} 
 | STATUS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE311;
} 
 | STORAGE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE312;
} 
 | STRING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE313;
} 
 | SUBCLASS_ORIGIN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE314;
} 
 | SUBDATE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE315;
} 
 | SUBJECT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE316;
} 
 | SUBPARTITIONS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE317;
} 
 | SUBPARTITION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE318;
} 
 | SUSPEND {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE319;
} 
 | SWAPS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE320;
} 
 | SWITCHES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE321;
} 
 | TABLES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE322;
} 
 | TABLESPACE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE323;
} 
 | TABLE_CHECKSUM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE324;
} 
 | TABLE_NAME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE325;
} 
 | TEMPORARY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE326;
} 
 | TEMPTABLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE327;
} 
 | TEXT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE328;
} 
 | THAN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE329;
} 
 | THREAD_PRIORITY {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE330;
} 
 | TIES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE331;
} 
 | TIMESTAMP_ADD {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE332;
} 
 | TIMESTAMP_DIFF {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE333;
} 
 | TIMESTAMP {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE334;
} 
 | TIME {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE335;
} 
 | TRANSACTION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE336;
} 
 | TRIGGERS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE337;
} 
 | TYPES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE338;
} 
 | TYPE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE339;
} 
 | UNBOUNDED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE340;
} 
 | UNCOMMITTED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE341;
} 
 | UNDEFINED {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE342;
} 
 | UNDOFILE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE343;
} 
 | UNDO_BUFFER_SIZE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE344;
} 
 | UNKNOWN {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE345;
} 
 | UNTIL {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE346;
} 
 | UPGRADE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE347;
} 
 | USER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE348;
} 
 | USE_FRM {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE349;
} 
 | VALIDATION {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE350;
} 
 | VALUE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE351;
} 
 | VARIABLES {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE352;
} 
 | VCPU {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE353;
} 
 | VIEW {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE354;
} 
 | VISIBLE {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE355;
} 
 | WAIT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE356;
} 
 | WARNINGS {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE357;
} 
 | WEEK {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE358;
} 
 | WEIGHT_STRING {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE359;
} 
 | WITHOUT {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE360;
} 
 | WORK {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE361;
} 
 | WRAPPER {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE362;
} 
 | X509 {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE363;
} 
 | XID {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE364;
} 
 | XML {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE365;
} 
 | YEAR {
    $$ = new IdentKeywordsUnambiguous();
    $$->case_idx_ = CASE366;
} 
 ;

role_keyword:
    error role_keyword { $$ = $2; } |
ident_keywords_unambiguous {
    $$ = new RoleKeyword();
    $$->case_idx_ = CASE0;
    $$->ident_keywords_unambiguous_ = $1;
} 
 | ident_keywords_ambiguous_2_labels {
    $$ = new RoleKeyword();
    $$->case_idx_ = CASE1;
    $$->ident_keywords_ambiguous_2_labels_ = $1;
} 
 | ident_keywords_ambiguous_4_system_variables {
    $$ = new RoleKeyword();
    $$->case_idx_ = CASE2;
    $$->ident_keywords_ambiguous_4_system_variables_ = $1;
} 
 ;

lvalue_keyword:
    error lvalue_keyword { $$ = $2; } |
ident_keywords_unambiguous {
    $$ = new LvalueKeyword();
    $$->case_idx_ = CASE0;
    $$->ident_keywords_unambiguous_ = $1;
} 
 | ident_keywords_ambiguous_1_roles_and_labels {
    $$ = new LvalueKeyword();
    $$->case_idx_ = CASE1;
    $$->ident_keywords_ambiguous_1_roles_and_labels_ = $1;
} 
 | ident_keywords_ambiguous_2_labels {
    $$ = new LvalueKeyword();
    $$->case_idx_ = CASE2;
    $$->ident_keywords_ambiguous_2_labels_ = $1;
} 
 | ident_keywords_ambiguous_3_roles {
    $$ = new LvalueKeyword();
    $$->case_idx_ = CASE3;
    $$->ident_keywords_ambiguous_3_roles_ = $1;
} 
 ;

ident_keywords_ambiguous_4_system_variables:
GLOBAL {
    $$ = new IdentKeywordsAmbiguous4SystemVariables();
    $$->case_idx_ = CASE0;
} 
 | LOCAL {
    $$ = new IdentKeywordsAmbiguous4SystemVariables();
    $$->case_idx_ = CASE1;
} 
 | PERSIST {
    $$ = new IdentKeywordsAmbiguous4SystemVariables();
    $$->case_idx_ = CASE2;
} 
 | PERSIST_ONLY {
    $$ = new IdentKeywordsAmbiguous4SystemVariables();
    $$->case_idx_ = CASE3;
} 
 | SESSION {
    $$ = new IdentKeywordsAmbiguous4SystemVariables();
    $$->case_idx_ = CASE4;
} 
 ;

set:
    error set { $$ = $2; } |
SET start_option_value_list {
    $$ = new Set();
    $$->case_idx_ = CASE0;
    $$->start_option_value_list_ = $2;
} 
 ;

start_option_value_list:
    error start_option_value_list { $$ = $2; } |
option_value_no_option_type option_value_list_continued {
    $$ = new StartOptionValueList();
    $$->case_idx_ = CASE0;
    $$->option_value_no_option_type_ = $1;
    $$->option_value_list_continued_ = $2;
} 
 | TRANSACTION transaction_characteristics {
    $$ = new StartOptionValueList();
    $$->case_idx_ = CASE1;
    $$->transaction_characteristics_ = $2;
} 
 | option_type start_option_value_list_following_option_type {
    $$ = new StartOptionValueList();
    $$->case_idx_ = CASE2;
    $$->option_type_ = $1;
    $$->start_option_value_list_following_option_type_ = $2;
} 
/*  | PASSWORD equal text_string_password opt_replace_password opt_retain_current_password { */
/*     $$ = new StartOptionValueList(); */
/*     $$->case_idx_ = CASE3; */
/*     $$->equal_ = $2; */
/*     $$->text_string_password_ = $3; */
/*     $$->opt_replace_password_ = $4; */
/*     $$->opt_retain_current_password_ = $5; */
/* }  */
/*  | PASSWORD TO RANDOM opt_replace_password opt_retain_current_password { */
/*     $$ = new StartOptionValueList(); */
/*     $$->case_idx_ = CASE4; */
/*     $$->opt_replace_password_ = $4; */
/*     $$->opt_retain_current_password_ = $5; */
/* }  */
/*  | PASSWORD FOR user equal text_string_password opt_replace_password opt_retain_current_password { */
/*     $$ = new StartOptionValueList(); */
/*     $$->case_idx_ = CASE5; */
/*     $$->user_ = $3; */
/*     $$->equal_ = $4; */
/*     $$->text_string_password_ = $5; */
/*     $$->opt_replace_password_ = $6; */
/*     $$->opt_retain_current_password_ = $7; */
/* }  */
/*  | PASSWORD FOR user TO RANDOM opt_replace_password opt_retain_current_password { */
/*     $$ = new StartOptionValueList(); */
/*     $$->case_idx_ = CASE6; */
/*     $$->user_ = $3; */
/*     $$->opt_replace_password_ = $6; */
/*     $$->opt_retain_current_password_ = $7; */
/* }  */
 ;

set_role_stmt:
    error set_role_stmt { $$ = $2; } |
SET ROLE role_list {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE0;
    $$->role_list_1_ = $3;
} 
 | SET ROLE NONE {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE1;
} 
 | SET ROLE DEFAULT {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE2;
} 
 | SET DEFAULT ROLE role_list TO role_list {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE3;
    $$->role_list_1_ = $4;
    $$->role_list_2_ = $6;
} 
 | SET DEFAULT ROLE NONE TO role_list {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE4;
    $$->role_list_1_ = $6;
} 
 | SET DEFAULT ROLE ALL TO role_list {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE5;
    $$->role_list_1_ = $6;
} 
 | SET ROLE ALL opt_except_role_list {
    $$ = new SetRoleStmt();
    $$->case_idx_ = CASE6;
    $$->opt_except_role_list_ = $4;
} 
 ;

opt_except_role_list:
    error opt_except_role_list { $$ = $2; } |
 {
    $$ = new OptExceptRoleList();
    $$->case_idx_ = CASE0;
} 
 | EXCEPT role_list {
    $$ = new OptExceptRoleList();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $2;
} 
 ;

set_resource_group_stmt:
    error set_resource_group_stmt { $$ = $2; } |
SET RESOURCE GROUP ident {
    $$ = new SetResourceGroupStmt();
    $$->case_idx_ = CASE0;
    $$->ident_ = $4;
} 
 | SET RESOURCE GROUP ident FOR thread_id_list_options {
    $$ = new SetResourceGroupStmt();
    $$->case_idx_ = CASE1;
    $$->ident_ = $4;
    $$->thread_id_list_options_ = $6;
} 
 ;

thread_id_list:
    error thread_id_list { $$ = $2; } |
real_ulong_num {
    $$ = new ThreadIdList();
    $$->case_idx_ = CASE0;
    $$->real_ulong_num_ = $1;
} 
 | thread_id_list opt_comma real_ulong_num {
    $$ = new ThreadIdList();
    $$->case_idx_ = CASE1;
    $$->thread_id_list_ = $1;
    $$->opt_comma_ = $2;
    $$->real_ulong_num_ = $3;
} 
 ;

thread_id_list_options:
    error thread_id_list_options { $$ = $2; } |
thread_id_list {
    $$ = new ThreadIdListOptions();
    $$->case_idx_ = CASE0;
    $$->thread_id_list_ = $1;
} 
 ;

start_option_value_list_following_option_type:
    error start_option_value_list_following_option_type { $$ = $2; } |
option_value_following_option_type option_value_list_continued {
    $$ = new StartOptionValueListFollowingOptionType();
    $$->case_idx_ = CASE0;
    $$->option_value_following_option_type_ = $1;
    $$->option_value_list_continued_ = $2;
} 
 | TRANSACTION transaction_characteristics {
    $$ = new StartOptionValueListFollowingOptionType();
    $$->case_idx_ = CASE1;
    $$->transaction_characteristics_ = $2;
} 
 ;

option_value_list_continued:
    error option_value_list_continued { $$ = $2; } |
 {
    $$ = new OptionValueListContinued();
    $$->case_idx_ = CASE0;
} 
 | ','  option_value_list {
    $$ = new OptionValueListContinued();
    $$->case_idx_ = CASE1;
    $$->option_value_list_ = $2;
} 
 ;

option_value_list:
    error option_value_list { $$ = $2; } |
option_value {
    $$ = new OptionValueList();
    $$->case_idx_ = CASE0;
    $$->option_value_ = $1;
} 
 | option_value_list  ','  option_value {
    $$ = new OptionValueList();
    $$->case_idx_ = CASE1;
    $$->option_value_list_ = $1;
    $$->option_value_ = $3;
} 
 ;

option_value:
    error option_value { $$ = $2; } |
option_type option_value_following_option_type {
    $$ = new OptionValue();
    $$->case_idx_ = CASE0;
    $$->option_type_ = $1;
    $$->option_value_following_option_type_ = $2;
} 
 | option_value_no_option_type {
    $$ = new OptionValue();
    $$->case_idx_ = CASE1;
    $$->option_value_no_option_type_ = $1;
} 
 ;

option_type:
    error option_type { $$ = $2; } |
GLOBAL {
    $$ = new OptionType();
    $$->case_idx_ = CASE0;
} 
 | PERSIST {
    $$ = new OptionType();
    $$->case_idx_ = CASE1;
} 
 | PERSIST_ONLY {
    $$ = new OptionType();
    $$->case_idx_ = CASE2;
} 
 | LOCAL {
    $$ = new OptionType();
    $$->case_idx_ = CASE3;
} 
 | SESSION {
    $$ = new OptionType();
    $$->case_idx_ = CASE4;
} 
 ;

opt_var_type:
    error opt_var_type { $$ = $2; } |
 {
    $$ = new OptVarType();
    $$->case_idx_ = CASE0;
} 
 | GLOBAL {
    $$ = new OptVarType();
    $$->case_idx_ = CASE1;
} 
 | LOCAL {
    $$ = new OptVarType();
    $$->case_idx_ = CASE2;
} 
 | SESSION {
    $$ = new OptVarType();
    $$->case_idx_ = CASE3;
} 
 ;

opt_var_ident_type:
    error opt_var_ident_type { $$ = $2; } |
 {
    $$ = new OptVarIdentType();
    $$->case_idx_ = CASE0;
} 
 | GLOBAL  '.' {
    $$ = new OptVarIdentType();
    $$->case_idx_ = CASE1;
} 
 | LOCAL  '.' {
    $$ = new OptVarIdentType();
    $$->case_idx_ = CASE2;
} 
 | SESSION  '.' {
    $$ = new OptVarIdentType();
    $$->case_idx_ = CASE3;
} 
 ;

opt_set_var_ident_type:
    error opt_set_var_ident_type { $$ = $2; } |
 {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE0;
} 
 | PERSIST  '.' {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE1;
} 
 | PERSIST_ONLY  '.' {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE2;
} 
 | GLOBAL  '.' {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE3;
} 
 | LOCAL  '.' {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE4;
} 
 | SESSION  '.' {
    $$ = new OptSetVarIdentType();
    $$->case_idx_ = CASE5;
} 
 ;

option_value_following_option_type:
    error option_value_following_option_type { $$ = $2; } |
internal_variable_name equal set_expr_or_default {
    $$ = new OptionValueFollowingOptionType();
    $$->case_idx_ = CASE0;
    $$->internal_variable_name_ = $1;
    $$->equal_ = $2;
    $$->set_expr_or_default_ = $3;
} 
 ;

option_value_no_option_type:
    error option_value_no_option_type { $$ = $2; } |
internal_variable_name equal set_expr_or_default {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE0;
    $$->internal_variable_name_ = $1;
    $$->equal_ = $2;
    $$->set_expr_or_default_ = $3;
} 
 | '@'  ident_or_text equal expr {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE1;
    $$->ident_or_text_ = $2;
    $$->equal_ = $3;
    $$->expr_ = $4;
} 
 | '@'   '@'  opt_set_var_ident_type internal_variable_name equal set_expr_or_default {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE2;
    $$->opt_set_var_ident_type_ = $3;
    $$->internal_variable_name_ = $4;
    $$->equal_ = $5;
    $$->set_expr_or_default_ = $6;
} 
 | character_set old_or_new_charset_name_or_default {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE3;
    $$->character_set_ = $1;
    $$->old_or_new_charset_name_or_default_ = $2;
} 
 | NAMES equal expr {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE4;
    $$->equal_ = $2;
    $$->expr_ = $3;
} 
 | NAMES charset_name opt_collate {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE5;
    $$->charset_name_ = $2;
    $$->opt_collate_ = $3;
} 
 | NAMES DEFAULT {
    $$ = new OptionValueNoOptionType();
    $$->case_idx_ = CASE6;
} 
 ;

internal_variable_name:
    error internal_variable_name { $$ = $2; } |
lvalue_ident {
    $$ = new InternalVariableName();
    $$->case_idx_ = CASE0;
    $$->lvalue_ident_ = $1;
} 
 | lvalue_ident  '.'  ident {
    $$ = new InternalVariableName();
    $$->case_idx_ = CASE1;
    $$->lvalue_ident_ = $1;
    $$->ident_ = $3;
} 
 | DEFAULT  '.'  ident {
    $$ = new InternalVariableName();
    $$->case_idx_ = CASE2;
    $$->ident_ = $3;
} 
 ;

transaction_characteristics:
    error transaction_characteristics { $$ = $2; } |
transaction_access_mode opt_isolation_level {
    $$ = new TransactionCharacteristics();
    $$->case_idx_ = CASE0;
    $$->transaction_access_mode_ = $1;
    $$->opt_isolation_level_ = $2;
} 
 | isolation_level opt_transaction_access_mode {
    $$ = new TransactionCharacteristics();
    $$->case_idx_ = CASE1;
    $$->isolation_level_ = $1;
    $$->opt_transaction_access_mode_ = $2;
} 
 ;

transaction_access_mode:
    error transaction_access_mode { $$ = $2; } |
transaction_access_mode_types {
    $$ = new TransactionAccessMode();
    $$->case_idx_ = CASE0;
    $$->transaction_access_mode_types_ = $1;
} 
 ;

opt_transaction_access_mode:
    error opt_transaction_access_mode { $$ = $2; } |
 {
    $$ = new OptTransactionAccessMode();
    $$->case_idx_ = CASE0;
} 
 | ','  transaction_access_mode {
    $$ = new OptTransactionAccessMode();
    $$->case_idx_ = CASE1;
    $$->transaction_access_mode_ = $2;
} 
 ;

isolation_level:
    error isolation_level { $$ = $2; } |
ISOLATION LEVEL isolation_types {
    $$ = new IsolationLevel();
    $$->case_idx_ = CASE0;
    $$->isolation_types_ = $3;
} 
 ;

opt_isolation_level:
    error opt_isolation_level { $$ = $2; } |
 {
    $$ = new OptIsolationLevel();
    $$->case_idx_ = CASE0;
} 
 | ','  isolation_level {
    $$ = new OptIsolationLevel();
    $$->case_idx_ = CASE1;
    $$->isolation_level_ = $2;
} 
 ;

transaction_access_mode_types:
    error transaction_access_mode_types { $$ = $2; } |
READ ONLY {
    $$ = new TransactionAccessModeTypes();
    $$->case_idx_ = CASE0;
} 
 | READ WRITE {
    $$ = new TransactionAccessModeTypes();
    $$->case_idx_ = CASE1;
} 
 ;

isolation_types:
    error isolation_types { $$ = $2; } |
READ UNCOMMITTED {
    $$ = new IsolationTypes();
    $$->case_idx_ = CASE0;
} 
 | READ COMMITTED {
    $$ = new IsolationTypes();
    $$->case_idx_ = CASE1;
} 
 | REPEATABLE READ {
    $$ = new IsolationTypes();
    $$->case_idx_ = CASE2;
} 
 | SERIALIZABLE {
    $$ = new IsolationTypes();
    $$->case_idx_ = CASE3;
} 
 ;

set_expr_or_default:
    error set_expr_or_default { $$ = $2; } |
expr {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE0;
    $$->expr_ = $1;
} 
 | DEFAULT {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE1;
} 
 | ON {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE2;
} 
 | ALL {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE3;
} 
 | BINARY {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE4;
} 
 | ROW {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE5;
} 
 | SYSTEM {
    $$ = new SetExprOrDefault();
    $$->case_idx_ = CASE6;
} 
 ;

lock:
    error lock { $$ = $2; } |
LOCK table_or_tables  table_lock_list {
    $$ = new Lock();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $2;
    $$->table_lock_list_ = $3;
} 
 | LOCK INSTANCE FOR BACKUP {
    $$ = new Lock();
    $$->case_idx_ = CASE1;
} 
 ;

table_or_tables:
    error table_or_tables { $$ = $2; } |
TABLE {
    $$ = new TableOrTables();
    $$->case_idx_ = CASE0;
} 
 | TABLES {
    $$ = new TableOrTables();
    $$->case_idx_ = CASE1;
} 
 ;

table_lock_list:
    error table_lock_list { $$ = $2; } |
table_lock {
    $$ = new TableLockList();
    $$->case_idx_ = CASE0;
    $$->table_lock_ = $1;
} 
 | table_lock_list  ','  table_lock {
    $$ = new TableLockList();
    $$->case_idx_ = CASE1;
    $$->table_lock_list_ = $1;
    $$->table_lock_ = $3;
} 
 ;

table_lock:
    error table_lock { $$ = $2; } |
table_ident opt_table_alias lock_option {
    $$ = new TableLock();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $1;
    $$->opt_table_alias_ = $2;
    $$->lock_option_ = $3;
} 
 ;

lock_option:
    error lock_option { $$ = $2; } |
READ {
    $$ = new LockOption();
    $$->case_idx_ = CASE0;
} 
 | WRITE {
    $$ = new LockOption();
    $$->case_idx_ = CASE1;
} 
 | LOW_PRIORITY WRITE {
    $$ = new LockOption();
    $$->case_idx_ = CASE2;
} 
 | READ LOCAL {
    $$ = new LockOption();
    $$->case_idx_ = CASE3;
} 
 ;

unlock:
    error unlock { $$ = $2; } |
UNLOCK  table_or_tables {
    $$ = new Unlock();
    $$->case_idx_ = CASE0;
    $$->table_or_tables_ = $2;
} 
 | UNLOCK INSTANCE {
    $$ = new Unlock();
    $$->case_idx_ = CASE1;
} 
 ;

shutdown_stmt:
    error shutdown_stmt { $$ = $2; } |
SHUTDOWN {
    $$ = new ShutdownStmt();
    $$->case_idx_ = CASE0;
} 
 ;

restart_server_stmt:
    error restart_server_stmt { $$ = $2; } |
RESTART {
    $$ = new RestartServerStmt();
    $$->case_idx_ = CASE0;
} 
 ;

alter_instance_stmt:
    error alter_instance_stmt { $$ = $2; } |
ALTER INSTANCE alter_instance_action {
    $$ = new AlterInstanceStmt();
    $$->case_idx_ = CASE0;
    $$->alter_instance_action_ = $3;
} 
 ;

alter_instance_action:
    error alter_instance_action { $$ = $2; } |
ROTATE ident_or_text MASTER KEY {
    $$ = new AlterInstanceAction();
    $$->case_idx_ = CASE0;
    $$->ident_or_text_ = $2;
} 
 | RELOAD ident {
    $$ = new AlterInstanceAction();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;
} 
 | RELOAD ident NO ROLLBACK ON ERROR {
    $$ = new AlterInstanceAction();
    $$->case_idx_ = CASE2;
    $$->ident_ = $2;
} 
 ;

handler_stmt:
    error handler_stmt { $$ = $2; } |
HANDLER table_ident OPEN opt_table_alias {
    $$ = new HandlerStmt();
    $$->case_idx_ = CASE0;
    $$->table_ident_ = $2;
    $$->opt_table_alias_ = $4;
} 
 | HANDLER ident CLOSE {
    $$ = new HandlerStmt();
    $$->case_idx_ = CASE1;
    $$->ident_1_ = $2;
} 
 | HANDLER ident READ handler_scan_function opt_where_clause opt_limit_clause {
    $$ = new HandlerStmt();
    $$->case_idx_ = CASE2;
    $$->ident_1_ = $2;
    $$->handler_scan_function_ = $4;
    $$->opt_where_clause_ = $5;
    $$->opt_limit_clause_ = $6;
} 
 | HANDLER ident READ ident handler_rkey_function opt_where_clause opt_limit_clause {
    $$ = new HandlerStmt();
    $$->case_idx_ = CASE3;
    $$->ident_1_ = $2;
    $$->ident_2_ = $4;
    $$->handler_rkey_function_ = $5;
    $$->opt_where_clause_ = $6;
    $$->opt_limit_clause_ = $7;
} 
 | HANDLER ident READ ident handler_rkey_mode  '('  values  ')'  opt_where_clause opt_limit_clause {
    $$ = new HandlerStmt();
    $$->case_idx_ = CASE4;
    $$->ident_1_ = $2;
    $$->ident_2_ = $4;
    $$->handler_rkey_mode_ = $5;
    $$->values_ = $7;
    $$->opt_where_clause_ = $9;
    $$->opt_limit_clause_ = $10;
} 
 ;

handler_scan_function:
    error handler_scan_function { $$ = $2; } |
FIRST {
    $$ = new HandlerScanFunction();
    $$->case_idx_ = CASE0;
} 
 | NEXT {
    $$ = new HandlerScanFunction();
    $$->case_idx_ = CASE1;
} 
 ;

handler_rkey_function:
    error handler_rkey_function { $$ = $2; } |
FIRST {
    $$ = new HandlerRkeyFunction();
    $$->case_idx_ = CASE0;
} 
 | NEXT {
    $$ = new HandlerRkeyFunction();
    $$->case_idx_ = CASE1;
} 
 | PREV {
    $$ = new HandlerRkeyFunction();
    $$->case_idx_ = CASE2;
} 
 | LAST {
    $$ = new HandlerRkeyFunction();
    $$->case_idx_ = CASE3;
} 
 ;

handler_rkey_mode:
    error handler_rkey_mode { $$ = $2; } |
EQ {
    $$ = new HandlerRkeyMode();
    $$->case_idx_ = CASE0;
} 
 | GE {
    $$ = new HandlerRkeyMode();
    $$->case_idx_ = CASE1;
} 
 | LE {
    $$ = new HandlerRkeyMode();
    $$->case_idx_ = CASE2;
} 
 | GT {
    $$ = new HandlerRkeyMode();
    $$->case_idx_ = CASE3;
} 
 | LT {
    $$ = new HandlerRkeyMode();
    $$->case_idx_ = CASE4;
} 
 ;

revoke:
    error revoke { $$ = $2; } |
REVOKE role_or_privilege_list FROM user_list {
    $$ = new Revoke();
    $$->case_idx_ = CASE0;
    $$->role_or_privilege_list_ = $2;
    $$->user_list_ = $4;
} 
 | REVOKE role_or_privilege_list ON opt_acl_type grant_ident FROM user_list {
    $$ = new Revoke();
    $$->case_idx_ = CASE1;
    $$->role_or_privilege_list_ = $2;
    $$->opt_acl_type_ = $4;
    $$->grant_ident_ = $5;
    $$->user_list_ = $7;
} 
 | REVOKE ALL opt_privileges  ON opt_acl_type grant_ident FROM user_list {
    $$ = new Revoke();
    $$->case_idx_ = CASE2;
    $$->opt_privileges_ = $3;
    $$->opt_acl_type_ = $5;
    $$->grant_ident_ = $6;
    $$->user_list_ = $8;
} 
 | REVOKE ALL opt_privileges  ','  GRANT OPTION FROM user_list {
    $$ = new Revoke();
    $$->case_idx_ = CASE3;
    $$->opt_privileges_ = $3;
    $$->user_list_ = $8;
} 
 | REVOKE PROXY ON user FROM user_list {
    $$ = new Revoke();
    $$->case_idx_ = CASE4;
    $$->user_ = $4;
    $$->user_list_ = $6;
} 
 ;

grant:
    error grant { $$ = $2; } |
GRANT role_or_privilege_list TO user_list opt_with_admin_option {
    $$ = new Grant();
    $$->case_idx_ = CASE0;
    $$->role_or_privilege_list_ = $2;
    $$->user_list_ = $4;
    $$->opt_with_admin_option_ = $5;
} 
 | GRANT role_or_privilege_list ON opt_acl_type grant_ident TO user_list grant_options opt_grant_as {
    $$ = new Grant();
    $$->case_idx_ = CASE1;
    $$->role_or_privilege_list_ = $2;
    $$->opt_acl_type_ = $4;
    $$->grant_ident_ = $5;
    $$->user_list_ = $7;
    $$->grant_options_ = $8;
    $$->opt_grant_as_ = $9;
} 
 | GRANT ALL opt_privileges  ON opt_acl_type grant_ident TO user_list grant_options opt_grant_as {
    $$ = new Grant();
    $$->case_idx_ = CASE2;
    $$->opt_privileges_ = $3;
    $$->opt_acl_type_ = $5;
    $$->grant_ident_ = $6;
    $$->user_list_ = $8;
    $$->grant_options_ = $9;
    $$->opt_grant_as_ = $10;
} 
 | GRANT PROXY ON user TO user_list opt_grant_option {
    $$ = new Grant();
    $$->case_idx_ = CASE3;
    $$->user_ = $4;
    $$->user_list_ = $6;
    $$->opt_grant_option_ = $7;
} 
 ;

opt_acl_type:
    error opt_acl_type { $$ = $2; } |
 {
    $$ = new OptAclType();
    $$->case_idx_ = CASE0;
} 
 | TABLE {
    $$ = new OptAclType();
    $$->case_idx_ = CASE1;
} 
 | FUNCTION {
    $$ = new OptAclType();
    $$->case_idx_ = CASE2;
} 
 | PROCEDURE {
    $$ = new OptAclType();
    $$->case_idx_ = CASE3;
} 
 ;

opt_privileges:
    error opt_privileges { $$ = $2; } |
 {
    $$ = new OptPrivileges();
    $$->case_idx_ = CASE0;
} 
 | PRIVILEGES {
    $$ = new OptPrivileges();
    $$->case_idx_ = CASE1;
} 
 ;

role_or_privilege_list:
    error role_or_privilege_list { $$ = $2; } |
role_or_privilege {
    $$ = new RoleOrPrivilegeList();
    $$->case_idx_ = CASE0;
    $$->role_or_privilege_ = $1;
} 
 | role_or_privilege_list  ','  role_or_privilege {
    $$ = new RoleOrPrivilegeList();
    $$->case_idx_ = CASE1;
    $$->role_or_privilege_list_ = $1;
    $$->role_or_privilege_ = $3;
} 
 ;

role_or_privilege:
    error role_or_privilege { $$ = $2; } |
role_ident_or_text opt_column_list {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE0;
    $$->role_ident_or_text_ = $1;
    $$->opt_column_list_ = $2;
} 
 | role_ident_or_text  '@'  ident_or_text {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE1;
    $$->role_ident_or_text_ = $1;
    $$->ident_or_text_ = $3;
} 
 | SELECT opt_column_list {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE2;
    $$->opt_column_list_ = $2;
} 
 | INSERT opt_column_list {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE3;
    $$->opt_column_list_ = $2;
} 
 | UPDATE opt_column_list {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE4;
    $$->opt_column_list_ = $2;
} 
 | REFERENCES opt_column_list {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE5;
    $$->opt_column_list_ = $2;
} 
 | DELETE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE6;
} 
 | USAGE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE7;
} 
 | INDEX {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE8;
} 
 | ALTER {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE9;
} 
 | CREATE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE10;
} 
 | DROP {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE11;
} 
 | EXECUTE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE12;
} 
 | RELOAD {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE13;
} 
 | SHUTDOWN {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE14;
} 
 | PROCESS {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE15;
} 
 | FILE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE16;
} 
 | GRANT OPTION {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE17;
} 
 | SHOW DATABASES {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE18;
} 
 | SUPER {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE19;
} 
 | CREATE TEMPORARY TABLES {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE20;
} 
 | LOCK TABLES {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE21;
} 
 | REPLICATION SLAVE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE22;
} 
 | REPLICATION CLIENT {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE23;
} 
 | CREATE VIEW {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE24;
} 
 | SHOW VIEW {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE25;
} 
 | CREATE ROUTINE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE26;
} 
 | ALTER ROUTINE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE27;
} 
 | CREATE USER {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE28;
} 
 | EVENT {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE29;
} 
 | TRIGGER {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE30;
} 
 | CREATE TABLESPACE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE31;
} 
 | CREATE ROLE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE32;
} 
 | DROP ROLE {
    $$ = new RoleOrPrivilege();
    $$->case_idx_ = CASE33;
} 
 ;

opt_with_admin_option:
    error opt_with_admin_option { $$ = $2; } |
 {
    $$ = new OptWithAdminOption();
    $$->case_idx_ = CASE0;
} 
 | WITH ADMIN OPTION {
    $$ = new OptWithAdminOption();
    $$->case_idx_ = CASE1;
} 
 ;

opt_and:
    error opt_and { $$ = $2; } |
 {
    $$ = new OptAnd();
    $$->case_idx_ = CASE0;
} 
 | AND {
    $$ = new OptAnd();
    $$->case_idx_ = CASE1;
} 
 ;

require_list:
    error require_list { $$ = $2; } |
require_list_element opt_and require_list {
    $$ = new RequireList();
    $$->case_idx_ = CASE0;
    $$->require_list_element_ = $1;
    $$->opt_and_ = $2;
    $$->require_list_ = $3;
} 
 | require_list_element {
    $$ = new RequireList();
    $$->case_idx_ = CASE1;
    $$->require_list_element_ = $1;
} 
 ;

require_list_element:
    error require_list_element { $$ = $2; } |
SUBJECT string_value {
    $$ = new RequireListElement();
    $$->case_idx_ = CASE0;
    $$->string_value_ = $2;
} 
 | ISSUER string_value {
    $$ = new RequireListElement();
    $$->case_idx_ = CASE1;
    $$->string_value_ = $2;
} 
 | CIPHER string_value {
    $$ = new RequireListElement();
    $$->case_idx_ = CASE2;
    $$->string_value_ = $2;
} 
 ;

grant_ident:
    error grant_ident { $$ = $2; } |
'*' {
    $$ = new GrantIdent();
    $$->case_idx_ = CASE0;
} 
 | schema  '.'   '*' {
    $$ = new GrantIdent();
    $$->case_idx_ = CASE1;
    $$->schema_ = $1;
} 
 | '*'   '.'   '*' {
    $$ = new GrantIdent();
    $$->case_idx_ = CASE2;
} 
 | ident {
    $$ = new GrantIdent();
    $$->case_idx_ = CASE3;
    $$->ident_ = $1;
} 
 | schema  '.'  ident {
    $$ = new GrantIdent();
    $$->case_idx_ = CASE4;
    $$->schema_ = $1;
    $$->ident_ = $3;
} 
 ;

user_list:
    error user_list { $$ = $2; } |
user {
    $$ = new UserList();
    $$->case_idx_ = CASE0;
    $$->user_ = $1;
} 
 | user_list  ','  user {
    $$ = new UserList();
    $$->case_idx_ = CASE1;
    $$->user_list_ = $1;
    $$->user_ = $3;
} 
 ;

role_list:
    error role_list { $$ = $2; } |
role {
    $$ = new RoleList();
    $$->case_idx_ = CASE0;
    $$->role_ = $1;
} 
 | role_list  ','  role {
    $$ = new RoleList();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $1;
    $$->role_ = $3;
} 
 ;

opt_retain_current_password:
    error opt_retain_current_password { $$ = $2; } |
 {
    $$ = new OptRetainCurrentPassword();
    $$->case_idx_ = CASE0;
} 
 | RETAIN CURRENT PASSWORD {
    $$ = new OptRetainCurrentPassword();
    $$->case_idx_ = CASE1;
} 
 ;

opt_discard_old_password:
    error opt_discard_old_password { $$ = $2; } |
 {
    $$ = new OptDiscardOldPassword();
    $$->case_idx_ = CASE0;
} 
 | DISCARD OLD PASSWORD {
    $$ = new OptDiscardOldPassword();
    $$->case_idx_ = CASE1;
} 
 ;

create_user:
    error create_user { $$ = $2; } |
user IDENTIFIED BY text_string_password {
    $$ = new CreateUser();
    $$->case_idx_ = CASE0;
    $$->user_ = $1;
    $$->text_string_password_ = $4;
} 
 | user IDENTIFIED BY RANDOM PASSWORD {
    $$ = new CreateUser();
    $$->case_idx_ = CASE1;
    $$->user_ = $1;
} 
 | user IDENTIFIED WITH ident_or_text {
    $$ = new CreateUser();
    $$->case_idx_ = CASE2;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
} 
 | user IDENTIFIED WITH ident_or_text AS text_string_hash {
    $$ = new CreateUser();
    $$->case_idx_ = CASE3;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->text_string_hash_ = $6;
} 
 | user IDENTIFIED WITH ident_or_text BY text_string_password {
    $$ = new CreateUser();
    $$->case_idx_ = CASE4;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->text_string_password_ = $6;
} 
 | user IDENTIFIED WITH ident_or_text BY RANDOM PASSWORD {
    $$ = new CreateUser();
    $$->case_idx_ = CASE5;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
} 
 | user {
    $$ = new CreateUser();
    $$->case_idx_ = CASE6;
    $$->user_ = $1;
} 
 ;

alter_user:
    error alter_user { $$ = $2; } |
user IDENTIFIED BY string_value REPLACE text_string_password opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE0;
    $$->user_ = $1;
    $$->string_value_ = $4;
    $$->text_string_password_1_ = $6;
    $$->opt_retain_current_password_ = $7;
} 
 | user IDENTIFIED WITH ident_or_text BY text_string_password REPLACE text_string_password opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE1;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->text_string_password_1_ = $6;
    $$->text_string_password_2_ = $8;
    $$->opt_retain_current_password_ = $9;
} 
 | user IDENTIFIED BY text_string_password opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE2;
    $$->user_ = $1;
    $$->text_string_password_1_ = $4;
    $$->opt_retain_current_password_ = $5;
} 
 | user IDENTIFIED BY RANDOM PASSWORD opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE3;
    $$->user_ = $1;
    $$->opt_retain_current_password_ = $6;
} 
 | user IDENTIFIED BY RANDOM PASSWORD REPLACE text_string_password opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE4;
    $$->user_ = $1;
    $$->text_string_password_1_ = $7;
    $$->opt_retain_current_password_ = $8;
} 
 | user IDENTIFIED WITH ident_or_text {
    $$ = new AlterUser();
    $$->case_idx_ = CASE5;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
} 
 | user IDENTIFIED WITH ident_or_text AS text_string_hash opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE6;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->text_string_hash_ = $6;
    $$->opt_retain_current_password_ = $7;
} 
 | user IDENTIFIED WITH ident_or_text BY text_string_password opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE7;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->text_string_password_1_ = $6;
    $$->opt_retain_current_password_ = $7;
} 
 | user IDENTIFIED WITH ident_or_text BY RANDOM PASSWORD opt_retain_current_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE8;
    $$->user_ = $1;
    $$->ident_or_text_ = $4;
    $$->opt_retain_current_password_ = $8;
} 
 | user opt_discard_old_password {
    $$ = new AlterUser();
    $$->case_idx_ = CASE9;
    $$->user_ = $1;
    $$->opt_discard_old_password_ = $2;
} 
 ;

create_user_list:
    error create_user_list { $$ = $2; } |
create_user {
    $$ = new CreateUserList();
    $$->case_idx_ = CASE0;
    $$->create_user_ = $1;
} 
 | create_user_list  ','  create_user {
    $$ = new CreateUserList();
    $$->case_idx_ = CASE1;
    $$->create_user_list_ = $1;
    $$->create_user_ = $3;
} 
 ;

alter_user_list:
    error alter_user_list { $$ = $2; } |
alter_user {
    $$ = new AlterUserList();
    $$->case_idx_ = CASE0;
    $$->alter_user_ = $1;
} 
 | alter_user_list  ','  alter_user {
    $$ = new AlterUserList();
    $$->case_idx_ = CASE1;
    $$->alter_user_list_ = $1;
    $$->alter_user_ = $3;
} 
 ;

opt_column_list:
    error opt_column_list { $$ = $2; } |
 {
    $$ = new OptColumnList();
    $$->case_idx_ = CASE0;
} 
 | '('  column_list  ')' {
    $$ = new OptColumnList();
    $$->case_idx_ = CASE1;
    $$->column_list_ = $2;
} 
 ;

column_list:
    error column_list { $$ = $2; } |
ident {
    $$ = new ColumnList();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            auto tmp2= tmp1->ident_sys_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | column_list  ','  ident {
    $$ = new ColumnList();
    $$->case_idx_ = CASE1;
    $$->column_list_ = $1;
    $$->ident_ = $3;
} 
 ;

require_clause:
    error require_clause { $$ = $2; } |
 {
    $$ = new RequireClause();
    $$->case_idx_ = CASE0;
} 
 | REQUIRE require_list {
    $$ = new RequireClause();
    $$->case_idx_ = CASE1;
    $$->require_list_ = $2;
} 
 | REQUIRE SSL {
    $$ = new RequireClause();
    $$->case_idx_ = CASE2;
} 
 | REQUIRE X509 {
    $$ = new RequireClause();
    $$->case_idx_ = CASE3;
} 
 | REQUIRE NONE {
    $$ = new RequireClause();
    $$->case_idx_ = CASE4;
} 
 ;

grant_options:
    error grant_options { $$ = $2; } |
 {
    $$ = new GrantOptions();
    $$->case_idx_ = CASE0;
} 
 | WITH GRANT OPTION {
    $$ = new GrantOptions();
    $$->case_idx_ = CASE1;
} 
 ;

opt_grant_option:
    error opt_grant_option { $$ = $2; } |
 {
    $$ = new OptGrantOption();
    $$->case_idx_ = CASE0;
} 
 | WITH GRANT OPTION {
    $$ = new OptGrantOption();
    $$->case_idx_ = CASE1;
} 
 ;

opt_with_roles:
    error opt_with_roles { $$ = $2; } |
 {
    $$ = new OptWithRoles();
    $$->case_idx_ = CASE0;
} 
 | WITH ROLE role_list {
    $$ = new OptWithRoles();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $3;
} 
 | WITH ROLE ALL opt_except_role_list {
    $$ = new OptWithRoles();
    $$->case_idx_ = CASE2;
    $$->opt_except_role_list_ = $4;
} 
 | WITH ROLE NONE {
    $$ = new OptWithRoles();
    $$->case_idx_ = CASE3;
} 
 | WITH ROLE DEFAULT {
    $$ = new OptWithRoles();
    $$->case_idx_ = CASE4;
} 
 ;

opt_grant_as:
    error opt_grant_as { $$ = $2; } |
 {
    $$ = new OptGrantAs();
    $$->case_idx_ = CASE0;
} 
 | AS user opt_with_roles {
    $$ = new OptGrantAs();
    $$->case_idx_ = CASE1;
    $$->user_ = $2;
    $$->opt_with_roles_ = $3;
} 
 ;

begin_stmt:
    error begin_stmt { $$ = $2; } |
BEGIN  opt_work {
    $$ = new BeginStmt();
    $$->case_idx_ = CASE0;
    $$->opt_work_ = $2;
} 
 ;

opt_work:
    error opt_work { $$ = $2; } |
 {
    $$ = new OptWork();
    $$->case_idx_ = CASE0;
} 
 | WORK {
    $$ = new OptWork();
    $$->case_idx_ = CASE1;
} 
 ;

opt_chain:
    error opt_chain { $$ = $2; } |
 {
    $$ = new OptChain();
    $$->case_idx_ = CASE0;
} 
 | AND NO CHAIN {
    $$ = new OptChain();
    $$->case_idx_ = CASE1;
} 
 | AND CHAIN {
    $$ = new OptChain();
    $$->case_idx_ = CASE2;
} 
 ;

opt_release:
    error opt_release { $$ = $2; } |
 {
    $$ = new OptRelease();
    $$->case_idx_ = CASE0;
} 
 | RELEASE {
    $$ = new OptRelease();
    $$->case_idx_ = CASE1;
} 
 | NO RELEASE {
    $$ = new OptRelease();
    $$->case_idx_ = CASE2;
} 
 ;

opt_savepoint:
    error opt_savepoint { $$ = $2; } |
 {
    $$ = new OptSavepoint();
    $$->case_idx_ = CASE0;
} 
 | SAVEPOINT {
    $$ = new OptSavepoint();
    $$->case_idx_ = CASE1;
} 
 ;

commit:
    error commit { $$ = $2; } |
COMMIT opt_work opt_chain opt_release {
    $$ = new Commit();
    $$->case_idx_ = CASE0;
    $$->opt_work_ = $2;
    $$->opt_chain_ = $3;
    $$->opt_release_ = $4;
} 
 ;

rollback:
    error rollback { $$ = $2; } |
ROLLBACK opt_work opt_chain opt_release {
    $$ = new Rollback();
    $$->case_idx_ = CASE0;
    $$->opt_work_ = $2;
    $$->opt_chain_ = $3;
    $$->opt_release_ = $4;
} 
 | ROLLBACK opt_work TO opt_savepoint ident {
    $$ = new Rollback();
    $$->case_idx_ = CASE1;
    $$->opt_work_ = $2;
    $$->opt_savepoint_ = $4;
    $$->ident_ = $5;
} 
 ;

savepoint:
    error savepoint { $$ = $2; } |
SAVEPOINT ident {
    $$ = new Savepoint();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
} 
 ;

release:
    error release { $$ = $2; } |
RELEASE SAVEPOINT ident {
    $$ = new Release();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
} 
 ;

union_option:
    error union_option { $$ = $2; } |
 {
    $$ = new UnionOption();
    $$->case_idx_ = CASE0;
} 
 | DISTINCT {
    $$ = new UnionOption();
    $$->case_idx_ = CASE1;
} 
 | ALL {
    $$ = new UnionOption();
    $$->case_idx_ = CASE2;
} 
 ;

row_subquery:
    error row_subquery { $$ = $2; } |
subquery {
    $$ = new RowSubquery();
    $$->case_idx_ = CASE0;
    $$->subquery_ = $1;
} 
 ;

table_subquery:
    error table_subquery { $$ = $2; } |
subquery {
    $$ = new TableSubquery();
    $$->case_idx_ = CASE0;
    $$->subquery_ = $1;
} 
 ;

subquery:
    error subquery { $$ = $2; } |
query_expression_parens %prec SUBQUERY_AS_EXPR {
    $$ = new Subquery();
    $$->case_idx_ = CASE0;
    $$->query_expression_parens_ = $1;
} 
 ;

query_spec_option:
    error query_spec_option { $$ = $2; } |
STRAIGHT_JOIN {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE0;
} 
 | HIGH_PRIORITY {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE1;
} 
 | DISTINCT {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE2;
} 
 | SQL_SMALL_RESULT {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE3;
} 
 | SQL_BIG_RESULT {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE4;
} 
 | SQL_BUFFER_RESULT {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE5;
} 
 | SQL_CALC_FOUND_ROWS {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE6;
} 
 | ALL {
    $$ = new QuerySpecOption();
    $$->case_idx_ = CASE7;
} 
 ;

init_lex_create_info:
    error init_lex_create_info { $$ = $2; } |
 {
    $$ = new InitLexCreateInfo();
    $$->case_idx_ = CASE0;
} 
 ;

view_or_trigger_or_sp_or_event:
    error view_or_trigger_or_sp_or_event { $$ = $2; } |
definer init_lex_create_info definer_tail {
    $$ = new ViewOrTriggerOrSpOrEvent();
    $$->case_idx_ = CASE0;
    $$->definer_ = $1;
    $$->init_lex_create_info_ = $2;
    $$->definer_tail_ = $3;
} 
 | no_definer init_lex_create_info no_definer_tail {
    $$ = new ViewOrTriggerOrSpOrEvent();
    $$->case_idx_ = CASE1;
    $$->no_definer_ = $1;
    $$->init_lex_create_info_ = $2;
    $$->no_definer_tail_ = $3;
} 
 | view_replace_or_algorithm definer_opt init_lex_create_info view_tail {
    $$ = new ViewOrTriggerOrSpOrEvent();
    $$->case_idx_ = CASE2;
    $$->view_replace_or_algorithm_ = $1;
    $$->definer_opt_ = $2;
    $$->init_lex_create_info_ = $3;
    $$->view_tail_ = $4;
} 
 ;

definer_tail:
    error definer_tail { $$ = $2; } |
view_tail {
    $$ = new DefinerTail();
    $$->case_idx_ = CASE0;
    $$->view_tail_ = $1;
} 
 | trigger_tail {
    $$ = new DefinerTail();
    $$->case_idx_ = CASE1;
    $$->trigger_tail_ = $1;
} 
 | sp_tail {
    $$ = new DefinerTail();
    $$->case_idx_ = CASE2;
    $$->sp_tail_ = $1;
} 
 | sf_tail {
    $$ = new DefinerTail();
    $$->case_idx_ = CASE3;
    $$->sf_tail_ = $1;
} 
 | event_tail {
    $$ = new DefinerTail();
    $$->case_idx_ = CASE4;
    $$->event_tail_ = $1;
} 
 ;

no_definer_tail:
    error no_definer_tail { $$ = $2; } |
view_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE0;
    $$->view_tail_ = $1;
} 
 | trigger_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE1;
    $$->trigger_tail_ = $1;
} 
 | sp_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE2;
    $$->sp_tail_ = $1;
} 
 | sf_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE3;
    $$->sf_tail_ = $1;
} 
 | udf_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE4;
    $$->udf_tail_ = $1;
} 
 | event_tail {
    $$ = new NoDefinerTail();
    $$->case_idx_ = CASE5;
    $$->event_tail_ = $1;
} 
 ;

definer_opt:
    error definer_opt { $$ = $2; } |
no_definer {
    $$ = new DefinerOpt();
    $$->case_idx_ = CASE0;
    $$->no_definer_ = $1;
} 
 | definer {
    $$ = new DefinerOpt();
    $$->case_idx_ = CASE1;
    $$->definer_ = $1;
} 
 ;

no_definer:
    error no_definer { $$ = $2; } |
 {
    $$ = new NoDefiner();
    $$->case_idx_ = CASE0;
} 
 ;

definer:
    error definer { $$ = $2; } |
DEFINER EQ user {
    $$ = new Definer();
    $$->case_idx_ = CASE0;
    $$->user_ = $3;
} 
 ;

view_replace_or_algorithm:
    error view_replace_or_algorithm { $$ = $2; } |
view_replace {
    $$ = new ViewReplaceOrAlgorithm();
    $$->case_idx_ = CASE0;
    $$->view_replace_ = $1;
} 
 | view_replace view_algorithm {
    $$ = new ViewReplaceOrAlgorithm();
    $$->case_idx_ = CASE1;
    $$->view_replace_ = $1;
    $$->view_algorithm_ = $2;
} 
 | view_algorithm {
    $$ = new ViewReplaceOrAlgorithm();
    $$->case_idx_ = CASE2;
    $$->view_algorithm_ = $1;
} 
 ;

view_replace:
    error view_replace { $$ = $2; } |
OR REPLACE {
    $$ = new ViewReplace();
    $$->case_idx_ = CASE0;
} 
 ;

view_algorithm:
    error view_algorithm { $$ = $2; } |
ALGORITHM EQ UNDEFINED {
    $$ = new ViewAlgorithm();
    $$->case_idx_ = CASE0;
} 
 | ALGORITHM EQ MERGE {
    $$ = new ViewAlgorithm();
    $$->case_idx_ = CASE1;
} 
 | ALGORITHM EQ TEMPTABLE {
    $$ = new ViewAlgorithm();
    $$->case_idx_ = CASE2;
} 
 ;

view_suid:
    error view_suid { $$ = $2; } |
 {
    $$ = new ViewSuid();
    $$->case_idx_ = CASE0;
} 
 | SQL SECURITY DEFINER {
    $$ = new ViewSuid();
    $$->case_idx_ = CASE1;
} 
 | SQL SECURITY INVOKER {
    $$ = new ViewSuid();
    $$->case_idx_ = CASE2;
} 
 ;

view_tail:
    error view_tail { $$ = $2; } |
view_suid VIEW table_ident opt_derived_column_list  AS view_select {
    $$ = new ViewTail();
    $$->case_idx_ = CASE0;
    $$->view_suid_ = $1;
    $$->table_ident_ = $3;
    $$->opt_derived_column_list_ = $4;
    $$->view_select_ = $6;
} 
 ;

view_select:
    error view_select { $$ = $2; } |
query_expression_or_parens view_check_option {
    $$ = new ViewSelect();
    $$->case_idx_ = CASE0;
    $$->query_expression_or_parens_ = $1;
    $$->view_check_option_ = $2;
} 
 ;

view_check_option:
    error view_check_option { $$ = $2; } |
 {
    $$ = new ViewCheckOption();
    $$->case_idx_ = CASE0;
} 
 | WITH CHECK OPTION {
    $$ = new ViewCheckOption();
    $$->case_idx_ = CASE1;
} 
 | WITH CASCADED CHECK OPTION {
    $$ = new ViewCheckOption();
    $$->case_idx_ = CASE2;
} 
 | WITH LOCAL CHECK OPTION {
    $$ = new ViewCheckOption();
    $$->case_idx_ = CASE3;
} 
 ;

trigger_action_order:
    error trigger_action_order { $$ = $2; } |
FOLLOWS {
    $$ = new TriggerActionOrder();
    $$->case_idx_ = CASE0;
} 
 | PRECEDES {
    $$ = new TriggerActionOrder();
    $$->case_idx_ = CASE1;
} 
 ;

trigger_follows_precedes_clause:
    error trigger_follows_precedes_clause { $$ = $2; } |
 {
    $$ = new TriggerFollowsPrecedesClause();
    $$->case_idx_ = CASE0;
} 
 | trigger_action_order ident_or_text {
    $$ = new TriggerFollowsPrecedesClause();
    $$->case_idx_ = CASE1;
    $$->trigger_action_order_ = $1;
    $$->ident_or_text_ = $2;
} 
 ;

trigger_tail:
    error trigger_tail { $$ = $2; } |
TRIGGER sp_name trg_action_time trg_event ON table_ident FOR EACH ROW trigger_follows_precedes_clause  sp_proc_stmt {
    $$ = new TriggerTail();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $2;
    $$->trg_action_time_ = $3;
    $$->trg_event_ = $4;
    $$->table_ident_ = $6;
    $$->trigger_follows_precedes_clause_ = $10;
    $$->sp_proc_stmt_ = $11;
} 
 ;

udf_tail:
    error udf_tail { $$ = $2; } |
AGGREGATE FUNCTION ident RETURNS udf_type SONAME text_string_sys {
    $$ = new UdfTail();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
    $$->udf_type_ = $5;
    $$->text_string_sys_ = $7;
} 
 | FUNCTION ident RETURNS udf_type SONAME text_string_sys {
    $$ = new UdfTail();
    $$->case_idx_ = CASE1;
    $$->ident_ = $2;
    $$->udf_type_ = $4;
    $$->text_string_sys_ = $6;
} 
 ;

sf_tail:
    error sf_tail { $$ = $2; } |
FUNCTION sp_name  '('   sp_fdparam_list  ')'   RETURNS type opt_collate  sp_c_chistics  sp_proc_stmt {
    $$ = new SfTail();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $2;
    $$->sp_fdparam_list_ = $4;
    $$->type_ = $7;
    $$->opt_collate_ = $8;
    $$->sp_c_chistics_ = $9;
    $$->sp_proc_stmt_ = $10;
} 
 ;

sp_tail:
    error sp_tail { $$ = $2; } |
PROCEDURE sp_name   '('   sp_pdparam_list  ')'   sp_c_chistics  sp_proc_stmt {
    $$ = new SpTail();
    $$->case_idx_ = CASE0;
    $$->sp_name_ = $2;
    $$->sp_pdparam_list_ = $4;
    $$->sp_c_chistics_ = $6;
    $$->sp_proc_stmt_ = $7;
} 
 ;

xa:
    error xa { $$ = $2; } |
XA begin_or_start xid opt_join_or_resume {
    $$ = new Xa();
    $$->case_idx_ = CASE0;
    $$->begin_or_start_ = $2;
    $$->xid_ = $3;
    $$->opt_join_or_resume_ = $4;
} 
 | XA END xid opt_suspend {
    $$ = new Xa();
    $$->case_idx_ = CASE1;
    $$->xid_ = $3;
    $$->opt_suspend_ = $4;
} 
 | XA PREPARE xid {
    $$ = new Xa();
    $$->case_idx_ = CASE2;
    $$->xid_ = $3;
} 
 | XA COMMIT xid opt_one_phase {
    $$ = new Xa();
    $$->case_idx_ = CASE3;
    $$->xid_ = $3;
    $$->opt_one_phase_ = $4;
} 
 | XA ROLLBACK xid {
    $$ = new Xa();
    $$->case_idx_ = CASE4;
    $$->xid_ = $3;
} 
 | XA RECOVER opt_convert_xid {
    $$ = new Xa();
    $$->case_idx_ = CASE5;
    $$->opt_convert_xid_ = $3;
} 
 ;

opt_convert_xid:
    error opt_convert_xid { $$ = $2; } |
 {
    $$ = new OptConvertXid();
    $$->case_idx_ = CASE0;
} 
 | CONVERT XID {
    $$ = new OptConvertXid();
    $$->case_idx_ = CASE1;
} 
 ;

xid:
    error xid { $$ = $2; } |
text_string {
    $$ = new Xid();
    $$->case_idx_ = CASE0;
    $$->text_string_1_ = $1;
} 
 | text_string  ','  text_string {
    $$ = new Xid();
    $$->case_idx_ = CASE1;
    $$->text_string_1_ = $1;
    $$->text_string_2_ = $3;
} 
 | text_string  ','  text_string  ','  ulong_num {
    $$ = new Xid();
    $$->case_idx_ = CASE2;
    $$->text_string_1_ = $1;
    $$->text_string_2_ = $3;
    $$->ulong_num_ = $5;
} 
 ;

begin_or_start:
    error begin_or_start { $$ = $2; } |
BEGIN {
    $$ = new BeginOrStart();
    $$->case_idx_ = CASE0;
} 
 | START {
    $$ = new BeginOrStart();
    $$->case_idx_ = CASE1;
} 
 ;

opt_join_or_resume:
    error opt_join_or_resume { $$ = $2; } |
 {
    $$ = new OptJoinOrResume();
    $$->case_idx_ = CASE0;
} 
 | JOIN {
    $$ = new OptJoinOrResume();
    $$->case_idx_ = CASE1;
} 
 | RESUME {
    $$ = new OptJoinOrResume();
    $$->case_idx_ = CASE2;
} 
 ;

opt_one_phase:
    error opt_one_phase { $$ = $2; } |
 {
    $$ = new OptOnePhase();
    $$->case_idx_ = CASE0;
} 
 | ONE PHASE {
    $$ = new OptOnePhase();
    $$->case_idx_ = CASE1;
} 
 ;

opt_suspend:
    error opt_suspend { $$ = $2; } |
 {
    $$ = new OptSuspend();
    $$->case_idx_ = CASE0;
} 
 | SUSPEND {
    $$ = new OptSuspend();
    $$->case_idx_ = CASE1;
} 
 | SUSPEND FOR MIGRATE {
    $$ = new OptSuspend();
    $$->case_idx_ = CASE2;
} 
 ;

install:
    error install { $$ = $2; } |
INSTALL PLUGIN ident SONAME text_string_sys {
    $$ = new Install();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
    $$->text_string_sys_ = $5;
} 
 | INSTALL COMPONENT text_string_sys_list {
    $$ = new Install();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_list_ = $3;
} 
 ;

uninstall:
    error uninstall { $$ = $2; } |
UNINSTALL PLUGIN ident {
    $$ = new Uninstall();
    $$->case_idx_ = CASE0;
    $$->ident_ = $3;
} 
 | UNINSTALL COMPONENT text_string_sys_list {
    $$ = new Uninstall();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_list_ = $3;
} 
 ;

text_string_sys_list:
    error text_string_sys_list { $$ = $2; } |
text_string_sys {
    $$ = new TextStringSysList();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_ = $1;
} 
 | text_string_sys_list  ','  text_string_sys {
    $$ = new TextStringSysList();
    $$->case_idx_ = CASE1;
    $$->text_string_sys_list_ = $1;
    $$->text_string_sys_ = $3;
} 
 ;

import_stmt:
    error import_stmt { $$ = $2; } |
IMPORT TABLE FROM text_string_sys_list {
    $$ = new ImportStmt();
    $$->case_idx_ = CASE0;
    $$->text_string_sys_list_ = $4;
} 
 ;

clone_stmt:
    error clone_stmt { $$ = $2; } |
CLONE LOCAL DATA DIRECTORY opt_equal text_string_filesystem {
    $$ = new CloneStmt();
    $$->case_idx_ = CASE0;
    $$->opt_equal_ = $5;
    $$->text_string_filesystem_ = $6;
} 
 | CLONE INSTANCE FROM user OP_COLON ulong_num IDENTIFIED BY text_string_sys opt_datadir_ssl {
    $$ = new CloneStmt();
    $$->case_idx_ = CASE1;
    $$->user_ = $4;
    $$->ulong_num_ = $6;
    $$->text_string_sys_ = $9;
    $$->opt_datadir_ssl_ = $10;
} 
 ;

opt_datadir_ssl:
    error opt_datadir_ssl { $$ = $2; } |
opt_ssl {
    $$ = new OptDatadirSsl();
    $$->case_idx_ = CASE0;
    $$->opt_ssl_ = $1;
} 
 | DATA DIRECTORY opt_equal text_string_filesystem opt_ssl {
    $$ = new OptDatadirSsl();
    $$->case_idx_ = CASE1;
    $$->opt_equal_ = $3;
    $$->text_string_filesystem_ = $4;
    $$->opt_ssl_ = $5;
} 
 ;

opt_ssl:
    error opt_ssl { $$ = $2; } |
 {
    $$ = new OptSsl();
    $$->case_idx_ = CASE0;
} 
 | REQUIRE SSL {
    $$ = new OptSsl();
    $$->case_idx_ = CASE1;
} 
 | REQUIRE NO SSL {
    $$ = new OptSsl();
    $$->case_idx_ = CASE2;
} 
 ;

resource_group_types:
    error resource_group_types { $$ = $2; } |
USER {
    $$ = new ResourceGroupTypes();
    $$->case_idx_ = CASE0;
} 
 | SYSTEM {
    $$ = new ResourceGroupTypes();
    $$->case_idx_ = CASE1;
} 
 ;

opt_resource_group_vcpu_list:
    error opt_resource_group_vcpu_list { $$ = $2; } |
 {
    $$ = new OptResourceGroupVcpuList();
    $$->case_idx_ = CASE0;
} 
 | VCPU opt_equal vcpu_range_spec_list {
    $$ = new OptResourceGroupVcpuList();
    $$->case_idx_ = CASE1;
    $$->opt_equal_ = $2;
    $$->vcpu_range_spec_list_ = $3;
} 
 ;

vcpu_range_spec_list:
    error vcpu_range_spec_list { $$ = $2; } |
vcpu_num_or_range {
    $$ = new VcpuRangeSpecList();
    $$->case_idx_ = CASE0;
    $$->vcpu_num_or_range_ = $1;
} 
 | vcpu_range_spec_list opt_comma vcpu_num_or_range {
    $$ = new VcpuRangeSpecList();
    $$->case_idx_ = CASE1;
    $$->vcpu_range_spec_list_ = $1;
    $$->opt_comma_ = $2;
    $$->vcpu_num_or_range_ = $3;
} 
 ;

vcpu_num_or_range:
    error vcpu_num_or_range { $$ = $2; } |
NUM {
    $$ = new VcpuNumOrRange();
    $$->case_idx_ = CASE0;
} 
 | intnum  '-'  NUM {
    $$ = new VcpuNumOrRange();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $1;
} 
 ;

signed_num:
    error signed_num { $$ = $2; } |
intnum {
    $$ = new SignedNum();
    $$->case_idx_ = CASE0;
    $$->intnum_ = $1;
} 
 | '-'  intnum {
    $$ = new SignedNum();
    $$->case_idx_ = CASE1;
    $$->intnum_ = $2;
} 
 ;

opt_resource_group_priority:
    error opt_resource_group_priority { $$ = $2; } |
 {
    $$ = new OptResourceGroupPriority();
    $$->case_idx_ = CASE0;
} 
 | THREAD_PRIORITY opt_equal signed_num {
    $$ = new OptResourceGroupPriority();
    $$->case_idx_ = CASE1;
    $$->opt_equal_ = $2;
    $$->signed_num_ = $3;
} 
 ;

opt_resource_group_enable_disable:
    error opt_resource_group_enable_disable { $$ = $2; } |
 {
    $$ = new OptResourceGroupEnableDisable();
    $$->case_idx_ = CASE0;
} 
 | ENABLE {
    $$ = new OptResourceGroupEnableDisable();
    $$->case_idx_ = CASE1;
} 
 | DISABLE {
    $$ = new OptResourceGroupEnableDisable();
    $$->case_idx_ = CASE2;
} 
 ;

opt_force:
    error opt_force { $$ = $2; } |
 {
    $$ = new OptForce();
    $$->case_idx_ = CASE0;
} 
 | FORCE {
    $$ = new OptForce();
    $$->case_idx_ = CASE1;
} 
 ;

intnum:
    error intnum { $$ = $2; } |
INTNUM{
$$ = new Intnum();
 $$->int_val_ = $1;
} 
 ;

decimal_val:
    error decimal_val { $$ = $2; } |
DECIMAL_VAL{
 $$ = new DecimalVal();
 $$->float_val_ = $1;
} 
 ;

name_ob:
    error name_ob { $$ = $2; } |
NAME_OB{
 $$ = new NameOb();
 $$->string_val_ = $1;
 free($1);
} 
 ;

data_value:
    error data_value { $$ = $2; } |
DATE_VALUE{
 $$ = new DataValue();
 $$->string_val_ = $1;
 free($1);
} 
 ;

timestamp_value:
    error timestamp_value { $$ = $2; } |
TIMESTAMP_VALUE{
 $$ = new TimestampValue();
 $$->string_val_ = $1;
 free($1);
} 
 ;

system_variable:
    error system_variable { $$ = $2; } |
SYSTEM_VARIABLE{
 $$ = new SystemVariable();
 $$->string_val_ = $1;
 free($1);
} 
 ;

user_variable:
    error user_variable { $$ = $2; } |
USER_VARIABLE{
 $$ = new UserVariable();
 $$->string_val_ = $1;
 free($1);
} 
 ;

hex_string_value:
    error hex_string_value { $$ = $2; } |
HEX_STRING_VALUE{
 $$ = new HexStringValue();
 $$->string_val_ = $1;
 free($1);
} 
 ;

bool_value:
    error bool_value { $$ = $2; } |
BOOL_VALUE{
 $$ = new BoolValue();
 $$->string_val_ = $1;
 free($1);
} 
 ;

string_value:
    error string_value { $$ = $2; } |
STRING_VALUE{
 $$ = new StringValue();
 $$->string_val_ = $1;
 free($1);
} 
 ;

identifier:
    error identifier { $$ = $2; } |
IDENTIFIER{
 $$ = new Identifier();
 $$->string_val_ = $1;
 free($1);
} 
 ;


%%
