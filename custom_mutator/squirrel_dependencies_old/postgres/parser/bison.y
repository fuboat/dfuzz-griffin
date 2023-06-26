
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
StatsParams * stats_params_t;
Insertstmt * insertstmt_t;
Removeoperstmt * removeoperstmt_t;
Dostmt * dostmt_t;
SortClause * sort_clause_t;
Createschemastmt * createschemastmt_t;
PartitionCmd * partition_cmd_t;
SelectClause * select_clause_t;
VarValue * var_value_t;
OverrideKind * override_kind_t;
AliasClause * alias_clause_t;
CaseExpr * case_expr_t;
Createoptroleelem * createoptroleelem_t;
SelectWithParens * select_with_parens_t;
EventTriggerWhenItem * event_trigger_when_item_t;
OptExistingWindowName * opt_existing_window_name_t;
Seclabelstmt * seclabelstmt_t;
XmlNamespaceList * xml_namespace_list_t;
RowsfromList * rowsfrom_list_t;
Createeventtrigstmt * createeventtrigstmt_t;
Opttablespace * opttablespace_t;
OptTransactionChain * opt_transaction_chain_t;
AlterGenericOptionList * alter_generic_option_list_t;
Transitionrowortable * transitionrowortable_t;
XmltableColumnOptionEl * xmltable_column_option_el_t;
DataValue * data_value_t;
FuncAliasClause * func_alias_clause_t;
XmltableColumnEl * xmltable_column_el_t;
FuncExprWindowless * func_expr_windowless_t;
OptRestartSeqs * opt_restart_seqs_t;
OldAggrElem * old_aggr_elem_t;
Createasstmt * createasstmt_t;
CopyGenericOptArgListItem * copy_generic_opt_arg_list_item_t;
RelationExprList * relation_expr_list_t;
IntervalSecond * interval_second_t;
OperatorDefArg * operator_def_arg_t;
OptColumnList * opt_column_list_t;
Revokestmt * revokestmt_t;
ReindexTargetType * reindex_target_type_t;
ForLockingItems * for_locking_items_t;
OptGrantAdminOption * opt_grant_admin_option_t;
ClusterIndexSpecification * cluster_index_specification_t;
Optpartitionspec * optpartitionspec_t;
TablesampleClause * tablesample_clause_t;
Ruleactionstmt * ruleactionstmt_t;
Commentstmt * commentstmt_t;
Createdbstmt * createdbstmt_t;
Optparenthesizedseqoptlist * optparenthesizedseqoptlist_t;
PartElem * part_elem_t;
CopyOptions * copy_options_t;
OptOuter * opt_outer_t;
CursorOptions * cursor_options_t;
Constraintssetstmt * constraintssetstmt_t;
Rowsecurityoptionalwithcheck * rowsecurityoptionalwithcheck_t;
Defacloptionlist * defacloptionlist_t;
ForLockingStrength * for_locking_strength_t;
CaseDefault * case_default_t;
Altercompositetypestmt * altercompositetypestmt_t;
Createextensionstmt * createextensionstmt_t;
WhenClauseList * when_clause_list_t;
SetQuantifier * set_quantifier_t;
Numeric * numeric_t;
SetRest * set_rest_t;
AExpr * a_expr_t;
Selectstmt * selectstmt_t;
ValidatorClause * validator_clause_t;
FuncArgExpr * func_arg_expr_t;
ConstraintsSetList * constraints_set_list_t;
Tableelement * tableelement_t;
AlterTableCmds * alter_table_cmds_t;
Variableresetstmt * variableresetstmt_t;
XmlNamespaceEl * xml_namespace_el_t;
OptFloat * opt_float_t;
Triggerforspec * triggerforspec_t;
Createusermappingstmt * createusermappingstmt_t;
Definition * definition_t;
NonreservedwordOrSconst * nonreservedword_or_sconst_t;
Xmltable * xmltable_t;
Columnref * columnref_t;
OptOpfamily * opt_opfamily_t;
Triggerreferencing * triggerreferencing_t;
Grantee * grantee_t;
Variableshowstmt * variableshowstmt_t;
Fetchstmt * fetchstmt_t;
PlpgsqlExpr * plpgsql_expr_t;
AlterfuncOptList * alterfunc_opt_list_t;
AlterGenericOptionElem * alter_generic_option_elem_t;
CommonTableExpr * common_table_expr_t;
Columnlist * columnlist_t;
ProcedureWithArgtypes * procedure_with_argtypes_t;
Copystmt * copystmt_t;
ProcedureWithArgtypesList * procedure_with_argtypes_list_t;
QualAllOp * qual_all_op_t;
Functionsetresetclause * functionsetresetclause_t;
Creategroupstmt * creategroupstmt_t;
CreatedbOptItems * createdb_opt_items_t;
Oncommitoption * oncommitoption_t;
Alterstatsstmt * alterstatsstmt_t;
OptAscDesc * opt_asc_desc_t;
CreatedbOptName * createdb_opt_name_t;
Createrolestmt * createrolestmt_t;
FuncArgListOpt * func_arg_list_opt_t;
FunctionWithArgtypesList * function_with_argtypes_list_t;
FuncReturn * func_return_t;
Renamestmt * renamestmt_t;
RoleList * role_list_t;
DefaclPrivilegeTarget * defacl_privilege_target_t;
Alterseqstmt * alterseqstmt_t;
OperatorDefList * operator_def_list_t;
FuncArgList * func_arg_list_t;
Optnolog * optnolog_t;
SubType * sub_type_t;
XmlAttributes * xml_attributes_t;
Opttableelementlist * opttableelementlist_t;
InsertRest * insert_rest_t;
Characterwithlength * characterwithlength_t;
OptWindowExclusionClause * opt_window_exclusion_clause_t;
JoinQual * join_qual_t;
OptConcurrently * opt_concurrently_t;
Createtransformstmt * createtransformstmt_t;
WithClause * with_clause_t;
Preparablestmt * preparablestmt_t;
OptConfExpr * opt_conf_expr_t;
Character2 * character2_t;
CursorName * cursor_name_t;
OptDefinition * opt_definition_t;
Dropstmt * dropstmt_t;
ArrayExpr * array_expr_t;
GenericOptionName * generic_option_name_t;
Closeportalstmt * closeportalstmt_t;
DecimalVal * decimal_val_t;
Ruleactionlist * ruleactionlist_t;
Columnelem * columnelem_t;
Triggeractiontime * triggeractiontime_t;
OptCheckOption * opt_check_option_t;
BExpr * b_expr_t;
IndirectionEl * indirection_el_t;
VarName * var_name_t;
AuthIdent * auth_ident_t;
UtilityOptionName * utility_option_name_t;
Alteroperatorstmt * alteroperatorstmt_t;
Viewstmt * viewstmt_t;
OptVacuumRelationList * opt_vacuum_relation_list_t;
UtilityOptionElem * utility_option_elem_t;
Definestmt * definestmt_t;
Alterobjectschemastmt * alterobjectschemastmt_t;
GenericOptionList * generic_option_list_t;
OptLock * opt_lock_t;
AnyWith * any_with_t;
SimpleSelect * simple_select_t;
FunctionWithArgtypesCommon * function_with_argtypes_common_t;
OptWithData * opt_with_data_t;
GroupByItem * group_by_item_t;
OptXmlRootStandalone * opt_xml_root_standalone_t;
TrimList * trim_list_t;
Createforeignserverstmt * createforeignserverstmt_t;
Optcolumncompression * optcolumncompression_t;
FuncAs * func_as_t;
AnyNameList * any_name_list_t;
Altercollationstmt * altercollationstmt_t;
WhenClause * when_clause_t;
CreatedbOptList * createdb_opt_list_t;
OptBooleanOrString * opt_boolean_or_string_t;
Ruleactionmulti * ruleactionmulti_t;
AlterGenericOptions * alter_generic_options_t;
Stmtmulti * stmtmulti_t;
Typedtableelementlist * typedtableelementlist_t;
Createforeigntablestmt * createforeigntablestmt_t;
PrivilegeTarget * privilege_target_t;
SetTarget * set_target_t;
CopyOptItem * copy_opt_item_t;
ParamName * param_name_t;
SelectLimitValue * select_limit_value_t;
OptCInclude * opt_c_include_t;
Removefuncstmt * removefuncstmt_t;
Alterforeignserverstmt * alterforeignserverstmt_t;
Preparestmt * preparestmt_t;
Tablefuncelementlist * tablefuncelementlist_t;
IndexIncludingParams * index_including_params_t;
OptRecheck * opt_recheck_t;
CteList * cte_list_t;
IndexParams * index_params_t;
CopyFrom * copy_from_t;
Createopclassstmt * createopclassstmt_t;
Reindexstmt * reindexstmt_t;
OptInstead * opt_instead_t;
DostmtOptItem * dostmt_opt_item_t;
Executestmt * executestmt_t;
AnyOperator * any_operator_t;
AccessMethodClause * access_method_clause_t;
RowOrRows * row_or_rows_t;
OptNo * opt_no_t;
EnumValList * enum_val_list_t;
OptFull * opt_full_t;
Optschemaeltlist * optschemaeltlist_t;
Removeaggrstmt * removeaggrstmt_t;
ObjectTypeNameOnAnyName * object_type_name_on_any_name_t;
Seqoptelem * seqoptelem_t;
TransformTypeList * transform_type_list_t;
Intnum * intnum_t;
FdwOption * fdw_option_t;
SelectOffsetValue * select_offset_value_t;
GenericOptionArg * generic_option_arg_t;
JoinType * join_type_t;
OptAs * opt_as_t;
IndexElem * index_elem_t;
RelationExprOptAlias * relation_expr_opt_alias_t;
DropOptionList * drop_option_list_t;
OptTargetList * opt_target_list_t;
Constraintelem * constraintelem_t;
Createplangstmt * createplangstmt_t;
Character * character_t;
CreateAsTarget * create_as_target_t;
CopyGenericOptArg * copy_generic_opt_arg_t;
Opttemp * opttemp_t;
Clusterstmt * clusterstmt_t;
Explainstmt * explainstmt_t;
OldAggrDefinition * old_aggr_definition_t;
UnreservedKeyword * unreserved_keyword_t;
ToplevelStmt * toplevel_stmt_t;
CreatefuncOptItem * createfunc_opt_item_t;
Optconstablespace * optconstablespace_t;
ZoneValue * zone_value_t;
OptCycleClause * opt_cycle_clause_t;
Createstmt * createstmt_t;
Fconst * fconst_t;
KeyDelete * key_delete_t;
Alterobjectdependsstmt * alterobjectdependsstmt_t;
Updatestmt * updatestmt_t;
TargetEl * target_el_t;
Discardstmt * discardstmt_t;
SelectLimit * select_limit_t;
ParseToplevel * parse_toplevel_t;
QualOp * qual_op_t;
Altertablestmt * altertablestmt_t;
LockType * lock_type_t;
Alterdomainstmt * alterdomainstmt_t;
Loadstmt * loadstmt_t;
Triggertransitions * triggertransitions_t;
Dropownedstmt * dropownedstmt_t;
FuncArgs * func_args_t;
OptColDefList * opt_col_def_list_t;
Setresetclause * setresetclause_t;
Createpolicystmt * createpolicystmt_t;
Colquallist * colquallist_t;
StringValue * string_value_t;
Tablelikeoptionlist * tablelikeoptionlist_t;
TypeFuncNameKeyword * type_func_name_keyword_t;
PrivilegeList * privilege_list_t;
Indirection * indirection_t;
Createassertionstmt * createassertionstmt_t;
TypeList * type_list_t;
UtilityOptionList * utility_option_list_t;
FuncExpr * func_expr_t;
Dropusermappingstmt * dropusermappingstmt_t;
ForeignServerVersion * foreign_server_version_t;
JoinedTable * joined_table_t;
Constdatetime * constdatetime_t;
Alterrolestmt * alterrolestmt_t;
OldAggrList * old_aggr_list_t;
ReplicaIdentity * replica_identity_t;
Alterusermappingstmt * alterusermappingstmt_t;
NumericonlyList * numericonly_list_t;
Alterdatabasestmt * alterdatabasestmt_t;
Optwhereclause * optwhereclause_t;
OptRestrict * opt_restrict_t;
IntoClause * into_clause_t;
OptClass * opt_class_t;
ImplicitRow * implicit_row_t;
WindowSpecification * window_specification_t;
Alterextensioncontentsstmt * alterextensioncontentsstmt_t;
DropOption * drop_option_t;
NameList * name_list_t;
AlterUsing * alter_using_t;
Tablelikeoption * tablelikeoption_t;
RollupClause * rollup_clause_t;
Altereventtrigstmt * altereventtrigstmt_t;
Exclusionconstraintlist * exclusionconstraintlist_t;
Constraintattr * constraintattr_t;
Numericonly * numericonly_t;
Ruleactionstmtorempty * ruleactionstmtorempty_t;
SortbyList * sortby_list_t;
Opttablespaceowner * opttablespaceowner_t;
UsingClause * using_clause_t;
FileName * file_name_t;
OptIfExists * opt_if_exists_t;
AllOp * all_op_t;
Createseqstmt * createseqstmt_t;
OptEncoding * opt_encoding_t;
Seqoptlist * seqoptlist_t;
NotifyPayload * notify_payload_t;
FetchArgs * fetch_args_t;
OptTransaction * opt_transaction_t;
ForLockingItem * for_locking_item_t;
InsertColumnList * insert_column_list_t;
CopyDelimiter * copy_delimiter_t;
TransactionModeList * transaction_mode_list_t;
OverClause * over_clause_t;
OptReloptions * opt_reloptions_t;
OptProvider * opt_provider_t;
ObjectTypeName * object_type_name_t;
Privilege * privilege_t;
OptSelectLimit * opt_select_limit_t;
Privileges * privileges_t;
SetClause * set_clause_t;
AggregateWithArgtypes * aggregate_with_argtypes_t;
FuncArgsWithDefaults * func_args_with_defaults_t;
ResetRest * reset_rest_t;
KeyAction * key_action_t;
OptTrusted * opt_trusted_t;
Callstmt * callstmt_t;
FuncArgsWithDefaultsList * func_args_with_defaults_list_t;
Alteroptroleelem * alteroptroleelem_t;
EventTriggerValueList * event_trigger_value_list_t;
ArrayExprList * array_expr_list_t;
OffsetClause * offset_clause_t;
OptNowaitOrSkip * opt_nowait_or_skip_t;
AnyName * any_name_t;
Notifystmt * notifystmt_t;
FrameBound * frame_bound_t;
Deletestmt * deletestmt_t;
SetTargetList * set_target_list_t;
Createamstmt * createamstmt_t;
FunctionOrProcedure * function_or_procedure_t;
Opttablefuncelementlist * opttablefuncelementlist_t;
InsertColumnItem * insert_column_item_t;
OptAsymmetric * opt_asymmetric_t;
Typename * typename_t;
OpclassDrop * opclass_drop_t;
Deallocatestmt * deallocatestmt_t;
Dropdbstmt * dropdbstmt_t;
OptSetData * opt_set_data_t;
Createtablespacestmt * createtablespacestmt_t;
Aexprconst * aexprconst_t;
DistinctClause * distinct_clause_t;
OptMaterialized * opt_materialized_t;
StatsParam * stats_param_t;
FuncType * func_type_t;
CaseArg * case_arg_t;
OptSliceBound * opt_slice_bound_t;
OptAliasClauseForJoinUsing * opt_alias_clause_for_join_using_t;
Opttemptablename * opttemptablename_t;
OptDistinctClause * opt_distinct_clause_t;
TypeFunctionName * type_function_name_t;
DefList * def_list_t;
CreatedbOptItem * createdb_opt_item_t;
Declarecursorstmt * declarecursorstmt_t;
UtilityOptionArg * utility_option_arg_t;
PrepTypeClause * prep_type_clause_t;
Optconstrfromtable * optconstrfromtable_t;
LockedRelsList * locked_rels_list_t;
CopyGenericOptList * copy_generic_opt_list_t;
XmlAttributeList * xml_attribute_list_t;
ConstraintsSetMode * constraints_set_mode_t;
AggrArg * aggr_arg_t;
OptForLockingClause * opt_for_locking_clause_t;
String * string_t;
DefArg * def_arg_t;
OptRepeatableClause * opt_repeatable_clause_t;
Dropopclassstmt * dropopclassstmt_t;
WithinGroupClause * within_group_clause_t;
OptType * opt_type_t;
OptNowait * opt_nowait_t;
Createpublicationstmt * createpublicationstmt_t;
SystemVariable * system_variable_t;
Alterfunctionstmt * alterfunctionstmt_t;
Createstatsstmt * createstatsstmt_t;
OptVarying * opt_varying_t;
CopyGenericOptElem * copy_generic_opt_elem_t;
EmptyGroupingSet * empty_grouping_set_t;
OptOrReplace * opt_or_replace_t;
Altertblspcstmt * altertblspcstmt_t;
Droprolestmt * droprolestmt_t;
XmltableColumnOptionList * xmltable_column_option_list_t;
OpclassItemList * opclass_item_list_t;
SecurityLabel * security_label_t;
LimitClause * limit_clause_t;
RoutineBodyStmtList * routine_body_stmt_list_t;
Analyzestmt * analyzestmt_t;
KeyUpdate * key_update_t;
DropTypeName * drop_type_name_t;
Vacuumstmt * vacuumstmt_t;
FuncArgsList * func_args_list_t;
Alterownerstmt * alterownerstmt_t;
Droptransformstmt * droptransformstmt_t;
FromClause * from_clause_t;
GroupByList * group_by_list_t;
FdwOptions * fdw_options_t;
FuncApplication * func_application_t;
Colconstraint * colconstraint_t;
AggrArgs * aggr_args_t;
FrameExtent * frame_extent_t;
Createtrigstmt * createtrigstmt_t;
TimestampValue * timestamp_value_t;
Transactionstmtlegacy * transactionstmtlegacy_t;
Unlistenstmt * unlistenstmt_t;
ArgClass * arg_class_t;
Consttypename * consttypename_t;
VacuumRelationList * vacuum_relation_list_t;
OptCreatefuncOptList * opt_createfunc_opt_list_t;
InsertTarget * insert_target_t;
RowSecurityCmd * row_security_cmd_t;
Alterdatabasesetstmt * alterdatabasesetstmt_t;
FirstOrNext * first_or_next_t;
Columnoptions * columnoptions_t;
Plassignstmt * plassignstmt_t;
Triggerevents * triggerevents_t;
OptIfNotExists * opt_if_not_exists_t;
Tablefuncelement * tablefuncelement_t;
Stmt * stmt_t;
Droptablespacestmt * droptablespacestmt_t;
Tableelementlist * tableelementlist_t;
ReloptionList * reloption_list_t;
OptFrameClause * opt_frame_clause_t;
KeyActions * key_actions_t;
Rowsecuritydefaultpermissive * rowsecuritydefaultpermissive_t;
ExecuteParamClause * execute_param_clause_t;
HashPartbound * hash_partbound_t;
Optwith2 * optwith2_t;
OptArrayBounds * opt_array_bounds_t;
TableAccessMethodClause * table_access_method_clause_t;
Altertsdictionarystmt * altertsdictionarystmt_t;
AmType * am_type_t;
ForLockingClause * for_locking_clause_t;
Bitwithoutlength * bitwithoutlength_t;
Triggerforopteach * triggerforopteach_t;
AddDrop * add_drop_t;
IsoLevel * iso_level_t;
Triggertransition * triggertransition_t;
Generictype * generictype_t;
SetRestMore * set_rest_more_t;
CExpr * c_expr_t;
AnalyzeKeyword * analyze_keyword_t;
AlterIdentityColumnOptionList * alter_identity_column_option_list_t;
Constbit * constbit_t;
OptEnumValList * opt_enum_val_list_t;
OptSortClause * opt_sort_clause_t;
Tablelikeclause * tablelikeclause_t;
CommonFuncOptItem * common_func_opt_item_t;
ValuesClause * values_clause_t;
GroupClause * group_clause_t;
Mathop * mathop_t;
FromIn * from_in_t;
CastContext * cast_context_t;
Alterfdwstmt * alterfdwstmt_t;
Rowsecuritydefaulttorole * rowsecuritydefaulttorole_t;
OptFromIn * opt_from_in_t;
Floatval * floatval_t;
OperatorDefElem * operator_def_elem_t;
Creatematviewstmt * creatematviewstmt_t;
TableRef * table_ref_t;
EventTriggerWhenList * event_trigger_when_list_t;
OptAliasClause * opt_alias_clause_t;
Altersystemstmt * altersystemstmt_t;
OperArgtypes * oper_argtypes_t;
Returnstmt * returnstmt_t;
ReservedKeyword * reserved_keyword_t;
DostmtOptList * dostmt_opt_list_t;
Alterpolicystmt * alterpolicystmt_t;
OptTypeModifiers * opt_type_modifiers_t;
AlterTypeCmds * alter_type_cmds_t;
Triggerfuncargs * triggerfuncargs_t;
ImportQualificationType * import_qualification_type_t;
Columndef * columndef_t;
UserVariable * user_variable_t;
RelationExpr * relation_expr_t;
IndexElemOptions * index_elem_options_t;
Transitionrelname * transitionrelname_t;
Characterwithoutlength * characterwithoutlength_t;
WhereClause * where_clause_t;
EnableTrigger * enable_trigger_t;
AggregateWithArgtypesList * aggregate_with_argtypes_list_t;
WindowDefinition * window_definition_t;
AlterIdentityColumnOption * alter_identity_column_option_t;
KeyMatch * key_match_t;
Ident * ident_t;
Checkpointstmt * checkpointstmt_t;
TypeNameList * type_name_list_t;
PlassignEquals * plassign_equals_t;
XmlPassingMech * xml_passing_mech_t;
Exclusionconstraintelem * exclusionconstraintelem_t;
NameOb * name_ob_t;
WindowClause * window_clause_t;
Colconstraintelem * colconstraintelem_t;
Reassignownedstmt * reassignownedstmt_t;
GenericReset * generic_reset_t;
OptAllClause * opt_all_clause_t;
ObjectTypeAnyName * object_type_any_name_t;
Listenstmt * listenstmt_t;
Alterpublicationstmt * alterpublicationstmt_t;
GeneratedWhen * generated_when_t;
DocumentOrContent * document_or_content_t;
VarList * var_list_t;
FuncTable * func_table_t;
Constraintattributeelem * constraintattributeelem_t;
Importforeignschemastmt * importforeignschemastmt_t;
Tableconstraint * tableconstraint_t;
Reloptions * reloptions_t;
GenericSet * generic_set_t;
CreatefuncOptList * createfunc_opt_list_t;
Defaclaction * defaclaction_t;
ExtractArg * extract_arg_t;
OptFreeze * opt_freeze_t;
Barecollabel * barecollabel_t;
OptHold * opt_hold_t;
XmlWhitespaceOption * xml_whitespace_option_t;
Intval * intval_t;
OptEqual * opt_equal_t;
BoolValue * bool_value_t;
OptInterval * opt_interval_t;
OptUnique * opt_unique_t;
DefElem * def_elem_t;
OptValidator * opt_validator_t;
TransactionModeItem * transaction_mode_item_t;
Sortby * sortby_t;
Partitionspec * partitionspec_t;
OptInclude * opt_include_t;
Rowsecurityoptionalexpr * rowsecurityoptionalexpr_t;
OptPublicationForTables * opt_publication_for_tables_t;
OptProcedural * opt_procedural_t;
OptForeignServerVersion * opt_foreign_server_version_t;
Constinterval * constinterval_t;
SubqueryOp * subquery_op_t;
CopyGenericOptArgList * copy_generic_opt_arg_list_t;
WhereOrCurrentClause * where_or_current_clause_t;
Sconst * sconst_t;
OptBy * opt_by_t;
OptWithClause * opt_with_clause_t;
ExprList * expr_list_t;
Grantstmt * grantstmt_t;
WindowDefinitionList * window_definition_list_t;
Iconst * iconst_t;
Altergroupstmt * altergroupstmt_t;
Name * name_t;
Createconversionstmt * createconversionstmt_t;
Simpletypename * simpletypename_t;
HandlerName * handler_name_t;
AggrArgsList * aggr_args_list_t;
Createsubscriptionstmt * createsubscriptionstmt_t;
AlterTypeCmd * alter_type_cmd_t;
OptUsing * opt_using_t;
Constcharacter * constcharacter_t;
Bit * bit_t;
OptOnConflict * opt_on_conflict_t;
FuncExprCommonSubexpr * func_expr_common_subexpr_t;
Lockstmt * lockstmt_t;
Nonreservedword * nonreservedword_t;
Optrolelist * optrolelist_t;
Optschemaname * optschemaname_t;
Alterextensionstmt * alterextensionstmt_t;
OperatorWithArgtypesList * operator_with_argtypes_list_t;
PartParams * part_params_t;
GenericOptionElem * generic_option_elem_t;
OptIndexName * opt_index_name_t;
OptRoutineBody * opt_routine_body_t;
FuncName * func_name_t;
Constraintattributespec * constraintattributespec_t;
OptNoInherit * opt_no_inherit_t;
CopyFileName * copy_file_name_t;
OptOrdinality * opt_ordinality_t;
Altertsconfigurationstmt * altertsconfigurationstmt_t;
SelectNoParens * select_no_parens_t;
RoutineBodyStmt * routine_body_stmt_t;
Rulestmt * rulestmt_t;
QualifiedNameList * qualified_name_list_t;
Createcaststmt * createcaststmt_t;
AlterExtensionOptList * alter_extension_opt_list_t;
AlterTableCmd * alter_table_cmd_t;
Altersubscriptionstmt * altersubscriptionstmt_t;
Attrs * attrs_t;
OptCollate * opt_collate_t;
Revokerolestmt * revokerolestmt_t;
InExpr * in_expr_t;
TableFuncColumn * table_func_column_t;
Explainablestmt * explainablestmt_t;
Rolespec * rolespec_t;
XmlRootVersion * xml_root_version_t;
GroupingSetsClause * grouping_sets_clause_t;
Row * row_t;
PlassignTarget * plassign_target_t;
OptTimezone * opt_timezone_t;
Colid * colid_t;
CreateMvTarget * create_mv_target_t;
XmltableColumnList * xmltable_column_list_t;
HashPartboundElem * hash_partbound_elem_t;
OptNameList * opt_name_list_t;
Roleid * roleid_t;
OptCollateClause * opt_collate_clause_t;
Triggerwhen * triggerwhen_t;
HexStringValue * hex_string_value_t;
IndexPartitionCmd * index_partition_cmd_t;
Createuserstmt * createuserstmt_t;
ReindexTargetMultitable * reindex_target_multitable_t;
Defacloption * defacloption_t;
Existingindex * existingindex_t;
Alterenumstmt * alterenumstmt_t;
FuncArg * func_arg_t;
Identifier * identifier_t;
TransactionModeListOrEmpty * transaction_mode_list_or_empty_t;
Variablesetstmt * variablesetstmt_t;
Alterrolesetstmt * alterrolesetstmt_t;
SqlStmt * sql_stmt_t;
OptAnalyze * opt_analyze_t;
IOrFConst * i_or_f_const_t;
OptNullsOrder * opt_nulls_order_t;
Signediconst * signediconst_t;
Createdomainstmt * createdomainstmt_t;
OpclassDropList * opclass_drop_list_t;
ImportQualification * import_qualification_t;
CreateExtensionOptItem * create_extension_opt_item_t;
ColNameKeyword * col_name_keyword_t;
OperatorWithArgtypes * operator_with_argtypes_t;
CommentText * comment_text_t;
Alterdefaultprivilegesstmt * alterdefaultprivilegesstmt_t;
OptVerbose * opt_verbose_t;
ReloptionElem * reloption_elem_t;
OptProgram * opt_program_t;
AlterColumnDefault * alter_column_default_t;
OptDropBehavior * opt_drop_behavior_t;
CubeClause * cube_clause_t;
OptIndirection * opt_indirection_t;
AlterExtensionOptItem * alter_extension_opt_item_t;
OverlayList * overlay_list_t;
Altertypestmt * altertypestmt_t;
OptColumn * opt_column_t;
PositionList * position_list_t;
HavingClause * having_clause_t;
OptTable * opt_table_t;
SetClauseList * set_clause_list_t;
UnicodeNormalForm * unicode_normal_form_t;
Partitionboundspec * partitionboundspec_t;
ExplicitRow * explicit_row_t;
AttrName * attr_name_t;
Rowsecurityoptionaltorole * rowsecurityoptionaltorole_t;
OptGrantedBy * opt_granted_by_t;
Triggerforyype * triggerforyype_t;
GranteeList * grantee_list_t;
Optseqoptlist * optseqoptlist_t;
Transitionoldornew * transitionoldornew_t;
OpclassPurpose * opclass_purpose_t;
Transactionstmt * transactionstmt_t;
Createfdwstmt * createfdwstmt_t;
TargetList * target_list_t;
XmlAttributeEl * xml_attribute_el_t;
SelectFetchFirstValue * select_fetch_first_value_t;
CreateExtensionOptList * create_extension_opt_list_t;
OptInlineHandler * opt_inline_handler_t;
Indexstmt * indexstmt_t;
Opttypedtableelementlist * opttypedtableelementlist_t;
XmlexistsArgument * xmlexists_argument_t;
SchemaStmt * schema_stmt_t;
OptWith * opt_with_t;
OptInDatabase * opt_in_database_t;
FunctionWithArgtypes * function_with_argtypes_t;
Alteropfamilystmt * alteropfamilystmt_t;
Grantrolestmt * grantrolestmt_t;
Triggeroneevent * triggeroneevent_t;
OptGrantGrantOption * opt_grant_grant_option_t;
PublicationForTables * publication_for_tables_t;
Triggerfuncarg * triggerfuncarg_t;
Event * event_t;
Collabel * collabel_t;
Createopfamilystmt * createopfamilystmt_t;
OptSearchClause * opt_search_clause_t;
FilterClause * filter_clause_t;
CopyOptList * copy_opt_list_t;
ExtractList * extract_list_t;
SubstrList * substr_list_t;
Param * param_t;
Truncatestmt * truncatestmt_t;
Dropcaststmt * dropcaststmt_t;
FromList * from_list_t;
Optinherit * optinherit_t;
OptFdwOptions * opt_fdw_options_t;
OptBinary * opt_binary_t;
OptDefault * opt_default_t;
Bitwithlength * bitwithlength_t;
RowsfromItem * rowsfrom_item_t;
Rowsecuritydefaultforcmd * rowsecuritydefaultforcmd_t;
Typedtableelement * typedtableelement_t;
CreateGenericOptions * create_generic_options_t;
TableFuncColumnList * table_func_column_list_t;
TransformElementList * transform_element_list_t;
OptPartitionClause * opt_partition_clause_t;
BareLabelKeyword * bare_label_keyword_t;
ReturningClause * returning_clause_t;
Refreshmatviewstmt * refreshmatviewstmt_t;
QualifiedName * qualified_name_t;
VacuumRelation * vacuum_relation_t;
Createfunctionstmt * createfunctionstmt_t;
Alteroptrolelist * alteroptrolelist_t;
Dropsubscriptionstmt * dropsubscriptionstmt_t;
Dropopfamilystmt * dropopfamilystmt_t;
FuncArgWithDefault * func_arg_with_default_t;
OpclassItem * opclass_item_t;
}


%destructor{
  free( ($$) );
}  <sval>
%destructor{
}  <fval> <ival>
%destructor { if($$!=NULL)$$->deep_delete(); } <*>
%token TRUE UNLISTEN PASSWORD VALUES SOME MAXVALUE INVOKER ATOMIC SET INTERSECT MINVALUE 
TIES DESC ASENSITIVE LIMIT RESTART OP_MOD TEMPLATE THEN TIMESTAMP INHERITS 
NOTNULL COLON_EQUALS ONLY NFC UNTIL EXCEPT BCONST CURRENT TRANSFORM MODE_PLPGSQL_ASSIGN3 
STATEMENT COPY INT VERBOSE INTO WRITE DECLARE TIME GRANT NOT_LA 
LIKE MONTH EACH FOLLOWING SESSION OUTER OP_SEMI CHAIN ROLLUP COMMENT 
DETACH NOTHING TO ENCODING TABLES OP_DIVIDE XMLCONCAT GROUP FULL CASCADED 
OVERRIDING BETWEEN BEGIN OPERATOR SHOW WHEN FROM DEPENDS ASYMMETRIC SERVER 
FORCE DO SCONST FAMILY ESCAPE IDENT GREATEST INCLUDE DEFAULT SCHEMAS 
CROSS NULLIF CHARACTER SYSTEM HANDLER OVERLAY OWNER NCHAR IMMUTABLE EXISTS 
XMLPI PROCEDURE ILIKE REINDEX EQUALS_GREATER LEFT DOUBLE ENCRYPTED CHECK SELECT 
RELEASE VACUUM OP_SUB FUNCTIONS OP_EQUAL ACCESS SYSID NATURAL CONTENT FALSE 
XMLPARSE MODE_PLPGSQL_ASSIGN1 COLUMN WORK DOMAIN BINARY TEMPORARY NEW GREATER_EQUALS RECURSIVE 
INDEXES DOCUMENT SHARE ORDINALITY LEVEL OTHERS DEALLOCATE NULLS_LA SIMILAR SMALLINT 
PRECEDING DEC DELIMITERS COALESCE TREAT POLICY COLLATION OP_COLON ROW PARTIAL 
NEXT NORMALIZE UESCAPE SCHEMA MAPPING CURRENT_USER STRICT CASCADE INCLUDING YES 
ASC SQL REF BOOLEAN COMMENTS INCREMENT ANALYZE TEMP SERIALIZABLE NAMES 
INSERT CONNECTION OIDS UNENCRYPTED BIT LOAD WITH OP_LBRACKET RESTRICT SEQUENCE 
TYPE MODE_TYPE_NAME XMLTABLE IS TABLESAMPLE PROGRAM CONCURRENTLY IN DISCARD EVENT 
REPLICA TABLE AND TYPES CONTINUE VALIDATE NULL PRECISION BEFORE OPTION 
MODE_PLPGSQL_EXPR ADD EXCLUDE SUPPORT SEARCH UNCOMMITTED DELETE PARAM FCONST REAL 
BIGINT INTERVAL ATTACH SNAPSHOT XMLATTRIBUTES ENUM CURRENT_TIME XMLFOREST XCONST COMPRESSION 
PRIMARY PREPARED LOCAL STANDALONE PARTITION LOGGED REVOKE CONSTRAINT EXCLUDING GROUPING 
REPEATABLE NONE NUMERIC ROLE INITIALLY NATIONAL HAVING FILTER MATERIALIZED ROUTINES 
WHERE RECHECK INOUT ANALYSE UNKNOWN LOCALTIME CURRENT_DATE SYMMETRIC NOT_EQUALS ELSE 
TRUSTED NORMALIZED CASE DEFAULTS VALIDATOR RANGE SAVEPOINT OVERLAPS ATTRIBUTE OFFSET 
BY ZONE CACHE ROUTINE VIEW DEPTH TEXT COLLATE COMMIT AUTHORIZATION 
FOR MOVE VALID STATISTICS REFERENCES METHOD CONFLICT LOCALTIMESTAMP HOUR ENABLE 
IMPORT BOTH FINALIZE WHITESPACE POSITION ALL UMINUS PARSER CONVERSION SECOND 
STRIP OVER OP_LP DICTIONARY SUBSCRIPTION FOREIGN STDOUT JOIN COST VARYING 
MODE_PLPGSQL_ASSIGN2 LISTEN IMPLICIT SETOF CYCLE SECURITY FIRST DAY OF XML 
DEFERRABLE PUBLICATION TRANSACTION UNLOGGED LARGE INHERIT CSV IF CONFIGURATION RULE 
LESS_EQUALS READ PASSING OP_MUL ORDER ALTER XMLNAMESPACES VIEWS GLOBAL TRIGGER 
ISOLATION ARRAY RETURN VOLATILE UPDATE ACTION VALUE TRIM NOWAIT REFERENCING 
CUBE UNIQUE ASSERTION ISNULL REASSIGN VERSION EXTRACT EXTERNAL OP_RBRACKET DEFERRED 
LAST CAST USING KEY CLASS INTEGER HEADER SCROLL CURRENT_ROLE DROP 
BACKWARD COMMITTED OP_LESSTHAN BREADTH INSENSITIVE YEAR ANY PRIVILEGES OLD OPTIONS 
OP_DOT LATERAL AFTER RESET PROCEDURES FUNCTION EXPRESSION DEFINER CONSTRAINTS FLOAT 
LOCKED EXECUTE CLOSE VARCHAR RIGHT ROWS PARALLEL TYPECAST DISTINCT EXCLUSIVE 
ALWAYS ROLLBACK REPLACE DECIMAL CURRENT_CATALOG NOTIFY LEAST ON INDEX IDENTITY 
XMLROOT INPUT OP_ADD LOCATION STABLE XMLELEMENT EXTENSION NFD HOLD USER 
OR VARIADIC OP_COMMA ICONST CLUSTER WITHOUT SKIP RENAME FREEZE PLANS 
SESSION_USER CHAR DATABASE LEADING QUOTE LANGUAGE ADMIN PRESERVE OP_RP ALSO 
OP_XOR PROCEDURAL NULLS WITHIN REFRESH RETURNING SETS DATA INSTEAD OBJECT 
END TRAILING ABORT FORWARD SIMPLE NFKC XMLEXISTS START GENERATED INNER 
LOCK PLACING FETCH CREATE CHARACTERISTICS TRUNCATE TABLESPACE AT GROUPS OWNED 
CALLED CATALOG COLUMNS WINDOW EXPLAIN LEAKPROOF ASSIGNMENT MINUTE CURRENT_TIMESTAMP NAME 
PRIOR STORAGE MATCH WITH_LA STDIN GRANTED UNBOUNDED STORED AS LABEL 
RELATIVE CURRENT_SCHEMA PREPARE NFKD CURSOR NOT SEQUENCES RETURNS XMLSERIALIZE ABSOLUTE 
OFF CHECKPOINT OUT IMMEDIATE AGGREGATE UNION INLINE DELIMITER MODE NO 
DISABLE CALL WRAPPER SUBSTRING


%token <ival> ICONST
%token <fval> FCONST
%token <sval> SCONST
%token <sval> IDENT
%token <ival> PARAM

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
%token <ival> INTVAL 
%token <fval> FLOATVAL 
%token <sval> STRING 


%type <stats_params_t> stats_params
%type <insertstmt_t> insertstmt
%type <removeoperstmt_t> removeoperstmt
%type <dostmt_t> dostmt
%type <sort_clause_t> sort_clause
%type <createschemastmt_t> createschemastmt
%type <partition_cmd_t> partition_cmd
%type <select_clause_t> select_clause
%type <var_value_t> var_value
%type <override_kind_t> override_kind
%type <alias_clause_t> alias_clause
%type <case_expr_t> case_expr
%type <createoptroleelem_t> createoptroleelem
%type <select_with_parens_t> select_with_parens
%type <event_trigger_when_item_t> event_trigger_when_item
%type <opt_existing_window_name_t> opt_existing_window_name
%type <seclabelstmt_t> seclabelstmt
%type <xml_namespace_list_t> xml_namespace_list
%type <rowsfrom_list_t> rowsfrom_list
%type <createeventtrigstmt_t> createeventtrigstmt
%type <opttablespace_t> opttablespace
%type <opt_transaction_chain_t> opt_transaction_chain
%type <alter_generic_option_list_t> alter_generic_option_list
%type <transitionrowortable_t> transitionrowortable
%type <xmltable_column_option_el_t> xmltable_column_option_el
%type <data_value_t> data_value
%type <func_alias_clause_t> func_alias_clause
%type <xmltable_column_el_t> xmltable_column_el
%type <func_expr_windowless_t> func_expr_windowless
%type <opt_restart_seqs_t> opt_restart_seqs
%type <old_aggr_elem_t> old_aggr_elem
%type <createasstmt_t> createasstmt
%type <copy_generic_opt_arg_list_item_t> copy_generic_opt_arg_list_item
%type <relation_expr_list_t> relation_expr_list
%type <interval_second_t> interval_second
%type <operator_def_arg_t> operator_def_arg
%type <opt_column_list_t> opt_column_list
%type <revokestmt_t> revokestmt
%type <reindex_target_type_t> reindex_target_type
%type <for_locking_items_t> for_locking_items
%type <opt_grant_admin_option_t> opt_grant_admin_option
%type <cluster_index_specification_t> cluster_index_specification
%type <optpartitionspec_t> optpartitionspec
%type <tablesample_clause_t> tablesample_clause
%type <ruleactionstmt_t> ruleactionstmt
%type <commentstmt_t> commentstmt
%type <createdbstmt_t> createdbstmt
%type <optparenthesizedseqoptlist_t> optparenthesizedseqoptlist
%type <part_elem_t> part_elem
%type <copy_options_t> copy_options
%type <opt_outer_t> opt_outer
%type <cursor_options_t> cursor_options
%type <constraintssetstmt_t> constraintssetstmt
%type <rowsecurityoptionalwithcheck_t> rowsecurityoptionalwithcheck
%type <defacloptionlist_t> defacloptionlist
%type <for_locking_strength_t> for_locking_strength
%type <case_default_t> case_default
%type <altercompositetypestmt_t> altercompositetypestmt
%type <createextensionstmt_t> createextensionstmt
%type <when_clause_list_t> when_clause_list
%type <set_quantifier_t> set_quantifier
%type <numeric_t> numeric
%type <set_rest_t> set_rest
%type <a_expr_t> a_expr
%type <selectstmt_t> selectstmt
%type <validator_clause_t> validator_clause
%type <func_arg_expr_t> func_arg_expr
%type <constraints_set_list_t> constraints_set_list
%type <tableelement_t> tableelement
%type <alter_table_cmds_t> alter_table_cmds
%type <variableresetstmt_t> variableresetstmt
%type <xml_namespace_el_t> xml_namespace_el
%type <opt_float_t> opt_float
%type <triggerforspec_t> triggerforspec
%type <createusermappingstmt_t> createusermappingstmt
%type <definition_t> definition
%type <nonreservedword_or_sconst_t> nonreservedword_or_sconst
%type <xmltable_t> xmltable
%type <columnref_t> columnref
%type <opt_opfamily_t> opt_opfamily
%type <triggerreferencing_t> triggerreferencing
%type <grantee_t> grantee
%type <variableshowstmt_t> variableshowstmt
%type <fetchstmt_t> fetchstmt
%type <plpgsql_expr_t> plpgsql_expr
%type <alterfunc_opt_list_t> alterfunc_opt_list
%type <alter_generic_option_elem_t> alter_generic_option_elem
%type <common_table_expr_t> common_table_expr
%type <columnlist_t> columnlist
%type <procedure_with_argtypes_t> procedure_with_argtypes
%type <copystmt_t> copystmt
%type <procedure_with_argtypes_list_t> procedure_with_argtypes_list
%type <qual_all_op_t> qual_all_op
%type <functionsetresetclause_t> functionsetresetclause
%type <creategroupstmt_t> creategroupstmt
%type <createdb_opt_items_t> createdb_opt_items
%type <oncommitoption_t> oncommitoption
%type <alterstatsstmt_t> alterstatsstmt
%type <opt_asc_desc_t> opt_asc_desc
%type <createdb_opt_name_t> createdb_opt_name
%type <createrolestmt_t> createrolestmt
%type <func_arg_list_opt_t> func_arg_list_opt
%type <function_with_argtypes_list_t> function_with_argtypes_list
%type <func_return_t> func_return
%type <renamestmt_t> renamestmt
%type <role_list_t> role_list
%type <defacl_privilege_target_t> defacl_privilege_target
%type <alterseqstmt_t> alterseqstmt
%type <operator_def_list_t> operator_def_list
%type <func_arg_list_t> func_arg_list
%type <optnolog_t> optnolog
%type <sub_type_t> sub_type
%type <xml_attributes_t> xml_attributes
%type <opttableelementlist_t> opttableelementlist
%type <insert_rest_t> insert_rest
%type <characterwithlength_t> characterwithlength
%type <opt_window_exclusion_clause_t> opt_window_exclusion_clause
%type <join_qual_t> join_qual
%type <opt_concurrently_t> opt_concurrently
%type <createtransformstmt_t> createtransformstmt
%type <with_clause_t> with_clause
%type <preparablestmt_t> preparablestmt
%type <opt_conf_expr_t> opt_conf_expr
%type <character2_t> character2
%type <cursor_name_t> cursor_name
%type <opt_definition_t> opt_definition
%type <dropstmt_t> dropstmt
%type <array_expr_t> array_expr
%type <generic_option_name_t> generic_option_name
%type <closeportalstmt_t> closeportalstmt
%type <decimal_val_t> decimal_val
%type <ruleactionlist_t> ruleactionlist
%type <columnelem_t> columnelem
%type <triggeractiontime_t> triggeractiontime
%type <opt_check_option_t> opt_check_option
%type <b_expr_t> b_expr
%type <indirection_el_t> indirection_el
%type <var_name_t> var_name
%type <auth_ident_t> auth_ident
%type <utility_option_name_t> utility_option_name
%type <alteroperatorstmt_t> alteroperatorstmt
%type <viewstmt_t> viewstmt
%type <opt_vacuum_relation_list_t> opt_vacuum_relation_list
%type <utility_option_elem_t> utility_option_elem
%type <definestmt_t> definestmt
%type <alterobjectschemastmt_t> alterobjectschemastmt
%type <generic_option_list_t> generic_option_list
%type <opt_lock_t> opt_lock
%type <any_with_t> any_with
%type <simple_select_t> simple_select
%type <function_with_argtypes_common_t> function_with_argtypes_common
%type <opt_with_data_t> opt_with_data
%type <group_by_item_t> group_by_item
%type <opt_xml_root_standalone_t> opt_xml_root_standalone
%type <trim_list_t> trim_list
%type <createforeignserverstmt_t> createforeignserverstmt
%type <optcolumncompression_t> optcolumncompression
%type <func_as_t> func_as
%type <any_name_list_t> any_name_list
%type <altercollationstmt_t> altercollationstmt
%type <when_clause_t> when_clause
%type <createdb_opt_list_t> createdb_opt_list
%type <opt_boolean_or_string_t> opt_boolean_or_string
%type <ruleactionmulti_t> ruleactionmulti
%type <alter_generic_options_t> alter_generic_options
%type <stmtmulti_t> stmtmulti
%type <typedtableelementlist_t> typedtableelementlist
%type <createforeigntablestmt_t> createforeigntablestmt
%type <privilege_target_t> privilege_target
%type <set_target_t> set_target
%type <copy_opt_item_t> copy_opt_item
%type <param_name_t> param_name
%type <select_limit_value_t> select_limit_value
%type <opt_c_include_t> opt_c_include
%type <removefuncstmt_t> removefuncstmt
%type <alterforeignserverstmt_t> alterforeignserverstmt
%type <preparestmt_t> preparestmt
%type <tablefuncelementlist_t> tablefuncelementlist
%type <index_including_params_t> index_including_params
%type <opt_recheck_t> opt_recheck
%type <cte_list_t> cte_list
%type <index_params_t> index_params
%type <copy_from_t> copy_from
%type <createopclassstmt_t> createopclassstmt
%type <reindexstmt_t> reindexstmt
%type <opt_instead_t> opt_instead
%type <dostmt_opt_item_t> dostmt_opt_item
%type <executestmt_t> executestmt
%type <any_operator_t> any_operator
%type <access_method_clause_t> access_method_clause
%type <row_or_rows_t> row_or_rows
%type <opt_no_t> opt_no
%type <enum_val_list_t> enum_val_list
%type <opt_full_t> opt_full
%type <optschemaeltlist_t> optschemaeltlist
%type <removeaggrstmt_t> removeaggrstmt
%type <object_type_name_on_any_name_t> object_type_name_on_any_name
%type <seqoptelem_t> seqoptelem
%type <transform_type_list_t> transform_type_list
%type <intnum_t> intnum
%type <fdw_option_t> fdw_option
%type <select_offset_value_t> select_offset_value
%type <generic_option_arg_t> generic_option_arg
%type <join_type_t> join_type
%type <opt_as_t> opt_as
%type <index_elem_t> index_elem
%type <relation_expr_opt_alias_t> relation_expr_opt_alias
%type <drop_option_list_t> drop_option_list
%type <opt_target_list_t> opt_target_list
%type <constraintelem_t> constraintelem
%type <createplangstmt_t> createplangstmt
%type <character_t> character
%type <create_as_target_t> create_as_target
%type <copy_generic_opt_arg_t> copy_generic_opt_arg
%type <opttemp_t> opttemp
%type <clusterstmt_t> clusterstmt
%type <explainstmt_t> explainstmt
%type <old_aggr_definition_t> old_aggr_definition
%type <unreserved_keyword_t> unreserved_keyword
%type <toplevel_stmt_t> toplevel_stmt
%type <createfunc_opt_item_t> createfunc_opt_item
%type <optconstablespace_t> optconstablespace
%type <zone_value_t> zone_value
%type <opt_cycle_clause_t> opt_cycle_clause
%type <createstmt_t> createstmt
%type <fconst_t> fconst
%type <key_delete_t> key_delete
%type <alterobjectdependsstmt_t> alterobjectdependsstmt
%type <updatestmt_t> updatestmt
%type <target_el_t> target_el
%type <discardstmt_t> discardstmt
%type <select_limit_t> select_limit
%type <parse_toplevel_t> parse_toplevel
%type <qual_op_t> qual_op
%type <altertablestmt_t> altertablestmt
%type <lock_type_t> lock_type
%type <alterdomainstmt_t> alterdomainstmt
%type <loadstmt_t> loadstmt
%type <triggertransitions_t> triggertransitions
%type <dropownedstmt_t> dropownedstmt
%type <func_args_t> func_args
%type <opt_col_def_list_t> opt_col_def_list
%type <setresetclause_t> setresetclause
%type <createpolicystmt_t> createpolicystmt
%type <colquallist_t> colquallist
%type <string_value_t> string_value
%type <tablelikeoptionlist_t> tablelikeoptionlist
%type <type_func_name_keyword_t> type_func_name_keyword
%type <privilege_list_t> privilege_list
%type <indirection_t> indirection
%type <createassertionstmt_t> createassertionstmt
%type <type_list_t> type_list
%type <utility_option_list_t> utility_option_list
%type <func_expr_t> func_expr
%type <dropusermappingstmt_t> dropusermappingstmt
%type <foreign_server_version_t> foreign_server_version
%type <joined_table_t> joined_table
%type <constdatetime_t> constdatetime
%type <alterrolestmt_t> alterrolestmt
%type <old_aggr_list_t> old_aggr_list
%type <replica_identity_t> replica_identity
%type <alterusermappingstmt_t> alterusermappingstmt
%type <numericonly_list_t> numericonly_list
%type <alterdatabasestmt_t> alterdatabasestmt
%type <optwhereclause_t> optwhereclause
%type <opt_restrict_t> opt_restrict
%type <into_clause_t> into_clause
%type <opt_class_t> opt_class
%type <implicit_row_t> implicit_row
%type <window_specification_t> window_specification
%type <alterextensioncontentsstmt_t> alterextensioncontentsstmt
%type <drop_option_t> drop_option
%type <name_list_t> name_list
%type <alter_using_t> alter_using
%type <tablelikeoption_t> tablelikeoption
%type <rollup_clause_t> rollup_clause
%type <altereventtrigstmt_t> altereventtrigstmt
%type <exclusionconstraintlist_t> exclusionconstraintlist
%type <constraintattr_t> constraintattr
%type <numericonly_t> numericonly
%type <ruleactionstmtorempty_t> ruleactionstmtorempty
%type <sortby_list_t> sortby_list
%type <opttablespaceowner_t> opttablespaceowner
%type <using_clause_t> using_clause
%type <file_name_t> file_name
%type <opt_if_exists_t> opt_if_exists
%type <all_op_t> all_op
%type <createseqstmt_t> createseqstmt
%type <opt_encoding_t> opt_encoding
%type <seqoptlist_t> seqoptlist
%type <notify_payload_t> notify_payload
%type <fetch_args_t> fetch_args
%type <opt_transaction_t> opt_transaction
%type <for_locking_item_t> for_locking_item
%type <insert_column_list_t> insert_column_list
%type <copy_delimiter_t> copy_delimiter
%type <transaction_mode_list_t> transaction_mode_list
%type <over_clause_t> over_clause
%type <opt_reloptions_t> opt_reloptions
%type <opt_provider_t> opt_provider
%type <object_type_name_t> object_type_name
%type <privilege_t> privilege
%type <opt_select_limit_t> opt_select_limit
%type <privileges_t> privileges
%type <set_clause_t> set_clause
%type <aggregate_with_argtypes_t> aggregate_with_argtypes
%type <func_args_with_defaults_t> func_args_with_defaults
%type <reset_rest_t> reset_rest
%type <key_action_t> key_action
%type <opt_trusted_t> opt_trusted
%type <callstmt_t> callstmt
%type <func_args_with_defaults_list_t> func_args_with_defaults_list
%type <alteroptroleelem_t> alteroptroleelem
%type <event_trigger_value_list_t> event_trigger_value_list
%type <array_expr_list_t> array_expr_list
%type <offset_clause_t> offset_clause
%type <opt_nowait_or_skip_t> opt_nowait_or_skip
%type <any_name_t> any_name
%type <notifystmt_t> notifystmt
%type <frame_bound_t> frame_bound
%type <deletestmt_t> deletestmt
%type <set_target_list_t> set_target_list
%type <createamstmt_t> createamstmt
%type <function_or_procedure_t> function_or_procedure
%type <opttablefuncelementlist_t> opttablefuncelementlist
%type <insert_column_item_t> insert_column_item
%type <opt_asymmetric_t> opt_asymmetric
%type <typename_t> typename
%type <opclass_drop_t> opclass_drop
%type <deallocatestmt_t> deallocatestmt
%type <dropdbstmt_t> dropdbstmt
%type <opt_set_data_t> opt_set_data
%type <createtablespacestmt_t> createtablespacestmt
%type <aexprconst_t> aexprconst
%type <distinct_clause_t> distinct_clause
%type <opt_materialized_t> opt_materialized
%type <stats_param_t> stats_param
%type <func_type_t> func_type
%type <case_arg_t> case_arg
%type <opt_slice_bound_t> opt_slice_bound
%type <opt_alias_clause_for_join_using_t> opt_alias_clause_for_join_using
%type <opttemptablename_t> opttemptablename
%type <opt_distinct_clause_t> opt_distinct_clause
%type <type_function_name_t> type_function_name
%type <def_list_t> def_list
%type <createdb_opt_item_t> createdb_opt_item
%type <declarecursorstmt_t> declarecursorstmt
%type <utility_option_arg_t> utility_option_arg
%type <prep_type_clause_t> prep_type_clause
%type <optconstrfromtable_t> optconstrfromtable
%type <locked_rels_list_t> locked_rels_list
%type <copy_generic_opt_list_t> copy_generic_opt_list
%type <xml_attribute_list_t> xml_attribute_list
%type <constraints_set_mode_t> constraints_set_mode
%type <aggr_arg_t> aggr_arg
%type <opt_for_locking_clause_t> opt_for_locking_clause
%type <string_t> string
%type <def_arg_t> def_arg
%type <opt_repeatable_clause_t> opt_repeatable_clause
%type <dropopclassstmt_t> dropopclassstmt
%type <within_group_clause_t> within_group_clause
%type <opt_type_t> opt_type
%type <opt_nowait_t> opt_nowait
%type <createpublicationstmt_t> createpublicationstmt
%type <system_variable_t> system_variable
%type <alterfunctionstmt_t> alterfunctionstmt
%type <createstatsstmt_t> createstatsstmt
%type <opt_varying_t> opt_varying
%type <copy_generic_opt_elem_t> copy_generic_opt_elem
%type <empty_grouping_set_t> empty_grouping_set
%type <opt_or_replace_t> opt_or_replace
%type <altertblspcstmt_t> altertblspcstmt
%type <droprolestmt_t> droprolestmt
%type <xmltable_column_option_list_t> xmltable_column_option_list
%type <opclass_item_list_t> opclass_item_list
%type <security_label_t> security_label
%type <limit_clause_t> limit_clause
%type <routine_body_stmt_list_t> routine_body_stmt_list
%type <analyzestmt_t> analyzestmt
%type <key_update_t> key_update
%type <drop_type_name_t> drop_type_name
%type <vacuumstmt_t> vacuumstmt
%type <func_args_list_t> func_args_list
%type <alterownerstmt_t> alterownerstmt
%type <droptransformstmt_t> droptransformstmt
%type <from_clause_t> from_clause
%type <group_by_list_t> group_by_list
%type <fdw_options_t> fdw_options
%type <func_application_t> func_application
%type <colconstraint_t> colconstraint
%type <aggr_args_t> aggr_args
%type <frame_extent_t> frame_extent
%type <createtrigstmt_t> createtrigstmt
%type <timestamp_value_t> timestamp_value
%type <transactionstmtlegacy_t> transactionstmtlegacy
%type <unlistenstmt_t> unlistenstmt
%type <arg_class_t> arg_class
%type <consttypename_t> consttypename
%type <vacuum_relation_list_t> vacuum_relation_list
%type <opt_createfunc_opt_list_t> opt_createfunc_opt_list
%type <insert_target_t> insert_target
%type <row_security_cmd_t> row_security_cmd
%type <alterdatabasesetstmt_t> alterdatabasesetstmt
%type <first_or_next_t> first_or_next
%type <columnoptions_t> columnoptions
%type <plassignstmt_t> plassignstmt
%type <triggerevents_t> triggerevents
%type <opt_if_not_exists_t> opt_if_not_exists
%type <tablefuncelement_t> tablefuncelement
%type <stmt_t> stmt
%type <droptablespacestmt_t> droptablespacestmt
%type <tableelementlist_t> tableelementlist
%type <reloption_list_t> reloption_list
%type <opt_frame_clause_t> opt_frame_clause
%type <key_actions_t> key_actions
%type <rowsecuritydefaultpermissive_t> rowsecuritydefaultpermissive
%type <execute_param_clause_t> execute_param_clause
%type <hash_partbound_t> hash_partbound
%type <optwith2_t> optwith2
%type <opt_array_bounds_t> opt_array_bounds
%type <table_access_method_clause_t> table_access_method_clause
%type <altertsdictionarystmt_t> altertsdictionarystmt
%type <am_type_t> am_type
%type <for_locking_clause_t> for_locking_clause
%type <bitwithoutlength_t> bitwithoutlength
%type <triggerforopteach_t> triggerforopteach
%type <add_drop_t> add_drop
%type <iso_level_t> iso_level
%type <triggertransition_t> triggertransition
%type <generictype_t> generictype
%type <set_rest_more_t> set_rest_more
%type <c_expr_t> c_expr
%type <analyze_keyword_t> analyze_keyword
%type <alter_identity_column_option_list_t> alter_identity_column_option_list
%type <constbit_t> constbit
%type <opt_enum_val_list_t> opt_enum_val_list
%type <opt_sort_clause_t> opt_sort_clause
%type <tablelikeclause_t> tablelikeclause
%type <common_func_opt_item_t> common_func_opt_item
%type <values_clause_t> values_clause
%type <group_clause_t> group_clause
%type <mathop_t> mathop
%type <from_in_t> from_in
%type <cast_context_t> cast_context
%type <alterfdwstmt_t> alterfdwstmt
%type <rowsecuritydefaulttorole_t> rowsecuritydefaulttorole
%type <opt_from_in_t> opt_from_in
%type <floatval_t> floatval
%type <operator_def_elem_t> operator_def_elem
%type <creatematviewstmt_t> creatematviewstmt
%type <table_ref_t> table_ref
%type <event_trigger_when_list_t> event_trigger_when_list
%type <opt_alias_clause_t> opt_alias_clause
%type <altersystemstmt_t> altersystemstmt
%type <oper_argtypes_t> oper_argtypes
%type <returnstmt_t> returnstmt
%type <reserved_keyword_t> reserved_keyword
%type <dostmt_opt_list_t> dostmt_opt_list
%type <alterpolicystmt_t> alterpolicystmt
%type <opt_type_modifiers_t> opt_type_modifiers
%type <alter_type_cmds_t> alter_type_cmds
%type <triggerfuncargs_t> triggerfuncargs
%type <import_qualification_type_t> import_qualification_type
%type <columndef_t> columndef
%type <user_variable_t> user_variable
%type <relation_expr_t> relation_expr
%type <index_elem_options_t> index_elem_options
%type <transitionrelname_t> transitionrelname
%type <characterwithoutlength_t> characterwithoutlength
%type <where_clause_t> where_clause
%type <enable_trigger_t> enable_trigger
%type <aggregate_with_argtypes_list_t> aggregate_with_argtypes_list
%type <window_definition_t> window_definition
%type <alter_identity_column_option_t> alter_identity_column_option
%type <key_match_t> key_match
%type <ident_t> ident
%type <checkpointstmt_t> checkpointstmt
%type <type_name_list_t> type_name_list
%type <plassign_equals_t> plassign_equals
%type <xml_passing_mech_t> xml_passing_mech
%type <exclusionconstraintelem_t> exclusionconstraintelem
%type <name_ob_t> name_ob
%type <window_clause_t> window_clause
%type <colconstraintelem_t> colconstraintelem
%type <reassignownedstmt_t> reassignownedstmt
%type <generic_reset_t> generic_reset
%type <opt_all_clause_t> opt_all_clause
%type <object_type_any_name_t> object_type_any_name
%type <listenstmt_t> listenstmt
%type <alterpublicationstmt_t> alterpublicationstmt
%type <generated_when_t> generated_when
%type <document_or_content_t> document_or_content
%type <var_list_t> var_list
%type <func_table_t> func_table
%type <constraintattributeelem_t> constraintattributeelem
%type <importforeignschemastmt_t> importforeignschemastmt
%type <tableconstraint_t> tableconstraint
%type <reloptions_t> reloptions
%type <generic_set_t> generic_set
%type <createfunc_opt_list_t> createfunc_opt_list
%type <defaclaction_t> defaclaction
%type <extract_arg_t> extract_arg
%type <opt_freeze_t> opt_freeze
%type <barecollabel_t> barecollabel
%type <opt_hold_t> opt_hold
%type <xml_whitespace_option_t> xml_whitespace_option
%type <intval_t> intval
%type <opt_equal_t> opt_equal
%type <bool_value_t> bool_value
%type <opt_interval_t> opt_interval
%type <opt_unique_t> opt_unique
%type <def_elem_t> def_elem
%type <opt_validator_t> opt_validator
%type <transaction_mode_item_t> transaction_mode_item
%type <sortby_t> sortby
%type <partitionspec_t> partitionspec
%type <opt_include_t> opt_include
%type <rowsecurityoptionalexpr_t> rowsecurityoptionalexpr
%type <opt_publication_for_tables_t> opt_publication_for_tables
%type <opt_procedural_t> opt_procedural
%type <opt_foreign_server_version_t> opt_foreign_server_version
%type <constinterval_t> constinterval
%type <subquery_op_t> subquery_op
%type <copy_generic_opt_arg_list_t> copy_generic_opt_arg_list
%type <where_or_current_clause_t> where_or_current_clause
%type <sconst_t> sconst
%type <opt_by_t> opt_by
%type <opt_with_clause_t> opt_with_clause
%type <expr_list_t> expr_list
%type <grantstmt_t> grantstmt
%type <window_definition_list_t> window_definition_list
%type <iconst_t> iconst
%type <altergroupstmt_t> altergroupstmt
%type <name_t> name
%type <createconversionstmt_t> createconversionstmt
%type <simpletypename_t> simpletypename
%type <handler_name_t> handler_name
%type <aggr_args_list_t> aggr_args_list
%type <createsubscriptionstmt_t> createsubscriptionstmt
%type <alter_type_cmd_t> alter_type_cmd
%type <opt_using_t> opt_using
%type <constcharacter_t> constcharacter
%type <bit_t> bit
%type <opt_on_conflict_t> opt_on_conflict
%type <func_expr_common_subexpr_t> func_expr_common_subexpr
%type <lockstmt_t> lockstmt
%type <nonreservedword_t> nonreservedword
%type <optrolelist_t> optrolelist
%type <optschemaname_t> optschemaname
%type <alterextensionstmt_t> alterextensionstmt
%type <operator_with_argtypes_list_t> operator_with_argtypes_list
%type <part_params_t> part_params
%type <generic_option_elem_t> generic_option_elem
%type <opt_index_name_t> opt_index_name
%type <opt_routine_body_t> opt_routine_body
%type <func_name_t> func_name
%type <constraintattributespec_t> constraintattributespec
%type <opt_no_inherit_t> opt_no_inherit
%type <copy_file_name_t> copy_file_name
%type <opt_ordinality_t> opt_ordinality
%type <altertsconfigurationstmt_t> altertsconfigurationstmt
%type <select_no_parens_t> select_no_parens
%type <routine_body_stmt_t> routine_body_stmt
%type <rulestmt_t> rulestmt
%type <qualified_name_list_t> qualified_name_list
%type <createcaststmt_t> createcaststmt
%type <alter_extension_opt_list_t> alter_extension_opt_list
%type <alter_table_cmd_t> alter_table_cmd
%type <altersubscriptionstmt_t> altersubscriptionstmt
%type <attrs_t> attrs
%type <opt_collate_t> opt_collate
%type <revokerolestmt_t> revokerolestmt
%type <in_expr_t> in_expr
%type <table_func_column_t> table_func_column
%type <explainablestmt_t> explainablestmt
%type <rolespec_t> rolespec
%type <xml_root_version_t> xml_root_version
%type <grouping_sets_clause_t> grouping_sets_clause
%type <row_t> row
%type <plassign_target_t> plassign_target
%type <opt_timezone_t> opt_timezone
%type <colid_t> colid
%type <create_mv_target_t> create_mv_target
%type <xmltable_column_list_t> xmltable_column_list
%type <hash_partbound_elem_t> hash_partbound_elem
%type <opt_name_list_t> opt_name_list
%type <roleid_t> roleid
%type <opt_collate_clause_t> opt_collate_clause
%type <triggerwhen_t> triggerwhen
%type <hex_string_value_t> hex_string_value
%type <index_partition_cmd_t> index_partition_cmd
%type <createuserstmt_t> createuserstmt
%type <reindex_target_multitable_t> reindex_target_multitable
%type <defacloption_t> defacloption
%type <existingindex_t> existingindex
%type <alterenumstmt_t> alterenumstmt
%type <func_arg_t> func_arg
%type <identifier_t> identifier
%type <transaction_mode_list_or_empty_t> transaction_mode_list_or_empty
%type <variablesetstmt_t> variablesetstmt
%type <alterrolesetstmt_t> alterrolesetstmt
%type <sql_stmt_t> sql_stmt
%type <opt_analyze_t> opt_analyze
%type <i_or_f_const_t> i_or_f_const
%type <opt_nulls_order_t> opt_nulls_order
%type <signediconst_t> signediconst
%type <createdomainstmt_t> createdomainstmt
%type <opclass_drop_list_t> opclass_drop_list
%type <import_qualification_t> import_qualification
%type <create_extension_opt_item_t> create_extension_opt_item
%type <col_name_keyword_t> col_name_keyword
%type <operator_with_argtypes_t> operator_with_argtypes
%type <comment_text_t> comment_text
%type <alterdefaultprivilegesstmt_t> alterdefaultprivilegesstmt
%type <opt_verbose_t> opt_verbose
%type <reloption_elem_t> reloption_elem
%type <opt_program_t> opt_program
%type <alter_column_default_t> alter_column_default
%type <opt_drop_behavior_t> opt_drop_behavior
%type <cube_clause_t> cube_clause
%type <opt_indirection_t> opt_indirection
%type <alter_extension_opt_item_t> alter_extension_opt_item
%type <overlay_list_t> overlay_list
%type <altertypestmt_t> altertypestmt
%type <opt_column_t> opt_column
%type <position_list_t> position_list
%type <having_clause_t> having_clause
%type <opt_table_t> opt_table
%type <set_clause_list_t> set_clause_list
%type <unicode_normal_form_t> unicode_normal_form
%type <partitionboundspec_t> partitionboundspec
%type <explicit_row_t> explicit_row
%type <attr_name_t> attr_name
%type <rowsecurityoptionaltorole_t> rowsecurityoptionaltorole
%type <opt_granted_by_t> opt_granted_by
%type <triggerforyype_t> triggerforyype
%type <grantee_list_t> grantee_list
%type <optseqoptlist_t> optseqoptlist
%type <transitionoldornew_t> transitionoldornew
%type <opclass_purpose_t> opclass_purpose
%type <transactionstmt_t> transactionstmt
%type <createfdwstmt_t> createfdwstmt
%type <target_list_t> target_list
%type <xml_attribute_el_t> xml_attribute_el
%type <select_fetch_first_value_t> select_fetch_first_value
%type <create_extension_opt_list_t> create_extension_opt_list
%type <opt_inline_handler_t> opt_inline_handler
%type <indexstmt_t> indexstmt
%type <opttypedtableelementlist_t> opttypedtableelementlist
%type <xmlexists_argument_t> xmlexists_argument
%type <schema_stmt_t> schema_stmt
%type <opt_with_t> opt_with
%type <opt_in_database_t> opt_in_database
%type <function_with_argtypes_t> function_with_argtypes
%type <alteropfamilystmt_t> alteropfamilystmt
%type <grantrolestmt_t> grantrolestmt
%type <triggeroneevent_t> triggeroneevent
%type <opt_grant_grant_option_t> opt_grant_grant_option
%type <publication_for_tables_t> publication_for_tables
%type <triggerfuncarg_t> triggerfuncarg
%type <event_t> event
%type <collabel_t> collabel
%type <createopfamilystmt_t> createopfamilystmt
%type <opt_search_clause_t> opt_search_clause
%type <filter_clause_t> filter_clause
%type <copy_opt_list_t> copy_opt_list
%type <extract_list_t> extract_list
%type <substr_list_t> substr_list
%type <param_t> param
%type <truncatestmt_t> truncatestmt
%type <dropcaststmt_t> dropcaststmt
%type <from_list_t> from_list
%type <optinherit_t> optinherit
%type <opt_fdw_options_t> opt_fdw_options
%type <opt_binary_t> opt_binary
%type <opt_default_t> opt_default
%type <bitwithlength_t> bitwithlength
%type <rowsfrom_item_t> rowsfrom_item
%type <rowsecuritydefaultforcmd_t> rowsecuritydefaultforcmd
%type <typedtableelement_t> typedtableelement
%type <create_generic_options_t> create_generic_options
%type <table_func_column_list_t> table_func_column_list
%type <transform_element_list_t> transform_element_list
%type <opt_partition_clause_t> opt_partition_clause
%type <bare_label_keyword_t> bare_label_keyword
%type <returning_clause_t> returning_clause
%type <refreshmatviewstmt_t> refreshmatviewstmt
%type <qualified_name_t> qualified_name
%type <vacuum_relation_t> vacuum_relation
%type <createfunctionstmt_t> createfunctionstmt
%type <alteroptrolelist_t> alteroptrolelist
%type <dropsubscriptionstmt_t> dropsubscriptionstmt
%type <dropopfamilystmt_t> dropopfamilystmt
%type <func_arg_with_default_t> func_arg_with_default
%type <opclass_item_t> opclass_item

%nonassoc    SET
%left        UNION EXCEPT
%left        INTERSECT
%left        OR
%left        AND
%right        NOT
%nonassoc    IS ISNULL NOTNULL
%nonassoc    OP_LESSTHAN OP_EQUAL LESS_EQUALS GREATER_EQUALS NOT_EQUALS
%nonassoc    BETWEEN IN LIKE ILIKE SIMILAR NOT_LA
%nonassoc    ESCAPE
%nonassoc    UNBOUNDED
%nonassoc    IDENT PARTITION RANGE ROWS GROUPS PRECEDING FOLLOWING CUBE ROLLUP
%left        Op OPERATOR
%left        OP_ADD OP_SUB
%left        OP_MUL OP_DIVIDE OP_MOD
%left        OP_XOR
%left        AT
%left        COLLATE
%right        UMINUS
%left        OP_LBRACKET OP_RBRACKET
%left        '(' ')'
%left        TYPECAST
%left        OP_DOT
%left        JOIN CROSS LEFT FULL RIGHT INNER NATURAL


%%
sql_stmt:
    error sql_stmt { $$ = $2; } |
parse_toplevel {
    $$ = result;
    $$->case_idx_ = CASE0;
    $$->parse_toplevel_ = $1;
    $$ = NULL;
} 
 ;

parse_toplevel:
    error parse_toplevel { $$ = $2; } |
stmtmulti {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE0;
    $$->stmtmulti_ = $1;
} 
 | MODE_TYPE_NAME typename {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE1;
    $$->typename_ = $2;
} 
 | MODE_PLPGSQL_EXPR plpgsql_expr {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE2;
    $$->plpgsql_expr_ = $2;
} 
 | MODE_PLPGSQL_ASSIGN1 plassignstmt {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE3;
    $$->plassignstmt_ = $2;
} 
 | MODE_PLPGSQL_ASSIGN2 plassignstmt {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE4;
    $$->plassignstmt_ = $2;
} 
 | MODE_PLPGSQL_ASSIGN3 plassignstmt {
    $$ = new ParseToplevel();
    $$->case_idx_ = CASE5;
    $$->plassignstmt_ = $2;
} 
 ;

stmtmulti:
    error stmtmulti { $$ = $2; } |
stmtmulti OP_SEMI toplevel_stmt {
    $$ = new Stmtmulti();
    $$->case_idx_ = CASE0;
    $$->stmtmulti_ = $1;
    $$->toplevel_stmt_ = $3;
} 
 | toplevel_stmt {
    $$ = new Stmtmulti();
    $$->case_idx_ = CASE1;
    $$->toplevel_stmt_ = $1;
} 
 ;

toplevel_stmt:
    error toplevel_stmt { $$ = $2; } |
stmt {
    $$ = new ToplevelStmt();
    $$->case_idx_ = CASE0;
    $$->stmt_ = $1;
} 
 | transactionstmtlegacy {
    $$ = new ToplevelStmt();
    $$->case_idx_ = CASE1;
    $$->transactionstmtlegacy_ = $1;
} 
 ;

stmt:
    error stmt { $$ = $2; } |
altereventtrigstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE0;
    $$->altereventtrigstmt_ = $1;
} 
 | altercollationstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE1;
    $$->altercollationstmt_ = $1;
} 
 | alterdatabasestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE2;
    $$->alterdatabasestmt_ = $1;
} 
 | alterdatabasesetstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE3;
    $$->alterdatabasesetstmt_ = $1;
} 
/*  | alterdefaultprivilegesstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE4; */
/*     $$->alterdefaultprivilegesstmt_ = $1; */
/* }  */
 | alterdomainstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE5;
    $$->alterdomainstmt_ = $1;
} 
 | alterenumstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE6;
    $$->alterenumstmt_ = $1;
} 
 | alterextensionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE7;
    $$->alterextensionstmt_ = $1;
} 
 | alterextensioncontentsstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE8;
    $$->alterextensioncontentsstmt_ = $1;
} 
 | alterfdwstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE9;
    $$->alterfdwstmt_ = $1;
} 
 | alterforeignserverstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE10;
    $$->alterforeignserverstmt_ = $1;
} 
 | alterfunctionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE11;
    $$->alterfunctionstmt_ = $1;
} 
 | altergroupstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE12;
    $$->altergroupstmt_ = $1;
} 
 | alterobjectdependsstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE13;
    $$->alterobjectdependsstmt_ = $1;
} 
 | alterobjectschemastmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE14;
    $$->alterobjectschemastmt_ = $1;
} 
 | alterownerstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE15;
    $$->alterownerstmt_ = $1;
} 
 | alteroperatorstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE16;
    $$->alteroperatorstmt_ = $1;
} 
 | altertypestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE17;
    $$->altertypestmt_ = $1;
} 
 | alterpolicystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE18;
    $$->alterpolicystmt_ = $1;
} 
 | alterseqstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE19;
    $$->alterseqstmt_ = $1;
} 
 | altersystemstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE20;
    $$->altersystemstmt_ = $1;
} 
 | altertablestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE21;
    $$->altertablestmt_ = $1;
} 
 | altertblspcstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE22;
    $$->altertblspcstmt_ = $1;
} 
 | altercompositetypestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE23;
    $$->altercompositetypestmt_ = $1;
} 
 | alterpublicationstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE24;
    $$->alterpublicationstmt_ = $1;
} 
/*  | alterrolesetstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE25; */
/*     $$->alterrolesetstmt_ = $1; */
/* }  */
/*  | alterrolestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE26; */
/*     $$->alterrolestmt_ = $1; */
/* }  */
 | altersubscriptionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE27;
    $$->altersubscriptionstmt_ = $1;
} 
 | alterstatsstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE28;
    $$->alterstatsstmt_ = $1;
} 
 | altertsconfigurationstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE29;
    $$->altertsconfigurationstmt_ = $1;
} 
 | altertsdictionarystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE30;
    $$->altertsdictionarystmt_ = $1;
} 
 | alterusermappingstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE31;
    $$->alterusermappingstmt_ = $1;
} 
/*  | analyzestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE32; */
/*     $$->analyzestmt_ = $1; */
/* }  */
 | callstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE33;
    $$->callstmt_ = $1;
} 
 | checkpointstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE34;
    $$->checkpointstmt_ = $1;
} 
 | closeportalstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE35;
    $$->closeportalstmt_ = $1;
} 
 | clusterstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE36;
    $$->clusterstmt_ = $1;
} 
 | commentstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE37;
    $$->commentstmt_ = $1;
} 
 | constraintssetstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE38;
    $$->constraintssetstmt_ = $1;
} 
 | copystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE39;
    $$->copystmt_ = $1;
} 
 | createamstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE40;
    $$->createamstmt_ = $1;
} 
 | createasstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE41;
    $$->createasstmt_ = $1;
} 
 | createassertionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE42;
    $$->createassertionstmt_ = $1;
} 
 | createcaststmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE43;
    $$->createcaststmt_ = $1;
} 
 | createconversionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE44;
    $$->createconversionstmt_ = $1;
} 
 | createdomainstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE45;
    $$->createdomainstmt_ = $1;
} 
 | createextensionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE46;
    $$->createextensionstmt_ = $1;
} 
 | createfdwstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE47;
    $$->createfdwstmt_ = $1;
} 
 | createforeignserverstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE48;
    $$->createforeignserverstmt_ = $1;
} 
 | createforeigntablestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE49;
    $$->createforeigntablestmt_ = $1;
} 
 | createfunctionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE50;
    $$->createfunctionstmt_ = $1;
} 
 | creategroupstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE51;
    $$->creategroupstmt_ = $1;
} 
 | creatematviewstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE52;
    $$->creatematviewstmt_ = $1;
} 
 | createopclassstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE53;
    $$->createopclassstmt_ = $1;
} 
 | createopfamilystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE54;
    $$->createopfamilystmt_ = $1;
} 
 | createpublicationstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE55;
    $$->createpublicationstmt_ = $1;
} 
 | alteropfamilystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE56;
    $$->alteropfamilystmt_ = $1;
} 
 | createpolicystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE57;
    $$->createpolicystmt_ = $1;
} 
 | createplangstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE58;
    $$->createplangstmt_ = $1;
} 
 | createschemastmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE59;
    $$->createschemastmt_ = $1;
} 
 | createseqstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE60;
    $$->createseqstmt_ = $1;
} 
 | createstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE61;
    $$->createstmt_ = $1;
} 
 | createsubscriptionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE62;
    $$->createsubscriptionstmt_ = $1;
} 
 | createstatsstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE63;
    $$->createstatsstmt_ = $1;
} 
 | createtablespacestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE64;
    $$->createtablespacestmt_ = $1;
} 
 | createtransformstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE65;
    $$->createtransformstmt_ = $1;
} 
 | createtrigstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE66;
    $$->createtrigstmt_ = $1;
} 
 | createeventtrigstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE67;
    $$->createeventtrigstmt_ = $1;
} 
/*  | createrolestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE68; */
/*     $$->createrolestmt_ = $1; */
/* }  */
 | createuserstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE69;
    $$->createuserstmt_ = $1;
} 
 | createusermappingstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE70;
    $$->createusermappingstmt_ = $1;
} 
 | createdbstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE71;
    $$->createdbstmt_ = $1;
} 
 | deallocatestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE72;
    $$->deallocatestmt_ = $1;
} 
 | declarecursorstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE73;
    $$->declarecursorstmt_ = $1;
} 
 | definestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE74;
    $$->definestmt_ = $1;
} 
 | deletestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE75;
    $$->deletestmt_ = $1;
} 
 | discardstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE76;
    $$->discardstmt_ = $1;
} 
 | dostmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE77;
    $$->dostmt_ = $1;
} 
 | dropcaststmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE78;
    $$->dropcaststmt_ = $1;
} 
 | dropopclassstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE79;
    $$->dropopclassstmt_ = $1;
} 
 | dropopfamilystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE80;
    $$->dropopfamilystmt_ = $1;
} 
 | dropownedstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE81;
    $$->dropownedstmt_ = $1;
} 
 | dropstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE82;
    $$->dropstmt_ = $1;
} 
 | dropsubscriptionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE83;
    $$->dropsubscriptionstmt_ = $1;
} 
 | droptablespacestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE84;
    $$->droptablespacestmt_ = $1;
} 
 | droptransformstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE85;
    $$->droptransformstmt_ = $1;
} 
/*  | droprolestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE86; */
/*     $$->droprolestmt_ = $1; */
/* }  */
 | dropusermappingstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE87;
    $$->dropusermappingstmt_ = $1;
} 
 | dropdbstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE88;
    $$->dropdbstmt_ = $1;
} 
 | executestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE89;
    $$->executestmt_ = $1;
} 
 | explainstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE90;
    $$->explainstmt_ = $1;
} 
 | fetchstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE91;
    $$->fetchstmt_ = $1;
} 
/*  | grantstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE92; */
/*     $$->grantstmt_ = $1; */
/* }  */
/*  | grantrolestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE93; */
/*     $$->grantrolestmt_ = $1; */
/* }  */
 | importforeignschemastmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE94;
    $$->importforeignschemastmt_ = $1;
} 
/*  | indexstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE95; */
/*     $$->indexstmt_ = $1; */
/* }  */
 | insertstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE96;
    $$->insertstmt_ = $1;
} 
 | listenstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE97;
    $$->listenstmt_ = $1;
} 
 | refreshmatviewstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE98;
    $$->refreshmatviewstmt_ = $1;
} 
 | loadstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE99;
    $$->loadstmt_ = $1;
} 
 | lockstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE100;
    $$->lockstmt_ = $1;
} 
 | notifystmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE101;
    $$->notifystmt_ = $1;
} 
 | preparestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE102;
    $$->preparestmt_ = $1;
} 
 | reassignownedstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE103;
    $$->reassignownedstmt_ = $1;
} 
/*  | reindexstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE104; */
/*     $$->reindexstmt_ = $1; */
/* }  */
 | removeaggrstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE105;
    $$->removeaggrstmt_ = $1;
} 
 | removefuncstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE106;
    $$->removefuncstmt_ = $1;
} 
 | removeoperstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE107;
    $$->removeoperstmt_ = $1;
} 
 | renamestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE108;
    $$->renamestmt_ = $1;
} 
/*  | revokestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE109; */
/*     $$->revokestmt_ = $1; */
/* }  */
/*  | revokerolestmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE110; */
/*     $$->revokerolestmt_ = $1; */
/* }  */
 | rulestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE111;
    $$->rulestmt_ = $1;
} 
 | seclabelstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE112;
    $$->seclabelstmt_ = $1;
} 
 | selectstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE113;
    $$->selectstmt_ = $1;
} 
 | transactionstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE114;
    $$->transactionstmt_ = $1;
} 
 | truncatestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE115;
    $$->truncatestmt_ = $1;
} 
 | unlistenstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE116;
    $$->unlistenstmt_ = $1;
} 
 | updatestmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE117;
    $$->updatestmt_ = $1;
} 
/*  | vacuumstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE118; */
/*     $$->vacuumstmt_ = $1; */
/* }  */
 | variableresetstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE119;
    $$->variableresetstmt_ = $1;
} 
/*  | variablesetstmt { */
/*     $$ = new Stmt(); */
/*     $$->case_idx_ = CASE120; */
/*     $$->variablesetstmt_ = $1; */
/* }  */
 | variableshowstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE121;
    $$->variableshowstmt_ = $1;
} 
 | viewstmt {
    $$ = new Stmt();
    $$->case_idx_ = CASE122;
    $$->viewstmt_ = $1;
} 
 |  {
    $$ = new Stmt();
    $$->case_idx_ = CASE123;
} 
 ;

callstmt:
    error callstmt { $$ = $2; } |
CALL func_application {
    $$ = new Callstmt();
    $$->case_idx_ = CASE0;
    $$->func_application_ = $2;
} 
 ;

createrolestmt:
    error createrolestmt { $$ = $2; } |
CREATE ROLE roleid opt_with optrolelist {
    $$ = new Createrolestmt();
    $$->case_idx_ = CASE0;
    $$->roleid_ = $3;
    $$->opt_with_ = $4;
    $$->optrolelist_ = $5;
} 
 ;

opt_with:
    error opt_with { $$ = $2; } |
WITH {
    $$ = new OptWith();
    $$->case_idx_ = CASE0;
} 
 | WITH_LA {
    $$ = new OptWith();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptWith();
    $$->case_idx_ = CASE2;
} 
 ;

optrolelist:
    error optrolelist { $$ = $2; } |
optrolelist createoptroleelem {
    $$ = new Optrolelist();
    $$->case_idx_ = CASE0;
    $$->optrolelist_ = $1;
    $$->createoptroleelem_ = $2;
} 
 |  {
    $$ = new Optrolelist();
    $$->case_idx_ = CASE1;
} 
 ;

alteroptrolelist:
    error alteroptrolelist { $$ = $2; } |
alteroptrolelist alteroptroleelem {
    $$ = new Alteroptrolelist();
    $$->case_idx_ = CASE0;
    $$->alteroptrolelist_ = $1;
    $$->alteroptroleelem_ = $2;
} 
 |  {
    $$ = new Alteroptrolelist();
    $$->case_idx_ = CASE1;
} 
 ;

alteroptroleelem:
    error alteroptroleelem { $$ = $2; } |
PASSWORD sconst {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $2;
} 
 | PASSWORD NULL {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE1;
} 
 | ENCRYPTED PASSWORD sconst {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE2;
    $$->sconst_ = $3;
} 
 | UNENCRYPTED PASSWORD sconst {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE3;
    $$->sconst_ = $3;
} 
 | INHERIT {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE4;
} 
 | CONNECTION LIMIT signediconst {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE5;
    $$->signediconst_ = $3;
} 
 | VALID UNTIL sconst {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE6;
    $$->sconst_ = $3;
} 
 | USER role_list {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE7;
    $$->role_list_ = $2;
} 
 | ident {
    $$ = new Alteroptroleelem();
    $$->case_idx_ = CASE8;
    $$->ident_ = $1;
} 
 ;

createoptroleelem:
    error createoptroleelem { $$ = $2; } |
alteroptroleelem {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE0;
    $$->alteroptroleelem_ = $1;
} 
 | SYSID iconst {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE1;
    $$->iconst_ = $2;
} 
 | ADMIN role_list {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE2;
    $$->role_list_ = $2;
} 
 | ROLE role_list {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE3;
    $$->role_list_ = $2;
} 
 | IN ROLE role_list {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE4;
    $$->role_list_ = $3;
} 
 | IN GROUP role_list {
    $$ = new Createoptroleelem();
    $$->case_idx_ = CASE5;
    $$->role_list_ = $3;
} 
 ;

createuserstmt:
    error createuserstmt { $$ = $2; } |
CREATE USER roleid opt_with optrolelist {
    $$ = new Createuserstmt();
    $$->case_idx_ = CASE0;
    $$->roleid_ = $3;
    $$->opt_with_ = $4;
    $$->optrolelist_ = $5;
} 
 ;

alterrolestmt:
    error alterrolestmt { $$ = $2; } |
ALTER ROLE rolespec opt_with alteroptrolelist {
    $$ = new Alterrolestmt();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $3;
    $$->opt_with_ = $4;
    $$->alteroptrolelist_ = $5;
} 
 | ALTER USER rolespec opt_with alteroptrolelist {
    $$ = new Alterrolestmt();
    $$->case_idx_ = CASE1;
    $$->rolespec_ = $3;
    $$->opt_with_ = $4;
    $$->alteroptrolelist_ = $5;
} 
 ;

opt_in_database:
    error opt_in_database { $$ = $2; } |
 {
    $$ = new OptInDatabase();
    $$->case_idx_ = CASE0;
} 
 | IN DATABASE name {
    $$ = new OptInDatabase();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
} 
 ;

alterrolesetstmt:
    error alterrolesetstmt { $$ = $2; } |
ALTER ROLE rolespec opt_in_database setresetclause {
    $$ = new Alterrolesetstmt();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $3;
    $$->opt_in_database_ = $4;
    $$->setresetclause_ = $5;
} 
 | ALTER ROLE ALL opt_in_database setresetclause {
    $$ = new Alterrolesetstmt();
    $$->case_idx_ = CASE1;
    $$->opt_in_database_ = $4;
    $$->setresetclause_ = $5;
} 
 | ALTER USER rolespec opt_in_database setresetclause {
    $$ = new Alterrolesetstmt();
    $$->case_idx_ = CASE2;
    $$->rolespec_ = $3;
    $$->opt_in_database_ = $4;
    $$->setresetclause_ = $5;
} 
 | ALTER USER ALL opt_in_database setresetclause {
    $$ = new Alterrolesetstmt();
    $$->case_idx_ = CASE3;
    $$->opt_in_database_ = $4;
    $$->setresetclause_ = $5;
} 
 ;

droprolestmt:
    error droprolestmt { $$ = $2; } |
DROP ROLE role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE0;
    $$->role_list_ = $3;
} 
 | DROP ROLE IF EXISTS role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $5;
} 
 | DROP USER role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE2;
    $$->role_list_ = $3;
} 
 | DROP USER IF EXISTS role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE3;
    $$->role_list_ = $5;
} 
 | DROP GROUP role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE4;
    $$->role_list_ = $3;
} 
 | DROP GROUP IF EXISTS role_list {
    $$ = new Droprolestmt();
    $$->case_idx_ = CASE5;
    $$->role_list_ = $5;
} 
 ;

creategroupstmt:
    error creategroupstmt { $$ = $2; } |
CREATE GROUP roleid opt_with optrolelist {
    $$ = new Creategroupstmt();
    $$->case_idx_ = CASE0;
    $$->roleid_ = $3;
    $$->opt_with_ = $4;
    $$->optrolelist_ = $5;
} 
 ;

altergroupstmt:
    error altergroupstmt { $$ = $2; } |
ALTER GROUP rolespec add_drop USER role_list {
    $$ = new Altergroupstmt();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $3;
    $$->add_drop_ = $4;
    $$->role_list_ = $6;
} 
 ;

add_drop:
    error add_drop { $$ = $2; } |
ADD {
    $$ = new AddDrop();
    $$->case_idx_ = CASE0;
} 
 | DROP {
    $$ = new AddDrop();
    $$->case_idx_ = CASE1;
} 
 ;

createschemastmt:
    error createschemastmt { $$ = $2; } |
CREATE SCHEMA optschemaname AUTHORIZATION rolespec optschemaeltlist {
    $$ = new Createschemastmt();
    $$->case_idx_ = CASE0;
    $$->optschemaname_ = $3;
    $$->rolespec_ = $5;
    $$->optschemaeltlist_ = $6;
} 
 | CREATE SCHEMA colid optschemaeltlist {
    $$ = new Createschemastmt();
    $$->case_idx_ = CASE1;
    $$->colid_ = $3;
    $$->optschemaeltlist_ = $4;
} 
 | CREATE SCHEMA IF NOT EXISTS optschemaname AUTHORIZATION rolespec optschemaeltlist {
    $$ = new Createschemastmt();
    $$->case_idx_ = CASE2;
    $$->optschemaname_ = $6;
    $$->rolespec_ = $8;
    $$->optschemaeltlist_ = $9;
} 
 | CREATE SCHEMA IF NOT EXISTS colid optschemaeltlist {
    $$ = new Createschemastmt();
    $$->case_idx_ = CASE3;
    $$->colid_ = $6;
    $$->optschemaeltlist_ = $7;
} 
 ;

optschemaname:
    error optschemaname { $$ = $2; } |
colid {
    $$ = new Optschemaname();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 |  {
    $$ = new Optschemaname();
    $$->case_idx_ = CASE1;
} 
 ;

optschemaeltlist:
    error optschemaeltlist { $$ = $2; } |
optschemaeltlist schema_stmt {
    $$ = new Optschemaeltlist();
    $$->case_idx_ = CASE0;
    $$->optschemaeltlist_ = $1;
    $$->schema_stmt_ = $2;
} 
 |  {
    $$ = new Optschemaeltlist();
    $$->case_idx_ = CASE1;
} 
 ;

schema_stmt:
    error schema_stmt { $$ = $2; } |
createstmt {
    $$ = new SchemaStmt();
    $$->case_idx_ = CASE0;
    $$->createstmt_ = $1;
} 
/*  | indexstmt { */
/*     $$ = new SchemaStmt(); */
/*     $$->case_idx_ = CASE1; */
/*     $$->indexstmt_ = $1; */
/* }  */
 | createseqstmt {
    $$ = new SchemaStmt();
    $$->case_idx_ = CASE2;
    $$->createseqstmt_ = $1;
} 
 | createtrigstmt {
    $$ = new SchemaStmt();
    $$->case_idx_ = CASE3;
    $$->createtrigstmt_ = $1;
} 
/*  | grantstmt { */
/*     $$ = new SchemaStmt(); */
/*     $$->case_idx_ = CASE4; */
/*     $$->grantstmt_ = $1; */
/* }  */
 | viewstmt {
    $$ = new SchemaStmt();
    $$->case_idx_ = CASE5;
    $$->viewstmt_ = $1;
} 
 ;

variablesetstmt:
    error variablesetstmt { $$ = $2; } |
SET set_rest {
    $$ = new Variablesetstmt();
    $$->case_idx_ = CASE0;
    $$->set_rest_ = $2;
} 
 | SET LOCAL set_rest {
    $$ = new Variablesetstmt();
    $$->case_idx_ = CASE1;
    $$->set_rest_ = $3;
} 
 | SET SESSION set_rest {
    $$ = new Variablesetstmt();
    $$->case_idx_ = CASE2;
    $$->set_rest_ = $3;
} 
 ;

set_rest:
    error set_rest { $$ = $2; } |
TRANSACTION transaction_mode_list {
    $$ = new SetRest();
    $$->case_idx_ = CASE0;
    $$->transaction_mode_list_ = $2;
} 
 | SESSION CHARACTERISTICS AS TRANSACTION transaction_mode_list {
    $$ = new SetRest();
    $$->case_idx_ = CASE1;
    $$->transaction_mode_list_ = $5;
} 
 | set_rest_more {
    $$ = new SetRest();
    $$->case_idx_ = CASE2;
    $$->set_rest_more_ = $1;
} 
 ;

generic_set:
    error generic_set { $$ = $2; } |
var_name TO var_list {
    $$ = new GenericSet();
    $$->case_idx_ = CASE0;
    $$->var_name_ = $1;
    $$->var_list_ = $3;
} 
 | var_name OP_EQUAL var_list {
    $$ = new GenericSet();
    $$->case_idx_ = CASE1;
    $$->var_name_ = $1;
    $$->var_list_ = $3;
} 
 | var_name TO DEFAULT {
    $$ = new GenericSet();
    $$->case_idx_ = CASE2;
    $$->var_name_ = $1;
} 
 | var_name OP_EQUAL DEFAULT {
    $$ = new GenericSet();
    $$->case_idx_ = CASE3;
    $$->var_name_ = $1;
} 
 ;

set_rest_more:
    error set_rest_more { $$ = $2; } |
generic_set {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE0;
    $$->generic_set_ = $1;
} 
 | var_name FROM CURRENT {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE1;
    $$->var_name_ = $1;
} 
 | TIME ZONE zone_value {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE2;
    $$->zone_value_ = $3;
} 
 | CATALOG sconst {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE3;
    $$->sconst_ = $2;
} 
 | SCHEMA sconst {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE4;
    $$->sconst_ = $2;
} 
 | NAMES opt_encoding {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE5;
    $$->opt_encoding_ = $2;
} 
/*  | ROLE nonreservedword_or_sconst { */
/*     $$ = new SetRestMore(); */
/*     $$->case_idx_ = CASE6; */
/*     $$->nonreservedword_or_sconst_ = $2; */
/* }  */
 | SESSION AUTHORIZATION nonreservedword_or_sconst {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE7;
    $$->nonreservedword_or_sconst_ = $3;
} 
 | SESSION AUTHORIZATION DEFAULT {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE8;
} 
 | XML OPTION document_or_content {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE9;
    $$->document_or_content_ = $3;
} 
 | TRANSACTION SNAPSHOT sconst {
    $$ = new SetRestMore();
    $$->case_idx_ = CASE10;
    $$->sconst_ = $3;
} 
 ;

var_name:
    error var_name { $$ = $2; } |
colid {
    $$ = new VarName();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 | var_name OP_DOT colid {
    $$ = new VarName();
    $$->case_idx_ = CASE1;
    $$->var_name_ = $1;
    $$->colid_ = $3;
} 
 ;

var_list:
    error var_list { $$ = $2; } |
var_value {
    $$ = new VarList();
    $$->case_idx_ = CASE0;
    $$->var_value_ = $1;
} 
 | var_list OP_COMMA var_value {
    $$ = new VarList();
    $$->case_idx_ = CASE1;
    $$->var_list_ = $1;
    $$->var_value_ = $3;
} 
 ;

var_value:
    error var_value { $$ = $2; } |
opt_boolean_or_string {
    $$ = new VarValue();
    $$->case_idx_ = CASE0;
    $$->opt_boolean_or_string_ = $1;
} 
 | numericonly {
    $$ = new VarValue();
    $$->case_idx_ = CASE1;
    $$->numericonly_ = $1;
} 
 ;

iso_level:
    error iso_level { $$ = $2; } |
READ UNCOMMITTED {
    $$ = new IsoLevel();
    $$->case_idx_ = CASE0;
} 
 | READ COMMITTED {
    $$ = new IsoLevel();
    $$->case_idx_ = CASE1;
} 
 | REPEATABLE READ {
    $$ = new IsoLevel();
    $$->case_idx_ = CASE2;
} 
 | SERIALIZABLE {
    $$ = new IsoLevel();
    $$->case_idx_ = CASE3;
} 
 ;

opt_boolean_or_string:
    error opt_boolean_or_string { $$ = $2; } |
TRUE {
    $$ = new OptBooleanOrString();
    $$->case_idx_ = CASE0;
} 
 | FALSE {
    $$ = new OptBooleanOrString();
    $$->case_idx_ = CASE1;
} 
 | ON {
    $$ = new OptBooleanOrString();
    $$->case_idx_ = CASE2;
} 
 | nonreservedword_or_sconst {
    $$ = new OptBooleanOrString();
    $$->case_idx_ = CASE3;
    $$->nonreservedword_or_sconst_ = $1;
} 
 ;

zone_value:
    error zone_value { $$ = $2; } |
sconst {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | ident {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE1;
    $$->ident_ = $1;
} 
 | constinterval sconst opt_interval {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE2;
    $$->constinterval_ = $1;
    $$->sconst_ = $2;
    $$->opt_interval_ = $3;
} 
 | constinterval OP_LP iconst OP_RP sconst {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE3;
    $$->constinterval_ = $1;
    $$->iconst_ = $3;
    $$->sconst_ = $5;
} 
 | numericonly {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE4;
    $$->numericonly_ = $1;
} 
 | DEFAULT {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE5;
} 
 | LOCAL {
    $$ = new ZoneValue();
    $$->case_idx_ = CASE6;
} 
 ;

opt_encoding:
    error opt_encoding { $$ = $2; } |
sconst {
    $$ = new OptEncoding();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | DEFAULT {
    $$ = new OptEncoding();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptEncoding();
    $$->case_idx_ = CASE2;
} 
 ;

nonreservedword_or_sconst:
    error nonreservedword_or_sconst { $$ = $2; } |
nonreservedword {
    $$ = new NonreservedwordOrSconst();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_ = $1;
} 
 | sconst {
    $$ = new NonreservedwordOrSconst();
    $$->case_idx_ = CASE1;
    $$->sconst_ = $1;
} 
 ;

variableresetstmt:
    error variableresetstmt { $$ = $2; } |
RESET reset_rest {
    $$ = new Variableresetstmt();
    $$->case_idx_ = CASE0;
    $$->reset_rest_ = $2;
} 
 ;

reset_rest:
    error reset_rest { $$ = $2; } |
generic_reset {
    $$ = new ResetRest();
    $$->case_idx_ = CASE0;
    $$->generic_reset_ = $1;
} 
 | TIME ZONE {
    $$ = new ResetRest();
    $$->case_idx_ = CASE1;
} 
 | TRANSACTION ISOLATION LEVEL {
    $$ = new ResetRest();
    $$->case_idx_ = CASE2;
} 
 | SESSION AUTHORIZATION {
    $$ = new ResetRest();
    $$->case_idx_ = CASE3;
} 
 ;

generic_reset:
    error generic_reset { $$ = $2; } |
var_name {
    $$ = new GenericReset();
    $$->case_idx_ = CASE0;
    $$->var_name_ = $1;
} 
 | ALL {
    $$ = new GenericReset();
    $$->case_idx_ = CASE1;
} 
 ;

setresetclause:
    error setresetclause { $$ = $2; } |
SET set_rest {
    $$ = new Setresetclause();
    $$->case_idx_ = CASE0;
    $$->set_rest_ = $2;
} 
 | variableresetstmt {
    $$ = new Setresetclause();
    $$->case_idx_ = CASE1;
    $$->variableresetstmt_ = $1;
} 
 ;

functionsetresetclause:
    error functionsetresetclause { $$ = $2; } |
SET set_rest_more {
    $$ = new Functionsetresetclause();
    $$->case_idx_ = CASE0;
    $$->set_rest_more_ = $2;
} 
 | variableresetstmt {
    $$ = new Functionsetresetclause();
    $$->case_idx_ = CASE1;
    $$->variableresetstmt_ = $1;
} 
 ;

variableshowstmt:
    error variableshowstmt { $$ = $2; } |
SHOW var_name {
    $$ = new Variableshowstmt();
    $$->case_idx_ = CASE0;
    $$->var_name_ = $2;
} 
 | SHOW TIME ZONE {
    $$ = new Variableshowstmt();
    $$->case_idx_ = CASE1;
} 
 | SHOW TRANSACTION ISOLATION LEVEL {
    $$ = new Variableshowstmt();
    $$->case_idx_ = CASE2;
} 
 | SHOW SESSION AUTHORIZATION {
    $$ = new Variableshowstmt();
    $$->case_idx_ = CASE3;
} 
 | SHOW ALL {
    $$ = new Variableshowstmt();
    $$->case_idx_ = CASE4;
} 
 ;

constraintssetstmt:
    error constraintssetstmt { $$ = $2; } |
SET CONSTRAINTS constraints_set_list constraints_set_mode {
    $$ = new Constraintssetstmt();
    $$->case_idx_ = CASE0;
    $$->constraints_set_list_ = $3;
    $$->constraints_set_mode_ = $4;
} 
 ;

constraints_set_list:
    error constraints_set_list { $$ = $2; } |
ALL {
    $$ = new ConstraintsSetList();
    $$->case_idx_ = CASE0;
} 
 | qualified_name_list {
    $$ = new ConstraintsSetList();
    $$->case_idx_ = CASE1;
    $$->qualified_name_list_ = $1;
} 
 ;

constraints_set_mode:
    error constraints_set_mode { $$ = $2; } |
DEFERRED {
    $$ = new ConstraintsSetMode();
    $$->case_idx_ = CASE0;
} 
 | IMMEDIATE {
    $$ = new ConstraintsSetMode();
    $$->case_idx_ = CASE1;
} 
 ;

checkpointstmt:
    error checkpointstmt { $$ = $2; } |
CHECKPOINT {
    $$ = new Checkpointstmt();
    $$->case_idx_ = CASE0;
} 
 ;

discardstmt:
    error discardstmt { $$ = $2; } |
DISCARD ALL {
    $$ = new Discardstmt();
    $$->case_idx_ = CASE0;
} 
 | DISCARD TEMP {
    $$ = new Discardstmt();
    $$->case_idx_ = CASE1;
} 
 | DISCARD TEMPORARY {
    $$ = new Discardstmt();
    $$->case_idx_ = CASE2;
} 
 | DISCARD PLANS {
    $$ = new Discardstmt();
    $$->case_idx_ = CASE3;
} 
 | DISCARD SEQUENCES {
    $$ = new Discardstmt();
    $$->case_idx_ = CASE4;
} 
 ;

altertablestmt:
    error altertablestmt { $$ = $2; } |
ALTER TABLE relation_expr alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE0;
    $$->relation_expr_ = $3;
    $$->alter_table_cmds_ = $4;
} 
 | ALTER TABLE IF EXISTS relation_expr alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE1;
    $$->relation_expr_ = $5;
    $$->alter_table_cmds_ = $6;
} 
 | ALTER TABLE relation_expr partition_cmd {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE2;
    $$->relation_expr_ = $3;
    $$->partition_cmd_ = $4;
} 
 | ALTER TABLE IF EXISTS relation_expr partition_cmd {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE3;
    $$->relation_expr_ = $5;
    $$->partition_cmd_ = $6;
} 
 | ALTER TABLE ALL IN TABLESPACE name SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE4;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
    $$->opt_nowait_ = $10;
} 
 | ALTER TABLE ALL IN TABLESPACE name OWNED BY role_list SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE5;
    $$->name_1_ = $6;
    $$->role_list_ = $9;
    $$->name_2_ = $12;
    $$->opt_nowait_ = $13;
} 
 | ALTER INDEX qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE6;
    $$->qualified_name_ = $3;
    $$->alter_table_cmds_ = $4;
} 
 | ALTER INDEX IF EXISTS qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE7;
    $$->qualified_name_ = $5;
    $$->alter_table_cmds_ = $6;
} 
 | ALTER INDEX qualified_name index_partition_cmd {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE8;
    $$->qualified_name_ = $3;
    $$->index_partition_cmd_ = $4;
} 
 | ALTER INDEX ALL IN TABLESPACE name SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE9;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
    $$->opt_nowait_ = $10;
} 
 | ALTER INDEX ALL IN TABLESPACE name OWNED BY role_list SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE10;
    $$->name_1_ = $6;
    $$->role_list_ = $9;
    $$->name_2_ = $12;
    $$->opt_nowait_ = $13;
} 
 | ALTER SEQUENCE qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE11;
    $$->qualified_name_ = $3;
    $$->alter_table_cmds_ = $4;
} 
 | ALTER SEQUENCE IF EXISTS qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE12;
    $$->qualified_name_ = $5;
    $$->alter_table_cmds_ = $6;
} 
 | ALTER VIEW qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE13;
    $$->qualified_name_ = $3;
    $$->alter_table_cmds_ = $4;
} 
 | ALTER VIEW IF EXISTS qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE14;
    $$->qualified_name_ = $5;
    $$->alter_table_cmds_ = $6;
} 
 | ALTER MATERIALIZED VIEW qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE15;
    $$->qualified_name_ = $4;
    $$->alter_table_cmds_ = $5;
} 
 | ALTER MATERIALIZED VIEW IF EXISTS qualified_name alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE16;
    $$->qualified_name_ = $6;
    $$->alter_table_cmds_ = $7;
} 
 | ALTER MATERIALIZED VIEW ALL IN TABLESPACE name SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE17;
    $$->name_1_ = $7;
    $$->name_2_ = $10;
    $$->opt_nowait_ = $11;
} 
 | ALTER MATERIALIZED VIEW ALL IN TABLESPACE name OWNED BY role_list SET TABLESPACE name opt_nowait {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE18;
    $$->name_1_ = $7;
    $$->role_list_ = $10;
    $$->name_2_ = $13;
    $$->opt_nowait_ = $14;
} 
 | ALTER FOREIGN TABLE relation_expr alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE19;
    $$->relation_expr_ = $4;
    $$->alter_table_cmds_ = $5;
} 
 | ALTER FOREIGN TABLE IF EXISTS relation_expr alter_table_cmds {
    $$ = new Altertablestmt();
    $$->case_idx_ = CASE20;
    $$->relation_expr_ = $6;
    $$->alter_table_cmds_ = $7;
} 
 ;

alter_table_cmds:
    error alter_table_cmds { $$ = $2; } |
alter_table_cmd {
    $$ = new AlterTableCmds();
    $$->case_idx_ = CASE0;
    $$->alter_table_cmd_ = $1;
} 
 | alter_table_cmds OP_COMMA alter_table_cmd {
    $$ = new AlterTableCmds();
    $$->case_idx_ = CASE1;
    $$->alter_table_cmds_ = $1;
    $$->alter_table_cmd_ = $3;
} 
 ;

partition_cmd:
    error partition_cmd { $$ = $2; } |
ATTACH PARTITION qualified_name partitionboundspec {
    $$ = new PartitionCmd();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $3;
    $$->partitionboundspec_ = $4;
} 
 | DETACH PARTITION qualified_name opt_concurrently {
    $$ = new PartitionCmd();
    $$->case_idx_ = CASE1;
    $$->qualified_name_ = $3;
    $$->opt_concurrently_ = $4;
} 
 | DETACH PARTITION qualified_name FINALIZE {
    $$ = new PartitionCmd();
    $$->case_idx_ = CASE2;
    $$->qualified_name_ = $3;
} 
 ;

index_partition_cmd:
    error index_partition_cmd { $$ = $2; } |
ATTACH PARTITION qualified_name {
    $$ = new IndexPartitionCmd();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $3;
} 
 ;

alter_table_cmd:
    error alter_table_cmd { $$ = $2; } |
ADD columndef {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE0;
    $$->columndef_ = $2;
} 
 | ADD IF NOT EXISTS columndef {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE1;
    $$->columndef_ = $5;
} 
 | ADD COLUMN columndef {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE2;
    $$->columndef_ = $3;
} 
 | ADD COLUMN IF NOT EXISTS columndef {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE3;
    $$->columndef_ = $6;
} 
 | ALTER opt_column colid alter_column_default {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE4;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->alter_column_default_ = $4;
} 
 | ALTER opt_column colid DROP NOT NULL {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE5;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid SET NOT NULL {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE6;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid DROP EXPRESSION {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE7;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid DROP EXPRESSION IF EXISTS {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE8;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid SET STATISTICS signediconst {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE9;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->signediconst_ = $6;
} 
 | ALTER opt_column iconst SET STATISTICS signediconst {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE10;
    $$->opt_column_ = $2;
    $$->iconst_ = $3;
    $$->signediconst_ = $6;
} 
 | ALTER opt_column colid SET reloptions {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE11;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->reloptions_ = $5;
} 
 | ALTER opt_column colid RESET reloptions {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE12;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->reloptions_ = $5;
} 
 | ALTER opt_column colid SET STORAGE colid {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE13;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->colid_2_ = $6;
} 
 | ALTER opt_column colid ADD GENERATED generated_when AS IDENTITY optparenthesizedseqoptlist {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE14;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->generated_when_ = $6;
    $$->optparenthesizedseqoptlist_ = $9;
} 
 | ALTER opt_column colid alter_identity_column_option_list {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE15;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->alter_identity_column_option_list_ = $4;
} 
 | ALTER opt_column colid DROP IDENTITY {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE16;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid DROP IDENTITY IF EXISTS {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE17;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
} 
 | ALTER opt_column colid SET optcolumncompression {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE18;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->optcolumncompression_ = $5;
} 
 | DROP opt_column IF EXISTS colid opt_drop_behavior {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE19;
    $$->opt_column_ = $2;
    $$->colid_1_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP opt_column colid opt_drop_behavior {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE20;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | ALTER opt_column colid opt_set_data TYPE typename opt_collate_clause alter_using {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE21;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->opt_set_data_ = $4;
    $$->typename_ = $6;
    $$->opt_collate_clause_ = $7;
    $$->alter_using_ = $8;
} 
 | ALTER opt_column colid alter_generic_options {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE22;
    $$->opt_column_ = $2;
    $$->colid_1_ = $3;
    $$->alter_generic_options_ = $4;
} 
 | ADD tableconstraint {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE23;
    $$->tableconstraint_ = $2;
} 
 | ALTER CONSTRAINT name constraintattributespec {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE24;
    $$->name_ = $3;
    $$->constraintattributespec_ = $4;
} 
 | VALIDATE CONSTRAINT name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE25;
    $$->name_ = $3;
} 
 | DROP CONSTRAINT IF EXISTS name opt_drop_behavior {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE26;
    $$->name_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP CONSTRAINT name opt_drop_behavior {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE27;
    $$->name_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | SET WITHOUT OIDS {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE28;
} 
 | CLUSTER ON name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE29;
    $$->name_ = $3;
} 
 | SET WITHOUT CLUSTER {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE30;
} 
 | SET LOGGED {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE31;
} 
 | SET UNLOGGED {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE32;
} 
 | ENABLE TRIGGER name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE33;
    $$->name_ = $3;
} 
 | ENABLE ALWAYS TRIGGER name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE34;
    $$->name_ = $4;
} 
 | ENABLE REPLICA TRIGGER name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE35;
    $$->name_ = $4;
} 
 | ENABLE TRIGGER ALL {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE36;
} 
 | ENABLE TRIGGER USER {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE37;
} 
 | DISABLE TRIGGER name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE38;
    $$->name_ = $3;
} 
 | DISABLE TRIGGER ALL {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE39;
} 
 | DISABLE TRIGGER USER {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE40;
} 
 | ENABLE RULE name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE41;
    $$->name_ = $3;
} 
 | ENABLE ALWAYS RULE name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE42;
    $$->name_ = $4;
} 
 | ENABLE REPLICA RULE name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE43;
    $$->name_ = $4;
} 
 | DISABLE RULE name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE44;
    $$->name_ = $3;
} 
 | INHERIT qualified_name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE45;
    $$->qualified_name_ = $2;
} 
 | NO INHERIT qualified_name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE46;
    $$->qualified_name_ = $3;
} 
 | OF any_name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE47;
    $$->any_name_ = $2;
} 
 | NOT OF {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE48;
} 
 | OWNER TO rolespec {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE49;
    $$->rolespec_ = $3;
} 
 | SET TABLESPACE name {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE50;
    $$->name_ = $3;
} 
 | SET reloptions {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE51;
    $$->reloptions_ = $2;
} 
 | RESET reloptions {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE52;
    $$->reloptions_ = $2;
} 
 | REPLICA IDENTITY replica_identity {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE53;
    $$->replica_identity_ = $3;
} 
 | ENABLE ROW LEVEL SECURITY {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE54;
} 
 | DISABLE ROW LEVEL SECURITY {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE55;
} 
 | FORCE ROW LEVEL SECURITY {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE56;
} 
 | NO FORCE ROW LEVEL SECURITY {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE57;
} 
 | alter_generic_options {
    $$ = new AlterTableCmd();
    $$->case_idx_ = CASE58;
    $$->alter_generic_options_ = $1;
} 
 ;

alter_column_default:
    error alter_column_default { $$ = $2; } |
SET DEFAULT a_expr {
    $$ = new AlterColumnDefault();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
} 
 | DROP DEFAULT {
    $$ = new AlterColumnDefault();
    $$->case_idx_ = CASE1;
} 
 ;

opt_drop_behavior:
    error opt_drop_behavior { $$ = $2; } |
CASCADE {
    $$ = new OptDropBehavior();
    $$->case_idx_ = CASE0;
} 
 | RESTRICT {
    $$ = new OptDropBehavior();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptDropBehavior();
    $$->case_idx_ = CASE2;
} 
 ;

opt_collate_clause:
    error opt_collate_clause { $$ = $2; } |
COLLATE any_name {
    $$ = new OptCollateClause();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $2;
} 
 |  {
    $$ = new OptCollateClause();
    $$->case_idx_ = CASE1;
} 
 ;

alter_using:
    error alter_using { $$ = $2; } |
USING a_expr {
    $$ = new AlterUsing();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 |  {
    $$ = new AlterUsing();
    $$->case_idx_ = CASE1;
} 
 ;

replica_identity:
    error replica_identity { $$ = $2; } |
NOTHING {
    $$ = new ReplicaIdentity();
    $$->case_idx_ = CASE0;
} 
 | FULL {
    $$ = new ReplicaIdentity();
    $$->case_idx_ = CASE1;
} 
 | DEFAULT {
    $$ = new ReplicaIdentity();
    $$->case_idx_ = CASE2;
} 
 | USING INDEX name {
    $$ = new ReplicaIdentity();
    $$->case_idx_ = CASE3;
    $$->name_ = $3;
} 
 ;

reloptions:
    error reloptions { $$ = $2; } |
OP_LP reloption_list OP_RP {
    $$ = new Reloptions();
    $$->case_idx_ = CASE0;
    $$->reloption_list_ = $2;
} 
 ;

opt_reloptions:
    error opt_reloptions { $$ = $2; } |
WITH reloptions {
    $$ = new OptReloptions();
    $$->case_idx_ = CASE0;
    $$->reloptions_ = $2;
} 
 |  {
    $$ = new OptReloptions();
    $$->case_idx_ = CASE1;
} 
 ;

reloption_list:
    error reloption_list { $$ = $2; } |
reloption_elem {
    $$ = new ReloptionList();
    $$->case_idx_ = CASE0;
    $$->reloption_elem_ = $1;
} 
 | reloption_list OP_COMMA reloption_elem {
    $$ = new ReloptionList();
    $$->case_idx_ = CASE1;
    $$->reloption_list_ = $1;
    $$->reloption_elem_ = $3;
} 
 ;

reloption_elem:
    error reloption_elem { $$ = $2; } |
collabel OP_EQUAL def_arg {
    $$ = new ReloptionElem();
    $$->case_idx_ = CASE0;
    $$->collabel_1_ = $1;
    $$->def_arg_ = $3;
} 
 | collabel {
    $$ = new ReloptionElem();
    $$->case_idx_ = CASE1;
    $$->collabel_1_ = $1;
} 
 | collabel OP_DOT collabel OP_EQUAL def_arg {
    $$ = new ReloptionElem();
    $$->case_idx_ = CASE2;
    $$->collabel_1_ = $1;
    $$->collabel_2_ = $3;
    $$->def_arg_ = $5;
} 
 | collabel OP_DOT collabel {
    $$ = new ReloptionElem();
    $$->case_idx_ = CASE3;
    $$->collabel_1_ = $1;
    $$->collabel_2_ = $3;
} 
 ;

alter_identity_column_option_list:
    error alter_identity_column_option_list { $$ = $2; } |
alter_identity_column_option {
    $$ = new AlterIdentityColumnOptionList();
    $$->case_idx_ = CASE0;
    $$->alter_identity_column_option_ = $1;
} 
 | alter_identity_column_option_list alter_identity_column_option {
    $$ = new AlterIdentityColumnOptionList();
    $$->case_idx_ = CASE1;
    $$->alter_identity_column_option_list_ = $1;
    $$->alter_identity_column_option_ = $2;
} 
 ;

alter_identity_column_option:
    error alter_identity_column_option { $$ = $2; } |
RESTART {
    $$ = new AlterIdentityColumnOption();
    $$->case_idx_ = CASE0;
} 
 | RESTART opt_with numericonly {
    $$ = new AlterIdentityColumnOption();
    $$->case_idx_ = CASE1;
    $$->opt_with_ = $2;
    $$->numericonly_ = $3;
} 
 | SET seqoptelem {
    $$ = new AlterIdentityColumnOption();
    $$->case_idx_ = CASE2;
    $$->seqoptelem_ = $2;
} 
 | SET GENERATED generated_when {
    $$ = new AlterIdentityColumnOption();
    $$->case_idx_ = CASE3;
    $$->generated_when_ = $3;
} 
 ;

partitionboundspec:
    error partitionboundspec { $$ = $2; } |
FOR VALUES WITH OP_LP hash_partbound OP_RP {
    $$ = new Partitionboundspec();
    $$->case_idx_ = CASE0;
    $$->hash_partbound_ = $5;
} 
 | FOR VALUES IN OP_LP expr_list OP_RP {
    $$ = new Partitionboundspec();
    $$->case_idx_ = CASE1;
    $$->expr_list_1_ = $5;
} 
 | FOR VALUES FROM OP_LP expr_list OP_RP TO OP_LP expr_list OP_RP {
    $$ = new Partitionboundspec();
    $$->case_idx_ = CASE2;
    $$->expr_list_1_ = $5;
    $$->expr_list_2_ = $9;
} 
 | DEFAULT {
    $$ = new Partitionboundspec();
    $$->case_idx_ = CASE3;
} 
 ;

hash_partbound_elem:
    error hash_partbound_elem { $$ = $2; } |
nonreservedword iconst {
    $$ = new HashPartboundElem();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_ = $1;
    $$->iconst_ = $2;
} 
 ;

hash_partbound:
    error hash_partbound { $$ = $2; } |
hash_partbound_elem {
    $$ = new HashPartbound();
    $$->case_idx_ = CASE0;
    $$->hash_partbound_elem_ = $1;
} 
 | hash_partbound OP_COMMA hash_partbound_elem {
    $$ = new HashPartbound();
    $$->case_idx_ = CASE1;
    $$->hash_partbound_ = $1;
    $$->hash_partbound_elem_ = $3;
} 
 ;

altercompositetypestmt:
    error altercompositetypestmt { $$ = $2; } |
ALTER TYPE any_name alter_type_cmds {
    $$ = new Altercompositetypestmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->alter_type_cmds_ = $4;
} 
 ;

alter_type_cmds:
    error alter_type_cmds { $$ = $2; } |
alter_type_cmd {
    $$ = new AlterTypeCmds();
    $$->case_idx_ = CASE0;
    $$->alter_type_cmd_ = $1;
} 
 | alter_type_cmds OP_COMMA alter_type_cmd {
    $$ = new AlterTypeCmds();
    $$->case_idx_ = CASE1;
    $$->alter_type_cmds_ = $1;
    $$->alter_type_cmd_ = $3;
} 
 ;

alter_type_cmd:
    error alter_type_cmd { $$ = $2; } |
ADD ATTRIBUTE tablefuncelement opt_drop_behavior {
    $$ = new AlterTypeCmd();
    $$->case_idx_ = CASE0;
    $$->tablefuncelement_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP ATTRIBUTE IF EXISTS colid opt_drop_behavior {
    $$ = new AlterTypeCmd();
    $$->case_idx_ = CASE1;
    $$->colid_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP ATTRIBUTE colid opt_drop_behavior {
    $$ = new AlterTypeCmd();
    $$->case_idx_ = CASE2;
    $$->colid_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | ALTER ATTRIBUTE colid opt_set_data TYPE typename opt_collate_clause opt_drop_behavior {
    $$ = new AlterTypeCmd();
    $$->case_idx_ = CASE3;
    $$->colid_ = $3;
    $$->opt_set_data_ = $4;
    $$->typename_ = $6;
    $$->opt_collate_clause_ = $7;
    $$->opt_drop_behavior_ = $8;
} 
 ;

closeportalstmt:
    error closeportalstmt { $$ = $2; } |
CLOSE cursor_name {
    $$ = new Closeportalstmt();
    $$->case_idx_ = CASE0;
    $$->cursor_name_ = $2;
} 
 | CLOSE ALL {
    $$ = new Closeportalstmt();
    $$->case_idx_ = CASE1;
} 
 ;

copystmt:
    error copystmt { $$ = $2; } |
COPY opt_binary qualified_name opt_column_list copy_from opt_program copy_file_name copy_delimiter opt_with copy_options where_clause {
    $$ = new Copystmt();
    $$->case_idx_ = CASE0;
    $$->opt_binary_ = $2;
    $$->qualified_name_ = $3;
    $$->opt_column_list_ = $4;
    $$->copy_from_ = $5;
    $$->opt_program_ = $6;
    $$->copy_file_name_ = $7;
    $$->copy_delimiter_ = $8;
    $$->opt_with_ = $9;
    $$->copy_options_ = $10;
    $$->where_clause_ = $11;
} 
 | COPY OP_LP preparablestmt OP_RP TO opt_program copy_file_name opt_with copy_options {
    $$ = new Copystmt();
    $$->case_idx_ = CASE1;
    $$->preparablestmt_ = $3;
    $$->opt_program_ = $6;
    $$->copy_file_name_ = $7;
    $$->opt_with_ = $8;
    $$->copy_options_ = $9;
} 
 ;

copy_from:
    error copy_from { $$ = $2; } |
FROM {
    $$ = new CopyFrom();
    $$->case_idx_ = CASE0;
} 
 | TO {
    $$ = new CopyFrom();
    $$->case_idx_ = CASE1;
} 
 ;

opt_program:
    error opt_program { $$ = $2; } |
PROGRAM {
    $$ = new OptProgram();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptProgram();
    $$->case_idx_ = CASE1;
} 
 ;

copy_file_name:
    error copy_file_name { $$ = $2; } |
sconst {
    $$ = new CopyFileName();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | STDIN {
    $$ = new CopyFileName();
    $$->case_idx_ = CASE1;
} 
 | STDOUT {
    $$ = new CopyFileName();
    $$->case_idx_ = CASE2;
} 
 ;

copy_options:
    error copy_options { $$ = $2; } |
copy_opt_list {
    $$ = new CopyOptions();
    $$->case_idx_ = CASE0;
    $$->copy_opt_list_ = $1;
} 
 | OP_LP copy_generic_opt_list OP_RP {
    $$ = new CopyOptions();
    $$->case_idx_ = CASE1;
    $$->copy_generic_opt_list_ = $2;
} 
 ;

copy_opt_list:
    error copy_opt_list { $$ = $2; } |
copy_opt_list copy_opt_item {
    $$ = new CopyOptList();
    $$->case_idx_ = CASE0;
    $$->copy_opt_list_ = $1;
    $$->copy_opt_item_ = $2;
} 
 |  {
    $$ = new CopyOptList();
    $$->case_idx_ = CASE1;
} 
 ;

copy_opt_item:
    error copy_opt_item { $$ = $2; } |
BINARY {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE0;
} 
 | FREEZE {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE1;
} 
 | DELIMITER opt_as sconst {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE2;
    $$->opt_as_ = $2;
    $$->sconst_ = $3;
} 
 | NULL opt_as sconst {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE3;
    $$->opt_as_ = $2;
    $$->sconst_ = $3;
} 
 | CSV {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE4;
} 
 | HEADER {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE5;
} 
 | QUOTE opt_as sconst {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE6;
    $$->opt_as_ = $2;
    $$->sconst_ = $3;
} 
 | ESCAPE opt_as sconst {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE7;
    $$->opt_as_ = $2;
    $$->sconst_ = $3;
} 
 | FORCE QUOTE columnlist {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE8;
    $$->columnlist_ = $3;
} 
 | FORCE QUOTE OP_MUL {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE9;
} 
 | FORCE NOT NULL columnlist {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE10;
    $$->columnlist_ = $4;
} 
 | FORCE NULL columnlist {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE11;
    $$->columnlist_ = $3;
} 
 | ENCODING sconst {
    $$ = new CopyOptItem();
    $$->case_idx_ = CASE12;
    $$->sconst_ = $2;
} 
 ;

opt_binary:
    error opt_binary { $$ = $2; } |
BINARY {
    $$ = new OptBinary();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptBinary();
    $$->case_idx_ = CASE1;
} 
 ;

copy_delimiter:
    error copy_delimiter { $$ = $2; } |
opt_using DELIMITERS sconst {
    $$ = new CopyDelimiter();
    $$->case_idx_ = CASE0;
    $$->opt_using_ = $1;
    $$->sconst_ = $3;
} 
 |  {
    $$ = new CopyDelimiter();
    $$->case_idx_ = CASE1;
} 
 ;

opt_using:
    error opt_using { $$ = $2; } |
USING {
    $$ = new OptUsing();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptUsing();
    $$->case_idx_ = CASE1;
} 
 ;

copy_generic_opt_list:
    error copy_generic_opt_list { $$ = $2; } |
copy_generic_opt_elem {
    $$ = new CopyGenericOptList();
    $$->case_idx_ = CASE0;
    $$->copy_generic_opt_elem_ = $1;
} 
 | copy_generic_opt_list OP_COMMA copy_generic_opt_elem {
    $$ = new CopyGenericOptList();
    $$->case_idx_ = CASE1;
    $$->copy_generic_opt_list_ = $1;
    $$->copy_generic_opt_elem_ = $3;
} 
 ;

copy_generic_opt_elem:
    error copy_generic_opt_elem { $$ = $2; } |
collabel copy_generic_opt_arg {
    $$ = new CopyGenericOptElem();
    $$->case_idx_ = CASE0;
    $$->collabel_ = $1;
    $$->copy_generic_opt_arg_ = $2;
} 
 ;

copy_generic_opt_arg:
    error copy_generic_opt_arg { $$ = $2; } |
opt_boolean_or_string {
    $$ = new CopyGenericOptArg();
    $$->case_idx_ = CASE0;
    $$->opt_boolean_or_string_ = $1;
} 
 | numericonly {
    $$ = new CopyGenericOptArg();
    $$->case_idx_ = CASE1;
    $$->numericonly_ = $1;
} 
 | OP_MUL {
    $$ = new CopyGenericOptArg();
    $$->case_idx_ = CASE2;
} 
 | OP_LP copy_generic_opt_arg_list OP_RP {
    $$ = new CopyGenericOptArg();
    $$->case_idx_ = CASE3;
    $$->copy_generic_opt_arg_list_ = $2;
} 
 |  {
    $$ = new CopyGenericOptArg();
    $$->case_idx_ = CASE4;
} 
 ;

copy_generic_opt_arg_list:
    error copy_generic_opt_arg_list { $$ = $2; } |
copy_generic_opt_arg_list_item {
    $$ = new CopyGenericOptArgList();
    $$->case_idx_ = CASE0;
    $$->copy_generic_opt_arg_list_item_ = $1;
} 
 | copy_generic_opt_arg_list OP_COMMA copy_generic_opt_arg_list_item {
    $$ = new CopyGenericOptArgList();
    $$->case_idx_ = CASE1;
    $$->copy_generic_opt_arg_list_ = $1;
    $$->copy_generic_opt_arg_list_item_ = $3;
} 
 ;

copy_generic_opt_arg_list_item:
    error copy_generic_opt_arg_list_item { $$ = $2; } |
opt_boolean_or_string {
    $$ = new CopyGenericOptArgListItem();
    $$->case_idx_ = CASE0;
    $$->opt_boolean_or_string_ = $1;
} 
 ;

createstmt:
    error createstmt { $$ = $2; } |
CREATE opttemp TABLE qualified_name OP_LP opttableelementlist OP_RP optinherit optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE0;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $4;
    $$->opttableelementlist_ = $6;
    $$->optinherit_ = $8;
    $$->optpartitionspec_ = $9;
    $$->table_access_method_clause_ = $10;
    $$->optwith2_ = $11;
    $$->oncommitoption_ = $12;
    $$->opttablespace_ = $13;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->tableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->tableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columndef_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE IF NOT EXISTS qualified_name OP_LP opttableelementlist OP_RP optinherit optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE1;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $7;
    $$->opttableelementlist_ = $9;
    $$->optinherit_ = $11;
    $$->optpartitionspec_ = $12;
    $$->table_access_method_clause_ = $13;
    $$->optwith2_ = $14;
    $$->oncommitoption_ = $15;
    $$->opttablespace_ = $16;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->tableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->tableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columndef_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE qualified_name OF any_name opttypedtableelementlist optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE2;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $4;
    $$->any_name_ = $6;
    $$->opttypedtableelementlist_ = $7;
    $$->optpartitionspec_ = $8;
    $$->table_access_method_clause_ = $9;
    $$->optwith2_ = $10;
    $$->oncommitoption_ = $11;
    $$->opttablespace_ = $12;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttypedtableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->typedtableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->typedtableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columnoptions_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE IF NOT EXISTS qualified_name OF any_name opttypedtableelementlist optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE3;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $7;
    $$->any_name_ = $9;
    $$->opttypedtableelementlist_ = $10;
    $$->optpartitionspec_ = $11;
    $$->table_access_method_clause_ = $12;
    $$->optwith2_ = $13;
    $$->oncommitoption_ = $14;
    $$->opttablespace_ = $15;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttypedtableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->typedtableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->typedtableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columnoptions_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE qualified_name PARTITION OF qualified_name opttypedtableelementlist partitionboundspec optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE4;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $4;
    $$->qualified_name_2_ = $7;
    $$->opttypedtableelementlist_ = $8;
    $$->partitionboundspec_ = $9;
    $$->optpartitionspec_ = $10;
    $$->table_access_method_clause_ = $11;
    $$->optwith2_ = $12;
    $$->oncommitoption_ = $13;
    $$->opttablespace_ = $14;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttypedtableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->typedtableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->typedtableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columnoptions_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE IF NOT EXISTS qualified_name PARTITION OF qualified_name opttypedtableelementlist partitionboundspec optpartitionspec table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new Createstmt();
    $$->case_idx_ = CASE5;
    $$->opttemp_ = $2;
    $$->qualified_name_1_ = $7;
    $$->qualified_name_2_ = $10;
    $$->opttypedtableelementlist_ = $11;
    $$->partitionboundspec_ = $12;
    $$->optpartitionspec_ = $13;
    $$->table_access_method_clause_ = $14;
    $$->optwith2_ = $15;
    $$->oncommitoption_ = $16;
    $$->opttablespace_ = $17;
    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }
if($$){
        auto tmp1= $$->opttypedtableelementlist_;
        if(tmp1){
            auto tmp2= tmp1->typedtableelementlist_;
            if(tmp2){
                auto tmp3= tmp2->typedtableelement_;
                if(tmp3){
                    auto tmp4= tmp3->columnoptions_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }


} 
 ;

opttemp:
    error opttemp { $$ = $2; } |
TEMPORARY {
    $$ = new Opttemp();
    $$->case_idx_ = CASE0;
} 
 | TEMP {
    $$ = new Opttemp();
    $$->case_idx_ = CASE1;
} 
 | LOCAL TEMPORARY {
    $$ = new Opttemp();
    $$->case_idx_ = CASE2;
} 
 | LOCAL TEMP {
    $$ = new Opttemp();
    $$->case_idx_ = CASE3;
} 
 | GLOBAL TEMPORARY {
    $$ = new Opttemp();
    $$->case_idx_ = CASE4;
} 
 | GLOBAL TEMP {
    $$ = new Opttemp();
    $$->case_idx_ = CASE5;
} 
 | UNLOGGED {
    $$ = new Opttemp();
    $$->case_idx_ = CASE6;
} 
 |  {
    $$ = new Opttemp();
    $$->case_idx_ = CASE7;
} 
 ;

opttableelementlist:
    error opttableelementlist { $$ = $2; } |
tableelementlist {
    $$ = new Opttableelementlist();
    $$->case_idx_ = CASE0;
    $$->tableelementlist_ = $1;
} 
 |  {
    $$ = new Opttableelementlist();
    $$->case_idx_ = CASE1;
} 
 ;

opttypedtableelementlist:
    error opttypedtableelementlist { $$ = $2; } |
OP_LP typedtableelementlist OP_RP {
    $$ = new Opttypedtableelementlist();
    $$->case_idx_ = CASE0;
    $$->typedtableelementlist_ = $2;
} 
 |  {
    $$ = new Opttypedtableelementlist();
    $$->case_idx_ = CASE1;
} 
 ;

tableelementlist:
    error tableelementlist { $$ = $2; } |
tableelement {
    $$ = new Tableelementlist();
    $$->case_idx_ = CASE0;
    $$->tableelement_ = $1;
} 
 | tableelementlist OP_COMMA tableelement {
    $$ = new Tableelementlist();
    $$->case_idx_ = CASE1;
    $$->tableelementlist_ = $1;
    $$->tableelement_ = $3;
} 
 ;

typedtableelementlist:
    error typedtableelementlist { $$ = $2; } |
typedtableelement {
    $$ = new Typedtableelementlist();
    $$->case_idx_ = CASE0;
    $$->typedtableelement_ = $1;
} 
 | typedtableelementlist OP_COMMA typedtableelement {
    $$ = new Typedtableelementlist();
    $$->case_idx_ = CASE1;
    $$->typedtableelementlist_ = $1;
    $$->typedtableelement_ = $3;
} 
 ;

tableelement:
    error tableelement { $$ = $2; } |
columndef {
    $$ = new Tableelement();
    $$->case_idx_ = CASE0;
    $$->columndef_ = $1;
} 
 | tablelikeclause {
    $$ = new Tableelement();
    $$->case_idx_ = CASE1;
    $$->tablelikeclause_ = $1;
} 
 | tableconstraint {
    $$ = new Tableelement();
    $$->case_idx_ = CASE2;
    $$->tableconstraint_ = $1;
} 
 ;

typedtableelement:
    error typedtableelement { $$ = $2; } |
columnoptions {
    $$ = new Typedtableelement();
    $$->case_idx_ = CASE0;
    $$->columnoptions_ = $1;
} 
 | tableconstraint {
    $$ = new Typedtableelement();
    $$->case_idx_ = CASE1;
    $$->tableconstraint_ = $1;
} 
 ;

columndef:
    error columndef { $$ = $2; } |
colid typename optcolumncompression create_generic_options colquallist {
    $$ = new Columndef();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->typename_ = $2;
    $$->optcolumncompression_ = $3;
    $$->create_generic_options_ = $4;
    $$->colquallist_ = $5;
    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }


} 
 ;

columnoptions:
    error columnoptions { $$ = $2; } |
colid colquallist {
    $$ = new Columnoptions();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->colquallist_ = $2;
} 
 | colid WITH OPTIONS colquallist {
    $$ = new Columnoptions();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->colquallist_ = $4;
} 
 ;

optcolumncompression:
    error optcolumncompression { $$ = $2; } |
COMPRESSION name {
    $$ = new Optcolumncompression();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 |  {
    $$ = new Optcolumncompression();
    $$->case_idx_ = CASE1;
} 
 ;

colquallist:
    error colquallist { $$ = $2; } |
colquallist colconstraint {
    $$ = new Colquallist();
    $$->case_idx_ = CASE0;
    $$->colquallist_ = $1;
    $$->colconstraint_ = $2;
} 
 |  {
    $$ = new Colquallist();
    $$->case_idx_ = CASE1;
} 
 ;

colconstraint:
    error colconstraint { $$ = $2; } |
CONSTRAINT name colconstraintelem {
    $$ = new Colconstraint();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
    $$->colconstraintelem_ = $3;
} 
 | colconstraintelem {
    $$ = new Colconstraint();
    $$->case_idx_ = CASE1;
    $$->colconstraintelem_ = $1;
} 
 | constraintattr {
    $$ = new Colconstraint();
    $$->case_idx_ = CASE2;
    $$->constraintattr_ = $1;
} 
 | COLLATE any_name {
    $$ = new Colconstraint();
    $$->case_idx_ = CASE3;
    $$->any_name_ = $2;
} 
 ;

colconstraintelem:
    error colconstraintelem { $$ = $2; } |
NOT NULL {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE0;
} 
 | NULL {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE1;
} 
 | UNIQUE opt_definition optconstablespace {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE2;
    $$->opt_definition_ = $2;
    $$->optconstablespace_ = $3;
} 
 | PRIMARY KEY opt_definition optconstablespace {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE3;
    $$->opt_definition_ = $3;
    $$->optconstablespace_ = $4;
} 
 | CHECK OP_LP a_expr OP_RP opt_no_inherit {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE4;
    $$->a_expr_ = $3;
    $$->opt_no_inherit_ = $5;
} 
 | DEFAULT b_expr {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE5;
    $$->b_expr_ = $2;
} 
 | GENERATED generated_when AS IDENTITY optparenthesizedseqoptlist {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE6;
    $$->generated_when_ = $2;
    $$->optparenthesizedseqoptlist_ = $5;
} 
 | GENERATED generated_when AS OP_LP a_expr OP_RP STORED {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE7;
    $$->generated_when_ = $2;
    $$->a_expr_ = $5;
} 
 | REFERENCES qualified_name opt_column_list key_match key_actions {
    $$ = new Colconstraintelem();
    $$->case_idx_ = CASE8;
    $$->qualified_name_ = $2;
    $$->opt_column_list_ = $3;
    $$->key_match_ = $4;
    $$->key_actions_ = $5;
} 
 ;

generated_when:
    error generated_when { $$ = $2; } |
ALWAYS {
    $$ = new GeneratedWhen();
    $$->case_idx_ = CASE0;
} 
 | BY DEFAULT {
    $$ = new GeneratedWhen();
    $$->case_idx_ = CASE1;
} 
 ;

constraintattr:
    error constraintattr { $$ = $2; } |
DEFERRABLE {
    $$ = new Constraintattr();
    $$->case_idx_ = CASE0;
} 
 | NOT DEFERRABLE {
    $$ = new Constraintattr();
    $$->case_idx_ = CASE1;
} 
 | INITIALLY DEFERRED {
    $$ = new Constraintattr();
    $$->case_idx_ = CASE2;
} 
 | INITIALLY IMMEDIATE {
    $$ = new Constraintattr();
    $$->case_idx_ = CASE3;
} 
 ;

tablelikeclause:
    error tablelikeclause { $$ = $2; } |
LIKE qualified_name tablelikeoptionlist {
    $$ = new Tablelikeclause();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $2;
    $$->tablelikeoptionlist_ = $3;
} 
 ;

tablelikeoptionlist:
    error tablelikeoptionlist { $$ = $2; } |
tablelikeoptionlist INCLUDING tablelikeoption {
    $$ = new Tablelikeoptionlist();
    $$->case_idx_ = CASE0;
    $$->tablelikeoptionlist_ = $1;
    $$->tablelikeoption_ = $3;
} 
 | tablelikeoptionlist EXCLUDING tablelikeoption {
    $$ = new Tablelikeoptionlist();
    $$->case_idx_ = CASE1;
    $$->tablelikeoptionlist_ = $1;
    $$->tablelikeoption_ = $3;
} 
 |  {
    $$ = new Tablelikeoptionlist();
    $$->case_idx_ = CASE2;
} 
 ;

tablelikeoption:
    error tablelikeoption { $$ = $2; } |
COMMENTS {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE0;
} 
 | COMPRESSION {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE1;
} 
 | CONSTRAINTS {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE2;
} 
 | DEFAULTS {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE3;
} 
 | IDENTITY {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE4;
} 
 | GENERATED {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE5;
} 
 | INDEXES {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE6;
} 
 | STATISTICS {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE7;
} 
 | STORAGE {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE8;
} 
 | ALL {
    $$ = new Tablelikeoption();
    $$->case_idx_ = CASE9;
} 
 ;

tableconstraint:
    error tableconstraint { $$ = $2; } |
CONSTRAINT name constraintelem {
    $$ = new Tableconstraint();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
    $$->constraintelem_ = $3;
} 
 | constraintelem {
    $$ = new Tableconstraint();
    $$->case_idx_ = CASE1;
    $$->constraintelem_ = $1;
} 
 ;

constraintelem:
    error constraintelem { $$ = $2; } |
CHECK OP_LP a_expr OP_RP constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
    $$->constraintattributespec_ = $5;
} 
 | UNIQUE OP_LP columnlist OP_RP opt_c_include opt_definition optconstablespace constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE1;
    $$->columnlist_ = $3;
    $$->opt_c_include_ = $5;
    $$->opt_definition_ = $6;
    $$->optconstablespace_ = $7;
    $$->constraintattributespec_ = $8;
} 
 | UNIQUE existingindex constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE2;
    $$->existingindex_ = $2;
    $$->constraintattributespec_ = $3;
} 
 | PRIMARY KEY OP_LP columnlist OP_RP opt_c_include opt_definition optconstablespace constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE3;
    $$->columnlist_ = $4;
    $$->opt_c_include_ = $6;
    $$->opt_definition_ = $7;
    $$->optconstablespace_ = $8;
    $$->constraintattributespec_ = $9;
} 
 | PRIMARY KEY existingindex constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE4;
    $$->existingindex_ = $3;
    $$->constraintattributespec_ = $4;
} 
 | EXCLUDE access_method_clause OP_LP exclusionconstraintlist OP_RP opt_c_include opt_definition optconstablespace optwhereclause constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE5;
    $$->access_method_clause_ = $2;
    $$->exclusionconstraintlist_ = $4;
    $$->opt_c_include_ = $6;
    $$->opt_definition_ = $7;
    $$->optconstablespace_ = $8;
    $$->optwhereclause_ = $9;
    $$->constraintattributespec_ = $10;
} 
 | FOREIGN KEY OP_LP columnlist OP_RP REFERENCES qualified_name opt_column_list key_match key_actions constraintattributespec {
    $$ = new Constraintelem();
    $$->case_idx_ = CASE6;
    $$->columnlist_ = $4;
    $$->qualified_name_ = $7;
    $$->opt_column_list_ = $8;
    $$->key_match_ = $9;
    $$->key_actions_ = $10;
    $$->constraintattributespec_ = $11;
} 
 ;

opt_no_inherit:
    error opt_no_inherit { $$ = $2; } |
NO INHERIT {
    $$ = new OptNoInherit();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptNoInherit();
    $$->case_idx_ = CASE1;
} 
 ;

opt_column_list:
    error opt_column_list { $$ = $2; } |
OP_LP columnlist OP_RP {
    $$ = new OptColumnList();
    $$->case_idx_ = CASE0;
    $$->columnlist_ = $2;
} 
 |  {
    $$ = new OptColumnList();
    $$->case_idx_ = CASE1;
} 
 ;

columnlist:
    error columnlist { $$ = $2; } |
columnelem {
    $$ = new Columnlist();
    $$->case_idx_ = CASE0;
    $$->columnelem_ = $1;
} 
 | columnlist OP_COMMA columnelem {
    $$ = new Columnlist();
    $$->case_idx_ = CASE1;
    $$->columnlist_ = $1;
    $$->columnelem_ = $3;
} 
 ;

columnelem:
    error columnelem { $$ = $2; } |
colid {
    $$ = new Columnelem();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 ;

opt_c_include:
    error opt_c_include { $$ = $2; } |
INCLUDE OP_LP columnlist OP_RP {
    $$ = new OptCInclude();
    $$->case_idx_ = CASE0;
    $$->columnlist_ = $3;
} 
 |  {
    $$ = new OptCInclude();
    $$->case_idx_ = CASE1;
} 
 ;

key_match:
    error key_match { $$ = $2; } |
MATCH FULL {
    $$ = new KeyMatch();
    $$->case_idx_ = CASE0;
} 
 | MATCH PARTIAL {
    $$ = new KeyMatch();
    $$->case_idx_ = CASE1;
} 
 | MATCH SIMPLE {
    $$ = new KeyMatch();
    $$->case_idx_ = CASE2;
} 
 |  {
    $$ = new KeyMatch();
    $$->case_idx_ = CASE3;
} 
 ;

exclusionconstraintlist:
    error exclusionconstraintlist { $$ = $2; } |
exclusionconstraintelem {
    $$ = new Exclusionconstraintlist();
    $$->case_idx_ = CASE0;
    $$->exclusionconstraintelem_ = $1;
} 
 | exclusionconstraintlist OP_COMMA exclusionconstraintelem {
    $$ = new Exclusionconstraintlist();
    $$->case_idx_ = CASE1;
    $$->exclusionconstraintlist_ = $1;
    $$->exclusionconstraintelem_ = $3;
} 
 ;

exclusionconstraintelem:
    error exclusionconstraintelem { $$ = $2; } |
index_elem WITH any_operator {
    $$ = new Exclusionconstraintelem();
    $$->case_idx_ = CASE0;
    $$->index_elem_ = $1;
    $$->any_operator_ = $3;
} 
 | index_elem WITH OPERATOR OP_LP any_operator OP_RP {
    $$ = new Exclusionconstraintelem();
    $$->case_idx_ = CASE1;
    $$->index_elem_ = $1;
    $$->any_operator_ = $5;
} 
 ;

optwhereclause:
    error optwhereclause { $$ = $2; } |
WHERE OP_LP a_expr OP_RP {
    $$ = new Optwhereclause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
} 
 |  {
    $$ = new Optwhereclause();
    $$->case_idx_ = CASE1;
} 
 ;

key_actions:
    error key_actions { $$ = $2; } |
key_update {
    $$ = new KeyActions();
    $$->case_idx_ = CASE0;
    $$->key_update_ = $1;
} 
 | key_delete {
    $$ = new KeyActions();
    $$->case_idx_ = CASE1;
    $$->key_delete_ = $1;
} 
 | key_update key_delete {
    $$ = new KeyActions();
    $$->case_idx_ = CASE2;
    $$->key_update_ = $1;
    $$->key_delete_ = $2;
} 
 | key_delete key_update {
    $$ = new KeyActions();
    $$->case_idx_ = CASE3;
    $$->key_delete_ = $1;
    $$->key_update_ = $2;
} 
 |  {
    $$ = new KeyActions();
    $$->case_idx_ = CASE4;
} 
 ;

key_update:
    error key_update { $$ = $2; } |
ON UPDATE key_action {
    $$ = new KeyUpdate();
    $$->case_idx_ = CASE0;
    $$->key_action_ = $3;
} 
 ;

key_delete:
    error key_delete { $$ = $2; } |
ON DELETE key_action {
    $$ = new KeyDelete();
    $$->case_idx_ = CASE0;
    $$->key_action_ = $3;
} 
 ;

key_action:
    error key_action { $$ = $2; } |
NO ACTION {
    $$ = new KeyAction();
    $$->case_idx_ = CASE0;
} 
 | RESTRICT {
    $$ = new KeyAction();
    $$->case_idx_ = CASE1;
} 
 | CASCADE {
    $$ = new KeyAction();
    $$->case_idx_ = CASE2;
} 
 | SET NULL {
    $$ = new KeyAction();
    $$->case_idx_ = CASE3;
} 
 | SET DEFAULT {
    $$ = new KeyAction();
    $$->case_idx_ = CASE4;
} 
 ;

optinherit:
    error optinherit { $$ = $2; } |
INHERITS OP_LP qualified_name_list OP_RP {
    $$ = new Optinherit();
    $$->case_idx_ = CASE0;
    $$->qualified_name_list_ = $3;
} 
 |  {
    $$ = new Optinherit();
    $$->case_idx_ = CASE1;
} 
 ;

optpartitionspec:
    error optpartitionspec { $$ = $2; } |
partitionspec {
    $$ = new Optpartitionspec();
    $$->case_idx_ = CASE0;
    $$->partitionspec_ = $1;
} 
 |  {
    $$ = new Optpartitionspec();
    $$->case_idx_ = CASE1;
} 
 ;

partitionspec:
    error partitionspec { $$ = $2; } |
PARTITION BY colid OP_LP part_params OP_RP {
    $$ = new Partitionspec();
    $$->case_idx_ = CASE0;
    $$->colid_ = $3;
    $$->part_params_ = $5;
} 
 ;

part_params:
    error part_params { $$ = $2; } |
part_elem {
    $$ = new PartParams();
    $$->case_idx_ = CASE0;
    $$->part_elem_ = $1;
} 
 | part_params OP_COMMA part_elem {
    $$ = new PartParams();
    $$->case_idx_ = CASE1;
    $$->part_params_ = $1;
    $$->part_elem_ = $3;
} 
 ;

part_elem:
    error part_elem { $$ = $2; } |
colid opt_collate opt_class {
    $$ = new PartElem();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->opt_collate_ = $2;
    $$->opt_class_ = $3;
} 
 | func_expr_windowless opt_collate opt_class {
    $$ = new PartElem();
    $$->case_idx_ = CASE1;
    $$->func_expr_windowless_ = $1;
    $$->opt_collate_ = $2;
    $$->opt_class_ = $3;
} 
 | OP_LP a_expr OP_RP opt_collate opt_class {
    $$ = new PartElem();
    $$->case_idx_ = CASE2;
    $$->a_expr_ = $2;
    $$->opt_collate_ = $4;
    $$->opt_class_ = $5;
} 
 ;

table_access_method_clause:
    error table_access_method_clause { $$ = $2; } |
USING name {
    $$ = new TableAccessMethodClause();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 |  {
    $$ = new TableAccessMethodClause();
    $$->case_idx_ = CASE1;
} 
 ;

optwith2:
WITH reloptions {
    $$ = new Optwith2();
    $$->case_idx_ = CASE0;
    $$->reloptions_ = $2;
} 
 | WITHOUT OIDS {
    $$ = new Optwith2();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new Optwith2();
    $$->case_idx_ = CASE2;
} 
 ;

oncommitoption:
    error oncommitoption { $$ = $2; } |
ON COMMIT DROP {
    $$ = new Oncommitoption();
    $$->case_idx_ = CASE0;
} 
 | ON COMMIT DELETE ROWS {
    $$ = new Oncommitoption();
    $$->case_idx_ = CASE1;
} 
 | ON COMMIT PRESERVE ROWS {
    $$ = new Oncommitoption();
    $$->case_idx_ = CASE2;
} 
 |  {
    $$ = new Oncommitoption();
    $$->case_idx_ = CASE3;
} 
 ;

opttablespace:
    error opttablespace { $$ = $2; } |
TABLESPACE name {
    $$ = new Opttablespace();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 |  {
    $$ = new Opttablespace();
    $$->case_idx_ = CASE1;
} 
 ;

optconstablespace:
    error optconstablespace { $$ = $2; } |
USING INDEX TABLESPACE name {
    $$ = new Optconstablespace();
    $$->case_idx_ = CASE0;
    $$->name_ = $4;
} 
 |  {
    $$ = new Optconstablespace();
    $$->case_idx_ = CASE1;
} 
 ;

existingindex:
    error existingindex { $$ = $2; } |
USING INDEX name {
    $$ = new Existingindex();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
} 
 ;

createstatsstmt:
    error createstatsstmt { $$ = $2; } |
CREATE STATISTICS any_name opt_name_list ON stats_params FROM from_list {
    $$ = new Createstatsstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->opt_name_list_ = $4;
    $$->stats_params_ = $6;
    $$->from_list_ = $8;
} 
 | CREATE STATISTICS IF NOT EXISTS any_name opt_name_list ON stats_params FROM from_list {
    $$ = new Createstatsstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $6;
    $$->opt_name_list_ = $7;
    $$->stats_params_ = $9;
    $$->from_list_ = $11;
} 
 ;

stats_params:
    error stats_params { $$ = $2; } |
stats_param {
    $$ = new StatsParams();
    $$->case_idx_ = CASE0;
    $$->stats_param_ = $1;
} 
 | stats_params OP_COMMA stats_param {
    $$ = new StatsParams();
    $$->case_idx_ = CASE1;
    $$->stats_params_ = $1;
    $$->stats_param_ = $3;
} 
 ;

stats_param:
    error stats_param { $$ = $2; } |
colid {
    $$ = new StatsParam();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 | func_expr_windowless {
    $$ = new StatsParam();
    $$->case_idx_ = CASE1;
    $$->func_expr_windowless_ = $1;
} 
 | OP_LP a_expr OP_RP {
    $$ = new StatsParam();
    $$->case_idx_ = CASE2;
    $$->a_expr_ = $2;
} 
 ;

alterstatsstmt:
    error alterstatsstmt { $$ = $2; } |
ALTER STATISTICS any_name SET STATISTICS signediconst {
    $$ = new Alterstatsstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->signediconst_ = $6;
} 
 | ALTER STATISTICS IF EXISTS any_name SET STATISTICS signediconst {
    $$ = new Alterstatsstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $5;
    $$->signediconst_ = $8;
} 
 ;

createasstmt:
    error createasstmt { $$ = $2; } |
CREATE opttemp TABLE create_as_target AS selectstmt opt_with_data {
    $$ = new Createasstmt();
    $$->case_idx_ = CASE0;
    $$->opttemp_ = $2;
    $$->create_as_target_ = $4;
    $$->selectstmt_ = $6;
    $$->opt_with_data_ = $7;

    if($$){
        auto tmp1= $$->create_as_target_;
        if(tmp1){
            auto tmp2= tmp1->qualified_name_;
            if(tmp2){
                auto tmp3= tmp2->colid_;
                if(tmp3){
                    auto tmp4= tmp3->ident_;
                    if(tmp4){
                        tmp4->data_type__ = kDataTableName;
                        tmp4->scope_ = 1;
                        tmp4->data_flag_ = (DATAFLAG)1;
                    }
                }
            }
        }
    }
if($$){
        auto tmp1= $$->create_as_target_;
        if(tmp1){
            auto tmp2= tmp1->opt_column_list_;
            if(tmp2){
                auto tmp3= tmp2->columnlist_;
                if(tmp3){
                    auto tmp4= tmp3->columnelem_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataColumnName;
                                tmp6->scope_ = 2;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }

} 
 | CREATE opttemp TABLE IF NOT EXISTS create_as_target AS selectstmt opt_with_data {
    $$ = new Createasstmt();
    $$->case_idx_ = CASE1;
    $$->opttemp_ = $2;
    $$->create_as_target_ = $7;
    $$->selectstmt_ = $9;
    $$->opt_with_data_ = $10;
    if($$){
        auto tmp1= $$->create_as_target_;
        if(tmp1){
            auto tmp2= tmp1->qualified_name_;
            if(tmp2){
                auto tmp3= tmp2->colid_;
                if(tmp3){
                    auto tmp4= tmp3->ident_;
                    if(tmp4){
                        tmp4->data_type__ = kDataTableName;
                        tmp4->scope_ = 1;
                        tmp4->data_flag_ = (DATAFLAG)1;
                    }
                }
            }
        }
    }
if($$){
        auto tmp1= $$->create_as_target_;
        if(tmp1){
            auto tmp2= tmp1->opt_column_list_;
            if(tmp2){
                auto tmp3= tmp2->columnlist_;
                if(tmp3){
                    auto tmp4= tmp3->columnelem_;
                    if(tmp4){
                        auto tmp5= tmp4->colid_;
                        if(tmp5){
                            auto tmp6= tmp5->ident_;
                            if(tmp6){
                                tmp6->data_type__ = kDataTableName;
                                tmp6->scope_ = 1;
                                tmp6->data_flag_ = (DATAFLAG)1;
                            }
                        }
                    }
                }
            }
        }
    }


} 
 ;

create_as_target:
    error create_as_target { $$ = $2; } |
qualified_name opt_column_list table_access_method_clause optwith2 oncommitoption opttablespace {
    $$ = new CreateAsTarget();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
    $$->opt_column_list_ = $2;
    $$->table_access_method_clause_ = $3;
    $$->optwith2_ = $4;
    $$->oncommitoption_ = $5;
    $$->opttablespace_ = $6;
} 
 ;

opt_with_data:
    error opt_with_data { $$ = $2; } |
WITH DATA {
    $$ = new OptWithData();
    $$->case_idx_ = CASE0;
} 
 | WITH NO DATA {
    $$ = new OptWithData();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptWithData();
    $$->case_idx_ = CASE2;
} 
 ;

creatematviewstmt:
    error creatematviewstmt { $$ = $2; } |
CREATE optnolog MATERIALIZED VIEW create_mv_target AS selectstmt opt_with_data {
    $$ = new Creatematviewstmt();
    $$->case_idx_ = CASE0;
    $$->optnolog_ = $2;
    $$->create_mv_target_ = $5;
    $$->selectstmt_ = $7;
    $$->opt_with_data_ = $8;
} 
 | CREATE optnolog MATERIALIZED VIEW IF NOT EXISTS create_mv_target AS selectstmt opt_with_data {
    $$ = new Creatematviewstmt();
    $$->case_idx_ = CASE1;
    $$->optnolog_ = $2;
    $$->create_mv_target_ = $8;
    $$->selectstmt_ = $10;
    $$->opt_with_data_ = $11;
} 
 ;

create_mv_target:
    error create_mv_target { $$ = $2; } |
qualified_name opt_column_list table_access_method_clause opt_reloptions opttablespace {
    $$ = new CreateMvTarget();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
    $$->opt_column_list_ = $2;
    $$->table_access_method_clause_ = $3;
    $$->opt_reloptions_ = $4;
    $$->opttablespace_ = $5;
    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

optnolog:
    error optnolog { $$ = $2; } |
UNLOGGED {
    $$ = new Optnolog();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new Optnolog();
    $$->case_idx_ = CASE1;
} 
 ;

refreshmatviewstmt:
    error refreshmatviewstmt { $$ = $2; } |
REFRESH MATERIALIZED VIEW opt_concurrently qualified_name opt_with_data {
    $$ = new Refreshmatviewstmt();
    $$->case_idx_ = CASE0;
    $$->opt_concurrently_ = $4;
    $$->qualified_name_ = $5;
    $$->opt_with_data_ = $6;
} 
 ;

createseqstmt:
    error createseqstmt { $$ = $2; } |
CREATE opttemp SEQUENCE qualified_name optseqoptlist {
    $$ = new Createseqstmt();
    $$->case_idx_ = CASE0;
    $$->opttemp_ = $2;
    $$->qualified_name_ = $4;
    $$->optseqoptlist_ = $5;

    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opttemp SEQUENCE IF NOT EXISTS qualified_name optseqoptlist {
    $$ = new Createseqstmt();
    $$->case_idx_ = CASE1;
    $$->opttemp_ = $2;
    $$->qualified_name_ = $7;
    $$->optseqoptlist_ = $8;
    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

alterseqstmt:
    error alterseqstmt { $$ = $2; } |
ALTER SEQUENCE qualified_name seqoptlist {
    $$ = new Alterseqstmt();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $3;
    $$->seqoptlist_ = $4;
} 
 | ALTER SEQUENCE IF EXISTS qualified_name seqoptlist {
    $$ = new Alterseqstmt();
    $$->case_idx_ = CASE1;
    $$->qualified_name_ = $5;
    $$->seqoptlist_ = $6;
} 
 ;

optseqoptlist:
    error optseqoptlist { $$ = $2; } |
seqoptlist {
    $$ = new Optseqoptlist();
    $$->case_idx_ = CASE0;
    $$->seqoptlist_ = $1;
} 
 |  {
    $$ = new Optseqoptlist();
    $$->case_idx_ = CASE1;
} 
 ;

optparenthesizedseqoptlist:
    error optparenthesizedseqoptlist { $$ = $2; } |
OP_LP seqoptlist OP_RP {
    $$ = new Optparenthesizedseqoptlist();
    $$->case_idx_ = CASE0;
    $$->seqoptlist_ = $2;
} 
 |  {
    $$ = new Optparenthesizedseqoptlist();
    $$->case_idx_ = CASE1;
} 
 ;

seqoptlist:
    error seqoptlist { $$ = $2; } |
seqoptelem {
    $$ = new Seqoptlist();
    $$->case_idx_ = CASE0;
    $$->seqoptelem_ = $1;
} 
 | seqoptlist seqoptelem {
    $$ = new Seqoptlist();
    $$->case_idx_ = CASE1;
    $$->seqoptlist_ = $1;
    $$->seqoptelem_ = $2;
} 
 ;

seqoptelem:
    error seqoptelem { $$ = $2; } |
AS simpletypename {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE0;
    $$->simpletypename_ = $2;
} 
 | CACHE numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE1;
    $$->numericonly_ = $2;
} 
 | CYCLE {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE2;
} 
 | NO CYCLE {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE3;
} 
 | INCREMENT opt_by numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE4;
    $$->opt_by_ = $2;
    $$->numericonly_ = $3;
} 
 | MAXVALUE numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE5;
    $$->numericonly_ = $2;
} 
 | MINVALUE numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE6;
    $$->numericonly_ = $2;
} 
 | NO MAXVALUE {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE7;
} 
 | NO MINVALUE {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE8;
} 
 | OWNED BY any_name {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE9;
    $$->any_name_ = $3;
} 
 | SEQUENCE NAME any_name {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE10;
    $$->any_name_ = $3;
} 
 | START opt_with numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE11;
    $$->opt_with_ = $2;
    $$->numericonly_ = $3;
} 
 | RESTART {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE12;
} 
 | RESTART opt_with numericonly {
    $$ = new Seqoptelem();
    $$->case_idx_ = CASE13;
    $$->opt_with_ = $2;
    $$->numericonly_ = $3;
} 
 ;

opt_by:
    error opt_by { $$ = $2; } |
BY {
    $$ = new OptBy();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptBy();
    $$->case_idx_ = CASE1;
} 
 ;

numericonly:
    error numericonly { $$ = $2; } |
fconst {
    $$ = new Numericonly();
    $$->case_idx_ = CASE0;
    $$->fconst_ = $1;
} 
 | OP_ADD fconst {
    $$ = new Numericonly();
    $$->case_idx_ = CASE1;
    $$->fconst_ = $2;
} 
 | OP_SUB fconst {
    $$ = new Numericonly();
    $$->case_idx_ = CASE2;
    $$->fconst_ = $2;
} 
 | signediconst {
    $$ = new Numericonly();
    $$->case_idx_ = CASE3;
    $$->signediconst_ = $1;
} 
 ;

numericonly_list:
    error numericonly_list { $$ = $2; } |
numericonly {
    $$ = new NumericonlyList();
    $$->case_idx_ = CASE0;
    $$->numericonly_ = $1;
} 
 | numericonly_list OP_COMMA numericonly {
    $$ = new NumericonlyList();
    $$->case_idx_ = CASE1;
    $$->numericonly_list_ = $1;
    $$->numericonly_ = $3;
} 
 ;

createplangstmt:
    error createplangstmt { $$ = $2; } |
CREATE opt_or_replace opt_trusted opt_procedural LANGUAGE name {
    $$ = new Createplangstmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->opt_trusted_ = $3;
    $$->opt_procedural_ = $4;
    $$->name_ = $6;
} 
 | CREATE opt_or_replace opt_trusted opt_procedural LANGUAGE name HANDLER handler_name opt_inline_handler opt_validator {
    $$ = new Createplangstmt();
    $$->case_idx_ = CASE1;
    $$->opt_or_replace_ = $2;
    $$->opt_trusted_ = $3;
    $$->opt_procedural_ = $4;
    $$->name_ = $6;
    $$->handler_name_ = $8;
    $$->opt_inline_handler_ = $9;
    $$->opt_validator_ = $10;
} 
 ;

opt_trusted:
    error opt_trusted { $$ = $2; } |
TRUSTED {
    $$ = new OptTrusted();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptTrusted();
    $$->case_idx_ = CASE1;
} 
 ;

handler_name:
    error handler_name { $$ = $2; } |
name {
    $$ = new HandlerName();
    $$->case_idx_ = CASE0;
    $$->name_ = $1;
} 
 | name attrs {
    $$ = new HandlerName();
    $$->case_idx_ = CASE1;
    $$->name_ = $1;
    $$->attrs_ = $2;
} 
 ;

opt_inline_handler:
    error opt_inline_handler { $$ = $2; } |
INLINE handler_name {
    $$ = new OptInlineHandler();
    $$->case_idx_ = CASE0;
    $$->handler_name_ = $2;
} 
 |  {
    $$ = new OptInlineHandler();
    $$->case_idx_ = CASE1;
} 
 ;

validator_clause:
    error validator_clause { $$ = $2; } |
VALIDATOR handler_name {
    $$ = new ValidatorClause();
    $$->case_idx_ = CASE0;
    $$->handler_name_ = $2;
} 
 | NO VALIDATOR {
    $$ = new ValidatorClause();
    $$->case_idx_ = CASE1;
} 
 ;

opt_validator:
    error opt_validator { $$ = $2; } |
validator_clause {
    $$ = new OptValidator();
    $$->case_idx_ = CASE0;
    $$->validator_clause_ = $1;
} 
 |  {
    $$ = new OptValidator();
    $$->case_idx_ = CASE1;
} 
 ;

opt_procedural:
    error opt_procedural { $$ = $2; } |
PROCEDURAL {
    $$ = new OptProcedural();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptProcedural();
    $$->case_idx_ = CASE1;
} 
 ;

createtablespacestmt:
    error createtablespacestmt { $$ = $2; } |
CREATE TABLESPACE name opttablespaceowner LOCATION sconst opt_reloptions {
    $$ = new Createtablespacestmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->opttablespaceowner_ = $4;
    $$->sconst_ = $6;
    $$->opt_reloptions_ = $7;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

opttablespaceowner:
    error opttablespaceowner { $$ = $2; } |
OWNER rolespec {
    $$ = new Opttablespaceowner();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $2;
} 
 |  {
    $$ = new Opttablespaceowner();
    $$->case_idx_ = CASE1;
} 
 ;

droptablespacestmt:
    error droptablespacestmt { $$ = $2; } |
DROP TABLESPACE name {
    $$ = new Droptablespacestmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
} 
 | DROP TABLESPACE IF EXISTS name {
    $$ = new Droptablespacestmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $5;
} 
 ;

createextensionstmt:
    error createextensionstmt { $$ = $2; } |
CREATE EXTENSION name opt_with create_extension_opt_list {
    $$ = new Createextensionstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->opt_with_ = $4;
    $$->create_extension_opt_list_ = $5;

    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE EXTENSION IF NOT EXISTS name opt_with create_extension_opt_list {
    $$ = new Createextensionstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $6;
    $$->opt_with_ = $7;
    $$->create_extension_opt_list_ = $8;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

create_extension_opt_list:
    error create_extension_opt_list { $$ = $2; } |
create_extension_opt_list create_extension_opt_item {
    $$ = new CreateExtensionOptList();
    $$->case_idx_ = CASE0;
    $$->create_extension_opt_list_ = $1;
    $$->create_extension_opt_item_ = $2;
} 
 |  {
    $$ = new CreateExtensionOptList();
    $$->case_idx_ = CASE1;
} 
 ;

create_extension_opt_item:
    error create_extension_opt_item { $$ = $2; } |
SCHEMA name {
    $$ = new CreateExtensionOptItem();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 | VERSION nonreservedword_or_sconst {
    $$ = new CreateExtensionOptItem();
    $$->case_idx_ = CASE1;
    $$->nonreservedword_or_sconst_ = $2;
} 
 | FROM nonreservedword_or_sconst {
    $$ = new CreateExtensionOptItem();
    $$->case_idx_ = CASE2;
    $$->nonreservedword_or_sconst_ = $2;
} 
 | CASCADE {
    $$ = new CreateExtensionOptItem();
    $$->case_idx_ = CASE3;
} 
 ;

alterextensionstmt:
    error alterextensionstmt { $$ = $2; } |
ALTER EXTENSION name UPDATE alter_extension_opt_list {
    $$ = new Alterextensionstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->alter_extension_opt_list_ = $5;
} 
 ;

alter_extension_opt_list:
    error alter_extension_opt_list { $$ = $2; } |
alter_extension_opt_list alter_extension_opt_item {
    $$ = new AlterExtensionOptList();
    $$->case_idx_ = CASE0;
    $$->alter_extension_opt_list_ = $1;
    $$->alter_extension_opt_item_ = $2;
} 
 |  {
    $$ = new AlterExtensionOptList();
    $$->case_idx_ = CASE1;
} 
 ;

alter_extension_opt_item:
    error alter_extension_opt_item { $$ = $2; } |
TO nonreservedword_or_sconst {
    $$ = new AlterExtensionOptItem();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_or_sconst_ = $2;
} 
 ;

alterextensioncontentsstmt:
    error alterextensioncontentsstmt { $$ = $2; } |
ALTER EXTENSION name add_drop object_type_name name {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE0;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->object_type_name_ = $5;
    $$->name_2_ = $6;
} 
 | ALTER EXTENSION name add_drop object_type_any_name any_name {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE1;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->object_type_any_name_ = $5;
    $$->any_name_ = $6;
} 
 | ALTER EXTENSION name add_drop AGGREGATE aggregate_with_argtypes {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE2;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->aggregate_with_argtypes_ = $6;
} 
 | ALTER EXTENSION name add_drop CAST OP_LP typename AS typename OP_RP {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE3;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->typename_1_ = $7;
    $$->typename_2_ = $9;
} 
 | ALTER EXTENSION name add_drop DOMAIN typename {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE4;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->typename_1_ = $6;
} 
 | ALTER EXTENSION name add_drop FUNCTION function_with_argtypes {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE5;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->function_with_argtypes_ = $6;
} 
 | ALTER EXTENSION name add_drop OPERATOR operator_with_argtypes {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE6;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->operator_with_argtypes_ = $6;
} 
 | ALTER EXTENSION name add_drop OPERATOR CLASS any_name USING name {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE7;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->any_name_ = $7;
    $$->name_2_ = $9;
} 
 | ALTER EXTENSION name add_drop OPERATOR FAMILY any_name USING name {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE8;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->any_name_ = $7;
    $$->name_2_ = $9;
} 
 | ALTER EXTENSION name add_drop PROCEDURE procedure_with_argtypes {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE9;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->procedure_with_argtypes_ = $6;
} 
 | ALTER EXTENSION name add_drop ROUTINE procedure_with_argtypes {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE10;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->procedure_with_argtypes_ = $6;
} 
 | ALTER EXTENSION name add_drop TRANSFORM FOR typename LANGUAGE name {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE11;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->typename_1_ = $7;
    $$->name_2_ = $9;
} 
 | ALTER EXTENSION name add_drop TYPE typename {
    $$ = new Alterextensioncontentsstmt();
    $$->case_idx_ = CASE12;
    $$->name_1_ = $3;
    $$->add_drop_ = $4;
    $$->typename_1_ = $6;
} 
 ;

createfdwstmt:
    error createfdwstmt { $$ = $2; } |
CREATE FOREIGN DATA WRAPPER name opt_fdw_options create_generic_options {
    $$ = new Createfdwstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $5;
    $$->opt_fdw_options_ = $6;
    $$->create_generic_options_ = $7;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

fdw_option:
    error fdw_option { $$ = $2; } |
HANDLER handler_name {
    $$ = new FdwOption();
    $$->case_idx_ = CASE0;
    $$->handler_name_ = $2;
} 
 | NO HANDLER {
    $$ = new FdwOption();
    $$->case_idx_ = CASE1;
} 
 | VALIDATOR handler_name {
    $$ = new FdwOption();
    $$->case_idx_ = CASE2;
    $$->handler_name_ = $2;
} 
 | NO VALIDATOR {
    $$ = new FdwOption();
    $$->case_idx_ = CASE3;
} 
 ;

fdw_options:
    error fdw_options { $$ = $2; } |
fdw_option {
    $$ = new FdwOptions();
    $$->case_idx_ = CASE0;
    $$->fdw_option_ = $1;
} 
 | fdw_options fdw_option {
    $$ = new FdwOptions();
    $$->case_idx_ = CASE1;
    $$->fdw_options_ = $1;
    $$->fdw_option_ = $2;
} 
 ;

opt_fdw_options:
    error opt_fdw_options { $$ = $2; } |
fdw_options {
    $$ = new OptFdwOptions();
    $$->case_idx_ = CASE0;
    $$->fdw_options_ = $1;
} 
 |  {
    $$ = new OptFdwOptions();
    $$->case_idx_ = CASE1;
} 
 ;

alterfdwstmt:
    error alterfdwstmt { $$ = $2; } |
ALTER FOREIGN DATA WRAPPER name opt_fdw_options alter_generic_options {
    $$ = new Alterfdwstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $5;
    $$->opt_fdw_options_ = $6;
    $$->alter_generic_options_ = $7;
} 
 | ALTER FOREIGN DATA WRAPPER name fdw_options {
    $$ = new Alterfdwstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $5;
    $$->fdw_options_ = $6;
} 
 ;

create_generic_options:
    error create_generic_options { $$ = $2; } |
OPTIONS OP_LP generic_option_list OP_RP {
    $$ = new CreateGenericOptions();
    $$->case_idx_ = CASE0;
    $$->generic_option_list_ = $3;
} 
 |  {
    $$ = new CreateGenericOptions();
    $$->case_idx_ = CASE1;
} 
 ;

generic_option_list:
    error generic_option_list { $$ = $2; } |
generic_option_elem {
    $$ = new GenericOptionList();
    $$->case_idx_ = CASE0;
    $$->generic_option_elem_ = $1;
} 
 | generic_option_list OP_COMMA generic_option_elem {
    $$ = new GenericOptionList();
    $$->case_idx_ = CASE1;
    $$->generic_option_list_ = $1;
    $$->generic_option_elem_ = $3;
} 
 ;

alter_generic_options:
    error alter_generic_options { $$ = $2; } |
OPTIONS    OP_LP alter_generic_option_list OP_RP {
    $$ = new AlterGenericOptions();
    $$->case_idx_ = CASE0;
    $$->alter_generic_option_list_ = $3;
} 
 ;

alter_generic_option_list:
    error alter_generic_option_list { $$ = $2; } |
alter_generic_option_elem {
    $$ = new AlterGenericOptionList();
    $$->case_idx_ = CASE0;
    $$->alter_generic_option_elem_ = $1;
} 
 | alter_generic_option_list OP_COMMA alter_generic_option_elem {
    $$ = new AlterGenericOptionList();
    $$->case_idx_ = CASE1;
    $$->alter_generic_option_list_ = $1;
    $$->alter_generic_option_elem_ = $3;
} 
 ;

alter_generic_option_elem:
    error alter_generic_option_elem { $$ = $2; } |
generic_option_elem {
    $$ = new AlterGenericOptionElem();
    $$->case_idx_ = CASE0;
    $$->generic_option_elem_ = $1;
} 
 | SET generic_option_elem {
    $$ = new AlterGenericOptionElem();
    $$->case_idx_ = CASE1;
    $$->generic_option_elem_ = $2;
} 
 | ADD generic_option_elem {
    $$ = new AlterGenericOptionElem();
    $$->case_idx_ = CASE2;
    $$->generic_option_elem_ = $2;
} 
 | DROP generic_option_name {
    $$ = new AlterGenericOptionElem();
    $$->case_idx_ = CASE3;
    $$->generic_option_name_ = $2;
} 
 ;

generic_option_elem:
    error generic_option_elem { $$ = $2; } |
generic_option_name generic_option_arg {
    $$ = new GenericOptionElem();
    $$->case_idx_ = CASE0;
    $$->generic_option_name_ = $1;
    $$->generic_option_arg_ = $2;
} 
 ;

generic_option_name:
    error generic_option_name { $$ = $2; } |
collabel {
    $$ = new GenericOptionName();
    $$->case_idx_ = CASE0;
    $$->collabel_ = $1;
} 
 ;

generic_option_arg:
    error generic_option_arg { $$ = $2; } |
sconst {
    $$ = new GenericOptionArg();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 ;

createforeignserverstmt:
    error createforeignserverstmt { $$ = $2; } |
CREATE SERVER name opt_type opt_foreign_server_version FOREIGN DATA WRAPPER name create_generic_options {
    $$ = new Createforeignserverstmt();
    $$->case_idx_ = CASE0;
    $$->name_1_ = $3;
    $$->opt_type_ = $4;
    $$->opt_foreign_server_version_ = $5;
    $$->name_2_ = $9;
    $$->create_generic_options_ = $10;

    if($$){
        auto tmp1= $$->name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE SERVER IF NOT EXISTS name opt_type opt_foreign_server_version FOREIGN DATA WRAPPER name create_generic_options {
    $$ = new Createforeignserverstmt();
    $$->case_idx_ = CASE1;
    $$->name_1_ = $6;
    $$->opt_type_ = $7;
    $$->opt_foreign_server_version_ = $8;
    $$->name_2_ = $12;
    $$->create_generic_options_ = $13;
    if($$){
        auto tmp1= $$->name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

opt_type:
    error opt_type { $$ = $2; } |
TYPE sconst {
    $$ = new OptType();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $2;
} 
 |  {
    $$ = new OptType();
    $$->case_idx_ = CASE1;
} 
 ;

foreign_server_version:
    error foreign_server_version { $$ = $2; } |
VERSION sconst {
    $$ = new ForeignServerVersion();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $2;
} 
 | VERSION NULL {
    $$ = new ForeignServerVersion();
    $$->case_idx_ = CASE1;
} 
 ;

opt_foreign_server_version:
    error opt_foreign_server_version { $$ = $2; } |
foreign_server_version {
    $$ = new OptForeignServerVersion();
    $$->case_idx_ = CASE0;
    $$->foreign_server_version_ = $1;
} 
 |  {
    $$ = new OptForeignServerVersion();
    $$->case_idx_ = CASE1;
} 
 ;

alterforeignserverstmt:
    error alterforeignserverstmt { $$ = $2; } |
ALTER SERVER name foreign_server_version alter_generic_options {
    $$ = new Alterforeignserverstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->foreign_server_version_ = $4;
    $$->alter_generic_options_ = $5;
} 
 | ALTER SERVER name foreign_server_version {
    $$ = new Alterforeignserverstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
    $$->foreign_server_version_ = $4;
} 
 | ALTER SERVER name alter_generic_options {
    $$ = new Alterforeignserverstmt();
    $$->case_idx_ = CASE2;
    $$->name_ = $3;
    $$->alter_generic_options_ = $4;
} 
 ;

createforeigntablestmt:
    error createforeigntablestmt { $$ = $2; } |
CREATE FOREIGN TABLE qualified_name OP_LP opttableelementlist OP_RP optinherit SERVER name create_generic_options {
    $$ = new Createforeigntablestmt();
    $$->case_idx_ = CASE0;
    $$->qualified_name_1_ = $4;
    $$->opttableelementlist_ = $6;
    $$->optinherit_ = $8;
    $$->name_ = $10;
    $$->create_generic_options_ = $11;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE FOREIGN TABLE IF NOT EXISTS qualified_name OP_LP opttableelementlist OP_RP optinherit SERVER name create_generic_options {
    $$ = new Createforeigntablestmt();
    $$->case_idx_ = CASE1;
    $$->qualified_name_1_ = $7;
    $$->opttableelementlist_ = $9;
    $$->optinherit_ = $11;
    $$->name_ = $13;
    $$->create_generic_options_ = $14;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE FOREIGN TABLE qualified_name PARTITION OF qualified_name opttypedtableelementlist partitionboundspec SERVER name create_generic_options {
    $$ = new Createforeigntablestmt();
    $$->case_idx_ = CASE2;
    $$->qualified_name_1_ = $4;
    $$->qualified_name_2_ = $7;
    $$->opttypedtableelementlist_ = $8;
    $$->partitionboundspec_ = $9;
    $$->name_ = $11;
    $$->create_generic_options_ = $12;

    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE FOREIGN TABLE IF NOT EXISTS qualified_name PARTITION OF qualified_name opttypedtableelementlist partitionboundspec SERVER name create_generic_options {
    $$ = new Createforeigntablestmt();
    $$->case_idx_ = CASE3;
    $$->qualified_name_1_ = $7;
    $$->qualified_name_2_ = $10;
    $$->opttypedtableelementlist_ = $11;
    $$->partitionboundspec_ = $12;
    $$->name_ = $14;
    $$->create_generic_options_ = $15;
    if($$){
        auto tmp1= $$->qualified_name_1_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

importforeignschemastmt:
    error importforeignschemastmt { $$ = $2; } |
IMPORT FOREIGN SCHEMA name import_qualification FROM SERVER name INTO name create_generic_options {
    $$ = new Importforeignschemastmt();
    $$->case_idx_ = CASE0;
    $$->name_1_ = $4;
    $$->import_qualification_ = $5;
    $$->name_2_ = $8;
    $$->name_3_ = $10;
    $$->create_generic_options_ = $11;
} 
 ;

import_qualification_type:
    error import_qualification_type { $$ = $2; } |
LIMIT TO {
    $$ = new ImportQualificationType();
    $$->case_idx_ = CASE0;
} 
 | EXCEPT {
    $$ = new ImportQualificationType();
    $$->case_idx_ = CASE1;
} 
 ;

import_qualification:
    error import_qualification { $$ = $2; } |
import_qualification_type OP_LP relation_expr_list OP_RP {
    $$ = new ImportQualification();
    $$->case_idx_ = CASE0;
    $$->import_qualification_type_ = $1;
    $$->relation_expr_list_ = $3;
} 
 |  {
    $$ = new ImportQualification();
    $$->case_idx_ = CASE1;
} 
 ;

createusermappingstmt:
    error createusermappingstmt { $$ = $2; } |
CREATE USER MAPPING FOR auth_ident SERVER name create_generic_options {
    $$ = new Createusermappingstmt();
    $$->case_idx_ = CASE0;
    $$->auth_ident_ = $5;
    $$->name_ = $7;
    $$->create_generic_options_ = $8;

    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE USER MAPPING IF NOT EXISTS FOR auth_ident SERVER name create_generic_options {
    $$ = new Createusermappingstmt();
    $$->case_idx_ = CASE1;
    $$->auth_ident_ = $8;
    $$->name_ = $10;
    $$->create_generic_options_ = $11;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

auth_ident:
    error auth_ident { $$ = $2; } |
rolespec {
    $$ = new AuthIdent();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $1;
} 
 | USER {
    $$ = new AuthIdent();
    $$->case_idx_ = CASE1;
} 
 ;

dropusermappingstmt:
    error dropusermappingstmt { $$ = $2; } |
DROP USER MAPPING FOR auth_ident SERVER name {
    $$ = new Dropusermappingstmt();
    $$->case_idx_ = CASE0;
    $$->auth_ident_ = $5;
    $$->name_ = $7;
} 
 | DROP USER MAPPING IF EXISTS FOR auth_ident SERVER name {
    $$ = new Dropusermappingstmt();
    $$->case_idx_ = CASE1;
    $$->auth_ident_ = $7;
    $$->name_ = $9;
} 
 ;

alterusermappingstmt:
    error alterusermappingstmt { $$ = $2; } |
ALTER USER MAPPING FOR auth_ident SERVER name alter_generic_options {
    $$ = new Alterusermappingstmt();
    $$->case_idx_ = CASE0;
    $$->auth_ident_ = $5;
    $$->name_ = $7;
    $$->alter_generic_options_ = $8;
} 
 ;

createpolicystmt:
    error createpolicystmt { $$ = $2; } |
CREATE POLICY name ON qualified_name rowsecuritydefaultpermissive rowsecuritydefaultforcmd rowsecuritydefaulttorole rowsecurityoptionalexpr rowsecurityoptionalwithcheck {
    $$ = new Createpolicystmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->qualified_name_ = $5;
    $$->rowsecuritydefaultpermissive_ = $6;
    $$->rowsecuritydefaultforcmd_ = $7;
    $$->rowsecuritydefaulttorole_ = $8;
    $$->rowsecurityoptionalexpr_ = $9;
    $$->rowsecurityoptionalwithcheck_ = $10;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

alterpolicystmt:
    error alterpolicystmt { $$ = $2; } |
ALTER POLICY name ON qualified_name rowsecurityoptionaltorole rowsecurityoptionalexpr rowsecurityoptionalwithcheck {
    $$ = new Alterpolicystmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->qualified_name_ = $5;
    $$->rowsecurityoptionaltorole_ = $6;
    $$->rowsecurityoptionalexpr_ = $7;
    $$->rowsecurityoptionalwithcheck_ = $8;
} 
 ;

rowsecurityoptionalexpr:
    error rowsecurityoptionalexpr { $$ = $2; } |
USING OP_LP a_expr OP_RP {
    $$ = new Rowsecurityoptionalexpr();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
} 
 |  {
    $$ = new Rowsecurityoptionalexpr();
    $$->case_idx_ = CASE1;
} 
 ;

rowsecurityoptionalwithcheck:
    error rowsecurityoptionalwithcheck { $$ = $2; } |
WITH CHECK OP_LP a_expr OP_RP {
    $$ = new Rowsecurityoptionalwithcheck();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $4;
} 
 |  {
    $$ = new Rowsecurityoptionalwithcheck();
    $$->case_idx_ = CASE1;
} 
 ;

rowsecuritydefaulttorole:
    error rowsecuritydefaulttorole { $$ = $2; } |
TO role_list {
    $$ = new Rowsecuritydefaulttorole();
    $$->case_idx_ = CASE0;
    $$->role_list_ = $2;
} 
 |  {
    $$ = new Rowsecuritydefaulttorole();
    $$->case_idx_ = CASE1;
} 
 ;

rowsecurityoptionaltorole:
    error rowsecurityoptionaltorole { $$ = $2; } |
TO role_list {
    $$ = new Rowsecurityoptionaltorole();
    $$->case_idx_ = CASE0;
    $$->role_list_ = $2;
} 
 |  {
    $$ = new Rowsecurityoptionaltorole();
    $$->case_idx_ = CASE1;
} 
 ;

rowsecuritydefaultpermissive:
    error rowsecuritydefaultpermissive { $$ = $2; } |
AS ident {
    $$ = new Rowsecuritydefaultpermissive();
    $$->case_idx_ = CASE0;
    $$->ident_ = $2;
} 
 |  {
    $$ = new Rowsecuritydefaultpermissive();
    $$->case_idx_ = CASE1;
} 
 ;

rowsecuritydefaultforcmd:
    error rowsecuritydefaultforcmd { $$ = $2; } |
FOR row_security_cmd {
    $$ = new Rowsecuritydefaultforcmd();
    $$->case_idx_ = CASE0;
    $$->row_security_cmd_ = $2;
} 
 |  {
    $$ = new Rowsecuritydefaultforcmd();
    $$->case_idx_ = CASE1;
} 
 ;

row_security_cmd:
    error row_security_cmd { $$ = $2; } |
ALL {
    $$ = new RowSecurityCmd();
    $$->case_idx_ = CASE0;
} 
 | SELECT {
    $$ = new RowSecurityCmd();
    $$->case_idx_ = CASE1;
} 
 | INSERT {
    $$ = new RowSecurityCmd();
    $$->case_idx_ = CASE2;
} 
 | UPDATE {
    $$ = new RowSecurityCmd();
    $$->case_idx_ = CASE3;
} 
 | DELETE {
    $$ = new RowSecurityCmd();
    $$->case_idx_ = CASE4;
} 
 ;

createamstmt:
    error createamstmt { $$ = $2; } |
CREATE ACCESS METHOD name TYPE am_type HANDLER handler_name {
    $$ = new Createamstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $4;
    $$->am_type_ = $6;
    $$->handler_name_ = $8;
} 
 ;

am_type:
    error am_type { $$ = $2; } |
INDEX {
    $$ = new AmType();
    $$->case_idx_ = CASE0;
} 
 | TABLE {
    $$ = new AmType();
    $$->case_idx_ = CASE1;
} 
 ;

createtrigstmt:
    error createtrigstmt { $$ = $2; } |
CREATE opt_or_replace TRIGGER name triggeractiontime triggerevents ON qualified_name triggerreferencing triggerforspec triggerwhen EXECUTE function_or_procedure func_name OP_LP triggerfuncargs OP_RP {
    $$ = new Createtrigstmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->name_ = $4;
    $$->triggeractiontime_ = $5;
    $$->triggerevents_ = $6;
    $$->qualified_name_ = $8;
    $$->triggerreferencing_ = $9;
    $$->triggerforspec_ = $10;
    $$->triggerwhen_ = $11;
    $$->function_or_procedure_ = $13;
    $$->func_name_ = $14;
    $$->triggerfuncargs_ = $16;

    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_or_replace CONSTRAINT TRIGGER name AFTER triggerevents ON qualified_name optconstrfromtable constraintattributespec FOR EACH ROW triggerwhen EXECUTE function_or_procedure func_name OP_LP triggerfuncargs OP_RP {
    $$ = new Createtrigstmt();
    $$->case_idx_ = CASE1;
    $$->opt_or_replace_ = $2;
    $$->name_ = $5;
    $$->triggerevents_ = $7;
    $$->qualified_name_ = $9;
    $$->optconstrfromtable_ = $10;
    $$->constraintattributespec_ = $11;
    $$->triggerwhen_ = $15;
    $$->function_or_procedure_ = $17;
    $$->func_name_ = $18;
    $$->triggerfuncargs_ = $20;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

triggeractiontime:
    error triggeractiontime { $$ = $2; } |
BEFORE {
    $$ = new Triggeractiontime();
    $$->case_idx_ = CASE0;
} 
 | AFTER {
    $$ = new Triggeractiontime();
    $$->case_idx_ = CASE1;
} 
 | INSTEAD OF {
    $$ = new Triggeractiontime();
    $$->case_idx_ = CASE2;
} 
 ;

triggerevents:
    error triggerevents { $$ = $2; } |
triggeroneevent {
    $$ = new Triggerevents();
    $$->case_idx_ = CASE0;
    $$->triggeroneevent_ = $1;
} 
 | triggerevents OR triggeroneevent {
    $$ = new Triggerevents();
    $$->case_idx_ = CASE1;
    $$->triggerevents_ = $1;
    $$->triggeroneevent_ = $3;
} 
 ;

triggeroneevent:
    error triggeroneevent { $$ = $2; } |
INSERT {
    $$ = new Triggeroneevent();
    $$->case_idx_ = CASE0;
} 
 | DELETE {
    $$ = new Triggeroneevent();
    $$->case_idx_ = CASE1;
} 
 | UPDATE {
    $$ = new Triggeroneevent();
    $$->case_idx_ = CASE2;
} 
 | UPDATE OF columnlist {
    $$ = new Triggeroneevent();
    $$->case_idx_ = CASE3;
    $$->columnlist_ = $3;
} 
 | TRUNCATE {
    $$ = new Triggeroneevent();
    $$->case_idx_ = CASE4;
} 
 ;

triggerreferencing:
    error triggerreferencing { $$ = $2; } |
REFERENCING triggertransitions {
    $$ = new Triggerreferencing();
    $$->case_idx_ = CASE0;
    $$->triggertransitions_ = $2;
} 
 |  {
    $$ = new Triggerreferencing();
    $$->case_idx_ = CASE1;
} 
 ;

triggertransitions:
    error triggertransitions { $$ = $2; } |
triggertransition {
    $$ = new Triggertransitions();
    $$->case_idx_ = CASE0;
    $$->triggertransition_ = $1;
} 
 | triggertransitions triggertransition {
    $$ = new Triggertransitions();
    $$->case_idx_ = CASE1;
    $$->triggertransitions_ = $1;
    $$->triggertransition_ = $2;
} 
 ;

triggertransition:
    error triggertransition { $$ = $2; } |
transitionoldornew transitionrowortable opt_as transitionrelname {
    $$ = new Triggertransition();
    $$->case_idx_ = CASE0;
    $$->transitionoldornew_ = $1;
    $$->transitionrowortable_ = $2;
    $$->opt_as_ = $3;
    $$->transitionrelname_ = $4;
} 
 ;

transitionoldornew:
    error transitionoldornew { $$ = $2; } |
NEW {
    $$ = new Transitionoldornew();
    $$->case_idx_ = CASE0;
} 
 | OLD {
    $$ = new Transitionoldornew();
    $$->case_idx_ = CASE1;
} 
 ;

transitionrowortable:
    error transitionrowortable { $$ = $2; } |
TABLE {
    $$ = new Transitionrowortable();
    $$->case_idx_ = CASE0;
} 
 | ROW {
    $$ = new Transitionrowortable();
    $$->case_idx_ = CASE1;
} 
 ;

transitionrelname:
    error transitionrelname { $$ = $2; } |
colid {
    $$ = new Transitionrelname();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 ;

triggerforspec:
    error triggerforspec { $$ = $2; } |
FOR triggerforopteach triggerforyype {
    $$ = new Triggerforspec();
    $$->case_idx_ = CASE0;
    $$->triggerforopteach_ = $2;
    $$->triggerforyype_ = $3;
} 
 |  {
    $$ = new Triggerforspec();
    $$->case_idx_ = CASE1;
} 
 ;

triggerforopteach:
    error triggerforopteach { $$ = $2; } |
EACH {
    $$ = new Triggerforopteach();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new Triggerforopteach();
    $$->case_idx_ = CASE1;
} 
 ;

triggerforyype:
    error triggerforyype { $$ = $2; } |
ROW {
    $$ = new Triggerforyype();
    $$->case_idx_ = CASE0;
} 
 | STATEMENT {
    $$ = new Triggerforyype();
    $$->case_idx_ = CASE1;
} 
 ;

triggerwhen:
    error triggerwhen { $$ = $2; } |
WHEN OP_LP a_expr OP_RP {
    $$ = new Triggerwhen();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
} 
 |  {
    $$ = new Triggerwhen();
    $$->case_idx_ = CASE1;
} 
 ;

function_or_procedure:
    error function_or_procedure { $$ = $2; } |
FUNCTION {
    $$ = new FunctionOrProcedure();
    $$->case_idx_ = CASE0;
} 
 | PROCEDURE {
    $$ = new FunctionOrProcedure();
    $$->case_idx_ = CASE1;
} 
 ;

triggerfuncargs:
    error triggerfuncargs { $$ = $2; } |
triggerfuncarg {
    $$ = new Triggerfuncargs();
    $$->case_idx_ = CASE0;
    $$->triggerfuncarg_ = $1;
} 
 | triggerfuncargs OP_COMMA triggerfuncarg {
    $$ = new Triggerfuncargs();
    $$->case_idx_ = CASE1;
    $$->triggerfuncargs_ = $1;
    $$->triggerfuncarg_ = $3;
} 
 |  {
    $$ = new Triggerfuncargs();
    $$->case_idx_ = CASE2;
} 
 ;

triggerfuncarg:
    error triggerfuncarg { $$ = $2; } |
iconst {
    $$ = new Triggerfuncarg();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $1;
} 
 | fconst {
    $$ = new Triggerfuncarg();
    $$->case_idx_ = CASE1;
    $$->fconst_ = $1;
} 
 | sconst {
    $$ = new Triggerfuncarg();
    $$->case_idx_ = CASE2;
    $$->sconst_ = $1;
} 
 | collabel {
    $$ = new Triggerfuncarg();
    $$->case_idx_ = CASE3;
    $$->collabel_ = $1;
} 
 ;

optconstrfromtable:
    error optconstrfromtable { $$ = $2; } |
FROM qualified_name {
    $$ = new Optconstrfromtable();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $2;
} 
 |  {
    $$ = new Optconstrfromtable();
    $$->case_idx_ = CASE1;
} 
 ;

constraintattributespec:
    error constraintattributespec { $$ = $2; } |
 {
    $$ = new Constraintattributespec();
    $$->case_idx_ = CASE0;
} 
 | constraintattributespec constraintattributeelem {
    $$ = new Constraintattributespec();
    $$->case_idx_ = CASE1;
    $$->constraintattributespec_ = $1;
    $$->constraintattributeelem_ = $2;
} 
 ;

constraintattributeelem:
    error constraintattributeelem { $$ = $2; } |
NOT DEFERRABLE {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE0;
} 
 | DEFERRABLE {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE1;
} 
 | INITIALLY IMMEDIATE {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE2;
} 
 | INITIALLY DEFERRED {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE3;
} 
 | NOT VALID {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE4;
} 
 | NO INHERIT {
    $$ = new Constraintattributeelem();
    $$->case_idx_ = CASE5;
} 
 ;

createeventtrigstmt:
    error createeventtrigstmt { $$ = $2; } |
CREATE EVENT TRIGGER name ON collabel EXECUTE function_or_procedure func_name OP_LP OP_RP {
    $$ = new Createeventtrigstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $4;
    $$->collabel_ = $6;
    $$->function_or_procedure_ = $8;
    $$->func_name_ = $9;

    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE EVENT TRIGGER name ON collabel WHEN event_trigger_when_list EXECUTE function_or_procedure func_name OP_LP OP_RP {
    $$ = new Createeventtrigstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $4;
    $$->collabel_ = $6;
    $$->event_trigger_when_list_ = $8;
    $$->function_or_procedure_ = $10;
    $$->func_name_ = $11;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

event_trigger_when_list:
    error event_trigger_when_list { $$ = $2; } |
event_trigger_when_item {
    $$ = new EventTriggerWhenList();
    $$->case_idx_ = CASE0;
    $$->event_trigger_when_item_ = $1;
} 
 | event_trigger_when_list AND event_trigger_when_item {
    $$ = new EventTriggerWhenList();
    $$->case_idx_ = CASE1;
    $$->event_trigger_when_list_ = $1;
    $$->event_trigger_when_item_ = $3;
} 
 ;

event_trigger_when_item:
    error event_trigger_when_item { $$ = $2; } |
colid IN OP_LP event_trigger_value_list OP_RP {
    $$ = new EventTriggerWhenItem();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->event_trigger_value_list_ = $4;
} 
 ;

event_trigger_value_list:
    error event_trigger_value_list { $$ = $2; } |
sconst {
    $$ = new EventTriggerValueList();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | event_trigger_value_list OP_COMMA sconst {
    $$ = new EventTriggerValueList();
    $$->case_idx_ = CASE1;
    $$->event_trigger_value_list_ = $1;
    $$->sconst_ = $3;
} 
 ;

altereventtrigstmt:
    error altereventtrigstmt { $$ = $2; } |
ALTER EVENT TRIGGER name enable_trigger {
    $$ = new Altereventtrigstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $4;
    $$->enable_trigger_ = $5;
} 
 ;

enable_trigger:
    error enable_trigger { $$ = $2; } |
ENABLE {
    $$ = new EnableTrigger();
    $$->case_idx_ = CASE0;
} 
 | ENABLE REPLICA {
    $$ = new EnableTrigger();
    $$->case_idx_ = CASE1;
} 
 | ENABLE ALWAYS {
    $$ = new EnableTrigger();
    $$->case_idx_ = CASE2;
} 
 | DISABLE {
    $$ = new EnableTrigger();
    $$->case_idx_ = CASE3;
} 
 ;

createassertionstmt:
    error createassertionstmt { $$ = $2; } |
CREATE ASSERTION any_name CHECK OP_LP a_expr OP_RP constraintattributespec {
    $$ = new Createassertionstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->a_expr_ = $6;
    $$->constraintattributespec_ = $8;
    if($$){
        auto tmp1= $$->any_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

definestmt:
    error definestmt { $$ = $2; } |
CREATE opt_or_replace AGGREGATE func_name aggr_args definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->aggr_args_ = $5;
    $$->definition_ = $6;
} 
 | CREATE opt_or_replace AGGREGATE func_name old_aggr_definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE1;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->old_aggr_definition_ = $5;
} 
 | CREATE OPERATOR any_operator definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE2;
    $$->any_operator_ = $3;
    $$->definition_ = $4;
} 
 | CREATE TYPE any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE3;
    $$->any_name_1_ = $3;
    $$->definition_ = $4;
} 
 | CREATE TYPE any_name {
    $$ = new Definestmt();
    $$->case_idx_ = CASE4;
    $$->any_name_1_ = $3;
} 
 | CREATE TYPE any_name AS OP_LP opttablefuncelementlist OP_RP {
    $$ = new Definestmt();
    $$->case_idx_ = CASE5;
    $$->any_name_1_ = $3;
    $$->opttablefuncelementlist_ = $6;
} 
 | CREATE TYPE any_name AS ENUM OP_LP opt_enum_val_list OP_RP {
    $$ = new Definestmt();
    $$->case_idx_ = CASE6;
    $$->any_name_1_ = $3;
    $$->opt_enum_val_list_ = $7;
} 
 | CREATE TYPE any_name AS RANGE definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE7;
    $$->any_name_1_ = $3;
    $$->definition_ = $6;
} 
 | CREATE TEXT SEARCH PARSER any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE8;
    $$->any_name_1_ = $5;
    $$->definition_ = $6;
} 
 | CREATE TEXT SEARCH DICTIONARY any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE9;
    $$->any_name_1_ = $5;
    $$->definition_ = $6;
} 
 | CREATE TEXT SEARCH TEMPLATE any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE10;
    $$->any_name_1_ = $5;
    $$->definition_ = $6;
} 
 | CREATE TEXT SEARCH CONFIGURATION any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE11;
    $$->any_name_1_ = $5;
    $$->definition_ = $6;
} 
 | CREATE COLLATION any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE12;
    $$->any_name_1_ = $3;
    $$->definition_ = $4;
} 
 | CREATE COLLATION IF NOT EXISTS any_name definition {
    $$ = new Definestmt();
    $$->case_idx_ = CASE13;
    $$->any_name_1_ = $6;
    $$->definition_ = $7;
} 
 | CREATE COLLATION any_name FROM any_name {
    $$ = new Definestmt();
    $$->case_idx_ = CASE14;
    $$->any_name_1_ = $3;
    $$->any_name_2_ = $5;
} 
 | CREATE COLLATION IF NOT EXISTS any_name FROM any_name {
    $$ = new Definestmt();
    $$->case_idx_ = CASE15;
    $$->any_name_1_ = $6;
    $$->any_name_2_ = $8;
} 
 ;

definition:
    error definition { $$ = $2; } |
OP_LP def_list OP_RP {
    $$ = new Definition();
    $$->case_idx_ = CASE0;
    $$->def_list_ = $2;
} 
 ;

def_list:
    error def_list { $$ = $2; } |
def_elem {
    $$ = new DefList();
    $$->case_idx_ = CASE0;
    $$->def_elem_ = $1;
} 
 | def_list OP_COMMA def_elem {
    $$ = new DefList();
    $$->case_idx_ = CASE1;
    $$->def_list_ = $1;
    $$->def_elem_ = $3;
} 
 ;

def_elem:
    error def_elem { $$ = $2; } |
collabel OP_EQUAL def_arg {
    $$ = new DefElem();
    $$->case_idx_ = CASE0;
    $$->collabel_ = $1;
    $$->def_arg_ = $3;
} 
 | collabel {
    $$ = new DefElem();
    $$->case_idx_ = CASE1;
    $$->collabel_ = $1;
} 
 ;

def_arg:
    error def_arg { $$ = $2; } |
func_type {
    $$ = new DefArg();
    $$->case_idx_ = CASE0;
    $$->func_type_ = $1;
} 
 | reserved_keyword {
    $$ = new DefArg();
    $$->case_idx_ = CASE1;
    $$->reserved_keyword_ = $1;
} 
 | qual_all_op {
    $$ = new DefArg();
    $$->case_idx_ = CASE2;
    $$->qual_all_op_ = $1;
} 
 | numericonly {
    $$ = new DefArg();
    $$->case_idx_ = CASE3;
    $$->numericonly_ = $1;
} 
 | sconst {
    $$ = new DefArg();
    $$->case_idx_ = CASE4;
    $$->sconst_ = $1;
} 
 | NONE {
    $$ = new DefArg();
    $$->case_idx_ = CASE5;
} 
 ;

old_aggr_definition:
    error old_aggr_definition { $$ = $2; } |
OP_LP old_aggr_list OP_RP {
    $$ = new OldAggrDefinition();
    $$->case_idx_ = CASE0;
    $$->old_aggr_list_ = $2;
} 
 ;

old_aggr_list:
    error old_aggr_list { $$ = $2; } |
old_aggr_elem {
    $$ = new OldAggrList();
    $$->case_idx_ = CASE0;
    $$->old_aggr_elem_ = $1;
} 
 | old_aggr_list OP_COMMA old_aggr_elem {
    $$ = new OldAggrList();
    $$->case_idx_ = CASE1;
    $$->old_aggr_list_ = $1;
    $$->old_aggr_elem_ = $3;
} 
 ;

old_aggr_elem:
    error old_aggr_elem { $$ = $2; } |
ident OP_EQUAL def_arg {
    $$ = new OldAggrElem();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->def_arg_ = $3;
} 
 ;

opt_enum_val_list:
    error opt_enum_val_list { $$ = $2; } |
enum_val_list {
    $$ = new OptEnumValList();
    $$->case_idx_ = CASE0;
    $$->enum_val_list_ = $1;
} 
 |  {
    $$ = new OptEnumValList();
    $$->case_idx_ = CASE1;
} 
 ;

enum_val_list:
    error enum_val_list { $$ = $2; } |
sconst {
    $$ = new EnumValList();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | enum_val_list OP_COMMA sconst {
    $$ = new EnumValList();
    $$->case_idx_ = CASE1;
    $$->enum_val_list_ = $1;
    $$->sconst_ = $3;
} 
 ;

alterenumstmt:
    error alterenumstmt { $$ = $2; } |
ALTER TYPE any_name ADD VALUE opt_if_not_exists sconst {
    $$ = new Alterenumstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->opt_if_not_exists_ = $6;
    $$->sconst_1_ = $7;
} 
 | ALTER TYPE any_name ADD VALUE opt_if_not_exists sconst BEFORE sconst {
    $$ = new Alterenumstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $3;
    $$->opt_if_not_exists_ = $6;
    $$->sconst_1_ = $7;
    $$->sconst_2_ = $9;
} 
 | ALTER TYPE any_name ADD VALUE opt_if_not_exists sconst AFTER sconst {
    $$ = new Alterenumstmt();
    $$->case_idx_ = CASE2;
    $$->any_name_ = $3;
    $$->opt_if_not_exists_ = $6;
    $$->sconst_1_ = $7;
    $$->sconst_2_ = $9;
} 
 | ALTER TYPE any_name RENAME VALUE sconst TO sconst {
    $$ = new Alterenumstmt();
    $$->case_idx_ = CASE3;
    $$->any_name_ = $3;
    $$->sconst_1_ = $6;
    $$->sconst_2_ = $8;
} 
 ;

opt_if_not_exists:
    error opt_if_not_exists { $$ = $2; } |
IF NOT EXISTS {
    $$ = new OptIfNotExists();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptIfNotExists();
    $$->case_idx_ = CASE1;
} 
 ;

createopclassstmt:
    error createopclassstmt { $$ = $2; } |
CREATE OPERATOR CLASS any_name opt_default FOR TYPE typename USING name opt_opfamily AS opclass_item_list {
    $$ = new Createopclassstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $4;
    $$->opt_default_ = $5;
    $$->typename_ = $8;
    $$->name_ = $10;
    $$->opt_opfamily_ = $11;
    $$->opclass_item_list_ = $13;
} 
 ;

opclass_item_list:
    error opclass_item_list { $$ = $2; } |
opclass_item {
    $$ = new OpclassItemList();
    $$->case_idx_ = CASE0;
    $$->opclass_item_ = $1;
} 
 | opclass_item_list OP_COMMA opclass_item {
    $$ = new OpclassItemList();
    $$->case_idx_ = CASE1;
    $$->opclass_item_list_ = $1;
    $$->opclass_item_ = $3;
} 
 ;

opclass_item:
    error opclass_item { $$ = $2; } |
OPERATOR iconst any_operator opclass_purpose opt_recheck {
    $$ = new OpclassItem();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $2;
    $$->any_operator_ = $3;
    $$->opclass_purpose_ = $4;
    $$->opt_recheck_ = $5;
} 
 | OPERATOR iconst operator_with_argtypes opclass_purpose opt_recheck {
    $$ = new OpclassItem();
    $$->case_idx_ = CASE1;
    $$->iconst_ = $2;
    $$->operator_with_argtypes_ = $3;
    $$->opclass_purpose_ = $4;
    $$->opt_recheck_ = $5;
} 
 | FUNCTION iconst function_with_argtypes {
    $$ = new OpclassItem();
    $$->case_idx_ = CASE2;
    $$->iconst_ = $2;
    $$->function_with_argtypes_ = $3;
} 
 | FUNCTION iconst OP_LP type_list OP_RP function_with_argtypes {
    $$ = new OpclassItem();
    $$->case_idx_ = CASE3;
    $$->iconst_ = $2;
    $$->type_list_ = $4;
    $$->function_with_argtypes_ = $6;
} 
 | STORAGE typename {
    $$ = new OpclassItem();
    $$->case_idx_ = CASE4;
    $$->typename_ = $2;
} 
 ;

opt_default:
    error opt_default { $$ = $2; } |
DEFAULT {
    $$ = new OptDefault();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptDefault();
    $$->case_idx_ = CASE1;
} 
 ;

opt_opfamily:
    error opt_opfamily { $$ = $2; } |
FAMILY any_name {
    $$ = new OptOpfamily();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $2;
} 
 |  {
    $$ = new OptOpfamily();
    $$->case_idx_ = CASE1;
} 
 ;

opclass_purpose:
    error opclass_purpose { $$ = $2; } |
FOR SEARCH {
    $$ = new OpclassPurpose();
    $$->case_idx_ = CASE0;
} 
 | FOR ORDER BY any_name {
    $$ = new OpclassPurpose();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $4;
} 
 |  {
    $$ = new OpclassPurpose();
    $$->case_idx_ = CASE2;
} 
 ;

opt_recheck:
    error opt_recheck { $$ = $2; } |
RECHECK {
    $$ = new OptRecheck();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptRecheck();
    $$->case_idx_ = CASE1;
} 
 ;

createopfamilystmt:
    error createopfamilystmt { $$ = $2; } |
CREATE OPERATOR FAMILY any_name USING name {
    $$ = new Createopfamilystmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $4;
    $$->name_ = $6;
} 
 ;

alteropfamilystmt:
    error alteropfamilystmt { $$ = $2; } |
ALTER OPERATOR FAMILY any_name USING name ADD opclass_item_list {
    $$ = new Alteropfamilystmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->opclass_item_list_ = $8;
} 
 | ALTER OPERATOR FAMILY any_name USING name DROP opclass_drop_list {
    $$ = new Alteropfamilystmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->opclass_drop_list_ = $8;
} 
 ;

opclass_drop_list:
    error opclass_drop_list { $$ = $2; } |
opclass_drop {
    $$ = new OpclassDropList();
    $$->case_idx_ = CASE0;
    $$->opclass_drop_ = $1;
} 
 | opclass_drop_list OP_COMMA opclass_drop {
    $$ = new OpclassDropList();
    $$->case_idx_ = CASE1;
    $$->opclass_drop_list_ = $1;
    $$->opclass_drop_ = $3;
} 
 ;

opclass_drop:
    error opclass_drop { $$ = $2; } |
OPERATOR iconst OP_LP type_list OP_RP {
    $$ = new OpclassDrop();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $2;
    $$->type_list_ = $4;
} 
 | FUNCTION iconst OP_LP type_list OP_RP {
    $$ = new OpclassDrop();
    $$->case_idx_ = CASE1;
    $$->iconst_ = $2;
    $$->type_list_ = $4;
} 
 ;

dropopclassstmt:
    error dropopclassstmt { $$ = $2; } |
DROP OPERATOR CLASS any_name USING name opt_drop_behavior {
    $$ = new Dropopclassstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->opt_drop_behavior_ = $7;
} 
 | DROP OPERATOR CLASS IF EXISTS any_name USING name opt_drop_behavior {
    $$ = new Dropopclassstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $6;
    $$->name_ = $8;
    $$->opt_drop_behavior_ = $9;
} 
 ;

dropopfamilystmt:
    error dropopfamilystmt { $$ = $2; } |
DROP OPERATOR FAMILY any_name USING name opt_drop_behavior {
    $$ = new Dropopfamilystmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->opt_drop_behavior_ = $7;
} 
 | DROP OPERATOR FAMILY IF EXISTS any_name USING name opt_drop_behavior {
    $$ = new Dropopfamilystmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $6;
    $$->name_ = $8;
    $$->opt_drop_behavior_ = $9;
} 
 ;

dropownedstmt:
    error dropownedstmt { $$ = $2; } |
DROP OWNED BY role_list opt_drop_behavior {
    $$ = new Dropownedstmt();
    $$->case_idx_ = CASE0;
    $$->role_list_ = $4;
    $$->opt_drop_behavior_ = $5;
} 
 ;

reassignownedstmt:
    error reassignownedstmt { $$ = $2; } |
REASSIGN OWNED BY role_list TO rolespec {
    $$ = new Reassignownedstmt();
    $$->case_idx_ = CASE0;
    $$->role_list_ = $4;
    $$->rolespec_ = $6;
} 
 ;

dropstmt:
    error dropstmt { $$ = $2; } |
DROP object_type_any_name IF EXISTS any_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE0;
    $$->object_type_any_name_ = $2;
    $$->any_name_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP object_type_any_name any_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE1;
    $$->object_type_any_name_ = $2;
    $$->any_name_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP drop_type_name IF EXISTS name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE2;
    $$->drop_type_name_ = $2;
    $$->name_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP drop_type_name name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE3;
    $$->drop_type_name_ = $2;
    $$->name_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP object_type_name_on_any_name name ON any_name opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE4;
    $$->object_type_name_on_any_name_ = $2;
    $$->name_ = $3;
    $$->any_name_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP object_type_name_on_any_name IF EXISTS name ON any_name opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE5;
    $$->object_type_name_on_any_name_ = $2;
    $$->name_ = $5;
    $$->any_name_ = $7;
    $$->opt_drop_behavior_ = $8;
} 
 | DROP TYPE type_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE6;
    $$->type_name_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP TYPE IF EXISTS type_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE7;
    $$->type_name_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP DOMAIN type_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE8;
    $$->type_name_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP DOMAIN IF EXISTS type_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE9;
    $$->type_name_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP INDEX CONCURRENTLY any_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE10;
    $$->any_name_list_ = $4;
    $$->opt_drop_behavior_ = $5;
} 
 | DROP INDEX CONCURRENTLY IF EXISTS any_name_list opt_drop_behavior {
    $$ = new Dropstmt();
    $$->case_idx_ = CASE11;
    $$->any_name_list_ = $6;
    $$->opt_drop_behavior_ = $7;
} 
 ;

object_type_any_name:
    error object_type_any_name { $$ = $2; } |
TABLE {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE0;
} 
 | SEQUENCE {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE1;
} 
 | VIEW {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE2;
} 
 | MATERIALIZED VIEW {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE3;
} 
 | INDEX {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE4;
} 
 | FOREIGN TABLE {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE5;
} 
 | COLLATION {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE6;
} 
 | CONVERSION {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE7;
} 
 | STATISTICS {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE8;
} 
 | TEXT SEARCH PARSER {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE9;
} 
 | TEXT SEARCH DICTIONARY {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE10;
} 
 | TEXT SEARCH TEMPLATE {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE11;
} 
 | TEXT SEARCH CONFIGURATION {
    $$ = new ObjectTypeAnyName();
    $$->case_idx_ = CASE12;
} 
 ;

object_type_name:
    error object_type_name { $$ = $2; } |
drop_type_name {
    $$ = new ObjectTypeName();
    $$->case_idx_ = CASE0;
    $$->drop_type_name_ = $1;
} 
 | DATABASE {
    $$ = new ObjectTypeName();
    $$->case_idx_ = CASE1;
} 
/*  | ROLE { */
/*     $$ = new ObjectTypeName(); */
/*     $$->case_idx_ = CASE2; */
/* }  */
 | SUBSCRIPTION {
    $$ = new ObjectTypeName();
    $$->case_idx_ = CASE3;
} 
 | TABLESPACE {
    $$ = new ObjectTypeName();
    $$->case_idx_ = CASE4;
} 
 ;

drop_type_name:
    error drop_type_name { $$ = $2; } |
ACCESS METHOD {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE0;
} 
 | EVENT TRIGGER {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE1;
} 
 | EXTENSION {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE2;
} 
 | FOREIGN DATA WRAPPER {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE3;
} 
 | opt_procedural LANGUAGE {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE4;
    $$->opt_procedural_ = $1;
} 
 | PUBLICATION {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE5;
} 
 | SCHEMA {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE6;
} 
 | SERVER {
    $$ = new DropTypeName();
    $$->case_idx_ = CASE7;
} 
 ;

object_type_name_on_any_name:
    error object_type_name_on_any_name { $$ = $2; } |
POLICY {
    $$ = new ObjectTypeNameOnAnyName();
    $$->case_idx_ = CASE0;
} 
 | RULE {
    $$ = new ObjectTypeNameOnAnyName();
    $$->case_idx_ = CASE1;
} 
 | TRIGGER {
    $$ = new ObjectTypeNameOnAnyName();
    $$->case_idx_ = CASE2;
} 
 ;

any_name_list:
    error any_name_list { $$ = $2; } |
any_name {
    $$ = new AnyNameList();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $1;
} 
 | any_name_list OP_COMMA any_name {
    $$ = new AnyNameList();
    $$->case_idx_ = CASE1;
    $$->any_name_list_ = $1;
    $$->any_name_ = $3;
} 
 ;

any_name:
    error any_name { $$ = $2; } |
colid {
    $$ = new AnyName();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;

    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | colid attrs {
    $$ = new AnyName();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->attrs_ = $2;
} 
 ;

attrs:
    error attrs { $$ = $2; } |
OP_DOT attr_name {
    $$ = new Attrs();
    $$->case_idx_ = CASE0;
    $$->attr_name_ = $2;
} 
 | attrs OP_DOT attr_name {
    $$ = new Attrs();
    $$->case_idx_ = CASE1;
    $$->attrs_ = $1;
    $$->attr_name_ = $3;
} 
 ;

type_name_list:
    error type_name_list { $$ = $2; } |
typename {
    $$ = new TypeNameList();
    $$->case_idx_ = CASE0;
    $$->typename_ = $1;
} 
 | type_name_list OP_COMMA typename {
    $$ = new TypeNameList();
    $$->case_idx_ = CASE1;
    $$->type_name_list_ = $1;
    $$->typename_ = $3;
} 
 ;

truncatestmt:
    error truncatestmt { $$ = $2; } |
TRUNCATE opt_table relation_expr_list opt_restart_seqs opt_drop_behavior {
    $$ = new Truncatestmt();
    $$->case_idx_ = CASE0;
    $$->opt_table_ = $2;
    $$->relation_expr_list_ = $3;
    $$->opt_restart_seqs_ = $4;
    $$->opt_drop_behavior_ = $5;
} 
 ;

opt_restart_seqs:
    error opt_restart_seqs { $$ = $2; } |
CONTINUE IDENTITY {
    $$ = new OptRestartSeqs();
    $$->case_idx_ = CASE0;
} 
 | RESTART IDENTITY {
    $$ = new OptRestartSeqs();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptRestartSeqs();
    $$->case_idx_ = CASE2;
} 
 ;

commentstmt:
    error commentstmt { $$ = $2; } |
COMMENT ON object_type_any_name any_name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE0;
    $$->object_type_any_name_ = $3;
    $$->any_name_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON COLUMN any_name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON object_type_name name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE2;
    $$->object_type_name_ = $3;
    $$->name_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON TYPE typename IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE3;
    $$->typename_1_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON DOMAIN typename IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE4;
    $$->typename_1_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON AGGREGATE aggregate_with_argtypes IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE5;
    $$->aggregate_with_argtypes_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON FUNCTION function_with_argtypes IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE6;
    $$->function_with_argtypes_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON OPERATOR operator_with_argtypes IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE7;
    $$->operator_with_argtypes_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON CONSTRAINT name ON any_name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE8;
    $$->name_ = $4;
    $$->any_name_ = $6;
    $$->comment_text_ = $8;
} 
 | COMMENT ON CONSTRAINT name ON DOMAIN any_name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE9;
    $$->name_ = $4;
    $$->any_name_ = $7;
    $$->comment_text_ = $9;
} 
 | COMMENT ON object_type_name_on_any_name name ON any_name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE10;
    $$->object_type_name_on_any_name_ = $3;
    $$->name_ = $4;
    $$->any_name_ = $6;
    $$->comment_text_ = $8;
} 
 | COMMENT ON PROCEDURE procedure_with_argtypes IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE11;
    $$->procedure_with_argtypes_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON ROUTINE procedure_with_argtypes IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE12;
    $$->procedure_with_argtypes_ = $4;
    $$->comment_text_ = $6;
} 
 | COMMENT ON TRANSFORM FOR typename LANGUAGE name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE13;
    $$->typename_1_ = $5;
    $$->name_ = $7;
    $$->comment_text_ = $9;
} 
 | COMMENT ON OPERATOR CLASS any_name USING name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE14;
    $$->any_name_ = $5;
    $$->name_ = $7;
    $$->comment_text_ = $9;
} 
 | COMMENT ON OPERATOR FAMILY any_name USING name IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE15;
    $$->any_name_ = $5;
    $$->name_ = $7;
    $$->comment_text_ = $9;
} 
 | COMMENT ON LARGE OBJECT numericonly IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE16;
    $$->numericonly_ = $5;
    $$->comment_text_ = $7;
} 
 | COMMENT ON CAST OP_LP typename AS typename OP_RP IS comment_text {
    $$ = new Commentstmt();
    $$->case_idx_ = CASE17;
    $$->typename_1_ = $5;
    $$->typename_2_ = $7;
    $$->comment_text_ = $10;
} 
 ;

comment_text:
    error comment_text { $$ = $2; } |
sconst {
    $$ = new CommentText();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | NULL {
    $$ = new CommentText();
    $$->case_idx_ = CASE1;
} 
 ;

seclabelstmt:
    error seclabelstmt { $$ = $2; } |
SECURITY LABEL opt_provider ON object_type_any_name any_name IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE0;
    $$->opt_provider_ = $3;
    $$->object_type_any_name_ = $5;
    $$->any_name_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON COLUMN any_name IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE1;
    $$->opt_provider_ = $3;
    $$->any_name_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON object_type_name name IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE2;
    $$->opt_provider_ = $3;
    $$->object_type_name_ = $5;
    $$->name_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON TYPE typename IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE3;
    $$->opt_provider_ = $3;
    $$->typename_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON DOMAIN typename IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE4;
    $$->opt_provider_ = $3;
    $$->typename_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON AGGREGATE aggregate_with_argtypes IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE5;
    $$->opt_provider_ = $3;
    $$->aggregate_with_argtypes_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON FUNCTION function_with_argtypes IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE6;
    $$->opt_provider_ = $3;
    $$->function_with_argtypes_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON LARGE OBJECT numericonly IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE7;
    $$->opt_provider_ = $3;
    $$->numericonly_ = $7;
    $$->security_label_ = $9;
} 
 | SECURITY LABEL opt_provider ON PROCEDURE procedure_with_argtypes IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE8;
    $$->opt_provider_ = $3;
    $$->procedure_with_argtypes_ = $6;
    $$->security_label_ = $8;
} 
 | SECURITY LABEL opt_provider ON ROUTINE function_with_argtypes IS security_label {
    $$ = new Seclabelstmt();
    $$->case_idx_ = CASE9;
    $$->opt_provider_ = $3;
    $$->function_with_argtypes_ = $6;
    $$->security_label_ = $8;
} 
 ;

opt_provider:
    error opt_provider { $$ = $2; } |
FOR nonreservedword_or_sconst {
    $$ = new OptProvider();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_or_sconst_ = $2;
} 
 |  {
    $$ = new OptProvider();
    $$->case_idx_ = CASE1;
} 
 ;

security_label:
    error security_label { $$ = $2; } |
sconst {
    $$ = new SecurityLabel();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | NULL {
    $$ = new SecurityLabel();
    $$->case_idx_ = CASE1;
} 
 ;

fetchstmt:
    error fetchstmt { $$ = $2; } |
FETCH fetch_args {
    $$ = new Fetchstmt();
    $$->case_idx_ = CASE0;
    $$->fetch_args_ = $2;
} 
 | MOVE fetch_args {
    $$ = new Fetchstmt();
    $$->case_idx_ = CASE1;
    $$->fetch_args_ = $2;
} 
 ;

fetch_args:
    error fetch_args { $$ = $2; } |
cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE0;
    $$->cursor_name_ = $1;
} 
 | from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE1;
    $$->from_in_ = $1;
    $$->cursor_name_ = $2;
} 
 | NEXT opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE2;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | PRIOR opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE3;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | FIRST opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE4;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | LAST opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE5;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | ABSOLUTE signediconst opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE6;
    $$->signediconst_ = $2;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 | RELATIVE signediconst opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE7;
    $$->signediconst_ = $2;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 | signediconst opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE8;
    $$->signediconst_ = $1;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | ALL opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE9;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | FORWARD opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE10;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | FORWARD signediconst opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE11;
    $$->signediconst_ = $2;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 | FORWARD ALL opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE12;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 | BACKWARD opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE13;
    $$->opt_from_in_ = $2;
    $$->cursor_name_ = $3;
} 
 | BACKWARD signediconst opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE14;
    $$->signediconst_ = $2;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 | BACKWARD ALL opt_from_in cursor_name {
    $$ = new FetchArgs();
    $$->case_idx_ = CASE15;
    $$->opt_from_in_ = $3;
    $$->cursor_name_ = $4;
} 
 ;

from_in:
    error from_in { $$ = $2; } |
FROM {
    $$ = new FromIn();
    $$->case_idx_ = CASE0;
} 
 | IN {
    $$ = new FromIn();
    $$->case_idx_ = CASE1;
} 
 ;

opt_from_in:
    error opt_from_in { $$ = $2; } |
from_in {
    $$ = new OptFromIn();
    $$->case_idx_ = CASE0;
    $$->from_in_ = $1;
} 
 |  {
    $$ = new OptFromIn();
    $$->case_idx_ = CASE1;
} 
 ;

grantstmt:
    error grantstmt { $$ = $2; } |
GRANT privileges ON privilege_target TO grantee_list opt_grant_grant_option opt_granted_by {
    $$ = new Grantstmt();
    $$->case_idx_ = CASE0;
    $$->privileges_ = $2;
    $$->privilege_target_ = $4;
    $$->grantee_list_ = $6;
    $$->opt_grant_grant_option_ = $7;
    $$->opt_granted_by_ = $8;
} 
 ;

revokestmt:
    error revokestmt { $$ = $2; } |
REVOKE privileges ON privilege_target FROM grantee_list opt_granted_by opt_drop_behavior {
    $$ = new Revokestmt();
    $$->case_idx_ = CASE0;
    $$->privileges_ = $2;
    $$->privilege_target_ = $4;
    $$->grantee_list_ = $6;
    $$->opt_granted_by_ = $7;
    $$->opt_drop_behavior_ = $8;
} 
 | REVOKE GRANT OPTION FOR privileges ON privilege_target FROM grantee_list opt_granted_by opt_drop_behavior {
    $$ = new Revokestmt();
    $$->case_idx_ = CASE1;
    $$->privileges_ = $5;
    $$->privilege_target_ = $7;
    $$->grantee_list_ = $9;
    $$->opt_granted_by_ = $10;
    $$->opt_drop_behavior_ = $11;
} 
 ;

privileges:
    error privileges { $$ = $2; } |
privilege_list {
    $$ = new Privileges();
    $$->case_idx_ = CASE0;
    $$->privilege_list_ = $1;
} 
 | ALL {
    $$ = new Privileges();
    $$->case_idx_ = CASE1;
} 
 | ALL PRIVILEGES {
    $$ = new Privileges();
    $$->case_idx_ = CASE2;
} 
 | ALL OP_LP columnlist OP_RP {
    $$ = new Privileges();
    $$->case_idx_ = CASE3;
    $$->columnlist_ = $3;
} 
 | ALL PRIVILEGES OP_LP columnlist OP_RP {
    $$ = new Privileges();
    $$->case_idx_ = CASE4;
    $$->columnlist_ = $4;
} 
 ;

privilege_list:
    error privilege_list { $$ = $2; } |
privilege {
    $$ = new PrivilegeList();
    $$->case_idx_ = CASE0;
    $$->privilege_ = $1;
} 
 | privilege_list OP_COMMA privilege {
    $$ = new PrivilegeList();
    $$->case_idx_ = CASE1;
    $$->privilege_list_ = $1;
    $$->privilege_ = $3;
} 
 ;

privilege:
    error privilege { $$ = $2; } |
SELECT opt_column_list {
    $$ = new Privilege();
    $$->case_idx_ = CASE0;
    $$->opt_column_list_ = $2;
} 
 | REFERENCES opt_column_list {
    $$ = new Privilege();
    $$->case_idx_ = CASE1;
    $$->opt_column_list_ = $2;
} 
 | CREATE opt_column_list {
    $$ = new Privilege();
    $$->case_idx_ = CASE2;
    $$->opt_column_list_ = $2;
} 
 | colid opt_column_list {
    $$ = new Privilege();
    $$->case_idx_ = CASE3;
    $$->colid_ = $1;
    $$->opt_column_list_ = $2;
} 
 ;

privilege_target:
    error privilege_target { $$ = $2; } |
qualified_name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE0;
    $$->qualified_name_list_ = $1;
} 
 | TABLE qualified_name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE1;
    $$->qualified_name_list_ = $2;
} 
 | SEQUENCE qualified_name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE2;
    $$->qualified_name_list_ = $2;
} 
 | FOREIGN DATA WRAPPER name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE3;
    $$->name_list_ = $4;
} 
 | FOREIGN SERVER name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE4;
    $$->name_list_ = $3;
} 
 | FUNCTION function_with_argtypes_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE5;
    $$->function_with_argtypes_list_ = $2;
} 
 | PROCEDURE procedure_with_argtypes_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE6;
    $$->procedure_with_argtypes_list_ = $2;
} 
 | ROUTINE procedure_with_argtypes_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE7;
    $$->procedure_with_argtypes_list_ = $2;
} 
 | DATABASE name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE8;
    $$->name_list_ = $2;
} 
 | DOMAIN any_name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE9;
    $$->any_name_list_ = $2;
} 
 | LANGUAGE name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE10;
    $$->name_list_ = $2;
} 
 | LARGE OBJECT numericonly_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE11;
    $$->numericonly_list_ = $3;
} 
 | SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE12;
    $$->name_list_ = $2;
} 
 | TABLESPACE name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE13;
    $$->name_list_ = $2;
} 
 | TYPE any_name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE14;
    $$->any_name_list_ = $2;
} 
 | ALL TABLES IN SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE15;
    $$->name_list_ = $5;
} 
 | ALL SEQUENCES IN SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE16;
    $$->name_list_ = $5;
} 
 | ALL FUNCTIONS IN SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE17;
    $$->name_list_ = $5;
} 
 | ALL PROCEDURES IN SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE18;
    $$->name_list_ = $5;
} 
 | ALL ROUTINES IN SCHEMA name_list {
    $$ = new PrivilegeTarget();
    $$->case_idx_ = CASE19;
    $$->name_list_ = $5;
} 
 ;

grantee_list:
    error grantee_list { $$ = $2; } |
grantee {
    $$ = new GranteeList();
    $$->case_idx_ = CASE0;
    $$->grantee_ = $1;
} 
 | grantee_list OP_COMMA grantee {
    $$ = new GranteeList();
    $$->case_idx_ = CASE1;
    $$->grantee_list_ = $1;
    $$->grantee_ = $3;
} 
 ;

grantee:
    error grantee { $$ = $2; } |
rolespec {
    $$ = new Grantee();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $1;
} 
 | GROUP rolespec {
    $$ = new Grantee();
    $$->case_idx_ = CASE1;
    $$->rolespec_ = $2;
} 
 ;

opt_grant_grant_option:
    error opt_grant_grant_option { $$ = $2; } |
WITH GRANT OPTION {
    $$ = new OptGrantGrantOption();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptGrantGrantOption();
    $$->case_idx_ = CASE1;
} 
 ;

grantrolestmt:
    error grantrolestmt { $$ = $2; } |
GRANT privilege_list TO role_list opt_grant_admin_option opt_granted_by {
    $$ = new Grantrolestmt();
    $$->case_idx_ = CASE0;
    $$->privilege_list_ = $2;
    $$->role_list_ = $4;
    $$->opt_grant_admin_option_ = $5;
    $$->opt_granted_by_ = $6;
} 
 ;

revokerolestmt:
    error revokerolestmt { $$ = $2; } |
REVOKE privilege_list FROM role_list opt_granted_by opt_drop_behavior {
    $$ = new Revokerolestmt();
    $$->case_idx_ = CASE0;
    $$->privilege_list_ = $2;
    $$->role_list_ = $4;
    $$->opt_granted_by_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | REVOKE ADMIN OPTION FOR privilege_list FROM role_list opt_granted_by opt_drop_behavior {
    $$ = new Revokerolestmt();
    $$->case_idx_ = CASE1;
    $$->privilege_list_ = $5;
    $$->role_list_ = $7;
    $$->opt_granted_by_ = $8;
    $$->opt_drop_behavior_ = $9;
} 
 ;

opt_grant_admin_option:
    error opt_grant_admin_option { $$ = $2; } |
WITH ADMIN OPTION {
    $$ = new OptGrantAdminOption();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptGrantAdminOption();
    $$->case_idx_ = CASE1;
} 
 ;

opt_granted_by:
    error opt_granted_by { $$ = $2; } |
GRANTED BY rolespec {
    $$ = new OptGrantedBy();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $3;
} 
 |  {
    $$ = new OptGrantedBy();
    $$->case_idx_ = CASE1;
} 
 ;

alterdefaultprivilegesstmt:
    error alterdefaultprivilegesstmt { $$ = $2; } |
ALTER DEFAULT PRIVILEGES defacloptionlist defaclaction {
    $$ = new Alterdefaultprivilegesstmt();
    $$->case_idx_ = CASE0;
    $$->defacloptionlist_ = $4;
    $$->defaclaction_ = $5;
} 
 ;

defacloptionlist:
    error defacloptionlist { $$ = $2; } |
defacloptionlist defacloption {
    $$ = new Defacloptionlist();
    $$->case_idx_ = CASE0;
    $$->defacloptionlist_ = $1;
    $$->defacloption_ = $2;
} 
 |  {
    $$ = new Defacloptionlist();
    $$->case_idx_ = CASE1;
} 
 ;

defacloption:
    error defacloption { $$ = $2; } |
IN SCHEMA name_list {
    $$ = new Defacloption();
    $$->case_idx_ = CASE0;
    $$->name_list_ = $3;
} 
 | FOR ROLE role_list {
    $$ = new Defacloption();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $3;
} 
 | FOR USER role_list {
    $$ = new Defacloption();
    $$->case_idx_ = CASE2;
    $$->role_list_ = $3;
} 
 ;

defaclaction:
    error defaclaction { $$ = $2; } |
GRANT privileges ON defacl_privilege_target TO grantee_list opt_grant_grant_option {
    $$ = new Defaclaction();
    $$->case_idx_ = CASE0;
    $$->privileges_ = $2;
    $$->defacl_privilege_target_ = $4;
    $$->grantee_list_ = $6;
    $$->opt_grant_grant_option_ = $7;
} 
 | REVOKE privileges ON defacl_privilege_target FROM grantee_list opt_drop_behavior {
    $$ = new Defaclaction();
    $$->case_idx_ = CASE1;
    $$->privileges_ = $2;
    $$->defacl_privilege_target_ = $4;
    $$->grantee_list_ = $6;
    $$->opt_drop_behavior_ = $7;
} 
 | REVOKE GRANT OPTION FOR privileges ON defacl_privilege_target FROM grantee_list opt_drop_behavior {
    $$ = new Defaclaction();
    $$->case_idx_ = CASE2;
    $$->privileges_ = $5;
    $$->defacl_privilege_target_ = $7;
    $$->grantee_list_ = $9;
    $$->opt_drop_behavior_ = $10;
} 
 ;

defacl_privilege_target:
    error defacl_privilege_target { $$ = $2; } |
TABLES {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE0;
} 
 | FUNCTIONS {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE1;
} 
 | ROUTINES {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE2;
} 
 | SEQUENCES {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE3;
} 
 | TYPES {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE4;
} 
 | SCHEMAS {
    $$ = new DefaclPrivilegeTarget();
    $$->case_idx_ = CASE5;
} 
 ;

indexstmt:
    error indexstmt { $$ = $2; } |
CREATE opt_unique INDEX opt_concurrently opt_index_name ON relation_expr access_method_clause OP_LP index_params OP_RP opt_include opt_reloptions opttablespace where_clause {
    $$ = new Indexstmt();
    $$->case_idx_ = CASE0;
    $$->opt_unique_ = $2;
    $$->opt_concurrently_ = $4;
    $$->opt_index_name_ = $5;
    $$->relation_expr_ = $7;
    $$->access_method_clause_ = $8;
    $$->index_params_ = $10;
    $$->opt_include_ = $12;
    $$->opt_reloptions_ = $13;
    $$->opttablespace_ = $14;
    $$->where_clause_ = $15;

    if($$){
        auto tmp1= $$->opt_index_name_;
        if(tmp1){
            auto tmp2= tmp1->name_;
            if(tmp2){
                auto tmp3= tmp2->colid_;
                if(tmp3){
                    auto tmp4= tmp3->ident_;
                    if(tmp4){
                        tmp4->data_type__ = kDataTableName;
                        tmp4->scope_ = 1;
                        tmp4->data_flag_ = (DATAFLAG)1;
                    }
                }
            }
        }
    }

} 
 | CREATE opt_unique INDEX opt_concurrently IF NOT EXISTS name ON relation_expr access_method_clause OP_LP index_params OP_RP opt_include opt_reloptions opttablespace where_clause {
    $$ = new Indexstmt();
    $$->case_idx_ = CASE1;
    $$->opt_unique_ = $2;
    $$->opt_concurrently_ = $4;
    $$->name_ = $8;
    $$->relation_expr_ = $10;
    $$->access_method_clause_ = $11;
    $$->index_params_ = $13;
    $$->opt_include_ = $15;
    $$->opt_reloptions_ = $16;
    $$->opttablespace_ = $17;
    $$->where_clause_ = $18;
    if($$){
        auto tmp1= $$->name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

opt_unique:
    error opt_unique { $$ = $2; } |
UNIQUE {
    $$ = new OptUnique();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptUnique();
    $$->case_idx_ = CASE1;
} 
 ;

opt_concurrently:
    error opt_concurrently { $$ = $2; } |
CONCURRENTLY {
    $$ = new OptConcurrently();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptConcurrently();
    $$->case_idx_ = CASE1;
} 
 ;

opt_index_name:
    error opt_index_name { $$ = $2; } |
name {
    $$ = new OptIndexName();
    $$->case_idx_ = CASE0;
    $$->name_ = $1;
} 
 |  {
    $$ = new OptIndexName();
    $$->case_idx_ = CASE1;
} 
 ;

access_method_clause:
    error access_method_clause { $$ = $2; } |
USING name {
    $$ = new AccessMethodClause();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 |  {
    $$ = new AccessMethodClause();
    $$->case_idx_ = CASE1;
} 
 ;

index_params:
    error index_params { $$ = $2; } |
index_elem {
    $$ = new IndexParams();
    $$->case_idx_ = CASE0;
    $$->index_elem_ = $1;
} 
 | index_params OP_COMMA index_elem {
    $$ = new IndexParams();
    $$->case_idx_ = CASE1;
    $$->index_params_ = $1;
    $$->index_elem_ = $3;
} 
 ;

index_elem_options:
    error index_elem_options { $$ = $2; } |
opt_collate opt_class opt_asc_desc opt_nulls_order {
    $$ = new IndexElemOptions();
    $$->case_idx_ = CASE0;
    $$->opt_collate_ = $1;
    $$->opt_class_ = $2;
    $$->opt_asc_desc_ = $3;
    $$->opt_nulls_order_ = $4;
} 
 | opt_collate any_name reloptions opt_asc_desc opt_nulls_order {
    $$ = new IndexElemOptions();
    $$->case_idx_ = CASE1;
    $$->opt_collate_ = $1;
    $$->any_name_ = $2;
    $$->reloptions_ = $3;
    $$->opt_asc_desc_ = $4;
    $$->opt_nulls_order_ = $5;
} 
 ;

index_elem:
    error index_elem { $$ = $2; } |
colid index_elem_options {
    $$ = new IndexElem();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->index_elem_options_ = $2;
} 
 | func_expr_windowless index_elem_options {
    $$ = new IndexElem();
    $$->case_idx_ = CASE1;
    $$->func_expr_windowless_ = $1;
    $$->index_elem_options_ = $2;
} 
 | OP_LP a_expr OP_RP index_elem_options {
    $$ = new IndexElem();
    $$->case_idx_ = CASE2;
    $$->a_expr_ = $2;
    $$->index_elem_options_ = $4;
} 
 ;

opt_include:
    error opt_include { $$ = $2; } |
INCLUDE OP_LP index_including_params OP_RP {
    $$ = new OptInclude();
    $$->case_idx_ = CASE0;
    $$->index_including_params_ = $3;
} 
 |  {
    $$ = new OptInclude();
    $$->case_idx_ = CASE1;
} 
 ;

index_including_params:
    error index_including_params { $$ = $2; } |
index_elem {
    $$ = new IndexIncludingParams();
    $$->case_idx_ = CASE0;
    $$->index_elem_ = $1;
} 
 | index_including_params OP_COMMA index_elem {
    $$ = new IndexIncludingParams();
    $$->case_idx_ = CASE1;
    $$->index_including_params_ = $1;
    $$->index_elem_ = $3;
} 
 ;

opt_collate:
    error opt_collate { $$ = $2; } |
COLLATE any_name {
    $$ = new OptCollate();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $2;
} 
 |  {
    $$ = new OptCollate();
    $$->case_idx_ = CASE1;
} 
 ;

opt_class:
    error opt_class { $$ = $2; } |
any_name {
    $$ = new OptClass();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $1;
} 
 |  {
    $$ = new OptClass();
    $$->case_idx_ = CASE1;
} 
 ;

opt_asc_desc:
    error opt_asc_desc { $$ = $2; } |
ASC {
    $$ = new OptAscDesc();
    $$->case_idx_ = CASE0;
} 
 | DESC {
    $$ = new OptAscDesc();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptAscDesc();
    $$->case_idx_ = CASE2;
} 
 ;

opt_nulls_order:
    error opt_nulls_order { $$ = $2; } |
NULLS_LA FIRST {
    $$ = new OptNullsOrder();
    $$->case_idx_ = CASE0;
} 
 | NULLS_LA LAST {
    $$ = new OptNullsOrder();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptNullsOrder();
    $$->case_idx_ = CASE2;
} 
 ;

createfunctionstmt:
    error createfunctionstmt { $$ = $2; } |
CREATE opt_or_replace FUNCTION func_name func_args_with_defaults RETURNS func_return opt_createfunc_opt_list opt_routine_body {
    $$ = new Createfunctionstmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->func_args_with_defaults_ = $5;
    $$->func_return_ = $7;
    $$->opt_createfunc_opt_list_ = $8;
    $$->opt_routine_body_ = $9;

    if($$){
        auto tmp1= $$->func_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_or_replace FUNCTION func_name func_args_with_defaults RETURNS TABLE OP_LP table_func_column_list OP_RP opt_createfunc_opt_list opt_routine_body {
    $$ = new Createfunctionstmt();
    $$->case_idx_ = CASE1;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->func_args_with_defaults_ = $5;
    $$->table_func_column_list_ = $9;
    $$->opt_createfunc_opt_list_ = $11;
    $$->opt_routine_body_ = $12;

    if($$){
        auto tmp1= $$->func_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_or_replace FUNCTION func_name func_args_with_defaults opt_createfunc_opt_list opt_routine_body {
    $$ = new Createfunctionstmt();
    $$->case_idx_ = CASE2;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->func_args_with_defaults_ = $5;
    $$->opt_createfunc_opt_list_ = $6;
    $$->opt_routine_body_ = $7;

    if($$){
        auto tmp1= $$->func_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opt_or_replace PROCEDURE func_name func_args_with_defaults opt_createfunc_opt_list opt_routine_body {
    $$ = new Createfunctionstmt();
    $$->case_idx_ = CASE3;
    $$->opt_or_replace_ = $2;
    $$->func_name_ = $4;
    $$->func_args_with_defaults_ = $5;
    $$->opt_createfunc_opt_list_ = $6;
    $$->opt_routine_body_ = $7;
    if($$){
        auto tmp1= $$->func_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

opt_or_replace:
    error opt_or_replace { $$ = $2; } |
OR REPLACE {
    $$ = new OptOrReplace();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptOrReplace();
    $$->case_idx_ = CASE1;
} 
 ;

func_args:
    error func_args { $$ = $2; } |
OP_LP func_args_list OP_RP {
    $$ = new FuncArgs();
    $$->case_idx_ = CASE0;
    $$->func_args_list_ = $2;
} 
 | OP_LP OP_RP {
    $$ = new FuncArgs();
    $$->case_idx_ = CASE1;
} 
 ;

func_args_list:
    error func_args_list { $$ = $2; } |
func_arg {
    $$ = new FuncArgsList();
    $$->case_idx_ = CASE0;
    $$->func_arg_ = $1;
} 
 | func_args_list OP_COMMA func_arg {
    $$ = new FuncArgsList();
    $$->case_idx_ = CASE1;
    $$->func_args_list_ = $1;
    $$->func_arg_ = $3;
} 
 ;

function_with_argtypes_list:
    error function_with_argtypes_list { $$ = $2; } |
function_with_argtypes {
    $$ = new FunctionWithArgtypesList();
    $$->case_idx_ = CASE0;
    $$->function_with_argtypes_ = $1;
} 
 | function_with_argtypes_list OP_COMMA function_with_argtypes {
    $$ = new FunctionWithArgtypesList();
    $$->case_idx_ = CASE1;
    $$->function_with_argtypes_list_ = $1;
    $$->function_with_argtypes_ = $3;
} 
 ;

procedure_with_argtypes_list:
    error procedure_with_argtypes_list { $$ = $2; } |
procedure_with_argtypes {
    $$ = new ProcedureWithArgtypesList();
    $$->case_idx_ = CASE0;
    $$->procedure_with_argtypes_ = $1;
} 
 | procedure_with_argtypes_list OP_COMMA procedure_with_argtypes {
    $$ = new ProcedureWithArgtypesList();
    $$->case_idx_ = CASE1;
    $$->procedure_with_argtypes_list_ = $1;
    $$->procedure_with_argtypes_ = $3;
} 
 ;

function_with_argtypes:
    error function_with_argtypes { $$ = $2; } |
func_name func_args {
    $$ = new FunctionWithArgtypes();
    $$->case_idx_ = CASE0;
    $$->func_name_ = $1;
    $$->func_args_ = $2;
} 
 | function_with_argtypes_common {
    $$ = new FunctionWithArgtypes();
    $$->case_idx_ = CASE1;
    $$->function_with_argtypes_common_ = $1;
} 
 ;

function_with_argtypes_common:
    error function_with_argtypes_common { $$ = $2; } |
type_func_name_keyword {
    $$ = new FunctionWithArgtypesCommon();
    $$->case_idx_ = CASE0;
    $$->type_func_name_keyword_ = $1;
} 
 | colid {
    $$ = new FunctionWithArgtypesCommon();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
} 
 | colid indirection {
    $$ = new FunctionWithArgtypesCommon();
    $$->case_idx_ = CASE2;
    $$->colid_ = $1;
    $$->indirection_ = $2;
} 
 ;

procedure_with_argtypes:
    error procedure_with_argtypes { $$ = $2; } |
func_name func_args {
    $$ = new ProcedureWithArgtypes();
    $$->case_idx_ = CASE0;
    $$->func_name_ = $1;
    $$->func_args_ = $2;
} 
 | function_with_argtypes_common {
    $$ = new ProcedureWithArgtypes();
    $$->case_idx_ = CASE1;
    $$->function_with_argtypes_common_ = $1;
} 
 ;

func_args_with_defaults:
    error func_args_with_defaults { $$ = $2; } |
OP_LP func_args_with_defaults_list OP_RP {
    $$ = new FuncArgsWithDefaults();
    $$->case_idx_ = CASE0;
    $$->func_args_with_defaults_list_ = $2;
} 
 | OP_LP OP_RP {
    $$ = new FuncArgsWithDefaults();
    $$->case_idx_ = CASE1;
} 
 ;

func_args_with_defaults_list:
    error func_args_with_defaults_list { $$ = $2; } |
func_arg_with_default {
    $$ = new FuncArgsWithDefaultsList();
    $$->case_idx_ = CASE0;
    $$->func_arg_with_default_ = $1;
} 
 | func_args_with_defaults_list OP_COMMA func_arg_with_default {
    $$ = new FuncArgsWithDefaultsList();
    $$->case_idx_ = CASE1;
    $$->func_args_with_defaults_list_ = $1;
    $$->func_arg_with_default_ = $3;
} 
 ;

func_arg:
    error func_arg { $$ = $2; } |
arg_class param_name func_type {
    $$ = new FuncArg();
    $$->case_idx_ = CASE0;
    $$->arg_class_ = $1;
    $$->param_name_ = $2;
    $$->func_type_ = $3;
} 
 | param_name arg_class func_type {
    $$ = new FuncArg();
    $$->case_idx_ = CASE1;
    $$->param_name_ = $1;
    $$->arg_class_ = $2;
    $$->func_type_ = $3;
} 
 | param_name func_type {
    $$ = new FuncArg();
    $$->case_idx_ = CASE2;
    $$->param_name_ = $1;
    $$->func_type_ = $2;
} 
 | arg_class func_type {
    $$ = new FuncArg();
    $$->case_idx_ = CASE3;
    $$->arg_class_ = $1;
    $$->func_type_ = $2;
} 
 | func_type {
    $$ = new FuncArg();
    $$->case_idx_ = CASE4;
    $$->func_type_ = $1;
} 
 ;

arg_class:
    error arg_class { $$ = $2; } |
IN {
    $$ = new ArgClass();
    $$->case_idx_ = CASE0;
} 
 | OUT {
    $$ = new ArgClass();
    $$->case_idx_ = CASE1;
} 
 | INOUT {
    $$ = new ArgClass();
    $$->case_idx_ = CASE2;
} 
 | IN OUT {
    $$ = new ArgClass();
    $$->case_idx_ = CASE3;
} 
 | VARIADIC {
    $$ = new ArgClass();
    $$->case_idx_ = CASE4;
} 
 ;

param_name:
    error param_name { $$ = $2; } |
type_function_name {
    $$ = new ParamName();
    $$->case_idx_ = CASE0;
    $$->type_function_name_ = $1;
} 
 ;

func_return:
    error func_return { $$ = $2; } |
func_type {
    $$ = new FuncReturn();
    $$->case_idx_ = CASE0;
    $$->func_type_ = $1;
} 
 ;

func_type:
    error func_type { $$ = $2; } |
typename {
    $$ = new FuncType();
    $$->case_idx_ = CASE0;
    $$->typename_ = $1;
} 
 | type_function_name attrs OP_MOD TYPE {
    $$ = new FuncType();
    $$->case_idx_ = CASE1;
    $$->type_function_name_ = $1;
    $$->attrs_ = $2;
} 
 | SETOF type_function_name attrs OP_MOD TYPE {
    $$ = new FuncType();
    $$->case_idx_ = CASE2;
    $$->type_function_name_ = $2;
    $$->attrs_ = $3;
} 
 ;

func_arg_with_default:
    error func_arg_with_default { $$ = $2; } |
func_arg {
    $$ = new FuncArgWithDefault();
    $$->case_idx_ = CASE0;
    $$->func_arg_ = $1;
} 
 | func_arg DEFAULT a_expr {
    $$ = new FuncArgWithDefault();
    $$->case_idx_ = CASE1;
    $$->func_arg_ = $1;
    $$->a_expr_ = $3;
} 
 | func_arg OP_EQUAL a_expr {
    $$ = new FuncArgWithDefault();
    $$->case_idx_ = CASE2;
    $$->func_arg_ = $1;
    $$->a_expr_ = $3;
} 
 ;

aggr_arg:
    error aggr_arg { $$ = $2; } |
func_arg {
    $$ = new AggrArg();
    $$->case_idx_ = CASE0;
    $$->func_arg_ = $1;
} 
 ;

aggr_args:
    error aggr_args { $$ = $2; } |
OP_LP OP_MUL OP_RP {
    $$ = new AggrArgs();
    $$->case_idx_ = CASE0;
} 
 | OP_LP aggr_args_list OP_RP {
    $$ = new AggrArgs();
    $$->case_idx_ = CASE1;
    $$->aggr_args_list_1_ = $2;
} 
 | OP_LP ORDER BY aggr_args_list OP_RP {
    $$ = new AggrArgs();
    $$->case_idx_ = CASE2;
    $$->aggr_args_list_1_ = $4;
} 
 | OP_LP aggr_args_list ORDER BY aggr_args_list OP_RP {
    $$ = new AggrArgs();
    $$->case_idx_ = CASE3;
    $$->aggr_args_list_1_ = $2;
    $$->aggr_args_list_2_ = $5;
} 
 ;

aggr_args_list:
    error aggr_args_list { $$ = $2; } |
aggr_arg {
    $$ = new AggrArgsList();
    $$->case_idx_ = CASE0;
    $$->aggr_arg_ = $1;
} 
 | aggr_args_list OP_COMMA aggr_arg {
    $$ = new AggrArgsList();
    $$->case_idx_ = CASE1;
    $$->aggr_args_list_ = $1;
    $$->aggr_arg_ = $3;
} 
 ;

aggregate_with_argtypes:
    error aggregate_with_argtypes { $$ = $2; } |
func_name aggr_args {
    $$ = new AggregateWithArgtypes();
    $$->case_idx_ = CASE0;
    $$->func_name_ = $1;
    $$->aggr_args_ = $2;
} 
 ;

aggregate_with_argtypes_list:
    error aggregate_with_argtypes_list { $$ = $2; } |
aggregate_with_argtypes {
    $$ = new AggregateWithArgtypesList();
    $$->case_idx_ = CASE0;
    $$->aggregate_with_argtypes_ = $1;
} 
 | aggregate_with_argtypes_list OP_COMMA aggregate_with_argtypes {
    $$ = new AggregateWithArgtypesList();
    $$->case_idx_ = CASE1;
    $$->aggregate_with_argtypes_list_ = $1;
    $$->aggregate_with_argtypes_ = $3;
} 
 ;

opt_createfunc_opt_list:
    error opt_createfunc_opt_list { $$ = $2; } |
createfunc_opt_list {
    $$ = new OptCreatefuncOptList();
    $$->case_idx_ = CASE0;
    $$->createfunc_opt_list_ = $1;
} 
 |  {
    $$ = new OptCreatefuncOptList();
    $$->case_idx_ = CASE1;
} 
 ;

createfunc_opt_list:
    error createfunc_opt_list { $$ = $2; } |
createfunc_opt_item {
    $$ = new CreatefuncOptList();
    $$->case_idx_ = CASE0;
    $$->createfunc_opt_item_ = $1;
} 
 | createfunc_opt_list createfunc_opt_item {
    $$ = new CreatefuncOptList();
    $$->case_idx_ = CASE1;
    $$->createfunc_opt_list_ = $1;
    $$->createfunc_opt_item_ = $2;
} 
 ;

common_func_opt_item:
    error common_func_opt_item { $$ = $2; } |
CALLED ON NULL INPUT {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE0;
} 
 | RETURNS NULL ON NULL INPUT {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE1;
} 
 | STRICT {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE2;
} 
 | IMMUTABLE {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE3;
} 
 | STABLE {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE4;
} 
 | VOLATILE {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE5;
} 
 | EXTERNAL SECURITY DEFINER {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE6;
} 
 | EXTERNAL SECURITY INVOKER {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE7;
} 
 | SECURITY DEFINER {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE8;
} 
 | SECURITY INVOKER {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE9;
} 
 | LEAKPROOF {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE10;
} 
 | NOT LEAKPROOF {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE11;
} 
 | COST numericonly {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE12;
    $$->numericonly_ = $2;
} 
 | ROWS numericonly {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE13;
    $$->numericonly_ = $2;
} 
 | SUPPORT any_name {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE14;
    $$->any_name_ = $2;
} 
 | functionsetresetclause {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE15;
    $$->functionsetresetclause_ = $1;
} 
 | PARALLEL colid {
    $$ = new CommonFuncOptItem();
    $$->case_idx_ = CASE16;
    $$->colid_ = $2;
} 
 ;

createfunc_opt_item:
    error createfunc_opt_item { $$ = $2; } |
AS func_as {
    $$ = new CreatefuncOptItem();
    $$->case_idx_ = CASE0;
    $$->func_as_ = $2;
} 
 | LANGUAGE nonreservedword_or_sconst {
    $$ = new CreatefuncOptItem();
    $$->case_idx_ = CASE1;
    $$->nonreservedword_or_sconst_ = $2;
} 
 | TRANSFORM transform_type_list {
    $$ = new CreatefuncOptItem();
    $$->case_idx_ = CASE2;
    $$->transform_type_list_ = $2;
} 
 | WINDOW {
    $$ = new CreatefuncOptItem();
    $$->case_idx_ = CASE3;
} 
 | common_func_opt_item {
    $$ = new CreatefuncOptItem();
    $$->case_idx_ = CASE4;
    $$->common_func_opt_item_ = $1;
} 
 ;

func_as:
    error func_as { $$ = $2; } |
sconst {
    $$ = new FuncAs();
    $$->case_idx_ = CASE0;
    $$->sconst_1_ = $1;
} 
 | sconst OP_COMMA sconst {
    $$ = new FuncAs();
    $$->case_idx_ = CASE1;
    $$->sconst_1_ = $1;
    $$->sconst_2_ = $3;
} 
 ;

returnstmt:
    error returnstmt { $$ = $2; } |
RETURN a_expr {
    $$ = new Returnstmt();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 ;

opt_routine_body:
    error opt_routine_body { $$ = $2; } |
returnstmt {
    $$ = new OptRoutineBody();
    $$->case_idx_ = CASE0;
    $$->returnstmt_ = $1;
} 
 | BEGIN ATOMIC routine_body_stmt_list END {
    $$ = new OptRoutineBody();
    $$->case_idx_ = CASE1;
    $$->routine_body_stmt_list_ = $3;
} 
 |  {
    $$ = new OptRoutineBody();
    $$->case_idx_ = CASE2;
} 
 ;

routine_body_stmt_list:
    error routine_body_stmt_list { $$ = $2; } |
routine_body_stmt_list routine_body_stmt OP_SEMI {
    $$ = new RoutineBodyStmtList();
    $$->case_idx_ = CASE0;
    $$->routine_body_stmt_list_ = $1;
    $$->routine_body_stmt_ = $2;
} 
 |  {
    $$ = new RoutineBodyStmtList();
    $$->case_idx_ = CASE1;
} 
 ;

routine_body_stmt:
    error routine_body_stmt { $$ = $2; } |
stmt {
    $$ = new RoutineBodyStmt();
    $$->case_idx_ = CASE0;
    $$->stmt_ = $1;
} 
 | returnstmt {
    $$ = new RoutineBodyStmt();
    $$->case_idx_ = CASE1;
    $$->returnstmt_ = $1;
} 
 ;

transform_type_list:
    error transform_type_list { $$ = $2; } |
FOR TYPE typename {
    $$ = new TransformTypeList();
    $$->case_idx_ = CASE0;
    $$->typename_ = $3;
} 
 | transform_type_list OP_COMMA FOR TYPE typename {
    $$ = new TransformTypeList();
    $$->case_idx_ = CASE1;
    $$->transform_type_list_ = $1;
    $$->typename_ = $5;
} 
 ;

opt_definition:
    error opt_definition { $$ = $2; } |
WITH definition {
    $$ = new OptDefinition();
    $$->case_idx_ = CASE0;
    $$->definition_ = $2;
} 
 |  {
    $$ = new OptDefinition();
    $$->case_idx_ = CASE1;
} 
 ;

table_func_column:
    error table_func_column { $$ = $2; } |
param_name func_type {
    $$ = new TableFuncColumn();
    $$->case_idx_ = CASE0;
    $$->param_name_ = $1;
    $$->func_type_ = $2;
} 
 ;

table_func_column_list:
    error table_func_column_list { $$ = $2; } |
table_func_column {
    $$ = new TableFuncColumnList();
    $$->case_idx_ = CASE0;
    $$->table_func_column_ = $1;
} 
 | table_func_column_list OP_COMMA table_func_column {
    $$ = new TableFuncColumnList();
    $$->case_idx_ = CASE1;
    $$->table_func_column_list_ = $1;
    $$->table_func_column_ = $3;
} 
 ;

alterfunctionstmt:
    error alterfunctionstmt { $$ = $2; } |
ALTER FUNCTION function_with_argtypes alterfunc_opt_list opt_restrict {
    $$ = new Alterfunctionstmt();
    $$->case_idx_ = CASE0;
    $$->function_with_argtypes_ = $3;
    $$->alterfunc_opt_list_ = $4;
    $$->opt_restrict_ = $5;
} 
 | ALTER PROCEDURE procedure_with_argtypes alterfunc_opt_list opt_restrict {
    $$ = new Alterfunctionstmt();
    $$->case_idx_ = CASE1;
    $$->procedure_with_argtypes_ = $3;
    $$->alterfunc_opt_list_ = $4;
    $$->opt_restrict_ = $5;
} 
 | ALTER ROUTINE procedure_with_argtypes alterfunc_opt_list opt_restrict {
    $$ = new Alterfunctionstmt();
    $$->case_idx_ = CASE2;
    $$->procedure_with_argtypes_ = $3;
    $$->alterfunc_opt_list_ = $4;
    $$->opt_restrict_ = $5;
} 
 ;

alterfunc_opt_list:
    error alterfunc_opt_list { $$ = $2; } |
common_func_opt_item {
    $$ = new AlterfuncOptList();
    $$->case_idx_ = CASE0;
    $$->common_func_opt_item_ = $1;
} 
 | alterfunc_opt_list common_func_opt_item {
    $$ = new AlterfuncOptList();
    $$->case_idx_ = CASE1;
    $$->alterfunc_opt_list_ = $1;
    $$->common_func_opt_item_ = $2;
} 
 ;

opt_restrict:
    error opt_restrict { $$ = $2; } |
RESTRICT {
    $$ = new OptRestrict();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptRestrict();
    $$->case_idx_ = CASE1;
} 
 ;

removefuncstmt:
    error removefuncstmt { $$ = $2; } |
DROP FUNCTION function_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE0;
    $$->function_with_argtypes_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP FUNCTION IF EXISTS function_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE1;
    $$->function_with_argtypes_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP PROCEDURE procedure_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE2;
    $$->procedure_with_argtypes_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP PROCEDURE IF EXISTS procedure_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE3;
    $$->procedure_with_argtypes_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 | DROP ROUTINE procedure_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE4;
    $$->procedure_with_argtypes_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP ROUTINE IF EXISTS procedure_with_argtypes_list opt_drop_behavior {
    $$ = new Removefuncstmt();
    $$->case_idx_ = CASE5;
    $$->procedure_with_argtypes_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 ;

removeaggrstmt:
    error removeaggrstmt { $$ = $2; } |
DROP AGGREGATE aggregate_with_argtypes_list opt_drop_behavior {
    $$ = new Removeaggrstmt();
    $$->case_idx_ = CASE0;
    $$->aggregate_with_argtypes_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP AGGREGATE IF EXISTS aggregate_with_argtypes_list opt_drop_behavior {
    $$ = new Removeaggrstmt();
    $$->case_idx_ = CASE1;
    $$->aggregate_with_argtypes_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 ;

removeoperstmt:
    error removeoperstmt { $$ = $2; } |
DROP OPERATOR operator_with_argtypes_list opt_drop_behavior {
    $$ = new Removeoperstmt();
    $$->case_idx_ = CASE0;
    $$->operator_with_argtypes_list_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP OPERATOR IF EXISTS operator_with_argtypes_list opt_drop_behavior {
    $$ = new Removeoperstmt();
    $$->case_idx_ = CASE1;
    $$->operator_with_argtypes_list_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 ;

oper_argtypes:
    error oper_argtypes { $$ = $2; } |
OP_LP typename OP_RP {
    $$ = new OperArgtypes();
    $$->case_idx_ = CASE0;
    $$->typename_1_ = $2;
} 
 | OP_LP typename OP_COMMA typename OP_RP {
    $$ = new OperArgtypes();
    $$->case_idx_ = CASE1;
    $$->typename_1_ = $2;
    $$->typename_2_ = $4;
} 
 | OP_LP NONE OP_COMMA typename OP_RP {
    $$ = new OperArgtypes();
    $$->case_idx_ = CASE2;
    $$->typename_1_ = $4;
} 
 | OP_LP typename OP_COMMA NONE OP_RP {
    $$ = new OperArgtypes();
    $$->case_idx_ = CASE3;
    $$->typename_1_ = $2;
} 
 ;

any_operator:
    error any_operator { $$ = $2; } |
all_op {
    $$ = new AnyOperator();
    $$->case_idx_ = CASE0;
    $$->all_op_ = $1;
} 
 | colid OP_DOT any_operator {
    $$ = new AnyOperator();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->any_operator_ = $3;
} 
 ;

operator_with_argtypes_list:
    error operator_with_argtypes_list { $$ = $2; } |
operator_with_argtypes {
    $$ = new OperatorWithArgtypesList();
    $$->case_idx_ = CASE0;
    $$->operator_with_argtypes_ = $1;
} 
 | operator_with_argtypes_list OP_COMMA operator_with_argtypes {
    $$ = new OperatorWithArgtypesList();
    $$->case_idx_ = CASE1;
    $$->operator_with_argtypes_list_ = $1;
    $$->operator_with_argtypes_ = $3;
} 
 ;

operator_with_argtypes:
    error operator_with_argtypes { $$ = $2; } |
any_operator oper_argtypes {
    $$ = new OperatorWithArgtypes();
    $$->case_idx_ = CASE0;
    $$->any_operator_ = $1;
    $$->oper_argtypes_ = $2;
} 
 ;

dostmt:
    error dostmt { $$ = $2; } |
DO dostmt_opt_list {
    $$ = new Dostmt();
    $$->case_idx_ = CASE0;
    $$->dostmt_opt_list_ = $2;
} 
 ;

dostmt_opt_list:
    error dostmt_opt_list { $$ = $2; } |
dostmt_opt_item {
    $$ = new DostmtOptList();
    $$->case_idx_ = CASE0;
    $$->dostmt_opt_item_ = $1;
} 
 | dostmt_opt_list dostmt_opt_item {
    $$ = new DostmtOptList();
    $$->case_idx_ = CASE1;
    $$->dostmt_opt_list_ = $1;
    $$->dostmt_opt_item_ = $2;
} 
 ;

dostmt_opt_item:
    error dostmt_opt_item { $$ = $2; } |
sconst {
    $$ = new DostmtOptItem();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 | LANGUAGE nonreservedword_or_sconst {
    $$ = new DostmtOptItem();
    $$->case_idx_ = CASE1;
    $$->nonreservedword_or_sconst_ = $2;
} 
 ;

createcaststmt:
    error createcaststmt { $$ = $2; } |
CREATE CAST OP_LP typename AS typename OP_RP WITH FUNCTION function_with_argtypes cast_context {
    $$ = new Createcaststmt();
    $$->case_idx_ = CASE0;
    $$->typename_1_ = $4;
    $$->typename_2_ = $6;
    $$->function_with_argtypes_ = $10;
    $$->cast_context_ = $11;
} 
 | CREATE CAST OP_LP typename AS typename OP_RP WITHOUT FUNCTION cast_context {
    $$ = new Createcaststmt();
    $$->case_idx_ = CASE1;
    $$->typename_1_ = $4;
    $$->typename_2_ = $6;
    $$->cast_context_ = $10;
} 
 | CREATE CAST OP_LP typename AS typename OP_RP WITH INOUT cast_context {
    $$ = new Createcaststmt();
    $$->case_idx_ = CASE2;
    $$->typename_1_ = $4;
    $$->typename_2_ = $6;
    $$->cast_context_ = $10;
} 
 ;

cast_context:
    error cast_context { $$ = $2; } |
AS IMPLICIT {
    $$ = new CastContext();
    $$->case_idx_ = CASE0;
} 
 | AS ASSIGNMENT {
    $$ = new CastContext();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new CastContext();
    $$->case_idx_ = CASE2;
} 
 ;

dropcaststmt:
    error dropcaststmt { $$ = $2; } |
DROP CAST opt_if_exists OP_LP typename AS typename OP_RP opt_drop_behavior {
    $$ = new Dropcaststmt();
    $$->case_idx_ = CASE0;
    $$->opt_if_exists_ = $3;
    $$->typename_1_ = $5;
    $$->typename_2_ = $7;
    $$->opt_drop_behavior_ = $9;
} 
 ;

opt_if_exists:
    error opt_if_exists { $$ = $2; } |
IF EXISTS {
    $$ = new OptIfExists();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptIfExists();
    $$->case_idx_ = CASE1;
} 
 ;

createtransformstmt:
    error createtransformstmt { $$ = $2; } |
CREATE opt_or_replace TRANSFORM FOR typename LANGUAGE name OP_LP transform_element_list OP_RP {
    $$ = new Createtransformstmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->typename_ = $5;
    $$->name_ = $7;
    $$->transform_element_list_ = $9;
} 
 ;

transform_element_list:
    error transform_element_list { $$ = $2; } |
FROM SQL WITH FUNCTION function_with_argtypes OP_COMMA TO SQL WITH FUNCTION function_with_argtypes {
    $$ = new TransformElementList();
    $$->case_idx_ = CASE0;
    $$->function_with_argtypes_1_ = $5;
    $$->function_with_argtypes_2_ = $11;
} 
 | TO SQL WITH FUNCTION function_with_argtypes OP_COMMA FROM SQL WITH FUNCTION function_with_argtypes {
    $$ = new TransformElementList();
    $$->case_idx_ = CASE1;
    $$->function_with_argtypes_1_ = $5;
    $$->function_with_argtypes_2_ = $11;
} 
 | FROM SQL WITH FUNCTION function_with_argtypes {
    $$ = new TransformElementList();
    $$->case_idx_ = CASE2;
    $$->function_with_argtypes_1_ = $5;
} 
 | TO SQL WITH FUNCTION function_with_argtypes {
    $$ = new TransformElementList();
    $$->case_idx_ = CASE3;
    $$->function_with_argtypes_1_ = $5;
} 
 ;

droptransformstmt:
    error droptransformstmt { $$ = $2; } |
DROP TRANSFORM opt_if_exists FOR typename LANGUAGE name opt_drop_behavior {
    $$ = new Droptransformstmt();
    $$->case_idx_ = CASE0;
    $$->opt_if_exists_ = $3;
    $$->typename_ = $5;
    $$->name_ = $7;
    $$->opt_drop_behavior_ = $8;
} 
 ;

reindexstmt:
    error reindexstmt { $$ = $2; } |
REINDEX reindex_target_type opt_concurrently qualified_name {
    $$ = new Reindexstmt();
    $$->case_idx_ = CASE0;
    $$->reindex_target_type_ = $2;
    $$->opt_concurrently_ = $3;
    $$->qualified_name_ = $4;
} 
 | REINDEX reindex_target_multitable opt_concurrently name {
    $$ = new Reindexstmt();
    $$->case_idx_ = CASE1;
    $$->reindex_target_multitable_ = $2;
    $$->opt_concurrently_ = $3;
    $$->name_ = $4;
} 
 | REINDEX OP_LP utility_option_list OP_RP reindex_target_type opt_concurrently qualified_name {
    $$ = new Reindexstmt();
    $$->case_idx_ = CASE2;
    $$->utility_option_list_ = $3;
    $$->reindex_target_type_ = $5;
    $$->opt_concurrently_ = $6;
    $$->qualified_name_ = $7;
} 
 | REINDEX OP_LP utility_option_list OP_RP reindex_target_multitable opt_concurrently name {
    $$ = new Reindexstmt();
    $$->case_idx_ = CASE3;
    $$->utility_option_list_ = $3;
    $$->reindex_target_multitable_ = $5;
    $$->opt_concurrently_ = $6;
    $$->name_ = $7;
} 
 ;

reindex_target_type:
    error reindex_target_type { $$ = $2; } |
INDEX {
    $$ = new ReindexTargetType();
    $$->case_idx_ = CASE0;
} 
 | TABLE {
    $$ = new ReindexTargetType();
    $$->case_idx_ = CASE1;
} 
 ;

reindex_target_multitable:
    error reindex_target_multitable { $$ = $2; } |
SCHEMA {
    $$ = new ReindexTargetMultitable();
    $$->case_idx_ = CASE0;
} 
 | SYSTEM {
    $$ = new ReindexTargetMultitable();
    $$->case_idx_ = CASE1;
} 
 | DATABASE {
    $$ = new ReindexTargetMultitable();
    $$->case_idx_ = CASE2;
} 
 ;

altertblspcstmt:
    error altertblspcstmt { $$ = $2; } |
ALTER TABLESPACE name SET reloptions {
    $$ = new Altertblspcstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->reloptions_ = $5;
} 
 | ALTER TABLESPACE name RESET reloptions {
    $$ = new Altertblspcstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
    $$->reloptions_ = $5;
} 
 ;

renamestmt:
    error renamestmt { $$ = $2; } |
ALTER AGGREGATE aggregate_with_argtypes RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE0;
    $$->aggregate_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER COLLATION any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER CONVERSION any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE2;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER DATABASE name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE3;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER DOMAIN any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE4;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER DOMAIN any_name RENAME CONSTRAINT name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE5;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
    $$->name_2_ = $8;
} 
 | ALTER FOREIGN DATA WRAPPER name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE6;
    $$->name_1_ = $5;
    $$->name_2_ = $8;
} 
 | ALTER FUNCTION function_with_argtypes RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE7;
    $$->function_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER GROUP roleid RENAME TO roleid {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE8;
    $$->roleid_1_ = $3;
    $$->roleid_2_ = $6;
} 
 | ALTER opt_procedural LANGUAGE name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE9;
    $$->opt_procedural_ = $2;
    $$->name_1_ = $4;
    $$->name_2_ = $7;
} 
 | ALTER OPERATOR CLASS any_name USING name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE10;
    $$->any_name_ = $4;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
} 
 | ALTER OPERATOR FAMILY any_name USING name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE11;
    $$->any_name_ = $4;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
} 
 | ALTER POLICY name ON qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE12;
    $$->name_1_ = $3;
    $$->qualified_name_ = $5;
    $$->name_2_ = $8;
} 
 | ALTER POLICY IF EXISTS name ON qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE13;
    $$->name_1_ = $5;
    $$->qualified_name_ = $7;
    $$->name_2_ = $10;
} 
 | ALTER PROCEDURE procedure_with_argtypes RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE14;
    $$->procedure_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER PUBLICATION name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE15;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER ROUTINE procedure_with_argtypes RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE16;
    $$->procedure_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER SCHEMA name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE17;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER SERVER name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE18;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER SUBSCRIPTION name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE19;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER TABLE relation_expr RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE20;
    $$->relation_expr_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TABLE IF EXISTS relation_expr RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE21;
    $$->relation_expr_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER SEQUENCE qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE22;
    $$->qualified_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER SEQUENCE IF EXISTS qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE23;
    $$->qualified_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER VIEW qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE24;
    $$->qualified_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER VIEW IF EXISTS qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE25;
    $$->qualified_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER MATERIALIZED VIEW qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE26;
    $$->qualified_name_ = $4;
    $$->name_1_ = $7;
} 
 | ALTER MATERIALIZED VIEW IF EXISTS qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE27;
    $$->qualified_name_ = $6;
    $$->name_1_ = $9;
} 
 | ALTER INDEX qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE28;
    $$->qualified_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER INDEX IF EXISTS qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE29;
    $$->qualified_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER FOREIGN TABLE relation_expr RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE30;
    $$->relation_expr_ = $4;
    $$->name_1_ = $7;
} 
 | ALTER FOREIGN TABLE IF EXISTS relation_expr RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE31;
    $$->relation_expr_ = $6;
    $$->name_1_ = $9;
} 
 | ALTER TABLE relation_expr RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE32;
    $$->relation_expr_ = $3;
    $$->opt_column_ = $5;
    $$->name_1_ = $6;
    $$->name_2_ = $8;
} 
 | ALTER TABLE IF EXISTS relation_expr RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE33;
    $$->relation_expr_ = $5;
    $$->opt_column_ = $7;
    $$->name_1_ = $8;
    $$->name_2_ = $10;
} 
 | ALTER VIEW qualified_name RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE34;
    $$->qualified_name_ = $3;
    $$->opt_column_ = $5;
    $$->name_1_ = $6;
    $$->name_2_ = $8;
} 
 | ALTER VIEW IF EXISTS qualified_name RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE35;
    $$->qualified_name_ = $5;
    $$->opt_column_ = $7;
    $$->name_1_ = $8;
    $$->name_2_ = $10;
} 
 | ALTER MATERIALIZED VIEW qualified_name RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE36;
    $$->qualified_name_ = $4;
    $$->opt_column_ = $6;
    $$->name_1_ = $7;
    $$->name_2_ = $9;
} 
 | ALTER MATERIALIZED VIEW IF EXISTS qualified_name RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE37;
    $$->qualified_name_ = $6;
    $$->opt_column_ = $8;
    $$->name_1_ = $9;
    $$->name_2_ = $11;
} 
 | ALTER TABLE relation_expr RENAME CONSTRAINT name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE38;
    $$->relation_expr_ = $3;
    $$->name_1_ = $6;
    $$->name_2_ = $8;
} 
 | ALTER TABLE IF EXISTS relation_expr RENAME CONSTRAINT name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE39;
    $$->relation_expr_ = $5;
    $$->name_1_ = $8;
    $$->name_2_ = $10;
} 
 | ALTER FOREIGN TABLE relation_expr RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE40;
    $$->relation_expr_ = $4;
    $$->opt_column_ = $6;
    $$->name_1_ = $7;
    $$->name_2_ = $9;
} 
 | ALTER FOREIGN TABLE IF EXISTS relation_expr RENAME opt_column name TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE41;
    $$->relation_expr_ = $6;
    $$->opt_column_ = $8;
    $$->name_1_ = $9;
    $$->name_2_ = $11;
} 
 | ALTER RULE name ON qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE42;
    $$->name_1_ = $3;
    $$->qualified_name_ = $5;
    $$->name_2_ = $8;
} 
 | ALTER TRIGGER name ON qualified_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE43;
    $$->name_1_ = $3;
    $$->qualified_name_ = $5;
    $$->name_2_ = $8;
} 
 | ALTER EVENT TRIGGER name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE44;
    $$->name_1_ = $4;
    $$->name_2_ = $7;
} 
/*  | ALTER ROLE roleid RENAME TO roleid { */
/*     $$ = new Renamestmt(); */
/*     $$->case_idx_ = CASE45; */
/*     $$->roleid_1_ = $3; */
/*     $$->roleid_2_ = $6; */
/* }  */
 | ALTER USER roleid RENAME TO roleid {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE46;
    $$->roleid_1_ = $3;
    $$->roleid_2_ = $6;
} 
 | ALTER TABLESPACE name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE47;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER STATISTICS any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE48;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TEXT SEARCH PARSER any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE49;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH DICTIONARY any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE50;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH TEMPLATE any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE51;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE52;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TYPE any_name RENAME TO name {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE53;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TYPE any_name RENAME ATTRIBUTE name TO name opt_drop_behavior {
    $$ = new Renamestmt();
    $$->case_idx_ = CASE54;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
    $$->name_2_ = $8;
    $$->opt_drop_behavior_ = $9;
} 
 ;

opt_column:
    error opt_column { $$ = $2; } |
COLUMN {
    $$ = new OptColumn();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptColumn();
    $$->case_idx_ = CASE1;
} 
 ;

opt_set_data:
    error opt_set_data { $$ = $2; } |
SET DATA {
    $$ = new OptSetData();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptSetData();
    $$->case_idx_ = CASE1;
} 
 ;

alterobjectdependsstmt:
    error alterobjectdependsstmt { $$ = $2; } |
ALTER FUNCTION function_with_argtypes opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE0;
    $$->function_with_argtypes_ = $3;
    $$->opt_no_ = $4;
    $$->name_1_ = $8;
} 
 | ALTER PROCEDURE procedure_with_argtypes opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE1;
    $$->procedure_with_argtypes_ = $3;
    $$->opt_no_ = $4;
    $$->name_1_ = $8;
} 
 | ALTER ROUTINE procedure_with_argtypes opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE2;
    $$->procedure_with_argtypes_ = $3;
    $$->opt_no_ = $4;
    $$->name_1_ = $8;
} 
 | ALTER TRIGGER name ON qualified_name opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE3;
    $$->name_1_ = $3;
    $$->qualified_name_ = $5;
    $$->opt_no_ = $6;
    $$->name_2_ = $10;
} 
 | ALTER MATERIALIZED VIEW qualified_name opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE4;
    $$->qualified_name_ = $4;
    $$->opt_no_ = $5;
    $$->name_1_ = $9;
} 
 | ALTER INDEX qualified_name opt_no DEPENDS ON EXTENSION name {
    $$ = new Alterobjectdependsstmt();
    $$->case_idx_ = CASE5;
    $$->qualified_name_ = $3;
    $$->opt_no_ = $4;
    $$->name_1_ = $8;
} 
 ;

opt_no:
    error opt_no { $$ = $2; } |
NO {
    $$ = new OptNo();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptNo();
    $$->case_idx_ = CASE1;
} 
 ;

alterobjectschemastmt:
    error alterobjectschemastmt { $$ = $2; } |
ALTER AGGREGATE aggregate_with_argtypes SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE0;
    $$->aggregate_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER COLLATION any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER CONVERSION any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE2;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER DOMAIN any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE3;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER EXTENSION name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE4;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 | ALTER FUNCTION function_with_argtypes SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE5;
    $$->function_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER OPERATOR operator_with_argtypes SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE6;
    $$->operator_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER OPERATOR CLASS any_name USING name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE7;
    $$->any_name_ = $4;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
} 
 | ALTER OPERATOR FAMILY any_name USING name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE8;
    $$->any_name_ = $4;
    $$->name_1_ = $6;
    $$->name_2_ = $9;
} 
 | ALTER PROCEDURE procedure_with_argtypes SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE9;
    $$->procedure_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER ROUTINE procedure_with_argtypes SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE10;
    $$->procedure_with_argtypes_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TABLE relation_expr SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE11;
    $$->relation_expr_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TABLE IF EXISTS relation_expr SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE12;
    $$->relation_expr_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER STATISTICS any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE13;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER TEXT SEARCH PARSER any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE14;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH DICTIONARY any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE15;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH TEMPLATE any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE16;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE17;
    $$->any_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER SEQUENCE qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE18;
    $$->qualified_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER SEQUENCE IF EXISTS qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE19;
    $$->qualified_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER VIEW qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE20;
    $$->qualified_name_ = $3;
    $$->name_1_ = $6;
} 
 | ALTER VIEW IF EXISTS qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE21;
    $$->qualified_name_ = $5;
    $$->name_1_ = $8;
} 
 | ALTER MATERIALIZED VIEW qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE22;
    $$->qualified_name_ = $4;
    $$->name_1_ = $7;
} 
 | ALTER MATERIALIZED VIEW IF EXISTS qualified_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE23;
    $$->qualified_name_ = $6;
    $$->name_1_ = $9;
} 
 | ALTER FOREIGN TABLE relation_expr SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE24;
    $$->relation_expr_ = $4;
    $$->name_1_ = $7;
} 
 | ALTER FOREIGN TABLE IF EXISTS relation_expr SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE25;
    $$->relation_expr_ = $6;
    $$->name_1_ = $9;
} 
 | ALTER TYPE any_name SET SCHEMA name {
    $$ = new Alterobjectschemastmt();
    $$->case_idx_ = CASE26;
    $$->any_name_ = $3;
    $$->name_1_ = $6;
} 
 ;

alteroperatorstmt:
    error alteroperatorstmt { $$ = $2; } |
ALTER OPERATOR operator_with_argtypes SET OP_LP operator_def_list OP_RP {
    $$ = new Alteroperatorstmt();
    $$->case_idx_ = CASE0;
    $$->operator_with_argtypes_ = $3;
    $$->operator_def_list_ = $6;
} 
 ;

operator_def_list:
    error operator_def_list { $$ = $2; } |
operator_def_elem {
    $$ = new OperatorDefList();
    $$->case_idx_ = CASE0;
    $$->operator_def_elem_ = $1;
} 
 | operator_def_list OP_COMMA operator_def_elem {
    $$ = new OperatorDefList();
    $$->case_idx_ = CASE1;
    $$->operator_def_list_ = $1;
    $$->operator_def_elem_ = $3;
} 
 ;

operator_def_elem:
    error operator_def_elem { $$ = $2; } |
collabel OP_EQUAL NONE {
    $$ = new OperatorDefElem();
    $$->case_idx_ = CASE0;
    $$->collabel_ = $1;
} 
 | collabel OP_EQUAL operator_def_arg {
    $$ = new OperatorDefElem();
    $$->case_idx_ = CASE1;
    $$->collabel_ = $1;
    $$->operator_def_arg_ = $3;
} 
 ;

operator_def_arg:
    error operator_def_arg { $$ = $2; } |
func_type {
    $$ = new OperatorDefArg();
    $$->case_idx_ = CASE0;
    $$->func_type_ = $1;
} 
 | reserved_keyword {
    $$ = new OperatorDefArg();
    $$->case_idx_ = CASE1;
    $$->reserved_keyword_ = $1;
} 
 | qual_all_op {
    $$ = new OperatorDefArg();
    $$->case_idx_ = CASE2;
    $$->qual_all_op_ = $1;
} 
 | numericonly {
    $$ = new OperatorDefArg();
    $$->case_idx_ = CASE3;
    $$->numericonly_ = $1;
} 
 | sconst {
    $$ = new OperatorDefArg();
    $$->case_idx_ = CASE4;
    $$->sconst_ = $1;
} 
 ;

altertypestmt:
    error altertypestmt { $$ = $2; } |
ALTER TYPE any_name SET OP_LP operator_def_list OP_RP {
    $$ = new Altertypestmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->operator_def_list_ = $6;
} 
 ;

alterownerstmt:
    error alterownerstmt { $$ = $2; } |
ALTER AGGREGATE aggregate_with_argtypes OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE0;
    $$->aggregate_with_argtypes_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER COLLATION any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER CONVERSION any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE2;
    $$->any_name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER DATABASE name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE3;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER DOMAIN any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE4;
    $$->any_name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER FUNCTION function_with_argtypes OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE5;
    $$->function_with_argtypes_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER opt_procedural LANGUAGE name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE6;
    $$->opt_procedural_ = $2;
    $$->name_ = $4;
    $$->rolespec_ = $7;
} 
 | ALTER LARGE OBJECT numericonly OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE7;
    $$->numericonly_ = $4;
    $$->rolespec_ = $7;
} 
 | ALTER OPERATOR operator_with_argtypes OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE8;
    $$->operator_with_argtypes_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER OPERATOR CLASS any_name USING name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE9;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->rolespec_ = $9;
} 
 | ALTER OPERATOR FAMILY any_name USING name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE10;
    $$->any_name_ = $4;
    $$->name_ = $6;
    $$->rolespec_ = $9;
} 
 | ALTER PROCEDURE procedure_with_argtypes OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE11;
    $$->procedure_with_argtypes_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER ROUTINE procedure_with_argtypes OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE12;
    $$->procedure_with_argtypes_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER SCHEMA name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE13;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER TYPE any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE14;
    $$->any_name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER TABLESPACE name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE15;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER STATISTICS any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE16;
    $$->any_name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER TEXT SEARCH DICTIONARY any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE17;
    $$->any_name_ = $5;
    $$->rolespec_ = $8;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE18;
    $$->any_name_ = $5;
    $$->rolespec_ = $8;
} 
 | ALTER FOREIGN DATA WRAPPER name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE19;
    $$->name_ = $5;
    $$->rolespec_ = $8;
} 
 | ALTER SERVER name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE20;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER EVENT TRIGGER name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE21;
    $$->name_ = $4;
    $$->rolespec_ = $7;
} 
 | ALTER PUBLICATION name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE22;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 | ALTER SUBSCRIPTION name OWNER TO rolespec {
    $$ = new Alterownerstmt();
    $$->case_idx_ = CASE23;
    $$->name_ = $3;
    $$->rolespec_ = $6;
} 
 ;

createpublicationstmt:
    error createpublicationstmt { $$ = $2; } |
CREATE PUBLICATION name opt_publication_for_tables opt_definition {
    $$ = new Createpublicationstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->opt_publication_for_tables_ = $4;
    $$->opt_definition_ = $5;
} 
 ;

opt_publication_for_tables:
    error opt_publication_for_tables { $$ = $2; } |
publication_for_tables {
    $$ = new OptPublicationForTables();
    $$->case_idx_ = CASE0;
    $$->publication_for_tables_ = $1;
} 
 |  {
    $$ = new OptPublicationForTables();
    $$->case_idx_ = CASE1;
} 
 ;

publication_for_tables:
    error publication_for_tables { $$ = $2; } |
FOR TABLE relation_expr_list {
    $$ = new PublicationForTables();
    $$->case_idx_ = CASE0;
    $$->relation_expr_list_ = $3;
} 
 | FOR ALL TABLES {
    $$ = new PublicationForTables();
    $$->case_idx_ = CASE1;
} 
 ;

alterpublicationstmt:
    error alterpublicationstmt { $$ = $2; } |
ALTER PUBLICATION name SET definition {
    $$ = new Alterpublicationstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->definition_ = $5;
} 
 | ALTER PUBLICATION name ADD TABLE relation_expr_list {
    $$ = new Alterpublicationstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
    $$->relation_expr_list_ = $6;
} 
 | ALTER PUBLICATION name SET TABLE relation_expr_list {
    $$ = new Alterpublicationstmt();
    $$->case_idx_ = CASE2;
    $$->name_ = $3;
    $$->relation_expr_list_ = $6;
} 
 | ALTER PUBLICATION name DROP TABLE relation_expr_list {
    $$ = new Alterpublicationstmt();
    $$->case_idx_ = CASE3;
    $$->name_ = $3;
    $$->relation_expr_list_ = $6;
} 
 ;

createsubscriptionstmt:
    error createsubscriptionstmt { $$ = $2; } |
CREATE SUBSCRIPTION name CONNECTION sconst PUBLICATION name_list opt_definition {
    $$ = new Createsubscriptionstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->sconst_ = $5;
    $$->name_list_ = $7;
    $$->opt_definition_ = $8;
} 
 ;

altersubscriptionstmt:
    error altersubscriptionstmt { $$ = $2; } |
ALTER SUBSCRIPTION name SET definition {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->definition_ = $5;
} 
 | ALTER SUBSCRIPTION name CONNECTION sconst {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
    $$->sconst_ = $5;
} 
 | ALTER SUBSCRIPTION name REFRESH PUBLICATION opt_definition {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE2;
    $$->name_ = $3;
    $$->opt_definition_ = $6;
} 
 | ALTER SUBSCRIPTION name ADD PUBLICATION name_list opt_definition {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE3;
    $$->name_ = $3;
    $$->name_list_ = $6;
    $$->opt_definition_ = $7;
} 
 | ALTER SUBSCRIPTION name DROP PUBLICATION name_list opt_definition {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE4;
    $$->name_ = $3;
    $$->name_list_ = $6;
    $$->opt_definition_ = $7;
} 
 | ALTER SUBSCRIPTION name SET PUBLICATION name_list opt_definition {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE5;
    $$->name_ = $3;
    $$->name_list_ = $6;
    $$->opt_definition_ = $7;
} 
 | ALTER SUBSCRIPTION name ENABLE {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE6;
    $$->name_ = $3;
} 
 | ALTER SUBSCRIPTION name DISABLE {
    $$ = new Altersubscriptionstmt();
    $$->case_idx_ = CASE7;
    $$->name_ = $3;
} 
 ;

dropsubscriptionstmt:
    error dropsubscriptionstmt { $$ = $2; } |
DROP SUBSCRIPTION name opt_drop_behavior {
    $$ = new Dropsubscriptionstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->opt_drop_behavior_ = $4;
} 
 | DROP SUBSCRIPTION IF EXISTS name opt_drop_behavior {
    $$ = new Dropsubscriptionstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $5;
    $$->opt_drop_behavior_ = $6;
} 
 ;

rulestmt:
    error rulestmt { $$ = $2; } |
CREATE opt_or_replace RULE name AS ON event TO qualified_name where_clause DO opt_instead ruleactionlist {
    $$ = new Rulestmt();
    $$->case_idx_ = CASE0;
    $$->opt_or_replace_ = $2;
    $$->name_ = $4;
    $$->event_ = $7;
    $$->qualified_name_ = $9;
    $$->where_clause_ = $10;
    $$->opt_instead_ = $12;
    $$->ruleactionlist_ = $13;
} 
 ;

ruleactionlist:
    error ruleactionlist { $$ = $2; } |
NOTHING {
    $$ = new Ruleactionlist();
    $$->case_idx_ = CASE0;
} 
 | ruleactionstmt {
    $$ = new Ruleactionlist();
    $$->case_idx_ = CASE1;
    $$->ruleactionstmt_ = $1;
} 
 | OP_LP ruleactionmulti OP_RP {
    $$ = new Ruleactionlist();
    $$->case_idx_ = CASE2;
    $$->ruleactionmulti_ = $2;
} 
 ;

ruleactionmulti:
    error ruleactionmulti { $$ = $2; } |
ruleactionmulti OP_SEMI ruleactionstmtorempty {
    $$ = new Ruleactionmulti();
    $$->case_idx_ = CASE0;
    $$->ruleactionmulti_ = $1;
    $$->ruleactionstmtorempty_ = $3;
} 
 | ruleactionstmtorempty {
    $$ = new Ruleactionmulti();
    $$->case_idx_ = CASE1;
    $$->ruleactionstmtorempty_ = $1;
} 
 ;

ruleactionstmt:
    error ruleactionstmt { $$ = $2; } |
selectstmt {
    $$ = new Ruleactionstmt();
    $$->case_idx_ = CASE0;
    $$->selectstmt_ = $1;
} 
 | insertstmt {
    $$ = new Ruleactionstmt();
    $$->case_idx_ = CASE1;
    $$->insertstmt_ = $1;
} 
 | updatestmt {
    $$ = new Ruleactionstmt();
    $$->case_idx_ = CASE2;
    $$->updatestmt_ = $1;
} 
 | deletestmt {
    $$ = new Ruleactionstmt();
    $$->case_idx_ = CASE3;
    $$->deletestmt_ = $1;
} 
 | notifystmt {
    $$ = new Ruleactionstmt();
    $$->case_idx_ = CASE4;
    $$->notifystmt_ = $1;
} 
 ;

ruleactionstmtorempty:
    error ruleactionstmtorempty { $$ = $2; } |
ruleactionstmt {
    $$ = new Ruleactionstmtorempty();
    $$->case_idx_ = CASE0;
    $$->ruleactionstmt_ = $1;
} 
 |  {
    $$ = new Ruleactionstmtorempty();
    $$->case_idx_ = CASE1;
} 
 ;

event:
    error event { $$ = $2; } |
SELECT {
    $$ = new Event();
    $$->case_idx_ = CASE0;
} 
 | UPDATE {
    $$ = new Event();
    $$->case_idx_ = CASE1;
} 
 | DELETE {
    $$ = new Event();
    $$->case_idx_ = CASE2;
} 
 | INSERT {
    $$ = new Event();
    $$->case_idx_ = CASE3;
} 
 ;

opt_instead:
    error opt_instead { $$ = $2; } |
INSTEAD {
    $$ = new OptInstead();
    $$->case_idx_ = CASE0;
} 
 | ALSO {
    $$ = new OptInstead();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptInstead();
    $$->case_idx_ = CASE2;
} 
 ;

notifystmt:
    error notifystmt { $$ = $2; } |
NOTIFY colid notify_payload {
    $$ = new Notifystmt();
    $$->case_idx_ = CASE0;
    $$->colid_ = $2;
    $$->notify_payload_ = $3;
} 
 ;

notify_payload:
    error notify_payload { $$ = $2; } |
OP_COMMA sconst {
    $$ = new NotifyPayload();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $2;
} 
 |  {
    $$ = new NotifyPayload();
    $$->case_idx_ = CASE1;
} 
 ;

listenstmt:
    error listenstmt { $$ = $2; } |
LISTEN colid {
    $$ = new Listenstmt();
    $$->case_idx_ = CASE0;
    $$->colid_ = $2;
} 
 ;

unlistenstmt:
    error unlistenstmt { $$ = $2; } |
UNLISTEN colid {
    $$ = new Unlistenstmt();
    $$->case_idx_ = CASE0;
    $$->colid_ = $2;
} 
 | UNLISTEN OP_MUL {
    $$ = new Unlistenstmt();
    $$->case_idx_ = CASE1;
} 
 ;

transactionstmt:
    error transactionstmt { $$ = $2; } |
ABORT opt_transaction opt_transaction_chain {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE0;
    $$->opt_transaction_ = $2;
    $$->opt_transaction_chain_ = $3;
} 
 | START TRANSACTION transaction_mode_list_or_empty {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE1;
    $$->transaction_mode_list_or_empty_ = $3;
} 
 | COMMIT opt_transaction opt_transaction_chain {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE2;
    $$->opt_transaction_ = $2;
    $$->opt_transaction_chain_ = $3;
} 
 | ROLLBACK opt_transaction opt_transaction_chain {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE3;
    $$->opt_transaction_ = $2;
    $$->opt_transaction_chain_ = $3;
} 
 | SAVEPOINT colid {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE4;
    $$->colid_ = $2;
} 
 | RELEASE SAVEPOINT colid {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE5;
    $$->colid_ = $3;
} 
 | RELEASE colid {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE6;
    $$->colid_ = $2;
} 
 | ROLLBACK opt_transaction TO SAVEPOINT colid {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE7;
    $$->opt_transaction_ = $2;
    $$->colid_ = $5;
} 
 | ROLLBACK opt_transaction TO colid {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE8;
    $$->opt_transaction_ = $2;
    $$->colid_ = $4;
} 
 | PREPARE TRANSACTION sconst {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE9;
    $$->sconst_ = $3;
} 
 | COMMIT PREPARED sconst {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE10;
    $$->sconst_ = $3;
} 
 | ROLLBACK PREPARED sconst {
    $$ = new Transactionstmt();
    $$->case_idx_ = CASE11;
    $$->sconst_ = $3;
} 
 ;

transactionstmtlegacy:
    error transactionstmtlegacy { $$ = $2; } |
BEGIN opt_transaction transaction_mode_list_or_empty {
    $$ = new Transactionstmtlegacy();
    $$->case_idx_ = CASE0;
    $$->opt_transaction_ = $2;
    $$->transaction_mode_list_or_empty_ = $3;
} 
 | END opt_transaction opt_transaction_chain {
    $$ = new Transactionstmtlegacy();
    $$->case_idx_ = CASE1;
    $$->opt_transaction_ = $2;
    $$->opt_transaction_chain_ = $3;
} 
 ;

opt_transaction:
    error opt_transaction { $$ = $2; } |
WORK {
    $$ = new OptTransaction();
    $$->case_idx_ = CASE0;
} 
 | TRANSACTION {
    $$ = new OptTransaction();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptTransaction();
    $$->case_idx_ = CASE2;
} 
 ;

transaction_mode_item:
    error transaction_mode_item { $$ = $2; } |
ISOLATION LEVEL iso_level {
    $$ = new TransactionModeItem();
    $$->case_idx_ = CASE0;
    $$->iso_level_ = $3;
} 
 | READ ONLY {
    $$ = new TransactionModeItem();
    $$->case_idx_ = CASE1;
} 
 | READ WRITE {
    $$ = new TransactionModeItem();
    $$->case_idx_ = CASE2;
} 
 | DEFERRABLE {
    $$ = new TransactionModeItem();
    $$->case_idx_ = CASE3;
} 
 | NOT DEFERRABLE {
    $$ = new TransactionModeItem();
    $$->case_idx_ = CASE4;
} 
 ;

transaction_mode_list:
    error transaction_mode_list { $$ = $2; } |
transaction_mode_item {
    $$ = new TransactionModeList();
    $$->case_idx_ = CASE0;
    $$->transaction_mode_item_ = $1;
} 
 | transaction_mode_list OP_COMMA transaction_mode_item {
    $$ = new TransactionModeList();
    $$->case_idx_ = CASE1;
    $$->transaction_mode_list_ = $1;
    $$->transaction_mode_item_ = $3;
} 
 | transaction_mode_list transaction_mode_item {
    $$ = new TransactionModeList();
    $$->case_idx_ = CASE2;
    $$->transaction_mode_list_ = $1;
    $$->transaction_mode_item_ = $2;
} 
 ;

transaction_mode_list_or_empty:
    error transaction_mode_list_or_empty { $$ = $2; } |
transaction_mode_list {
    $$ = new TransactionModeListOrEmpty();
    $$->case_idx_ = CASE0;
    $$->transaction_mode_list_ = $1;
} 
 |  {
    $$ = new TransactionModeListOrEmpty();
    $$->case_idx_ = CASE1;
} 
 ;

opt_transaction_chain:
    error opt_transaction_chain { $$ = $2; } |
AND CHAIN {
    $$ = new OptTransactionChain();
    $$->case_idx_ = CASE0;
} 
 | AND NO CHAIN {
    $$ = new OptTransactionChain();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptTransactionChain();
    $$->case_idx_ = CASE2;
} 
 ;

viewstmt:
    error viewstmt { $$ = $2; } |
CREATE opttemp VIEW qualified_name opt_column_list opt_reloptions AS selectstmt opt_check_option {
    $$ = new Viewstmt();
    $$->case_idx_ = CASE0;
    $$->opttemp_ = $2;
    $$->qualified_name_ = $4;
    $$->opt_column_list_ = $5;
    $$->opt_reloptions_ = $6;
    $$->selectstmt_ = $8;
    $$->opt_check_option_ = $9;

    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE OR REPLACE opttemp VIEW qualified_name opt_column_list opt_reloptions AS selectstmt opt_check_option {
    $$ = new Viewstmt();
    $$->case_idx_ = CASE1;
    $$->opttemp_ = $4;
    $$->qualified_name_ = $6;
    $$->opt_column_list_ = $7;
    $$->opt_reloptions_ = $8;
    $$->selectstmt_ = $10;
    $$->opt_check_option_ = $11;

    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE opttemp RECURSIVE VIEW qualified_name OP_LP columnlist OP_RP opt_reloptions AS selectstmt opt_check_option {
    $$ = new Viewstmt();
    $$->case_idx_ = CASE2;
    $$->opttemp_ = $2;
    $$->qualified_name_ = $5;
    $$->columnlist_ = $7;
    $$->opt_reloptions_ = $9;
    $$->selectstmt_ = $11;
    $$->opt_check_option_ = $12;

    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
                if(tmp3){
                    tmp3->data_type__ = kDataTableName;
                    tmp3->scope_ = 1;
                    tmp3->data_flag_ = (DATAFLAG)1;
                }
            }
        }
    }

} 
 | CREATE OR REPLACE opttemp RECURSIVE VIEW qualified_name OP_LP columnlist OP_RP opt_reloptions AS selectstmt opt_check_option {
    $$ = new Viewstmt();
    $$->case_idx_ = CASE3;
    $$->opttemp_ = $4;
    $$->qualified_name_ = $7;
    $$->columnlist_ = $9;
    $$->opt_reloptions_ = $11;
    $$->selectstmt_ = $13;
    $$->opt_check_option_ = $14;
    if($$){
        auto tmp1= $$->qualified_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

opt_check_option:
    error opt_check_option { $$ = $2; } |
WITH CHECK OPTION {
    $$ = new OptCheckOption();
    $$->case_idx_ = CASE0;
} 
 | WITH CASCADED CHECK OPTION {
    $$ = new OptCheckOption();
    $$->case_idx_ = CASE1;
} 
 | WITH LOCAL CHECK OPTION {
    $$ = new OptCheckOption();
    $$->case_idx_ = CASE2;
} 
 |  {
    $$ = new OptCheckOption();
    $$->case_idx_ = CASE3;
} 
 ;

loadstmt:
    error loadstmt { $$ = $2; } |
LOAD file_name {
    $$ = new Loadstmt();
    $$->case_idx_ = CASE0;
    $$->file_name_ = $2;
} 
 ;

createdbstmt:
    error createdbstmt { $$ = $2; } |
CREATE DATABASE name opt_with createdb_opt_list {
    $$ = new Createdbstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->opt_with_ = $4;
    $$->createdb_opt_list_ = $5;
} 
 ;

createdb_opt_list:
    error createdb_opt_list { $$ = $2; } |
createdb_opt_items {
    $$ = new CreatedbOptList();
    $$->case_idx_ = CASE0;
    $$->createdb_opt_items_ = $1;
} 
 |  {
    $$ = new CreatedbOptList();
    $$->case_idx_ = CASE1;
} 
 ;

createdb_opt_items:
    error createdb_opt_items { $$ = $2; } |
createdb_opt_item {
    $$ = new CreatedbOptItems();
    $$->case_idx_ = CASE0;
    $$->createdb_opt_item_ = $1;
} 
 | createdb_opt_items createdb_opt_item {
    $$ = new CreatedbOptItems();
    $$->case_idx_ = CASE1;
    $$->createdb_opt_items_ = $1;
    $$->createdb_opt_item_ = $2;
} 
 ;

createdb_opt_item:
    error createdb_opt_item { $$ = $2; } |
createdb_opt_name opt_equal signediconst {
    $$ = new CreatedbOptItem();
    $$->case_idx_ = CASE0;
    $$->createdb_opt_name_ = $1;
    $$->opt_equal_ = $2;
    $$->signediconst_ = $3;
} 
 | createdb_opt_name opt_equal opt_boolean_or_string {
    $$ = new CreatedbOptItem();
    $$->case_idx_ = CASE1;
    $$->createdb_opt_name_ = $1;
    $$->opt_equal_ = $2;
    $$->opt_boolean_or_string_ = $3;
} 
 | createdb_opt_name opt_equal DEFAULT {
    $$ = new CreatedbOptItem();
    $$->case_idx_ = CASE2;
    $$->createdb_opt_name_ = $1;
    $$->opt_equal_ = $2;
} 
 ;

createdb_opt_name:
    error createdb_opt_name { $$ = $2; } |
ident {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | CONNECTION LIMIT {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE1;
} 
 | ENCODING {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE2;
} 
 | LOCATION {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE3;
} 
 | OWNER {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE4;
} 
 | TABLESPACE {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE5;
} 
 | TEMPLATE {
    $$ = new CreatedbOptName();
    $$->case_idx_ = CASE6;
} 
 ;

opt_equal:
    error opt_equal { $$ = $2; } |
OP_EQUAL {
    $$ = new OptEqual();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptEqual();
    $$->case_idx_ = CASE1;
} 
 ;

alterdatabasestmt:
    error alterdatabasestmt { $$ = $2; } |
ALTER DATABASE name WITH createdb_opt_list {
    $$ = new Alterdatabasestmt();
    $$->case_idx_ = CASE0;
    $$->name_1_ = $3;
    $$->createdb_opt_list_ = $5;
} 
 | ALTER DATABASE name createdb_opt_list {
    $$ = new Alterdatabasestmt();
    $$->case_idx_ = CASE1;
    $$->name_1_ = $3;
    $$->createdb_opt_list_ = $4;
} 
 | ALTER DATABASE name SET TABLESPACE name {
    $$ = new Alterdatabasestmt();
    $$->case_idx_ = CASE2;
    $$->name_1_ = $3;
    $$->name_2_ = $6;
} 
 ;

alterdatabasesetstmt:
    error alterdatabasesetstmt { $$ = $2; } |
ALTER DATABASE name setresetclause {
    $$ = new Alterdatabasesetstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
    $$->setresetclause_ = $4;
} 
 ;

dropdbstmt:
    error dropdbstmt { $$ = $2; } |
DROP DATABASE name {
    $$ = new Dropdbstmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $3;
} 
 | DROP DATABASE IF EXISTS name {
    $$ = new Dropdbstmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $5;
} 
 | DROP DATABASE name opt_with OP_LP drop_option_list OP_RP {
    $$ = new Dropdbstmt();
    $$->case_idx_ = CASE2;
    $$->name_ = $3;
    $$->opt_with_ = $4;
    $$->drop_option_list_ = $6;
} 
 | DROP DATABASE IF EXISTS name opt_with OP_LP drop_option_list OP_RP {
    $$ = new Dropdbstmt();
    $$->case_idx_ = CASE3;
    $$->name_ = $5;
    $$->opt_with_ = $6;
    $$->drop_option_list_ = $8;
} 
 ;

drop_option_list:
    error drop_option_list { $$ = $2; } |
drop_option {
    $$ = new DropOptionList();
    $$->case_idx_ = CASE0;
    $$->drop_option_ = $1;
} 
 | drop_option_list OP_COMMA drop_option {
    $$ = new DropOptionList();
    $$->case_idx_ = CASE1;
    $$->drop_option_list_ = $1;
    $$->drop_option_ = $3;
} 
 ;

drop_option:
    error drop_option { $$ = $2; } |
FORCE {
    $$ = new DropOption();
    $$->case_idx_ = CASE0;
} 
 ;

altercollationstmt:
    error altercollationstmt { $$ = $2; } |
ALTER COLLATION any_name REFRESH VERSION {
    $$ = new Altercollationstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
} 
 ;

altersystemstmt:
    error altersystemstmt { $$ = $2; } |
ALTER SYSTEM SET generic_set {
    $$ = new Altersystemstmt();
    $$->case_idx_ = CASE0;
    $$->generic_set_ = $4;
} 
 | ALTER SYSTEM RESET generic_reset {
    $$ = new Altersystemstmt();
    $$->case_idx_ = CASE1;
    $$->generic_reset_ = $4;
} 
 ;

createdomainstmt:
    error createdomainstmt { $$ = $2; } |
CREATE DOMAIN any_name opt_as typename colquallist {
    $$ = new Createdomainstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->opt_as_ = $4;
    $$->typename_ = $5;
    $$->colquallist_ = $6;
    if($$){
        auto tmp1= $$->any_name_;
        if(tmp1){
            auto tmp2= tmp1->colid_;
            if(tmp2){
                auto tmp3= tmp2->ident_;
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

alterdomainstmt:
    error alterdomainstmt { $$ = $2; } |
ALTER DOMAIN any_name alter_column_default {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $3;
    $$->alter_column_default_ = $4;
} 
 | ALTER DOMAIN any_name DROP NOT NULL {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_ = $3;
} 
 | ALTER DOMAIN any_name SET NOT NULL {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE2;
    $$->any_name_ = $3;
} 
 | ALTER DOMAIN any_name ADD tableconstraint {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE3;
    $$->any_name_ = $3;
    $$->tableconstraint_ = $5;
} 
 | ALTER DOMAIN any_name DROP CONSTRAINT name opt_drop_behavior {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE4;
    $$->any_name_ = $3;
    $$->name_ = $6;
    $$->opt_drop_behavior_ = $7;
} 
 | ALTER DOMAIN any_name DROP CONSTRAINT IF EXISTS name opt_drop_behavior {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE5;
    $$->any_name_ = $3;
    $$->name_ = $8;
    $$->opt_drop_behavior_ = $9;
} 
 | ALTER DOMAIN any_name VALIDATE CONSTRAINT name {
    $$ = new Alterdomainstmt();
    $$->case_idx_ = CASE6;
    $$->any_name_ = $3;
    $$->name_ = $6;
} 
 ;

opt_as:
    error opt_as { $$ = $2; } |
AS {
    $$ = new OptAs();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptAs();
    $$->case_idx_ = CASE1;
} 
 ;

altertsdictionarystmt:
    error altertsdictionarystmt { $$ = $2; } |
ALTER TEXT SEARCH DICTIONARY any_name definition {
    $$ = new Altertsdictionarystmt();
    $$->case_idx_ = CASE0;
    $$->any_name_ = $5;
    $$->definition_ = $6;
} 
 ;

altertsconfigurationstmt:
    error altertsconfigurationstmt { $$ = $2; } |
ALTER TEXT SEARCH CONFIGURATION any_name ADD MAPPING FOR name_list any_with any_name_list {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE0;
    $$->any_name_1_ = $5;
    $$->name_list_ = $9;
    $$->any_with_ = $10;
    $$->any_name_list_ = $11;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name ALTER MAPPING FOR name_list any_with any_name_list {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE1;
    $$->any_name_1_ = $5;
    $$->name_list_ = $9;
    $$->any_with_ = $10;
    $$->any_name_list_ = $11;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name ALTER MAPPING REPLACE any_name any_with any_name {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE2;
    $$->any_name_1_ = $5;
    $$->any_name_2_ = $9;
    $$->any_with_ = $10;
    $$->any_name_3_ = $11;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name ALTER MAPPING FOR name_list REPLACE any_name any_with any_name {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE3;
    $$->any_name_1_ = $5;
    $$->name_list_ = $9;
    $$->any_name_2_ = $11;
    $$->any_with_ = $12;
    $$->any_name_3_ = $13;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name DROP MAPPING FOR name_list {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE4;
    $$->any_name_1_ = $5;
    $$->name_list_ = $9;
} 
 | ALTER TEXT SEARCH CONFIGURATION any_name DROP MAPPING IF EXISTS FOR name_list {
    $$ = new Altertsconfigurationstmt();
    $$->case_idx_ = CASE5;
    $$->any_name_1_ = $5;
    $$->name_list_ = $11;
} 
 ;

any_with:
    error any_with { $$ = $2; } |
WITH {
    $$ = new AnyWith();
    $$->case_idx_ = CASE0;
} 
 | WITH_LA {
    $$ = new AnyWith();
    $$->case_idx_ = CASE1;
} 
 ;

createconversionstmt:
    error createconversionstmt { $$ = $2; } |
CREATE opt_default CONVERSION any_name FOR sconst TO sconst FROM any_name {
    $$ = new Createconversionstmt();
    $$->case_idx_ = CASE0;
    $$->opt_default_ = $2;
    $$->any_name_1_ = $4;
    $$->sconst_1_ = $6;
    $$->sconst_2_ = $8;
    $$->any_name_2_ = $10;
} 
 ;

clusterstmt:
    error clusterstmt { $$ = $2; } |
CLUSTER opt_verbose qualified_name cluster_index_specification {
    $$ = new Clusterstmt();
    $$->case_idx_ = CASE0;
    $$->opt_verbose_ = $2;
    $$->qualified_name_ = $3;
    $$->cluster_index_specification_ = $4;
} 
 | CLUSTER OP_LP utility_option_list OP_RP qualified_name cluster_index_specification {
    $$ = new Clusterstmt();
    $$->case_idx_ = CASE1;
    $$->utility_option_list_ = $3;
    $$->qualified_name_ = $5;
    $$->cluster_index_specification_ = $6;
} 
 | CLUSTER opt_verbose {
    $$ = new Clusterstmt();
    $$->case_idx_ = CASE2;
    $$->opt_verbose_ = $2;
} 
 | CLUSTER opt_verbose name ON qualified_name {
    $$ = new Clusterstmt();
    $$->case_idx_ = CASE3;
    $$->opt_verbose_ = $2;
    $$->name_ = $3;
    $$->qualified_name_ = $5;
} 
 ;

cluster_index_specification:
    error cluster_index_specification { $$ = $2; } |
USING name {
    $$ = new ClusterIndexSpecification();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 |  {
    $$ = new ClusterIndexSpecification();
    $$->case_idx_ = CASE1;
} 
 ;

vacuumstmt:
    error vacuumstmt { $$ = $2; } |
VACUUM opt_full opt_freeze opt_verbose opt_analyze opt_vacuum_relation_list {
    $$ = new Vacuumstmt();
    $$->case_idx_ = CASE0;
    $$->opt_full_ = $2;
    $$->opt_freeze_ = $3;
    $$->opt_verbose_ = $4;
    $$->opt_analyze_ = $5;
    $$->opt_vacuum_relation_list_ = $6;
} 
 | VACUUM OP_LP utility_option_list OP_RP opt_vacuum_relation_list {
    $$ = new Vacuumstmt();
    $$->case_idx_ = CASE1;
    $$->utility_option_list_ = $3;
    $$->opt_vacuum_relation_list_ = $5;
} 
 ;

analyzestmt:
    error analyzestmt { $$ = $2; } |
analyze_keyword opt_verbose opt_vacuum_relation_list {
    $$ = new Analyzestmt();
    $$->case_idx_ = CASE0;
    $$->analyze_keyword_ = $1;
    $$->opt_verbose_ = $2;
    $$->opt_vacuum_relation_list_ = $3;
} 
 | analyze_keyword OP_LP utility_option_list OP_RP opt_vacuum_relation_list {
    $$ = new Analyzestmt();
    $$->case_idx_ = CASE1;
    $$->analyze_keyword_ = $1;
    $$->utility_option_list_ = $3;
    $$->opt_vacuum_relation_list_ = $5;
} 
 ;

utility_option_list:
    error utility_option_list { $$ = $2; } |
utility_option_elem {
    $$ = new UtilityOptionList();
    $$->case_idx_ = CASE0;
    $$->utility_option_elem_ = $1;
} 
 | utility_option_list OP_COMMA utility_option_elem {
    $$ = new UtilityOptionList();
    $$->case_idx_ = CASE1;
    $$->utility_option_list_ = $1;
    $$->utility_option_elem_ = $3;
} 
 ;

analyze_keyword:
    error analyze_keyword { $$ = $2; } |
ANALYZE {
    $$ = new AnalyzeKeyword();
    $$->case_idx_ = CASE0;
} 
 | ANALYSE {
    $$ = new AnalyzeKeyword();
    $$->case_idx_ = CASE1;
} 
 ;

utility_option_elem:
    error utility_option_elem { $$ = $2; } |
utility_option_name utility_option_arg {
    $$ = new UtilityOptionElem();
    $$->case_idx_ = CASE0;
    $$->utility_option_name_ = $1;
    $$->utility_option_arg_ = $2;
} 
 ;

utility_option_name:
    error utility_option_name { $$ = $2; } |
nonreservedword {
    $$ = new UtilityOptionName();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_ = $1;
} 
 | analyze_keyword {
    $$ = new UtilityOptionName();
    $$->case_idx_ = CASE1;
    $$->analyze_keyword_ = $1;
} 
 ;

utility_option_arg:
    error utility_option_arg { $$ = $2; } |
opt_boolean_or_string {
    $$ = new UtilityOptionArg();
    $$->case_idx_ = CASE0;
    $$->opt_boolean_or_string_ = $1;
} 
 | numericonly {
    $$ = new UtilityOptionArg();
    $$->case_idx_ = CASE1;
    $$->numericonly_ = $1;
} 
 |  {
    $$ = new UtilityOptionArg();
    $$->case_idx_ = CASE2;
} 
 ;

opt_analyze:
    error opt_analyze { $$ = $2; } |
analyze_keyword {
    $$ = new OptAnalyze();
    $$->case_idx_ = CASE0;
    $$->analyze_keyword_ = $1;
} 
 |  {
    $$ = new OptAnalyze();
    $$->case_idx_ = CASE1;
} 
 ;

opt_verbose:
    error opt_verbose { $$ = $2; } |
VERBOSE {
    $$ = new OptVerbose();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptVerbose();
    $$->case_idx_ = CASE1;
} 
 ;

opt_full:
    error opt_full { $$ = $2; } |
FULL {
    $$ = new OptFull();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptFull();
    $$->case_idx_ = CASE1;
} 
 ;

opt_freeze:
    error opt_freeze { $$ = $2; } |
FREEZE {
    $$ = new OptFreeze();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptFreeze();
    $$->case_idx_ = CASE1;
} 
 ;

opt_name_list:
    error opt_name_list { $$ = $2; } |
OP_LP name_list OP_RP {
    $$ = new OptNameList();
    $$->case_idx_ = CASE0;
    $$->name_list_ = $2;
} 
 |  {
    $$ = new OptNameList();
    $$->case_idx_ = CASE1;
} 
 ;

vacuum_relation:
    error vacuum_relation { $$ = $2; } |
qualified_name opt_name_list {
    $$ = new VacuumRelation();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
    $$->opt_name_list_ = $2;
} 
 ;

vacuum_relation_list:
    error vacuum_relation_list { $$ = $2; } |
vacuum_relation {
    $$ = new VacuumRelationList();
    $$->case_idx_ = CASE0;
    $$->vacuum_relation_ = $1;
} 
 | vacuum_relation_list OP_COMMA vacuum_relation {
    $$ = new VacuumRelationList();
    $$->case_idx_ = CASE1;
    $$->vacuum_relation_list_ = $1;
    $$->vacuum_relation_ = $3;
} 
 ;

opt_vacuum_relation_list:
    error opt_vacuum_relation_list { $$ = $2; } |
vacuum_relation_list {
    $$ = new OptVacuumRelationList();
    $$->case_idx_ = CASE0;
    $$->vacuum_relation_list_ = $1;
} 
 |  {
    $$ = new OptVacuumRelationList();
    $$->case_idx_ = CASE1;
} 
 ;

explainstmt:
    error explainstmt { $$ = $2; } |
EXPLAIN explainablestmt {
    $$ = new Explainstmt();
    $$->case_idx_ = CASE0;
    $$->explainablestmt_ = $2;
} 
 | EXPLAIN analyze_keyword opt_verbose explainablestmt {
    $$ = new Explainstmt();
    $$->case_idx_ = CASE1;
    $$->analyze_keyword_ = $2;
    $$->opt_verbose_ = $3;
    $$->explainablestmt_ = $4;
} 
 | EXPLAIN VERBOSE explainablestmt {
    $$ = new Explainstmt();
    $$->case_idx_ = CASE2;
    $$->explainablestmt_ = $3;
} 
 | EXPLAIN OP_LP utility_option_list OP_RP explainablestmt {
    $$ = new Explainstmt();
    $$->case_idx_ = CASE3;
    $$->utility_option_list_ = $3;
    $$->explainablestmt_ = $5;
} 
 ;

explainablestmt:
    error explainablestmt { $$ = $2; } |
selectstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE0;
    $$->selectstmt_ = $1;
} 
 | insertstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE1;
    $$->insertstmt_ = $1;
} 
 | updatestmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE2;
    $$->updatestmt_ = $1;
} 
 | deletestmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE3;
    $$->deletestmt_ = $1;
} 
 | declarecursorstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE4;
    $$->declarecursorstmt_ = $1;
} 
 | createasstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE5;
    $$->createasstmt_ = $1;
} 
 | creatematviewstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE6;
    $$->creatematviewstmt_ = $1;
} 
 | refreshmatviewstmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE7;
    $$->refreshmatviewstmt_ = $1;
} 
 | executestmt {
    $$ = new Explainablestmt();
    $$->case_idx_ = CASE8;
    $$->executestmt_ = $1;
} 
 ;

preparestmt:
    error preparestmt { $$ = $2; } |
PREPARE name prep_type_clause AS preparablestmt {
    $$ = new Preparestmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
    $$->prep_type_clause_ = $3;
    $$->preparablestmt_ = $5;
} 
 ;

prep_type_clause:
    error prep_type_clause { $$ = $2; } |
OP_LP type_list OP_RP {
    $$ = new PrepTypeClause();
    $$->case_idx_ = CASE0;
    $$->type_list_ = $2;
} 
 |  {
    $$ = new PrepTypeClause();
    $$->case_idx_ = CASE1;
} 
 ;

preparablestmt:
    error preparablestmt { $$ = $2; } |
selectstmt {
    $$ = new Preparablestmt();
    $$->case_idx_ = CASE0;
    $$->selectstmt_ = $1;
} 
 | insertstmt {
    $$ = new Preparablestmt();
    $$->case_idx_ = CASE1;
    $$->insertstmt_ = $1;
} 
 | updatestmt {
    $$ = new Preparablestmt();
    $$->case_idx_ = CASE2;
    $$->updatestmt_ = $1;
} 
 | deletestmt {
    $$ = new Preparablestmt();
    $$->case_idx_ = CASE3;
    $$->deletestmt_ = $1;
} 
 ;

executestmt:
    error executestmt { $$ = $2; } |
EXECUTE name execute_param_clause {
    $$ = new Executestmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
    $$->execute_param_clause_ = $3;
} 
 | CREATE opttemp TABLE create_as_target AS EXECUTE name execute_param_clause opt_with_data {
    $$ = new Executestmt();
    $$->case_idx_ = CASE1;
    $$->opttemp_ = $2;
    $$->create_as_target_ = $4;
    $$->name_ = $7;
    $$->execute_param_clause_ = $8;
    $$->opt_with_data_ = $9;
} 
 | CREATE opttemp TABLE IF NOT EXISTS create_as_target AS EXECUTE name execute_param_clause opt_with_data {
    $$ = new Executestmt();
    $$->case_idx_ = CASE2;
    $$->opttemp_ = $2;
    $$->create_as_target_ = $7;
    $$->name_ = $10;
    $$->execute_param_clause_ = $11;
    $$->opt_with_data_ = $12;
} 
 ;

execute_param_clause:
    error execute_param_clause { $$ = $2; } |
OP_LP expr_list OP_RP {
    $$ = new ExecuteParamClause();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $2;
} 
 |  {
    $$ = new ExecuteParamClause();
    $$->case_idx_ = CASE1;
} 
 ;

deallocatestmt:
    error deallocatestmt { $$ = $2; } |
DEALLOCATE name {
    $$ = new Deallocatestmt();
    $$->case_idx_ = CASE0;
    $$->name_ = $2;
} 
 | DEALLOCATE PREPARE name {
    $$ = new Deallocatestmt();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
} 
 | DEALLOCATE ALL {
    $$ = new Deallocatestmt();
    $$->case_idx_ = CASE2;
} 
 | DEALLOCATE PREPARE ALL {
    $$ = new Deallocatestmt();
    $$->case_idx_ = CASE3;
} 
 ;

insertstmt:
    error insertstmt { $$ = $2; } |
opt_with_clause INSERT INTO insert_target insert_rest opt_on_conflict returning_clause {
    $$ = new Insertstmt();
    $$->case_idx_ = CASE0;
    $$->opt_with_clause_ = $1;
    $$->insert_target_ = $4;
    $$->insert_rest_ = $5;
    $$->opt_on_conflict_ = $6;
    $$->returning_clause_ = $7;
} 
 ;

insert_target:
    error insert_target { $$ = $2; } |
qualified_name {
    $$ = new InsertTarget();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
} 
 | qualified_name AS colid {
    $$ = new InsertTarget();
    $$->case_idx_ = CASE1;
    $$->qualified_name_ = $1;
    $$->colid_ = $3;
} 
 ;

insert_rest:
    error insert_rest { $$ = $2; } |
selectstmt {
    $$ = new InsertRest();
    $$->case_idx_ = CASE0;
    $$->selectstmt_ = $1;
} 
 | OVERRIDING override_kind VALUE selectstmt {
    $$ = new InsertRest();
    $$->case_idx_ = CASE1;
    $$->override_kind_ = $2;
    $$->selectstmt_ = $4;
} 
 | OP_LP insert_column_list OP_RP selectstmt {
    $$ = new InsertRest();
    $$->case_idx_ = CASE2;
    $$->insert_column_list_ = $2;
    $$->selectstmt_ = $4;
} 
 | OP_LP insert_column_list OP_RP OVERRIDING override_kind VALUE selectstmt {
    $$ = new InsertRest();
    $$->case_idx_ = CASE3;
    $$->insert_column_list_ = $2;
    $$->override_kind_ = $5;
    $$->selectstmt_ = $7;
} 
 | DEFAULT VALUES {
    $$ = new InsertRest();
    $$->case_idx_ = CASE4;
} 
 ;

override_kind:
    error override_kind { $$ = $2; } |
USER {
    $$ = new OverrideKind();
    $$->case_idx_ = CASE0;
} 
 | SYSTEM {
    $$ = new OverrideKind();
    $$->case_idx_ = CASE1;
} 
 ;

insert_column_list:
    error insert_column_list { $$ = $2; } |
insert_column_item {
    $$ = new InsertColumnList();
    $$->case_idx_ = CASE0;
    $$->insert_column_item_ = $1;
} 
 | insert_column_list OP_COMMA insert_column_item {
    $$ = new InsertColumnList();
    $$->case_idx_ = CASE1;
    $$->insert_column_list_ = $1;
    $$->insert_column_item_ = $3;
} 
 ;

insert_column_item:
    error insert_column_item { $$ = $2; } |
colid opt_indirection {
    $$ = new InsertColumnItem();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->opt_indirection_ = $2;
} 
 ;

opt_on_conflict:
    error opt_on_conflict { $$ = $2; } |
ON CONFLICT opt_conf_expr DO UPDATE SET set_clause_list where_clause {
    $$ = new OptOnConflict();
    $$->case_idx_ = CASE0;
    $$->opt_conf_expr_ = $3;
    $$->set_clause_list_ = $7;
    $$->where_clause_ = $8;
} 
 | ON CONFLICT opt_conf_expr DO NOTHING {
    $$ = new OptOnConflict();
    $$->case_idx_ = CASE1;
    $$->opt_conf_expr_ = $3;
} 
 |  {
    $$ = new OptOnConflict();
    $$->case_idx_ = CASE2;
} 
 ;

opt_conf_expr:
    error opt_conf_expr { $$ = $2; } |
OP_LP index_params OP_RP where_clause {
    $$ = new OptConfExpr();
    $$->case_idx_ = CASE0;
    $$->index_params_ = $2;
    $$->where_clause_ = $4;
} 
 | ON CONSTRAINT name {
    $$ = new OptConfExpr();
    $$->case_idx_ = CASE1;
    $$->name_ = $3;
} 
 |  {
    $$ = new OptConfExpr();
    $$->case_idx_ = CASE2;
} 
 ;

returning_clause:
    error returning_clause { $$ = $2; } |
RETURNING target_list {
    $$ = new ReturningClause();
    $$->case_idx_ = CASE0;
    $$->target_list_ = $2;
} 
 |  {
    $$ = new ReturningClause();
    $$->case_idx_ = CASE1;
} 
 ;

deletestmt:
    error deletestmt { $$ = $2; } |
opt_with_clause DELETE FROM relation_expr_opt_alias using_clause where_or_current_clause returning_clause {
    $$ = new Deletestmt();
    $$->case_idx_ = CASE0;
    $$->opt_with_clause_ = $1;
    $$->relation_expr_opt_alias_ = $4;
    $$->using_clause_ = $5;
    $$->where_or_current_clause_ = $6;
    $$->returning_clause_ = $7;
} 
 ;

using_clause:
    error using_clause { $$ = $2; } |
USING from_list {
    $$ = new UsingClause();
    $$->case_idx_ = CASE0;
    $$->from_list_ = $2;
} 
 |  {
    $$ = new UsingClause();
    $$->case_idx_ = CASE1;
} 
 ;

lockstmt:
    error lockstmt { $$ = $2; } |
LOCK opt_table relation_expr_list opt_lock opt_nowait {
    $$ = new Lockstmt();
    $$->case_idx_ = CASE0;
    $$->opt_table_ = $2;
    $$->relation_expr_list_ = $3;
    $$->opt_lock_ = $4;
    $$->opt_nowait_ = $5;
} 
 ;

opt_lock:
    error opt_lock { $$ = $2; } |
IN lock_type MODE {
    $$ = new OptLock();
    $$->case_idx_ = CASE0;
    $$->lock_type_ = $2;
} 
 |  {
    $$ = new OptLock();
    $$->case_idx_ = CASE1;
} 
 ;

lock_type:
    error lock_type { $$ = $2; } |
ACCESS SHARE {
    $$ = new LockType();
    $$->case_idx_ = CASE0;
} 
 | ROW SHARE {
    $$ = new LockType();
    $$->case_idx_ = CASE1;
} 
 | ROW EXCLUSIVE {
    $$ = new LockType();
    $$->case_idx_ = CASE2;
} 
 | SHARE UPDATE EXCLUSIVE {
    $$ = new LockType();
    $$->case_idx_ = CASE3;
} 
 | SHARE {
    $$ = new LockType();
    $$->case_idx_ = CASE4;
} 
 | SHARE ROW EXCLUSIVE {
    $$ = new LockType();
    $$->case_idx_ = CASE5;
} 
 | EXCLUSIVE {
    $$ = new LockType();
    $$->case_idx_ = CASE6;
} 
 | ACCESS EXCLUSIVE {
    $$ = new LockType();
    $$->case_idx_ = CASE7;
} 
 ;

opt_nowait:
    error opt_nowait { $$ = $2; } |
NOWAIT {
    $$ = new OptNowait();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptNowait();
    $$->case_idx_ = CASE1;
} 
 ;

opt_nowait_or_skip:
    error opt_nowait_or_skip { $$ = $2; } |
NOWAIT {
    $$ = new OptNowaitOrSkip();
    $$->case_idx_ = CASE0;
} 
 | SKIP LOCKED {
    $$ = new OptNowaitOrSkip();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptNowaitOrSkip();
    $$->case_idx_ = CASE2;
} 
 ;

updatestmt:
    error updatestmt { $$ = $2; } |
opt_with_clause UPDATE relation_expr_opt_alias SET set_clause_list from_clause where_or_current_clause returning_clause {
    $$ = new Updatestmt();
    $$->case_idx_ = CASE0;
    $$->opt_with_clause_ = $1;
    $$->relation_expr_opt_alias_ = $3;
    $$->set_clause_list_ = $5;
    $$->from_clause_ = $6;
    $$->where_or_current_clause_ = $7;
    $$->returning_clause_ = $8;
} 
 ;

set_clause_list:
    error set_clause_list { $$ = $2; } |
set_clause {
    $$ = new SetClauseList();
    $$->case_idx_ = CASE0;
    $$->set_clause_ = $1;
} 
 | set_clause_list OP_COMMA set_clause {
    $$ = new SetClauseList();
    $$->case_idx_ = CASE1;
    $$->set_clause_list_ = $1;
    $$->set_clause_ = $3;
} 
 ;

set_clause:
    error set_clause { $$ = $2; } |
set_target OP_EQUAL a_expr {
    $$ = new SetClause();
    $$->case_idx_ = CASE0;
    $$->set_target_ = $1;
    $$->a_expr_ = $3;
} 
 | OP_LP set_target_list OP_RP OP_EQUAL a_expr {
    $$ = new SetClause();
    $$->case_idx_ = CASE1;
    $$->set_target_list_ = $2;
    $$->a_expr_ = $5;
} 
 ;

set_target:
    error set_target { $$ = $2; } |
colid opt_indirection {
    $$ = new SetTarget();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->opt_indirection_ = $2;
} 
 ;

set_target_list:
    error set_target_list { $$ = $2; } |
set_target {
    $$ = new SetTargetList();
    $$->case_idx_ = CASE0;
    $$->set_target_ = $1;
} 
 | set_target_list OP_COMMA set_target {
    $$ = new SetTargetList();
    $$->case_idx_ = CASE1;
    $$->set_target_list_ = $1;
    $$->set_target_ = $3;
} 
 ;

declarecursorstmt:
    error declarecursorstmt { $$ = $2; } |
DECLARE cursor_name cursor_options CURSOR opt_hold FOR selectstmt {
    $$ = new Declarecursorstmt();
    $$->case_idx_ = CASE0;
    $$->cursor_name_ = $2;
    $$->cursor_options_ = $3;
    $$->opt_hold_ = $5;
    $$->selectstmt_ = $7;
} 
 ;

cursor_name:
    error cursor_name { $$ = $2; } |
name {
    $$ = new CursorName();
    $$->case_idx_ = CASE0;
    $$->name_ = $1;
} 
 ;

cursor_options:
    error cursor_options { $$ = $2; } |
 {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE0;
} 
 | cursor_options NO SCROLL {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE1;
    $$->cursor_options_ = $1;
} 
 | cursor_options SCROLL {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE2;
    $$->cursor_options_ = $1;
} 
 | cursor_options BINARY {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE3;
    $$->cursor_options_ = $1;
} 
 | cursor_options ASENSITIVE {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE4;
    $$->cursor_options_ = $1;
} 
 | cursor_options INSENSITIVE {
    $$ = new CursorOptions();
    $$->case_idx_ = CASE5;
    $$->cursor_options_ = $1;
} 
 ;

opt_hold:
    error opt_hold { $$ = $2; } |
 {
    $$ = new OptHold();
    $$->case_idx_ = CASE0;
} 
 | WITH HOLD {
    $$ = new OptHold();
    $$->case_idx_ = CASE1;
} 
 | WITHOUT HOLD {
    $$ = new OptHold();
    $$->case_idx_ = CASE2;
} 
 ;

selectstmt:
    error selectstmt { $$ = $2; } |
select_no_parens %prec UMINUS {
    $$ = new Selectstmt();
    $$->case_idx_ = CASE0;
    $$->select_no_parens_ = $1;
} 
 | select_with_parens %prec UMINUS {
    $$ = new Selectstmt();
    $$->case_idx_ = CASE1;
    $$->select_with_parens_ = $1;
} 
 ;

select_with_parens:
    error select_with_parens { $$ = $2; } |
OP_LP select_no_parens OP_RP {
    $$ = new SelectWithParens();
    $$->case_idx_ = CASE0;
    $$->select_no_parens_ = $2;
} 
 | OP_LP select_with_parens OP_RP {
    $$ = new SelectWithParens();
    $$->case_idx_ = CASE1;
    $$->select_with_parens_ = $2;
} 
 ;

select_no_parens:
    error select_no_parens { $$ = $2; } |
simple_select {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE0;
    $$->simple_select_ = $1;
} 
 | select_clause sort_clause {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE1;
    $$->select_clause_ = $1;
    $$->sort_clause_ = $2;
} 
 | select_clause opt_sort_clause for_locking_clause opt_select_limit {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE2;
    $$->select_clause_ = $1;
    $$->opt_sort_clause_ = $2;
    $$->for_locking_clause_ = $3;
    $$->opt_select_limit_ = $4;
} 
 | select_clause opt_sort_clause select_limit opt_for_locking_clause {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE3;
    $$->select_clause_ = $1;
    $$->opt_sort_clause_ = $2;
    $$->select_limit_ = $3;
    $$->opt_for_locking_clause_ = $4;
} 
 | with_clause select_clause {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE4;
    $$->with_clause_ = $1;
    $$->select_clause_ = $2;
} 
 | with_clause select_clause sort_clause {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE5;
    $$->with_clause_ = $1;
    $$->select_clause_ = $2;
    $$->sort_clause_ = $3;
} 
 | with_clause select_clause opt_sort_clause for_locking_clause opt_select_limit {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE6;
    $$->with_clause_ = $1;
    $$->select_clause_ = $2;
    $$->opt_sort_clause_ = $3;
    $$->for_locking_clause_ = $4;
    $$->opt_select_limit_ = $5;
} 
 | with_clause select_clause opt_sort_clause select_limit opt_for_locking_clause {
    $$ = new SelectNoParens();
    $$->case_idx_ = CASE7;
    $$->with_clause_ = $1;
    $$->select_clause_ = $2;
    $$->opt_sort_clause_ = $3;
    $$->select_limit_ = $4;
    $$->opt_for_locking_clause_ = $5;
} 
 ;

select_clause:
    error select_clause { $$ = $2; } |
simple_select {
    $$ = new SelectClause();
    $$->case_idx_ = CASE0;
    $$->simple_select_ = $1;
} 
 | select_with_parens {
    $$ = new SelectClause();
    $$->case_idx_ = CASE1;
    $$->select_with_parens_ = $1;
} 
 ;

simple_select:
    error simple_select { $$ = $2; } |
SELECT opt_all_clause opt_target_list into_clause from_clause where_clause group_clause having_clause window_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE0;
    $$->opt_all_clause_ = $2;
    $$->opt_target_list_ = $3;
    $$->into_clause_ = $4;
    $$->from_clause_ = $5;
    $$->where_clause_ = $6;
    $$->group_clause_ = $7;
    $$->having_clause_ = $8;
    $$->window_clause_ = $9;
} 
 | SELECT distinct_clause target_list into_clause from_clause where_clause group_clause having_clause window_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE1;
    $$->distinct_clause_ = $2;
    $$->target_list_ = $3;
    $$->into_clause_ = $4;
    $$->from_clause_ = $5;
    $$->where_clause_ = $6;
    $$->group_clause_ = $7;
    $$->having_clause_ = $8;
    $$->window_clause_ = $9;
} 
 | values_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE2;
    $$->values_clause_ = $1;
} 
 | TABLE relation_expr {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE3;
    $$->relation_expr_ = $2;
} 
 | select_clause UNION set_quantifier select_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE4;
    $$->select_clause_1_ = $1;
    $$->set_quantifier_ = $3;
    $$->select_clause_2_ = $4;
} 
 | select_clause INTERSECT set_quantifier select_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE5;
    $$->select_clause_1_ = $1;
    $$->set_quantifier_ = $3;
    $$->select_clause_2_ = $4;
} 
 | select_clause EXCEPT set_quantifier select_clause {
    $$ = new SimpleSelect();
    $$->case_idx_ = CASE6;
    $$->select_clause_1_ = $1;
    $$->set_quantifier_ = $3;
    $$->select_clause_2_ = $4;
} 
 ;

with_clause:
    error with_clause { $$ = $2; } |
WITH cte_list {
    $$ = new WithClause();
    $$->case_idx_ = CASE0;
    $$->cte_list_ = $2;
} 
 | WITH_LA cte_list {
    $$ = new WithClause();
    $$->case_idx_ = CASE1;
    $$->cte_list_ = $2;
} 
 | WITH RECURSIVE cte_list {
    $$ = new WithClause();
    $$->case_idx_ = CASE2;
    $$->cte_list_ = $3;
} 
 ;

cte_list:
    error cte_list { $$ = $2; } |
common_table_expr {
    $$ = new CteList();
    $$->case_idx_ = CASE0;
    $$->common_table_expr_ = $1;
} 
 | cte_list OP_COMMA common_table_expr {
    $$ = new CteList();
    $$->case_idx_ = CASE1;
    $$->cte_list_ = $1;
    $$->common_table_expr_ = $3;
} 
 ;

common_table_expr:
    error common_table_expr { $$ = $2; } |
name opt_name_list AS opt_materialized OP_LP preparablestmt OP_RP opt_search_clause opt_cycle_clause {
    $$ = new CommonTableExpr();
    $$->case_idx_ = CASE0;
    $$->name_ = $1;
    $$->opt_name_list_ = $2;
    $$->opt_materialized_ = $4;
    $$->preparablestmt_ = $6;
    $$->opt_search_clause_ = $8;
    $$->opt_cycle_clause_ = $9;
} 
 ;

opt_materialized:
    error opt_materialized { $$ = $2; } |
MATERIALIZED {
    $$ = new OptMaterialized();
    $$->case_idx_ = CASE0;
} 
 | NOT MATERIALIZED {
    $$ = new OptMaterialized();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptMaterialized();
    $$->case_idx_ = CASE2;
} 
 ;

opt_search_clause:
    error opt_search_clause { $$ = $2; } |
SEARCH DEPTH FIRST BY columnlist SET colid {
    $$ = new OptSearchClause();
    $$->case_idx_ = CASE0;
    $$->columnlist_ = $5;
    $$->colid_ = $7;
} 
 | SEARCH BREADTH FIRST BY columnlist SET colid {
    $$ = new OptSearchClause();
    $$->case_idx_ = CASE1;
    $$->columnlist_ = $5;
    $$->colid_ = $7;
} 
 |  {
    $$ = new OptSearchClause();
    $$->case_idx_ = CASE2;
} 
 ;

opt_cycle_clause:
    error opt_cycle_clause { $$ = $2; } |
CYCLE columnlist SET colid TO aexprconst DEFAULT aexprconst USING colid {
    $$ = new OptCycleClause();
    $$->case_idx_ = CASE0;
    $$->columnlist_ = $2;
    $$->colid_1_ = $4;
    $$->aexprconst_1_ = $6;
    $$->aexprconst_2_ = $8;
    $$->colid_2_ = $10;
} 
 | CYCLE columnlist SET colid USING colid {
    $$ = new OptCycleClause();
    $$->case_idx_ = CASE1;
    $$->columnlist_ = $2;
    $$->colid_1_ = $4;
    $$->colid_2_ = $6;
} 
 |  {
    $$ = new OptCycleClause();
    $$->case_idx_ = CASE2;
} 
 ;

opt_with_clause:
    error opt_with_clause { $$ = $2; } |
with_clause {
    $$ = new OptWithClause();
    $$->case_idx_ = CASE0;
    $$->with_clause_ = $1;
} 
 |  {
    $$ = new OptWithClause();
    $$->case_idx_ = CASE1;
} 
 ;

into_clause:
    error into_clause { $$ = $2; } |
INTO opttemptablename {
    $$ = new IntoClause();
    $$->case_idx_ = CASE0;
    $$->opttemptablename_ = $2;
} 
 |  {
    $$ = new IntoClause();
    $$->case_idx_ = CASE1;
} 
 ;

opttemptablename:
    error opttemptablename { $$ = $2; } |
TEMPORARY opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE0;
    $$->opt_table_ = $2;
    $$->qualified_name_ = $3;
} 
 | TEMP opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE1;
    $$->opt_table_ = $2;
    $$->qualified_name_ = $3;
} 
 | LOCAL TEMPORARY opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE2;
    $$->opt_table_ = $3;
    $$->qualified_name_ = $4;
} 
 | LOCAL TEMP opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE3;
    $$->opt_table_ = $3;
    $$->qualified_name_ = $4;
} 
 | GLOBAL TEMPORARY opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE4;
    $$->opt_table_ = $3;
    $$->qualified_name_ = $4;
} 
 | GLOBAL TEMP opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE5;
    $$->opt_table_ = $3;
    $$->qualified_name_ = $4;
} 
 | UNLOGGED opt_table qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE6;
    $$->opt_table_ = $2;
    $$->qualified_name_ = $3;
} 
 | TABLE qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE7;
    $$->qualified_name_ = $2;
} 
 | qualified_name {
    $$ = new Opttemptablename();
    $$->case_idx_ = CASE8;
    $$->qualified_name_ = $1;
} 
 ;

opt_table:
    error opt_table { $$ = $2; } |
TABLE {
    $$ = new OptTable();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptTable();
    $$->case_idx_ = CASE1;
} 
 ;

set_quantifier:
    error set_quantifier { $$ = $2; } |
ALL {
    $$ = new SetQuantifier();
    $$->case_idx_ = CASE0;
} 
 | DISTINCT {
    $$ = new SetQuantifier();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new SetQuantifier();
    $$->case_idx_ = CASE2;
} 
 ;

distinct_clause:
    error distinct_clause { $$ = $2; } |
DISTINCT {
    $$ = new DistinctClause();
    $$->case_idx_ = CASE0;
} 
 | DISTINCT ON OP_LP expr_list OP_RP {
    $$ = new DistinctClause();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $4;
} 
 ;

opt_all_clause:
    error opt_all_clause { $$ = $2; } |
ALL {
    $$ = new OptAllClause();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptAllClause();
    $$->case_idx_ = CASE1;
} 
 ;

opt_distinct_clause:
    error opt_distinct_clause { $$ = $2; } |
distinct_clause {
    $$ = new OptDistinctClause();
    $$->case_idx_ = CASE0;
    $$->distinct_clause_ = $1;
} 
 | opt_all_clause {
    $$ = new OptDistinctClause();
    $$->case_idx_ = CASE1;
    $$->opt_all_clause_ = $1;
} 
 ;

opt_sort_clause:
    error opt_sort_clause { $$ = $2; } |
sort_clause {
    $$ = new OptSortClause();
    $$->case_idx_ = CASE0;
    $$->sort_clause_ = $1;
} 
 |  {
    $$ = new OptSortClause();
    $$->case_idx_ = CASE1;
} 
 ;

sort_clause:
    error sort_clause { $$ = $2; } |
ORDER BY sortby_list {
    $$ = new SortClause();
    $$->case_idx_ = CASE0;
    $$->sortby_list_ = $3;
} 
 ;

sortby_list:
    error sortby_list { $$ = $2; } |
sortby {
    $$ = new SortbyList();
    $$->case_idx_ = CASE0;
    $$->sortby_ = $1;
} 
 | sortby_list OP_COMMA sortby {
    $$ = new SortbyList();
    $$->case_idx_ = CASE1;
    $$->sortby_list_ = $1;
    $$->sortby_ = $3;
} 
 ;

sortby:
    error sortby { $$ = $2; } |
a_expr USING qual_all_op opt_nulls_order {
    $$ = new Sortby();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
    $$->qual_all_op_ = $3;
    $$->opt_nulls_order_ = $4;
} 
 | a_expr opt_asc_desc opt_nulls_order {
    $$ = new Sortby();
    $$->case_idx_ = CASE1;
    $$->a_expr_ = $1;
    $$->opt_asc_desc_ = $2;
    $$->opt_nulls_order_ = $3;
} 
 ;

select_limit:
    error select_limit { $$ = $2; } |
limit_clause offset_clause {
    $$ = new SelectLimit();
    $$->case_idx_ = CASE0;
    $$->limit_clause_ = $1;
    $$->offset_clause_ = $2;
} 
 | offset_clause limit_clause {
    $$ = new SelectLimit();
    $$->case_idx_ = CASE1;
    $$->offset_clause_ = $1;
    $$->limit_clause_ = $2;
} 
 | limit_clause {
    $$ = new SelectLimit();
    $$->case_idx_ = CASE2;
    $$->limit_clause_ = $1;
} 
 | offset_clause {
    $$ = new SelectLimit();
    $$->case_idx_ = CASE3;
    $$->offset_clause_ = $1;
} 
 ;

opt_select_limit:
    error opt_select_limit { $$ = $2; } |
select_limit {
    $$ = new OptSelectLimit();
    $$->case_idx_ = CASE0;
    $$->select_limit_ = $1;
} 
 |  {
    $$ = new OptSelectLimit();
    $$->case_idx_ = CASE1;
} 
 ;

limit_clause:
    error limit_clause { $$ = $2; } |
LIMIT select_limit_value {
    $$ = new LimitClause();
    $$->case_idx_ = CASE0;
    $$->select_limit_value_ = $2;
} 
 | LIMIT select_limit_value OP_COMMA select_offset_value {
    $$ = new LimitClause();
    $$->case_idx_ = CASE1;
    $$->select_limit_value_ = $2;
    $$->select_offset_value_ = $4;
} 
 | FETCH first_or_next select_fetch_first_value row_or_rows ONLY {
    $$ = new LimitClause();
    $$->case_idx_ = CASE2;
    $$->first_or_next_ = $2;
    $$->select_fetch_first_value_ = $3;
    $$->row_or_rows_ = $4;
} 
 | FETCH first_or_next select_fetch_first_value row_or_rows WITH TIES {
    $$ = new LimitClause();
    $$->case_idx_ = CASE3;
    $$->first_or_next_ = $2;
    $$->select_fetch_first_value_ = $3;
    $$->row_or_rows_ = $4;
} 
 | FETCH first_or_next row_or_rows ONLY {
    $$ = new LimitClause();
    $$->case_idx_ = CASE4;
    $$->first_or_next_ = $2;
    $$->row_or_rows_ = $3;
} 
 | FETCH first_or_next row_or_rows WITH TIES {
    $$ = new LimitClause();
    $$->case_idx_ = CASE5;
    $$->first_or_next_ = $2;
    $$->row_or_rows_ = $3;
} 
 ;

offset_clause:
    error offset_clause { $$ = $2; } |
OFFSET select_offset_value {
    $$ = new OffsetClause();
    $$->case_idx_ = CASE0;
    $$->select_offset_value_ = $2;
} 
 | OFFSET select_fetch_first_value row_or_rows {
    $$ = new OffsetClause();
    $$->case_idx_ = CASE1;
    $$->select_fetch_first_value_ = $2;
    $$->row_or_rows_ = $3;
} 
 ;

select_limit_value:
    error select_limit_value { $$ = $2; } |
a_expr {
    $$ = new SelectLimitValue();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 | ALL {
    $$ = new SelectLimitValue();
    $$->case_idx_ = CASE1;
} 
 ;

select_offset_value:
    error select_offset_value { $$ = $2; } |
a_expr {
    $$ = new SelectOffsetValue();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 ;

select_fetch_first_value:
    error select_fetch_first_value { $$ = $2; } |
c_expr {
    $$ = new SelectFetchFirstValue();
    $$->case_idx_ = CASE0;
    $$->c_expr_ = $1;
} 
 | OP_ADD i_or_f_const {
    $$ = new SelectFetchFirstValue();
    $$->case_idx_ = CASE1;
    $$->i_or_f_const_ = $2;
} 
 | OP_SUB i_or_f_const {
    $$ = new SelectFetchFirstValue();
    $$->case_idx_ = CASE2;
    $$->i_or_f_const_ = $2;
} 
 ;

i_or_f_const:
    error i_or_f_const { $$ = $2; } |
iconst {
    $$ = new IOrFConst();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $1;
} 
 | fconst {
    $$ = new IOrFConst();
    $$->case_idx_ = CASE1;
    $$->fconst_ = $1;
} 
 ;

row_or_rows:
    error row_or_rows { $$ = $2; } |
ROW {
    $$ = new RowOrRows();
    $$->case_idx_ = CASE0;
} 
 | ROWS {
    $$ = new RowOrRows();
    $$->case_idx_ = CASE1;
} 
 ;

first_or_next:
    error first_or_next { $$ = $2; } |
FIRST {
    $$ = new FirstOrNext();
    $$->case_idx_ = CASE0;
} 
 | NEXT {
    $$ = new FirstOrNext();
    $$->case_idx_ = CASE1;
} 
 ;

group_clause:
    error group_clause { $$ = $2; } |
GROUP BY set_quantifier group_by_list {
    $$ = new GroupClause();
    $$->case_idx_ = CASE0;
    $$->set_quantifier_ = $3;
    $$->group_by_list_ = $4;
} 
 |  {
    $$ = new GroupClause();
    $$->case_idx_ = CASE1;
} 
 ;

group_by_list:
    error group_by_list { $$ = $2; } |
group_by_item {
    $$ = new GroupByList();
    $$->case_idx_ = CASE0;
    $$->group_by_item_ = $1;
} 
 | group_by_list OP_COMMA group_by_item {
    $$ = new GroupByList();
    $$->case_idx_ = CASE1;
    $$->group_by_list_ = $1;
    $$->group_by_item_ = $3;
} 
 ;

group_by_item:
    error group_by_item { $$ = $2; } |
a_expr {
    $$ = new GroupByItem();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 | empty_grouping_set {
    $$ = new GroupByItem();
    $$->case_idx_ = CASE1;
    $$->empty_grouping_set_ = $1;
} 
 | cube_clause {
    $$ = new GroupByItem();
    $$->case_idx_ = CASE2;
    $$->cube_clause_ = $1;
} 
 | rollup_clause {
    $$ = new GroupByItem();
    $$->case_idx_ = CASE3;
    $$->rollup_clause_ = $1;
} 
 | grouping_sets_clause {
    $$ = new GroupByItem();
    $$->case_idx_ = CASE4;
    $$->grouping_sets_clause_ = $1;
} 
 ;

empty_grouping_set:
    error empty_grouping_set { $$ = $2; } |
OP_LP OP_RP {
    $$ = new EmptyGroupingSet();
    $$->case_idx_ = CASE0;
} 
 ;

rollup_clause:
    error rollup_clause { $$ = $2; } |
ROLLUP OP_LP expr_list OP_RP {
    $$ = new RollupClause();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 ;

cube_clause:
    error cube_clause { $$ = $2; } |
CUBE OP_LP expr_list OP_RP {
    $$ = new CubeClause();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 ;

grouping_sets_clause:
    error grouping_sets_clause { $$ = $2; } |
GROUPING SETS OP_LP group_by_list OP_RP {
    $$ = new GroupingSetsClause();
    $$->case_idx_ = CASE0;
    $$->group_by_list_ = $4;
} 
 ;

having_clause:
    error having_clause { $$ = $2; } |
HAVING a_expr {
    $$ = new HavingClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 |  {
    $$ = new HavingClause();
    $$->case_idx_ = CASE1;
} 
 ;

for_locking_clause:
    error for_locking_clause { $$ = $2; } |
for_locking_items {
    $$ = new ForLockingClause();
    $$->case_idx_ = CASE0;
    $$->for_locking_items_ = $1;
} 
 | FOR READ ONLY {
    $$ = new ForLockingClause();
    $$->case_idx_ = CASE1;
} 
 ;

opt_for_locking_clause:
    error opt_for_locking_clause { $$ = $2; } |
for_locking_clause {
    $$ = new OptForLockingClause();
    $$->case_idx_ = CASE0;
    $$->for_locking_clause_ = $1;
} 
 |  {
    $$ = new OptForLockingClause();
    $$->case_idx_ = CASE1;
} 
 ;

for_locking_items:
    error for_locking_items { $$ = $2; } |
for_locking_item {
    $$ = new ForLockingItems();
    $$->case_idx_ = CASE0;
    $$->for_locking_item_ = $1;
} 
 | for_locking_items for_locking_item {
    $$ = new ForLockingItems();
    $$->case_idx_ = CASE1;
    $$->for_locking_items_ = $1;
    $$->for_locking_item_ = $2;
} 
 ;

for_locking_item:
    error for_locking_item { $$ = $2; } |
for_locking_strength locked_rels_list opt_nowait_or_skip {
    $$ = new ForLockingItem();
    $$->case_idx_ = CASE0;
    $$->for_locking_strength_ = $1;
    $$->locked_rels_list_ = $2;
    $$->opt_nowait_or_skip_ = $3;
} 
 ;

for_locking_strength:
    error for_locking_strength { $$ = $2; } |
FOR UPDATE {
    $$ = new ForLockingStrength();
    $$->case_idx_ = CASE0;
} 
 | FOR NO KEY UPDATE {
    $$ = new ForLockingStrength();
    $$->case_idx_ = CASE1;
} 
 | FOR SHARE {
    $$ = new ForLockingStrength();
    $$->case_idx_ = CASE2;
} 
 | FOR KEY SHARE {
    $$ = new ForLockingStrength();
    $$->case_idx_ = CASE3;
} 
 ;

locked_rels_list:
    error locked_rels_list { $$ = $2; } |
OF qualified_name_list {
    $$ = new LockedRelsList();
    $$->case_idx_ = CASE0;
    $$->qualified_name_list_ = $2;
} 
 |  {
    $$ = new LockedRelsList();
    $$->case_idx_ = CASE1;
} 
 ;

values_clause:
    error values_clause { $$ = $2; } |
VALUES OP_LP expr_list OP_RP {
    $$ = new ValuesClause();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 | values_clause OP_COMMA OP_LP expr_list OP_RP {
    $$ = new ValuesClause();
    $$->case_idx_ = CASE1;
    $$->values_clause_ = $1;
    $$->expr_list_ = $4;
} 
 ;

from_clause:
    error from_clause { $$ = $2; } |
FROM from_list {
    $$ = new FromClause();
    $$->case_idx_ = CASE0;
    $$->from_list_ = $2;
} 
 |  {
    $$ = new FromClause();
    $$->case_idx_ = CASE1;
} 
 ;

from_list:
    error from_list { $$ = $2; } |
table_ref {
    $$ = new FromList();
    $$->case_idx_ = CASE0;
    $$->table_ref_ = $1;
} 
 | from_list OP_COMMA table_ref {
    $$ = new FromList();
    $$->case_idx_ = CASE1;
    $$->from_list_ = $1;
    $$->table_ref_ = $3;
} 
 ;

table_ref:
    error table_ref { $$ = $2; } |
relation_expr opt_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE0;
    $$->relation_expr_ = $1;
    $$->opt_alias_clause_ = $2;
} 
 | relation_expr opt_alias_clause tablesample_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE1;
    $$->relation_expr_ = $1;
    $$->opt_alias_clause_ = $2;
    $$->tablesample_clause_ = $3;
} 
 | func_table func_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE2;
    $$->func_table_ = $1;
    $$->func_alias_clause_ = $2;
} 
 | LATERAL func_table func_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE3;
    $$->func_table_ = $2;
    $$->func_alias_clause_ = $3;
} 
 | xmltable opt_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE4;
    $$->xmltable_ = $1;
    $$->opt_alias_clause_ = $2;
} 
 | LATERAL xmltable opt_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE5;
    $$->xmltable_ = $2;
    $$->opt_alias_clause_ = $3;
} 
 | select_with_parens opt_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE6;
    $$->select_with_parens_ = $1;
    $$->opt_alias_clause_ = $2;
} 
 | LATERAL select_with_parens opt_alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE7;
    $$->select_with_parens_ = $2;
    $$->opt_alias_clause_ = $3;
} 
 | joined_table {
    $$ = new TableRef();
    $$->case_idx_ = CASE8;
    $$->joined_table_ = $1;
} 
 | OP_LP joined_table OP_RP alias_clause {
    $$ = new TableRef();
    $$->case_idx_ = CASE9;
    $$->joined_table_ = $2;
    $$->alias_clause_ = $4;
} 
 ;

joined_table:
    error joined_table { $$ = $2; } |
OP_LP joined_table OP_RP {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE0;
    $$->joined_table_ = $2;
} 
 | table_ref CROSS JOIN table_ref {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE1;
    $$->table_ref_1_ = $1;
    $$->table_ref_2_ = $4;
} 
 | table_ref join_type JOIN table_ref join_qual {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE2;
    $$->table_ref_1_ = $1;
    $$->join_type_ = $2;
    $$->table_ref_2_ = $4;
    $$->join_qual_ = $5;
} 
 | table_ref JOIN table_ref join_qual {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE3;
    $$->table_ref_1_ = $1;
    $$->table_ref_2_ = $3;
    $$->join_qual_ = $4;
} 
 | table_ref NATURAL join_type JOIN table_ref {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE4;
    $$->table_ref_1_ = $1;
    $$->join_type_ = $3;
    $$->table_ref_2_ = $5;
} 
 | table_ref NATURAL JOIN table_ref {
    $$ = new JoinedTable();
    $$->case_idx_ = CASE5;
    $$->table_ref_1_ = $1;
    $$->table_ref_2_ = $4;
} 
 ;

alias_clause:
    error alias_clause { $$ = $2; } |
AS colid OP_LP name_list OP_RP {
    $$ = new AliasClause();
    $$->case_idx_ = CASE0;
    $$->colid_ = $2;
    $$->name_list_ = $4;
} 
 | AS colid {
    $$ = new AliasClause();
    $$->case_idx_ = CASE1;
    $$->colid_ = $2;
} 
 | colid OP_LP name_list OP_RP {
    $$ = new AliasClause();
    $$->case_idx_ = CASE2;
    $$->colid_ = $1;
    $$->name_list_ = $3;
} 
 | colid {
    $$ = new AliasClause();
    $$->case_idx_ = CASE3;
    $$->colid_ = $1;
} 
 ;

opt_alias_clause:
    error opt_alias_clause { $$ = $2; } |
alias_clause {
    $$ = new OptAliasClause();
    $$->case_idx_ = CASE0;
    $$->alias_clause_ = $1;
} 
 |  {
    $$ = new OptAliasClause();
    $$->case_idx_ = CASE1;
} 
 ;

opt_alias_clause_for_join_using:
    error opt_alias_clause_for_join_using { $$ = $2; } |
AS colid {
    $$ = new OptAliasClauseForJoinUsing();
    $$->case_idx_ = CASE0;
    $$->colid_ = $2;
} 
 |  {
    $$ = new OptAliasClauseForJoinUsing();
    $$->case_idx_ = CASE1;
} 
 ;

func_alias_clause:
    error func_alias_clause { $$ = $2; } |
alias_clause {
    $$ = new FuncAliasClause();
    $$->case_idx_ = CASE0;
    $$->alias_clause_ = $1;
} 
 | AS OP_LP tablefuncelementlist OP_RP {
    $$ = new FuncAliasClause();
    $$->case_idx_ = CASE1;
    $$->tablefuncelementlist_ = $3;
} 
 | AS colid OP_LP tablefuncelementlist OP_RP {
    $$ = new FuncAliasClause();
    $$->case_idx_ = CASE2;
    $$->colid_ = $2;
    $$->tablefuncelementlist_ = $4;
} 
 | colid OP_LP tablefuncelementlist OP_RP {
    $$ = new FuncAliasClause();
    $$->case_idx_ = CASE3;
    $$->colid_ = $1;
    $$->tablefuncelementlist_ = $3;
} 
 |  {
    $$ = new FuncAliasClause();
    $$->case_idx_ = CASE4;
} 
 ;

join_type:
    error join_type { $$ = $2; } |
FULL opt_outer {
    $$ = new JoinType();
    $$->case_idx_ = CASE0;
    $$->opt_outer_ = $2;
} 
 | LEFT opt_outer {
    $$ = new JoinType();
    $$->case_idx_ = CASE1;
    $$->opt_outer_ = $2;
} 
 | RIGHT opt_outer {
    $$ = new JoinType();
    $$->case_idx_ = CASE2;
    $$->opt_outer_ = $2;
} 
 | INNER {
    $$ = new JoinType();
    $$->case_idx_ = CASE3;
} 
 ;

opt_outer:
    error opt_outer { $$ = $2; } |
OUTER {
    $$ = new OptOuter();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptOuter();
    $$->case_idx_ = CASE1;
} 
 ;

join_qual:
    error join_qual { $$ = $2; } |
USING OP_LP name_list OP_RP opt_alias_clause_for_join_using {
    $$ = new JoinQual();
    $$->case_idx_ = CASE0;
    $$->name_list_ = $3;
    $$->opt_alias_clause_for_join_using_ = $5;
} 
 | ON a_expr {
    $$ = new JoinQual();
    $$->case_idx_ = CASE1;
    $$->a_expr_ = $2;
} 
 ;

relation_expr:
    error relation_expr { $$ = $2; } |
qualified_name {
    $$ = new RelationExpr();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
} 
 | qualified_name OP_MUL {
    $$ = new RelationExpr();
    $$->case_idx_ = CASE1;
    $$->qualified_name_ = $1;
} 
 | ONLY qualified_name {
    $$ = new RelationExpr();
    $$->case_idx_ = CASE2;
    $$->qualified_name_ = $2;
} 
 | ONLY OP_LP qualified_name OP_RP {
    $$ = new RelationExpr();
    $$->case_idx_ = CASE3;
    $$->qualified_name_ = $3;
} 
 ;

relation_expr_list:
    error relation_expr_list { $$ = $2; } |
relation_expr {
    $$ = new RelationExprList();
    $$->case_idx_ = CASE0;
    $$->relation_expr_ = $1;
} 
 | relation_expr_list OP_COMMA relation_expr {
    $$ = new RelationExprList();
    $$->case_idx_ = CASE1;
    $$->relation_expr_list_ = $1;
    $$->relation_expr_ = $3;
} 
 ;

relation_expr_opt_alias:
    error relation_expr_opt_alias { $$ = $2; } |
relation_expr %prec UMINUS {
    $$ = new RelationExprOptAlias();
    $$->case_idx_ = CASE0;
    $$->relation_expr_ = $1;
} 
 | relation_expr colid {
    $$ = new RelationExprOptAlias();
    $$->case_idx_ = CASE1;
    $$->relation_expr_ = $1;
    $$->colid_ = $2;
} 
 | relation_expr AS colid {
    $$ = new RelationExprOptAlias();
    $$->case_idx_ = CASE2;
    $$->relation_expr_ = $1;
    $$->colid_ = $3;
} 
 ;

tablesample_clause:
    error tablesample_clause { $$ = $2; } |
TABLESAMPLE func_name OP_LP expr_list OP_RP opt_repeatable_clause {
    $$ = new TablesampleClause();
    $$->case_idx_ = CASE0;
    $$->func_name_ = $2;
    $$->expr_list_ = $4;
    $$->opt_repeatable_clause_ = $6;
} 
 ;

opt_repeatable_clause:
    error opt_repeatable_clause { $$ = $2; } |
REPEATABLE OP_LP a_expr OP_RP {
    $$ = new OptRepeatableClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $3;
} 
 |  {
    $$ = new OptRepeatableClause();
    $$->case_idx_ = CASE1;
} 
 ;

func_table:
    error func_table { $$ = $2; } |
func_expr_windowless opt_ordinality {
    $$ = new FuncTable();
    $$->case_idx_ = CASE0;
    $$->func_expr_windowless_ = $1;
    $$->opt_ordinality_ = $2;
} 
 | ROWS FROM OP_LP rowsfrom_list OP_RP opt_ordinality {
    $$ = new FuncTable();
    $$->case_idx_ = CASE1;
    $$->rowsfrom_list_ = $4;
    $$->opt_ordinality_ = $6;
} 
 ;

rowsfrom_item:
    error rowsfrom_item { $$ = $2; } |
func_expr_windowless opt_col_def_list {
    $$ = new RowsfromItem();
    $$->case_idx_ = CASE0;
    $$->func_expr_windowless_ = $1;
    $$->opt_col_def_list_ = $2;
} 
 ;

rowsfrom_list:
    error rowsfrom_list { $$ = $2; } |
rowsfrom_item {
    $$ = new RowsfromList();
    $$->case_idx_ = CASE0;
    $$->rowsfrom_item_ = $1;
} 
 | rowsfrom_list OP_COMMA rowsfrom_item {
    $$ = new RowsfromList();
    $$->case_idx_ = CASE1;
    $$->rowsfrom_list_ = $1;
    $$->rowsfrom_item_ = $3;
} 
 ;

opt_col_def_list:
    error opt_col_def_list { $$ = $2; } |
AS OP_LP tablefuncelementlist OP_RP {
    $$ = new OptColDefList();
    $$->case_idx_ = CASE0;
    $$->tablefuncelementlist_ = $3;
} 
 |  {
    $$ = new OptColDefList();
    $$->case_idx_ = CASE1;
} 
 ;

opt_ordinality:
    error opt_ordinality { $$ = $2; } |
WITH_LA ORDINALITY {
    $$ = new OptOrdinality();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptOrdinality();
    $$->case_idx_ = CASE1;
} 
 ;

where_clause:
    error where_clause { $$ = $2; } |
WHERE a_expr {
    $$ = new WhereClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 |  {
    $$ = new WhereClause();
    $$->case_idx_ = CASE1;
} 
 ;

where_or_current_clause:
    error where_or_current_clause { $$ = $2; } |
WHERE a_expr {
    $$ = new WhereOrCurrentClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 | WHERE CURRENT OF cursor_name {
    $$ = new WhereOrCurrentClause();
    $$->case_idx_ = CASE1;
    $$->cursor_name_ = $4;
} 
 |  {
    $$ = new WhereOrCurrentClause();
    $$->case_idx_ = CASE2;
} 
 ;

opttablefuncelementlist:
    error opttablefuncelementlist { $$ = $2; } |
tablefuncelementlist {
    $$ = new Opttablefuncelementlist();
    $$->case_idx_ = CASE0;
    $$->tablefuncelementlist_ = $1;
} 
 |  {
    $$ = new Opttablefuncelementlist();
    $$->case_idx_ = CASE1;
} 
 ;

tablefuncelementlist:
    error tablefuncelementlist { $$ = $2; } |
tablefuncelement {
    $$ = new Tablefuncelementlist();
    $$->case_idx_ = CASE0;
    $$->tablefuncelement_ = $1;
} 
 | tablefuncelementlist OP_COMMA tablefuncelement {
    $$ = new Tablefuncelementlist();
    $$->case_idx_ = CASE1;
    $$->tablefuncelementlist_ = $1;
    $$->tablefuncelement_ = $3;
} 
 ;

tablefuncelement:
    error tablefuncelement { $$ = $2; } |
colid typename opt_collate_clause {
    $$ = new Tablefuncelement();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->typename_ = $2;
    $$->opt_collate_clause_ = $3;
} 
 ;

xmltable:
    error xmltable { $$ = $2; } |
XMLTABLE OP_LP c_expr xmlexists_argument COLUMNS xmltable_column_list OP_RP {
    $$ = new Xmltable();
    $$->case_idx_ = CASE0;
    $$->c_expr_ = $3;
    $$->xmlexists_argument_ = $4;
    $$->xmltable_column_list_ = $6;
} 
 | XMLTABLE OP_LP XMLNAMESPACES OP_LP xml_namespace_list OP_RP OP_COMMA c_expr xmlexists_argument COLUMNS xmltable_column_list OP_RP {
    $$ = new Xmltable();
    $$->case_idx_ = CASE1;
    $$->xml_namespace_list_ = $5;
    $$->c_expr_ = $8;
    $$->xmlexists_argument_ = $9;
    $$->xmltable_column_list_ = $11;
} 
 ;

xmltable_column_list:
    error xmltable_column_list { $$ = $2; } |
xmltable_column_el {
    $$ = new XmltableColumnList();
    $$->case_idx_ = CASE0;
    $$->xmltable_column_el_ = $1;
} 
 | xmltable_column_list OP_COMMA xmltable_column_el {
    $$ = new XmltableColumnList();
    $$->case_idx_ = CASE1;
    $$->xmltable_column_list_ = $1;
    $$->xmltable_column_el_ = $3;
} 
 ;

xmltable_column_el:
    error xmltable_column_el { $$ = $2; } |
colid typename {
    $$ = new XmltableColumnEl();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->typename_ = $2;
} 
 | colid typename xmltable_column_option_list {
    $$ = new XmltableColumnEl();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->typename_ = $2;
    $$->xmltable_column_option_list_ = $3;
} 
 | colid FOR ORDINALITY {
    $$ = new XmltableColumnEl();
    $$->case_idx_ = CASE2;
    $$->colid_ = $1;
} 
 ;

xmltable_column_option_list:
    error xmltable_column_option_list { $$ = $2; } |
xmltable_column_option_el {
    $$ = new XmltableColumnOptionList();
    $$->case_idx_ = CASE0;
    $$->xmltable_column_option_el_ = $1;
} 
 | xmltable_column_option_list xmltable_column_option_el {
    $$ = new XmltableColumnOptionList();
    $$->case_idx_ = CASE1;
    $$->xmltable_column_option_list_ = $1;
    $$->xmltable_column_option_el_ = $2;
} 
 ;

xmltable_column_option_el:
    error xmltable_column_option_el { $$ = $2; } |
ident b_expr {
    $$ = new XmltableColumnOptionEl();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
    $$->b_expr_ = $2;
} 
 | DEFAULT b_expr {
    $$ = new XmltableColumnOptionEl();
    $$->case_idx_ = CASE1;
    $$->b_expr_ = $2;
} 
 | NOT NULL {
    $$ = new XmltableColumnOptionEl();
    $$->case_idx_ = CASE2;
} 
 | NULL {
    $$ = new XmltableColumnOptionEl();
    $$->case_idx_ = CASE3;
} 
 ;

xml_namespace_list:
    error xml_namespace_list { $$ = $2; } |
xml_namespace_el {
    $$ = new XmlNamespaceList();
    $$->case_idx_ = CASE0;
    $$->xml_namespace_el_ = $1;
} 
 | xml_namespace_list OP_COMMA xml_namespace_el {
    $$ = new XmlNamespaceList();
    $$->case_idx_ = CASE1;
    $$->xml_namespace_list_ = $1;
    $$->xml_namespace_el_ = $3;
} 
 ;

xml_namespace_el:
    error xml_namespace_el { $$ = $2; } |
b_expr AS collabel {
    $$ = new XmlNamespaceEl();
    $$->case_idx_ = CASE0;
    $$->b_expr_ = $1;
    $$->collabel_ = $3;
} 
 | DEFAULT b_expr {
    $$ = new XmlNamespaceEl();
    $$->case_idx_ = CASE1;
    $$->b_expr_ = $2;
} 
 ;

typename:
    error typename { $$ = $2; } |
simpletypename opt_array_bounds {
    $$ = new Typename();
    $$->case_idx_ = CASE0;
    $$->simpletypename_ = $1;
    $$->opt_array_bounds_ = $2;
} 
 | SETOF simpletypename opt_array_bounds {
    $$ = new Typename();
    $$->case_idx_ = CASE1;
    $$->simpletypename_ = $2;
    $$->opt_array_bounds_ = $3;
} 
 | simpletypename ARRAY OP_LBRACKET iconst OP_RBRACKET {
    $$ = new Typename();
    $$->case_idx_ = CASE2;
    $$->simpletypename_ = $1;
    $$->iconst_ = $4;
} 
 | SETOF simpletypename ARRAY OP_LBRACKET iconst OP_RBRACKET {
    $$ = new Typename();
    $$->case_idx_ = CASE3;
    $$->simpletypename_ = $2;
    $$->iconst_ = $5;
} 
 | simpletypename ARRAY {
    $$ = new Typename();
    $$->case_idx_ = CASE4;
    $$->simpletypename_ = $1;
} 
 | SETOF simpletypename ARRAY {
    $$ = new Typename();
    $$->case_idx_ = CASE5;
    $$->simpletypename_ = $2;
} 
 ;

opt_array_bounds:
    error opt_array_bounds { $$ = $2; } |
opt_array_bounds OP_LBRACKET OP_RBRACKET {
    $$ = new OptArrayBounds();
    $$->case_idx_ = CASE0;
    $$->opt_array_bounds_ = $1;
} 
 | opt_array_bounds OP_LBRACKET iconst OP_RBRACKET {
    $$ = new OptArrayBounds();
    $$->case_idx_ = CASE1;
    $$->opt_array_bounds_ = $1;
    $$->iconst_ = $3;
} 
 |  {
    $$ = new OptArrayBounds();
    $$->case_idx_ = CASE2;
} 
 ;

simpletypename:
    error simpletypename { $$ = $2; } |
generictype {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE0;
    $$->generictype_ = $1;
} 
 | numeric {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE1;
    $$->numeric_ = $1;
} 
 | bit {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE2;
    $$->bit_ = $1;
} 
 | character {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE3;
    $$->character_ = $1;
} 
 | constdatetime {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE4;
    $$->constdatetime_ = $1;
} 
 | constinterval opt_interval {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE5;
    $$->constinterval_ = $1;
    $$->opt_interval_ = $2;
} 
 | constinterval OP_LP iconst OP_RP {
    $$ = new Simpletypename();
    $$->case_idx_ = CASE6;
    $$->constinterval_ = $1;
    $$->iconst_ = $3;
} 
 ;

consttypename:
    error consttypename { $$ = $2; } |
numeric {
    $$ = new Consttypename();
    $$->case_idx_ = CASE0;
    $$->numeric_ = $1;
} 
 | constbit {
    $$ = new Consttypename();
    $$->case_idx_ = CASE1;
    $$->constbit_ = $1;
} 
 | constcharacter {
    $$ = new Consttypename();
    $$->case_idx_ = CASE2;
    $$->constcharacter_ = $1;
} 
 | constdatetime {
    $$ = new Consttypename();
    $$->case_idx_ = CASE3;
    $$->constdatetime_ = $1;
} 
 ;

generictype:
    error generictype { $$ = $2; } |
type_function_name opt_type_modifiers {
    $$ = new Generictype();
    $$->case_idx_ = CASE0;
    $$->type_function_name_ = $1;
    $$->opt_type_modifiers_ = $2;
} 
 | type_function_name attrs opt_type_modifiers {
    $$ = new Generictype();
    $$->case_idx_ = CASE1;
    $$->type_function_name_ = $1;
    $$->attrs_ = $2;
    $$->opt_type_modifiers_ = $3;
} 
 ;

opt_type_modifiers:
    error opt_type_modifiers { $$ = $2; } |
OP_LP expr_list OP_RP {
    $$ = new OptTypeModifiers();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $2;
} 
 |  {
    $$ = new OptTypeModifiers();
    $$->case_idx_ = CASE1;
} 
 ;

numeric:
    error numeric { $$ = $2; } |
INT {
    $$ = new Numeric();
    $$->case_idx_ = CASE0;
} 
 | INTEGER {
    $$ = new Numeric();
    $$->case_idx_ = CASE1;
} 
 | SMALLINT {
    $$ = new Numeric();
    $$->case_idx_ = CASE2;
} 
 | BIGINT {
    $$ = new Numeric();
    $$->case_idx_ = CASE3;
} 
 | REAL {
    $$ = new Numeric();
    $$->case_idx_ = CASE4;
} 
 | FLOAT opt_float {
    $$ = new Numeric();
    $$->case_idx_ = CASE5;
    $$->opt_float_ = $2;
} 
 | DOUBLE PRECISION {
    $$ = new Numeric();
    $$->case_idx_ = CASE6;
} 
 | DECIMAL opt_type_modifiers {
    $$ = new Numeric();
    $$->case_idx_ = CASE7;
    $$->opt_type_modifiers_ = $2;
} 
 | DEC opt_type_modifiers {
    $$ = new Numeric();
    $$->case_idx_ = CASE8;
    $$->opt_type_modifiers_ = $2;
} 
 | NUMERIC opt_type_modifiers {
    $$ = new Numeric();
    $$->case_idx_ = CASE9;
    $$->opt_type_modifiers_ = $2;
} 
 | BOOLEAN {
    $$ = new Numeric();
    $$->case_idx_ = CASE10;
} 
 ;

opt_float:
    error opt_float { $$ = $2; } |
OP_LP iconst OP_RP {
    $$ = new OptFloat();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $2;
} 
 |  {
    $$ = new OptFloat();
    $$->case_idx_ = CASE1;
} 
 ;

bit:
    error bit { $$ = $2; } |
bitwithlength {
    $$ = new Bit();
    $$->case_idx_ = CASE0;
    $$->bitwithlength_ = $1;
} 
 | bitwithoutlength {
    $$ = new Bit();
    $$->case_idx_ = CASE1;
    $$->bitwithoutlength_ = $1;
} 
 ;

constbit:
    error constbit { $$ = $2; } |
bitwithlength {
    $$ = new Constbit();
    $$->case_idx_ = CASE0;
    $$->bitwithlength_ = $1;
} 
 | bitwithoutlength {
    $$ = new Constbit();
    $$->case_idx_ = CASE1;
    $$->bitwithoutlength_ = $1;
} 
 ;

bitwithlength:
    error bitwithlength { $$ = $2; } |
BIT opt_varying OP_LP expr_list OP_RP {
    $$ = new Bitwithlength();
    $$->case_idx_ = CASE0;
    $$->opt_varying_ = $2;
    $$->expr_list_ = $4;
} 
 ;

bitwithoutlength:
    error bitwithoutlength { $$ = $2; } |
BIT opt_varying {
    $$ = new Bitwithoutlength();
    $$->case_idx_ = CASE0;
    $$->opt_varying_ = $2;
} 
 ;

character:
    error character { $$ = $2; } |
characterwithlength {
    $$ = new Character();
    $$->case_idx_ = CASE0;
    $$->characterwithlength_ = $1;
} 
 | characterwithoutlength {
    $$ = new Character();
    $$->case_idx_ = CASE1;
    $$->characterwithoutlength_ = $1;
} 
 ;

constcharacter:
    error constcharacter { $$ = $2; } |
characterwithlength {
    $$ = new Constcharacter();
    $$->case_idx_ = CASE0;
    $$->characterwithlength_ = $1;
} 
 | characterwithoutlength {
    $$ = new Constcharacter();
    $$->case_idx_ = CASE1;
    $$->characterwithoutlength_ = $1;
} 
 ;

characterwithlength:
    error characterwithlength { $$ = $2; } |
character2 OP_LP iconst OP_RP {
    $$ = new Characterwithlength();
    $$->case_idx_ = CASE0;
    $$->character2_ = $1;
    $$->iconst_ = $3;
} 
 ;

characterwithoutlength:
    error characterwithoutlength { $$ = $2; } |
character2 {
    $$ = new Characterwithoutlength();
    $$->case_idx_ = CASE0;
    $$->character2_ = $1;
} 
 ;

character2:
CHARACTER opt_varying {
    $$ = new Character2();
    $$->case_idx_ = CASE0;
    $$->opt_varying_ = $2;
} 
 | CHAR opt_varying {
    $$ = new Character2();
    $$->case_idx_ = CASE1;
    $$->opt_varying_ = $2;
} 
 | VARCHAR {
    $$ = new Character2();
    $$->case_idx_ = CASE2;
} 
 | NATIONAL CHARACTER opt_varying {
    $$ = new Character2();
    $$->case_idx_ = CASE3;
    $$->opt_varying_ = $3;
} 
 | NATIONAL CHAR opt_varying {
    $$ = new Character2();
    $$->case_idx_ = CASE4;
    $$->opt_varying_ = $3;
} 
 | NCHAR opt_varying {
    $$ = new Character2();
    $$->case_idx_ = CASE5;
    $$->opt_varying_ = $2;
} 
 ;

opt_varying:
    error opt_varying { $$ = $2; } |
VARYING {
    $$ = new OptVarying();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptVarying();
    $$->case_idx_ = CASE1;
} 
 ;

constdatetime:
    error constdatetime { $$ = $2; } |
TIMESTAMP OP_LP iconst OP_RP opt_timezone {
    $$ = new Constdatetime();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $3;
    $$->opt_timezone_ = $5;
} 
 | TIMESTAMP opt_timezone {
    $$ = new Constdatetime();
    $$->case_idx_ = CASE1;
    $$->opt_timezone_ = $2;
} 
 | TIME OP_LP iconst OP_RP opt_timezone {
    $$ = new Constdatetime();
    $$->case_idx_ = CASE2;
    $$->iconst_ = $3;
    $$->opt_timezone_ = $5;
} 
 | TIME opt_timezone {
    $$ = new Constdatetime();
    $$->case_idx_ = CASE3;
    $$->opt_timezone_ = $2;
} 
 ;

constinterval:
    error constinterval { $$ = $2; } |
INTERVAL {
    $$ = new Constinterval();
    $$->case_idx_ = CASE0;
} 
 ;

opt_timezone:
    error opt_timezone { $$ = $2; } |
WITH_LA TIME ZONE {
    $$ = new OptTimezone();
    $$->case_idx_ = CASE0;
} 
 | WITHOUT TIME ZONE {
    $$ = new OptTimezone();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new OptTimezone();
    $$->case_idx_ = CASE2;
} 
 ;

opt_interval:
    error opt_interval { $$ = $2; } |
YEAR {
    $$ = new OptInterval();
    $$->case_idx_ = CASE0;
} 
 | MONTH {
    $$ = new OptInterval();
    $$->case_idx_ = CASE1;
} 
 | DAY {
    $$ = new OptInterval();
    $$->case_idx_ = CASE2;
} 
 | HOUR {
    $$ = new OptInterval();
    $$->case_idx_ = CASE3;
} 
 | MINUTE {
    $$ = new OptInterval();
    $$->case_idx_ = CASE4;
} 
 | interval_second {
    $$ = new OptInterval();
    $$->case_idx_ = CASE5;
    $$->interval_second_ = $1;
} 
 | YEAR TO MONTH {
    $$ = new OptInterval();
    $$->case_idx_ = CASE6;
} 
 | DAY TO HOUR {
    $$ = new OptInterval();
    $$->case_idx_ = CASE7;
} 
 | DAY TO MINUTE {
    $$ = new OptInterval();
    $$->case_idx_ = CASE8;
} 
 | DAY TO interval_second {
    $$ = new OptInterval();
    $$->case_idx_ = CASE9;
    $$->interval_second_ = $3;
} 
 | HOUR TO MINUTE {
    $$ = new OptInterval();
    $$->case_idx_ = CASE10;
} 
 | HOUR TO interval_second {
    $$ = new OptInterval();
    $$->case_idx_ = CASE11;
    $$->interval_second_ = $3;
} 
 | MINUTE TO interval_second {
    $$ = new OptInterval();
    $$->case_idx_ = CASE12;
    $$->interval_second_ = $3;
} 
 |  {
    $$ = new OptInterval();
    $$->case_idx_ = CASE13;
} 
 ;

interval_second:
    error interval_second { $$ = $2; } |
SECOND {
    $$ = new IntervalSecond();
    $$->case_idx_ = CASE0;
} 
 | SECOND OP_LP iconst OP_RP {
    $$ = new IntervalSecond();
    $$->case_idx_ = CASE1;
    $$->iconst_ = $3;
} 
 ;

a_expr:
    error a_expr { $$ = $2; } |
c_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE0;
    $$->c_expr_ = $1;
} 
 | a_expr TYPECAST typename {
    $$ = new AExpr();
    $$->case_idx_ = CASE1;
    $$->a_expr_1_ = $1;
    $$->typename_ = $3;
} 
 | a_expr COLLATE any_name {
    $$ = new AExpr();
    $$->case_idx_ = CASE2;
    $$->a_expr_1_ = $1;
    $$->any_name_ = $3;
} 
 | a_expr AT TIME ZONE a_expr %prec AT {
    $$ = new AExpr();
    $$->case_idx_ = CASE3;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $5;
} 
 | OP_ADD a_expr %prec UMINUS {
    $$ = new AExpr();
    $$->case_idx_ = CASE4;
    $$->a_expr_1_ = $2;
} 
 | OP_SUB a_expr %prec UMINUS {
    $$ = new AExpr();
    $$->case_idx_ = CASE5;
    $$->a_expr_1_ = $2;
} 
 | a_expr OP_ADD a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE6;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_SUB a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE7;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_MUL a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE8;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_DIVIDE a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE9;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_MOD a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE10;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_XOR a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE11;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_LESSTHAN a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE12;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_LESSTHAN a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE13;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OP_EQUAL a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE14;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr LESS_EQUALS a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE15;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr GREATER_EQUALS a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE16;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr NOT_EQUALS a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE17;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr qual_op a_expr %prec Op {
    $$ = new AExpr();
    $$->case_idx_ = CASE18;
    $$->a_expr_1_ = $1;
    $$->qual_op_ = $2;
    $$->a_expr_2_ = $3;
} 
 | qual_op a_expr %prec Op {
    $$ = new AExpr();
    $$->case_idx_ = CASE19;
    $$->qual_op_ = $1;
    $$->a_expr_1_ = $2;
} 
 | a_expr AND a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE20;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr OR a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE21;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | NOT a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE22;
    $$->a_expr_1_ = $2;
} 
 | NOT_LA a_expr %prec NOT {
    $$ = new AExpr();
    $$->case_idx_ = CASE23;
    $$->a_expr_1_ = $2;
} 
 | a_expr LIKE a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE24;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr LIKE a_expr ESCAPE a_expr  %prec LIKE {
    $$ = new AExpr();
    $$->case_idx_ = CASE25;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 | a_expr NOT_LA LIKE a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE26;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
} 
 | a_expr NOT_LA LIKE a_expr ESCAPE a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE27;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
    $$->a_expr_3_ = $6;
} 
 | a_expr ILIKE a_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE28;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr ILIKE a_expr ESCAPE a_expr  %prec ILIKE {
    $$ = new AExpr();
    $$->case_idx_ = CASE29;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 | a_expr NOT_LA ILIKE a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE30;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
} 
 | a_expr NOT_LA ILIKE a_expr ESCAPE a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE31;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
    $$->a_expr_3_ = $6;
} 
 | a_expr SIMILAR TO a_expr  %prec SIMILAR {
    $$ = new AExpr();
    $$->case_idx_ = CASE32;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
} 
 | a_expr SIMILAR TO a_expr ESCAPE a_expr  %prec SIMILAR {
    $$ = new AExpr();
    $$->case_idx_ = CASE33;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $4;
    $$->a_expr_3_ = $6;
} 
 | a_expr NOT_LA SIMILAR TO a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE34;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $5;
} 
 | a_expr NOT_LA SIMILAR TO a_expr ESCAPE a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE35;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $5;
    $$->a_expr_3_ = $7;
} 
 | a_expr IS NULL  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE36;
    $$->a_expr_1_ = $1;
} 
 | a_expr ISNULL {
    $$ = new AExpr();
    $$->case_idx_ = CASE37;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT NULL  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE38;
    $$->a_expr_1_ = $1;
} 
 | a_expr NOTNULL {
    $$ = new AExpr();
    $$->case_idx_ = CASE39;
    $$->a_expr_1_ = $1;
} 
 | row OVERLAPS row {
    $$ = new AExpr();
    $$->case_idx_ = CASE40;
    $$->row_1_ = $1;
    $$->row_2_ = $3;
} 
 | a_expr IS TRUE  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE41;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT TRUE  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE42;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS FALSE %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE43;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT FALSE  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE44;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS UNKNOWN      %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE45;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT UNKNOWN  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE46;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS DISTINCT FROM a_expr  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE47;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $5;
} 
 | a_expr IS NOT DISTINCT FROM a_expr %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE48;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $6;
} 
 | a_expr BETWEEN opt_asymmetric b_expr AND a_expr %prec BETWEEN {
    $$ = new AExpr();
    $$->case_idx_ = CASE49;
    $$->a_expr_1_ = $1;
    $$->opt_asymmetric_ = $3;
    $$->b_expr_ = $4;
    $$->a_expr_2_ = $6;
} 
 | a_expr NOT_LA BETWEEN opt_asymmetric b_expr AND a_expr %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE50;
    $$->a_expr_1_ = $1;
    $$->opt_asymmetric_ = $4;
    $$->b_expr_ = $5;
    $$->a_expr_2_ = $7;
} 
 | a_expr BETWEEN SYMMETRIC b_expr AND a_expr  %prec BETWEEN {
    $$ = new AExpr();
    $$->case_idx_ = CASE51;
    $$->a_expr_1_ = $1;
    $$->b_expr_ = $4;
    $$->a_expr_2_ = $6;
} 
 | a_expr NOT_LA BETWEEN SYMMETRIC b_expr AND a_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE52;
    $$->a_expr_1_ = $1;
    $$->b_expr_ = $5;
    $$->a_expr_2_ = $7;
} 
 | a_expr IN in_expr {
    $$ = new AExpr();
    $$->case_idx_ = CASE53;
    $$->a_expr_1_ = $1;
    $$->in_expr_ = $3;
} 
 | a_expr NOT_LA IN in_expr  %prec NOT_LA {
    $$ = new AExpr();
    $$->case_idx_ = CASE54;
    $$->a_expr_1_ = $1;
    $$->in_expr_ = $4;
} 
 | a_expr subquery_op sub_type select_with_parens %prec Op {
    $$ = new AExpr();
    $$->case_idx_ = CASE55;
    $$->a_expr_1_ = $1;
    $$->subquery_op_ = $2;
    $$->sub_type_ = $3;
    $$->select_with_parens_ = $4;
} 
 | a_expr subquery_op sub_type OP_LP a_expr OP_RP %prec Op {
    $$ = new AExpr();
    $$->case_idx_ = CASE56;
    $$->a_expr_1_ = $1;
    $$->subquery_op_ = $2;
    $$->sub_type_ = $3;
    $$->a_expr_2_ = $5;
} 
 | UNIQUE select_with_parens {
    $$ = new AExpr();
    $$->case_idx_ = CASE57;
    $$->select_with_parens_ = $2;
} 
 | a_expr IS DOCUMENT  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE58;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT DOCUMENT  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE59;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NORMALIZED  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE60;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS unicode_normal_form NORMALIZED %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE61;
    $$->a_expr_1_ = $1;
    $$->unicode_normal_form_ = $3;
} 
 | a_expr IS NOT NORMALIZED  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE62;
    $$->a_expr_1_ = $1;
} 
 | a_expr IS NOT unicode_normal_form NORMALIZED  %prec IS {
    $$ = new AExpr();
    $$->case_idx_ = CASE63;
    $$->a_expr_1_ = $1;
    $$->unicode_normal_form_ = $4;
} 
 | DEFAULT {
    $$ = new AExpr();
    $$->case_idx_ = CASE64;
} 
 ;

b_expr:
    error b_expr { $$ = $2; } |
c_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE0;
    $$->c_expr_ = $1;
} 
 | b_expr TYPECAST typename {
    $$ = new BExpr();
    $$->case_idx_ = CASE1;
    $$->b_expr_1_ = $1;
    $$->typename_ = $3;
} 
 | OP_ADD b_expr  %prec UMINUS {
    $$ = new BExpr();
    $$->case_idx_ = CASE2;
    $$->b_expr_1_ = $2;
} 
 | OP_SUB b_expr  %prec UMINUS {
    $$ = new BExpr();
    $$->case_idx_ = CASE3;
    $$->b_expr_1_ = $2;
} 
 | b_expr OP_ADD b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE4;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_SUB b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE5;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_MUL b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE6;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_DIVIDE b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE7;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_MOD b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE8;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_XOR b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE9;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_LESSTHAN b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE10;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_LESSTHAN b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE11;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr OP_EQUAL b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE12;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr LESS_EQUALS b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE13;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr GREATER_EQUALS b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE14;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr NOT_EQUALS b_expr {
    $$ = new BExpr();
    $$->case_idx_ = CASE15;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 | b_expr qual_op b_expr %prec Op {
    $$ = new BExpr();
    $$->case_idx_ = CASE16;
    $$->b_expr_1_ = $1;
    $$->qual_op_ = $2;
    $$->b_expr_2_ = $3;
} 
 | qual_op b_expr %prec Op {
    $$ = new BExpr();
    $$->case_idx_ = CASE17;
    $$->qual_op_ = $1;
    $$->b_expr_1_ = $2;
} 
 | b_expr IS DISTINCT FROM b_expr %prec IS {
    $$ = new BExpr();
    $$->case_idx_ = CASE18;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $5;
} 
 | b_expr IS NOT DISTINCT FROM b_expr  %prec IS {
    $$ = new BExpr();
    $$->case_idx_ = CASE19;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $6;
} 
 | b_expr IS DOCUMENT  %prec IS {
    $$ = new BExpr();
    $$->case_idx_ = CASE20;
    $$->b_expr_1_ = $1;
} 
 | b_expr IS NOT DOCUMENT  %prec IS {
    $$ = new BExpr();
    $$->case_idx_ = CASE21;
    $$->b_expr_1_ = $1;
} 
 ;

c_expr:
    error c_expr { $$ = $2; } |
columnref {
    $$ = new CExpr();
    $$->case_idx_ = CASE0;
    $$->columnref_ = $1;
} 
 | aexprconst {
    $$ = new CExpr();
    $$->case_idx_ = CASE1;
    $$->aexprconst_ = $1;
} 
 | param opt_indirection {
    $$ = new CExpr();
    $$->case_idx_ = CASE2;
    $$->param_ = $1;
    $$->opt_indirection_ = $2;
} 
 | OP_LP a_expr OP_RP opt_indirection {
    $$ = new CExpr();
    $$->case_idx_ = CASE3;
    $$->a_expr_ = $2;
    $$->opt_indirection_ = $4;
} 
 | case_expr {
    $$ = new CExpr();
    $$->case_idx_ = CASE4;
    $$->case_expr_ = $1;
} 
 | func_expr {
    $$ = new CExpr();
    $$->case_idx_ = CASE5;
    $$->func_expr_ = $1;
} 
 | select_with_parens  %prec UMINUS {
    $$ = new CExpr();
    $$->case_idx_ = CASE6;
    $$->select_with_parens_ = $1;
} 
 | select_with_parens indirection {
    $$ = new CExpr();
    $$->case_idx_ = CASE7;
    $$->select_with_parens_ = $1;
    $$->indirection_ = $2;
} 
 | EXISTS select_with_parens {
    $$ = new CExpr();
    $$->case_idx_ = CASE8;
    $$->select_with_parens_ = $2;
} 
 | ARRAY select_with_parens {
    $$ = new CExpr();
    $$->case_idx_ = CASE9;
    $$->select_with_parens_ = $2;
} 
 | ARRAY array_expr {
    $$ = new CExpr();
    $$->case_idx_ = CASE10;
    $$->array_expr_ = $2;
} 
 | explicit_row {
    $$ = new CExpr();
    $$->case_idx_ = CASE11;
    $$->explicit_row_ = $1;
} 
 | implicit_row {
    $$ = new CExpr();
    $$->case_idx_ = CASE12;
    $$->implicit_row_ = $1;
} 
 | GROUPING OP_LP expr_list OP_RP {
    $$ = new CExpr();
    $$->case_idx_ = CASE13;
    $$->expr_list_ = $3;
} 
 ;

func_application:
    error func_application { $$ = $2; } |
func_name OP_LP OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE0;
    $$->func_name_ = $1;
} 
 | func_name OP_LP func_arg_list opt_sort_clause OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE1;
    $$->func_name_ = $1;
    $$->func_arg_list_ = $3;
    $$->opt_sort_clause_ = $4;
} 
 | func_name OP_LP VARIADIC func_arg_expr opt_sort_clause OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE2;
    $$->func_name_ = $1;
    $$->func_arg_expr_ = $4;
    $$->opt_sort_clause_ = $5;
} 
 | func_name OP_LP func_arg_list OP_COMMA VARIADIC func_arg_expr opt_sort_clause OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE3;
    $$->func_name_ = $1;
    $$->func_arg_list_ = $3;
    $$->func_arg_expr_ = $6;
    $$->opt_sort_clause_ = $7;
} 
 | func_name OP_LP ALL func_arg_list opt_sort_clause OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE4;
    $$->func_name_ = $1;
    $$->func_arg_list_ = $4;
    $$->opt_sort_clause_ = $5;
} 
 | func_name OP_LP DISTINCT func_arg_list opt_sort_clause OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE5;
    $$->func_name_ = $1;
    $$->func_arg_list_ = $4;
    $$->opt_sort_clause_ = $5;
} 
 | func_name OP_LP OP_MUL OP_RP {
    $$ = new FuncApplication();
    $$->case_idx_ = CASE6;
    $$->func_name_ = $1;
} 
 ;

func_expr:
    error func_expr { $$ = $2; } |
func_application within_group_clause filter_clause over_clause {
    $$ = new FuncExpr();
    $$->case_idx_ = CASE0;
    $$->func_application_ = $1;
    $$->within_group_clause_ = $2;
    $$->filter_clause_ = $3;
    $$->over_clause_ = $4;
} 
 | func_expr_common_subexpr {
    $$ = new FuncExpr();
    $$->case_idx_ = CASE1;
    $$->func_expr_common_subexpr_ = $1;
} 
 ;

func_expr_windowless:
    error func_expr_windowless { $$ = $2; } |
func_application {
    $$ = new FuncExprWindowless();
    $$->case_idx_ = CASE0;
    $$->func_application_ = $1;
} 
 | func_expr_common_subexpr {
    $$ = new FuncExprWindowless();
    $$->case_idx_ = CASE1;
    $$->func_expr_common_subexpr_ = $1;
} 
 ;

func_expr_common_subexpr:
    error func_expr_common_subexpr { $$ = $2; } |
COLLATION FOR OP_LP a_expr OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE0;
    $$->a_expr_1_ = $4;
} 
 | CURRENT_DATE {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE1;
} 
 | CURRENT_TIME {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE2;
} 
 | CURRENT_TIME OP_LP iconst OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE3;
    $$->iconst_ = $3;
} 
 | CURRENT_TIMESTAMP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE4;
} 
 | CURRENT_TIMESTAMP OP_LP iconst OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE5;
    $$->iconst_ = $3;
} 
 | LOCALTIME {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE6;
} 
 | LOCALTIME OP_LP iconst OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE7;
    $$->iconst_ = $3;
} 
 | LOCALTIMESTAMP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE8;
} 
 | LOCALTIMESTAMP OP_LP iconst OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE9;
    $$->iconst_ = $3;
} 
 | CURRENT_ROLE {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE10;
} 
 | CURRENT_USER {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE11;
} 
 | SESSION_USER {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE12;
} 
 | USER {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE13;
} 
 | CURRENT_CATALOG {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE14;
} 
 | CURRENT_SCHEMA {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE15;
} 
 | CAST OP_LP a_expr AS typename OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE16;
    $$->a_expr_1_ = $3;
    $$->typename_ = $5;
} 
 | EXTRACT OP_LP extract_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE17;
    $$->extract_list_ = $3;
} 
 | NORMALIZE OP_LP a_expr OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE18;
    $$->a_expr_1_ = $3;
} 
 | NORMALIZE OP_LP a_expr OP_COMMA unicode_normal_form OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE19;
    $$->a_expr_1_ = $3;
    $$->unicode_normal_form_ = $5;
} 
 | OVERLAY OP_LP overlay_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE20;
    $$->overlay_list_ = $3;
} 
 | OVERLAY OP_LP func_arg_list_opt OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE21;
    $$->func_arg_list_opt_ = $3;
} 
 | POSITION OP_LP position_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE22;
    $$->position_list_ = $3;
} 
 | SUBSTRING OP_LP substr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE23;
    $$->substr_list_ = $3;
} 
 | SUBSTRING OP_LP func_arg_list_opt OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE24;
    $$->func_arg_list_opt_ = $3;
} 
 | TREAT OP_LP a_expr AS typename OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE25;
    $$->a_expr_1_ = $3;
    $$->typename_ = $5;
} 
 | TRIM OP_LP BOTH trim_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE26;
    $$->trim_list_ = $4;
} 
 | TRIM OP_LP LEADING trim_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE27;
    $$->trim_list_ = $4;
} 
 | TRIM OP_LP TRAILING trim_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE28;
    $$->trim_list_ = $4;
} 
 | TRIM OP_LP trim_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE29;
    $$->trim_list_ = $3;
} 
 | NULLIF OP_LP a_expr OP_COMMA a_expr OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE30;
    $$->a_expr_1_ = $3;
    $$->a_expr_2_ = $5;
} 
 | COALESCE OP_LP expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE31;
    $$->expr_list_ = $3;
} 
 | GREATEST OP_LP expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE32;
    $$->expr_list_ = $3;
} 
 | LEAST OP_LP expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE33;
    $$->expr_list_ = $3;
} 
 | XMLCONCAT OP_LP expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE34;
    $$->expr_list_ = $3;
} 
 | XMLELEMENT OP_LP NAME collabel OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE35;
    $$->collabel_ = $4;
} 
 | XMLELEMENT OP_LP NAME collabel OP_COMMA xml_attributes OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE36;
    $$->collabel_ = $4;
    $$->xml_attributes_ = $6;
} 
 | XMLELEMENT OP_LP NAME collabel OP_COMMA expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE37;
    $$->collabel_ = $4;
    $$->expr_list_ = $6;
} 
 | XMLELEMENT OP_LP NAME collabel OP_COMMA xml_attributes OP_COMMA expr_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE38;
    $$->collabel_ = $4;
    $$->xml_attributes_ = $6;
    $$->expr_list_ = $8;
} 
 | XMLEXISTS OP_LP c_expr xmlexists_argument OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE39;
    $$->c_expr_ = $3;
    $$->xmlexists_argument_ = $4;
} 
 | XMLFOREST OP_LP xml_attribute_list OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE40;
    $$->xml_attribute_list_ = $3;
} 
 | XMLPARSE OP_LP document_or_content a_expr xml_whitespace_option OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE41;
    $$->document_or_content_ = $3;
    $$->a_expr_1_ = $4;
    $$->xml_whitespace_option_ = $5;
} 
 | XMLPI OP_LP NAME collabel OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE42;
    $$->collabel_ = $4;
} 
 | XMLPI OP_LP NAME collabel OP_COMMA a_expr OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE43;
    $$->collabel_ = $4;
    $$->a_expr_1_ = $6;
} 
 | XMLROOT OP_LP a_expr OP_COMMA xml_root_version opt_xml_root_standalone OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE44;
    $$->a_expr_1_ = $3;
    $$->xml_root_version_ = $5;
    $$->opt_xml_root_standalone_ = $6;
} 
 | XMLSERIALIZE OP_LP document_or_content a_expr AS simpletypename OP_RP {
    $$ = new FuncExprCommonSubexpr();
    $$->case_idx_ = CASE45;
    $$->document_or_content_ = $3;
    $$->a_expr_1_ = $4;
    $$->simpletypename_ = $6;
} 
 ;

xml_root_version:
    error xml_root_version { $$ = $2; } |
VERSION a_expr {
    $$ = new XmlRootVersion();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 | VERSION NO VALUE {
    $$ = new XmlRootVersion();
    $$->case_idx_ = CASE1;
} 
 ;

opt_xml_root_standalone:
    error opt_xml_root_standalone { $$ = $2; } |
OP_COMMA STANDALONE YES {
    $$ = new OptXmlRootStandalone();
    $$->case_idx_ = CASE0;
} 
 | OP_COMMA STANDALONE NO {
    $$ = new OptXmlRootStandalone();
    $$->case_idx_ = CASE1;
} 
 | OP_COMMA STANDALONE NO VALUE {
    $$ = new OptXmlRootStandalone();
    $$->case_idx_ = CASE2;
} 
 |  {
    $$ = new OptXmlRootStandalone();
    $$->case_idx_ = CASE3;
} 
 ;

xml_attributes:
    error xml_attributes { $$ = $2; } |
XMLATTRIBUTES OP_LP xml_attribute_list OP_RP {
    $$ = new XmlAttributes();
    $$->case_idx_ = CASE0;
    $$->xml_attribute_list_ = $3;
} 
 ;

xml_attribute_list:
    error xml_attribute_list { $$ = $2; } |
xml_attribute_el {
    $$ = new XmlAttributeList();
    $$->case_idx_ = CASE0;
    $$->xml_attribute_el_ = $1;
} 
 | xml_attribute_list OP_COMMA xml_attribute_el {
    $$ = new XmlAttributeList();
    $$->case_idx_ = CASE1;
    $$->xml_attribute_list_ = $1;
    $$->xml_attribute_el_ = $3;
} 
 ;

xml_attribute_el:
    error xml_attribute_el { $$ = $2; } |
a_expr AS collabel {
    $$ = new XmlAttributeEl();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
    $$->collabel_ = $3;
} 
 | a_expr {
    $$ = new XmlAttributeEl();
    $$->case_idx_ = CASE1;
    $$->a_expr_ = $1;
} 
 ;

document_or_content:
    error document_or_content { $$ = $2; } |
DOCUMENT {
    $$ = new DocumentOrContent();
    $$->case_idx_ = CASE0;
} 
 | CONTENT {
    $$ = new DocumentOrContent();
    $$->case_idx_ = CASE1;
} 
 ;

xml_whitespace_option:
    error xml_whitespace_option { $$ = $2; } |
PRESERVE WHITESPACE {
    $$ = new XmlWhitespaceOption();
    $$->case_idx_ = CASE0;
} 
 | STRIP WHITESPACE {
    $$ = new XmlWhitespaceOption();
    $$->case_idx_ = CASE1;
} 
 |  {
    $$ = new XmlWhitespaceOption();
    $$->case_idx_ = CASE2;
} 
 ;

xmlexists_argument:
    error xmlexists_argument { $$ = $2; } |
PASSING c_expr {
    $$ = new XmlexistsArgument();
    $$->case_idx_ = CASE0;
    $$->c_expr_ = $2;
} 
 | PASSING c_expr xml_passing_mech {
    $$ = new XmlexistsArgument();
    $$->case_idx_ = CASE1;
    $$->c_expr_ = $2;
    $$->xml_passing_mech_1_ = $3;
} 
 | PASSING xml_passing_mech c_expr {
    $$ = new XmlexistsArgument();
    $$->case_idx_ = CASE2;
    $$->xml_passing_mech_1_ = $2;
    $$->c_expr_ = $3;
} 
 | PASSING xml_passing_mech c_expr xml_passing_mech {
    $$ = new XmlexistsArgument();
    $$->case_idx_ = CASE3;
    $$->xml_passing_mech_1_ = $2;
    $$->c_expr_ = $3;
    $$->xml_passing_mech_2_ = $4;
} 
 ;

xml_passing_mech:
    error xml_passing_mech { $$ = $2; } |
BY REF {
    $$ = new XmlPassingMech();
    $$->case_idx_ = CASE0;
} 
 | BY VALUE {
    $$ = new XmlPassingMech();
    $$->case_idx_ = CASE1;
} 
 ;

within_group_clause:
    error within_group_clause { $$ = $2; } |
WITHIN GROUP OP_LP sort_clause OP_RP {
    $$ = new WithinGroupClause();
    $$->case_idx_ = CASE0;
    $$->sort_clause_ = $4;
} 
 |  {
    $$ = new WithinGroupClause();
    $$->case_idx_ = CASE1;
} 
 ;

filter_clause:
    error filter_clause { $$ = $2; } |
FILTER OP_LP WHERE a_expr OP_RP {
    $$ = new FilterClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $4;
} 
 |  {
    $$ = new FilterClause();
    $$->case_idx_ = CASE1;
} 
 ;

window_clause:
    error window_clause { $$ = $2; } |
WINDOW window_definition_list {
    $$ = new WindowClause();
    $$->case_idx_ = CASE0;
    $$->window_definition_list_ = $2;
} 
 |  {
    $$ = new WindowClause();
    $$->case_idx_ = CASE1;
} 
 ;

window_definition_list:
    error window_definition_list { $$ = $2; } |
window_definition {
    $$ = new WindowDefinitionList();
    $$->case_idx_ = CASE0;
    $$->window_definition_ = $1;
} 
 | window_definition_list OP_COMMA window_definition {
    $$ = new WindowDefinitionList();
    $$->case_idx_ = CASE1;
    $$->window_definition_list_ = $1;
    $$->window_definition_ = $3;
} 
 ;

window_definition:
    error window_definition { $$ = $2; } |
colid AS window_specification {
    $$ = new WindowDefinition();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    $$->window_specification_ = $3;
} 
 ;

over_clause:
    error over_clause { $$ = $2; } |
OVER window_specification {
    $$ = new OverClause();
    $$->case_idx_ = CASE0;
    $$->window_specification_ = $2;
} 
 | OVER colid {
    $$ = new OverClause();
    $$->case_idx_ = CASE1;
    $$->colid_ = $2;
} 
 |  {
    $$ = new OverClause();
    $$->case_idx_ = CASE2;
} 
 ;

window_specification:
    error window_specification { $$ = $2; } |
OP_LP opt_existing_window_name opt_partition_clause opt_sort_clause opt_frame_clause OP_RP {
    $$ = new WindowSpecification();
    $$->case_idx_ = CASE0;
    $$->opt_existing_window_name_ = $2;
    $$->opt_partition_clause_ = $3;
    $$->opt_sort_clause_ = $4;
    $$->opt_frame_clause_ = $5;
} 
 ;

opt_existing_window_name:
    error opt_existing_window_name { $$ = $2; } |
colid {
    $$ = new OptExistingWindowName();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 | %prec Op {
    $$ = new OptExistingWindowName();
    $$->case_idx_ = CASE1;
} 
 ;

opt_partition_clause:
    error opt_partition_clause { $$ = $2; } |
PARTITION BY expr_list {
    $$ = new OptPartitionClause();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 |  {
    $$ = new OptPartitionClause();
    $$->case_idx_ = CASE1;
} 
 ;

opt_frame_clause:
    error opt_frame_clause { $$ = $2; } |
RANGE frame_extent opt_window_exclusion_clause {
    $$ = new OptFrameClause();
    $$->case_idx_ = CASE0;
    $$->frame_extent_ = $2;
    $$->opt_window_exclusion_clause_ = $3;
} 
 | ROWS frame_extent opt_window_exclusion_clause {
    $$ = new OptFrameClause();
    $$->case_idx_ = CASE1;
    $$->frame_extent_ = $2;
    $$->opt_window_exclusion_clause_ = $3;
} 
 | GROUPS frame_extent opt_window_exclusion_clause {
    $$ = new OptFrameClause();
    $$->case_idx_ = CASE2;
    $$->frame_extent_ = $2;
    $$->opt_window_exclusion_clause_ = $3;
} 
 |  {
    $$ = new OptFrameClause();
    $$->case_idx_ = CASE3;
} 
 ;

frame_extent:
    error frame_extent { $$ = $2; } |
frame_bound {
    $$ = new FrameExtent();
    $$->case_idx_ = CASE0;
    $$->frame_bound_1_ = $1;
} 
 | BETWEEN frame_bound AND frame_bound {
    $$ = new FrameExtent();
    $$->case_idx_ = CASE1;
    $$->frame_bound_1_ = $2;
    $$->frame_bound_2_ = $4;
} 
 ;

frame_bound:
    error frame_bound { $$ = $2; } |
UNBOUNDED PRECEDING {
    $$ = new FrameBound();
    $$->case_idx_ = CASE0;
} 
 | UNBOUNDED FOLLOWING {
    $$ = new FrameBound();
    $$->case_idx_ = CASE1;
} 
 | CURRENT ROW {
    $$ = new FrameBound();
    $$->case_idx_ = CASE2;
} 
 | a_expr PRECEDING {
    $$ = new FrameBound();
    $$->case_idx_ = CASE3;
    $$->a_expr_ = $1;
} 
 | a_expr FOLLOWING {
    $$ = new FrameBound();
    $$->case_idx_ = CASE4;
    $$->a_expr_ = $1;
} 
 ;

opt_window_exclusion_clause:
    error opt_window_exclusion_clause { $$ = $2; } |
EXCLUDE CURRENT ROW {
    $$ = new OptWindowExclusionClause();
    $$->case_idx_ = CASE0;
} 
 | EXCLUDE GROUP {
    $$ = new OptWindowExclusionClause();
    $$->case_idx_ = CASE1;
} 
 | EXCLUDE TIES {
    $$ = new OptWindowExclusionClause();
    $$->case_idx_ = CASE2;
} 
 | EXCLUDE NO OTHERS {
    $$ = new OptWindowExclusionClause();
    $$->case_idx_ = CASE3;
} 
 |  {
    $$ = new OptWindowExclusionClause();
    $$->case_idx_ = CASE4;
} 
 ;

row:
    error row { $$ = $2; } |
ROW OP_LP expr_list OP_RP {
    $$ = new Row();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 | ROW OP_LP OP_RP {
    $$ = new Row();
    $$->case_idx_ = CASE1;
} 
 | OP_LP expr_list OP_COMMA a_expr OP_RP {
    $$ = new Row();
    $$->case_idx_ = CASE2;
    $$->expr_list_ = $2;
    $$->a_expr_ = $4;
} 
 ;

explicit_row:
    error explicit_row { $$ = $2; } |
ROW OP_LP expr_list OP_RP {
    $$ = new ExplicitRow();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $3;
} 
 | ROW OP_LP OP_RP {
    $$ = new ExplicitRow();
    $$->case_idx_ = CASE1;
} 
 ;

implicit_row:
    error implicit_row { $$ = $2; } |
OP_LP expr_list OP_COMMA a_expr OP_RP {
    $$ = new ImplicitRow();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $2;
    $$->a_expr_ = $4;
} 
 ;

sub_type:
    error sub_type { $$ = $2; } |
ANY {
    $$ = new SubType();
    $$->case_idx_ = CASE0;
} 
 | SOME {
    $$ = new SubType();
    $$->case_idx_ = CASE1;
} 
 | ALL {
    $$ = new SubType();
    $$->case_idx_ = CASE2;
} 
 ;

all_op:
    error all_op { $$ = $2; } |
Op {
    $$ = new AllOp();
    $$->case_idx_ = CASE0;
} 
 | mathop {
    $$ = new AllOp();
    $$->case_idx_ = CASE1;
    $$->mathop_ = $1;
} 
 ;

mathop:
    error mathop { $$ = $2; } |
OP_ADD {
    $$ = new Mathop();
    $$->case_idx_ = CASE0;
} 
 | OP_SUB {
    $$ = new Mathop();
    $$->case_idx_ = CASE1;
} 
 | OP_MUL {
    $$ = new Mathop();
    $$->case_idx_ = CASE2;
} 
 | OP_DIVIDE {
    $$ = new Mathop();
    $$->case_idx_ = CASE3;
} 
 | OP_MOD {
    $$ = new Mathop();
    $$->case_idx_ = CASE4;
} 
 | OP_XOR {
    $$ = new Mathop();
    $$->case_idx_ = CASE5;
} 
 | OP_LESSTHAN {
    $$ = new Mathop();
    $$->case_idx_ = CASE6;
} 
 | OP_LESSTHAN {
    $$ = new Mathop();
    $$->case_idx_ = CASE7;
} 
 | OP_EQUAL {
    $$ = new Mathop();
    $$->case_idx_ = CASE8;
} 
 | LESS_EQUALS {
    $$ = new Mathop();
    $$->case_idx_ = CASE9;
} 
 | GREATER_EQUALS {
    $$ = new Mathop();
    $$->case_idx_ = CASE10;
} 
 | NOT_EQUALS {
    $$ = new Mathop();
    $$->case_idx_ = CASE11;
} 
 ;

qual_op:
    error qual_op { $$ = $2; } |
Op {
    $$ = new QualOp();
    $$->case_idx_ = CASE0;
} 
 | OPERATOR OP_LP any_operator OP_RP {
    $$ = new QualOp();
    $$->case_idx_ = CASE1;
    $$->any_operator_ = $3;
} 
 ;

qual_all_op:
    error qual_all_op { $$ = $2; } |
all_op {
    $$ = new QualAllOp();
    $$->case_idx_ = CASE0;
    $$->all_op_ = $1;
} 
 | OPERATOR OP_LP any_operator OP_RP {
    $$ = new QualAllOp();
    $$->case_idx_ = CASE1;
    $$->any_operator_ = $3;
} 
 ;

subquery_op:
    error subquery_op { $$ = $2; } |
all_op {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE0;
    $$->all_op_ = $1;
} 
 | OPERATOR OP_LP any_operator OP_RP {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE1;
    $$->any_operator_ = $3;
} 
 | LIKE {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE2;
} 
 | NOT_LA LIKE {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE3;
} 
 | ILIKE {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE4;
} 
 | NOT_LA ILIKE {
    $$ = new SubqueryOp();
    $$->case_idx_ = CASE5;
} 
 ;

expr_list:
    error expr_list { $$ = $2; } |
a_expr {
    $$ = new ExprList();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 | expr_list OP_COMMA a_expr {
    $$ = new ExprList();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $1;
    $$->a_expr_ = $3;
} 
 ;

func_arg_list:
    error func_arg_list { $$ = $2; } |
func_arg_expr {
    $$ = new FuncArgList();
    $$->case_idx_ = CASE0;
    $$->func_arg_expr_ = $1;
} 
 | func_arg_list OP_COMMA func_arg_expr {
    $$ = new FuncArgList();
    $$->case_idx_ = CASE1;
    $$->func_arg_list_ = $1;
    $$->func_arg_expr_ = $3;
} 
 ;

func_arg_expr:
    error func_arg_expr { $$ = $2; } |
a_expr {
    $$ = new FuncArgExpr();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 | param_name COLON_EQUALS a_expr {
    $$ = new FuncArgExpr();
    $$->case_idx_ = CASE1;
    $$->param_name_ = $1;
    $$->a_expr_ = $3;
} 
 | param_name EQUALS_GREATER a_expr {
    $$ = new FuncArgExpr();
    $$->case_idx_ = CASE2;
    $$->param_name_ = $1;
    $$->a_expr_ = $3;
} 
 ;

func_arg_list_opt:
    error func_arg_list_opt { $$ = $2; } |
func_arg_list {
    $$ = new FuncArgListOpt();
    $$->case_idx_ = CASE0;
    $$->func_arg_list_ = $1;
} 
 |  {
    $$ = new FuncArgListOpt();
    $$->case_idx_ = CASE1;
} 
 ;

type_list:
    error type_list { $$ = $2; } |
typename {
    $$ = new TypeList();
    $$->case_idx_ = CASE0;
    $$->typename_ = $1;
} 
 | type_list OP_COMMA typename {
    $$ = new TypeList();
    $$->case_idx_ = CASE1;
    $$->type_list_ = $1;
    $$->typename_ = $3;
} 
 ;

array_expr:
    error array_expr { $$ = $2; } |
OP_LBRACKET expr_list OP_RBRACKET {
    $$ = new ArrayExpr();
    $$->case_idx_ = CASE0;
    $$->expr_list_ = $2;
} 
 | OP_LBRACKET array_expr_list OP_RBRACKET {
    $$ = new ArrayExpr();
    $$->case_idx_ = CASE1;
    $$->array_expr_list_ = $2;
} 
 | OP_LBRACKET OP_RBRACKET {
    $$ = new ArrayExpr();
    $$->case_idx_ = CASE2;
} 
 ;

array_expr_list:
    error array_expr_list { $$ = $2; } |
array_expr {
    $$ = new ArrayExprList();
    $$->case_idx_ = CASE0;
    $$->array_expr_ = $1;
} 
 | array_expr_list OP_COMMA array_expr {
    $$ = new ArrayExprList();
    $$->case_idx_ = CASE1;
    $$->array_expr_list_ = $1;
    $$->array_expr_ = $3;
} 
 ;

extract_list:
    error extract_list { $$ = $2; } |
extract_arg FROM a_expr {
    $$ = new ExtractList();
    $$->case_idx_ = CASE0;
    $$->extract_arg_ = $1;
    $$->a_expr_ = $3;
} 
 ;

extract_arg:
    error extract_arg { $$ = $2; } |
ident {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | YEAR {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE1;
} 
 | MONTH {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE2;
} 
 | DAY {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE3;
} 
 | HOUR {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE4;
} 
 | MINUTE {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE5;
} 
 | SECOND {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE6;
} 
 | sconst {
    $$ = new ExtractArg();
    $$->case_idx_ = CASE7;
    $$->sconst_ = $1;
} 
 ;

unicode_normal_form:
    error unicode_normal_form { $$ = $2; } |
NFC {
    $$ = new UnicodeNormalForm();
    $$->case_idx_ = CASE0;
} 
 | NFD {
    $$ = new UnicodeNormalForm();
    $$->case_idx_ = CASE1;
} 
 | NFKC {
    $$ = new UnicodeNormalForm();
    $$->case_idx_ = CASE2;
} 
 | NFKD {
    $$ = new UnicodeNormalForm();
    $$->case_idx_ = CASE3;
} 
 ;

overlay_list:
    error overlay_list { $$ = $2; } |
a_expr PLACING a_expr FROM a_expr FOR a_expr {
    $$ = new OverlayList();
    $$->case_idx_ = CASE0;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
    $$->a_expr_4_ = $7;
} 
 | a_expr PLACING a_expr FROM a_expr {
    $$ = new OverlayList();
    $$->case_idx_ = CASE1;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 ;

position_list:
    error position_list { $$ = $2; } |
b_expr IN b_expr {
    $$ = new PositionList();
    $$->case_idx_ = CASE0;
    $$->b_expr_1_ = $1;
    $$->b_expr_2_ = $3;
} 
 ;

substr_list:
    error substr_list { $$ = $2; } |
a_expr FROM a_expr FOR a_expr {
    $$ = new SubstrList();
    $$->case_idx_ = CASE0;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 | a_expr FOR a_expr FROM a_expr {
    $$ = new SubstrList();
    $$->case_idx_ = CASE1;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 | a_expr FROM a_expr {
    $$ = new SubstrList();
    $$->case_idx_ = CASE2;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr FOR a_expr {
    $$ = new SubstrList();
    $$->case_idx_ = CASE3;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
} 
 | a_expr SIMILAR a_expr ESCAPE a_expr {
    $$ = new SubstrList();
    $$->case_idx_ = CASE4;
    $$->a_expr_1_ = $1;
    $$->a_expr_2_ = $3;
    $$->a_expr_3_ = $5;
} 
 ;

trim_list:
    error trim_list { $$ = $2; } |
a_expr FROM expr_list {
    $$ = new TrimList();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
    $$->expr_list_ = $3;
} 
 | FROM expr_list {
    $$ = new TrimList();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $2;
} 
 | expr_list {
    $$ = new TrimList();
    $$->case_idx_ = CASE2;
    $$->expr_list_ = $1;
} 
 ;

in_expr:
    error in_expr { $$ = $2; } |
select_with_parens {
    $$ = new InExpr();
    $$->case_idx_ = CASE0;
    $$->select_with_parens_ = $1;
} 
 | OP_LP expr_list OP_RP {
    $$ = new InExpr();
    $$->case_idx_ = CASE1;
    $$->expr_list_ = $2;
} 
 ;

case_expr:
    error case_expr { $$ = $2; } |
CASE case_arg when_clause_list case_default END {
    $$ = new CaseExpr();
    $$->case_idx_ = CASE0;
    $$->case_arg_ = $2;
    $$->when_clause_list_ = $3;
    $$->case_default_ = $4;
} 
 ;

when_clause_list:
    error when_clause_list { $$ = $2; } |
when_clause {
    $$ = new WhenClauseList();
    $$->case_idx_ = CASE0;
    $$->when_clause_ = $1;
} 
 | when_clause_list when_clause {
    $$ = new WhenClauseList();
    $$->case_idx_ = CASE1;
    $$->when_clause_list_ = $1;
    $$->when_clause_ = $2;
} 
 ;

when_clause:
    error when_clause { $$ = $2; } |
WHEN a_expr THEN a_expr {
    $$ = new WhenClause();
    $$->case_idx_ = CASE0;
    $$->a_expr_1_ = $2;
    $$->a_expr_2_ = $4;
} 
 ;

case_default:
    error case_default { $$ = $2; } |
ELSE a_expr {
    $$ = new CaseDefault();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $2;
} 
 |  {
    $$ = new CaseDefault();
    $$->case_idx_ = CASE1;
} 
 ;

case_arg:
    error case_arg { $$ = $2; } |
a_expr {
    $$ = new CaseArg();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 |  {
    $$ = new CaseArg();
    $$->case_idx_ = CASE1;
} 
 ;

columnref:
    error columnref { $$ = $2; } |
colid {
    $$ = new Columnref();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;

    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | colid indirection {
    $$ = new Columnref();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->indirection_ = $2;
} 
 ;

indirection_el:
    error indirection_el { $$ = $2; } |
OP_DOT attr_name {
    $$ = new IndirectionEl();
    $$->case_idx_ = CASE0;
    $$->attr_name_ = $2;
} 
 | OP_DOT OP_MUL {
    $$ = new IndirectionEl();
    $$->case_idx_ = CASE1;
} 
 | OP_LBRACKET a_expr OP_RBRACKET {
    $$ = new IndirectionEl();
    $$->case_idx_ = CASE2;
    $$->a_expr_ = $2;
} 
 | OP_LBRACKET opt_slice_bound OP_COLON opt_slice_bound OP_RBRACKET {
    $$ = new IndirectionEl();
    $$->case_idx_ = CASE3;
    $$->opt_slice_bound_1_ = $2;
    $$->opt_slice_bound_2_ = $4;
} 
 ;

opt_slice_bound:
    error opt_slice_bound { $$ = $2; } |
a_expr {
    $$ = new OptSliceBound();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
} 
 |  {
    $$ = new OptSliceBound();
    $$->case_idx_ = CASE1;
} 
 ;

indirection:
    error indirection { $$ = $2; } |
indirection_el {
    $$ = new Indirection();
    $$->case_idx_ = CASE0;
    $$->indirection_el_ = $1;
} 
 | indirection indirection_el {
    $$ = new Indirection();
    $$->case_idx_ = CASE1;
    $$->indirection_ = $1;
    $$->indirection_el_ = $2;
} 
 ;

opt_indirection:
    error opt_indirection { $$ = $2; } |
 {
    $$ = new OptIndirection();
    $$->case_idx_ = CASE0;
} 
 | opt_indirection indirection_el {
    $$ = new OptIndirection();
    $$->case_idx_ = CASE1;
    $$->opt_indirection_ = $1;
    $$->indirection_el_ = $2;
} 
 ;

opt_asymmetric:
    error opt_asymmetric { $$ = $2; } |
ASYMMETRIC {
    $$ = new OptAsymmetric();
    $$->case_idx_ = CASE0;
} 
 |  {
    $$ = new OptAsymmetric();
    $$->case_idx_ = CASE1;
} 
 ;

opt_target_list:
    error opt_target_list { $$ = $2; } |
target_list {
    $$ = new OptTargetList();
    $$->case_idx_ = CASE0;
    $$->target_list_ = $1;
} 
 |  {
    $$ = new OptTargetList();
    $$->case_idx_ = CASE1;
} 
 ;

target_list:
    error target_list { $$ = $2; } |
target_el {
    $$ = new TargetList();
    $$->case_idx_ = CASE0;
    $$->target_el_ = $1;
} 
 | target_list OP_COMMA target_el {
    $$ = new TargetList();
    $$->case_idx_ = CASE1;
    $$->target_list_ = $1;
    $$->target_el_ = $3;
} 
 ;

target_el:
    error target_el { $$ = $2; } |
a_expr AS collabel {
    $$ = new TargetEl();
    $$->case_idx_ = CASE0;
    $$->a_expr_ = $1;
    $$->collabel_ = $3;
} 
 | a_expr barecollabel {
    $$ = new TargetEl();
    $$->case_idx_ = CASE1;
    $$->a_expr_ = $1;
    $$->barecollabel_ = $2;
} 
 | a_expr {
    $$ = new TargetEl();
    $$->case_idx_ = CASE2;
    $$->a_expr_ = $1;
} 
 | OP_MUL {
    $$ = new TargetEl();
    $$->case_idx_ = CASE3;
} 
 ;

qualified_name_list:
    error qualified_name_list { $$ = $2; } |
qualified_name {
    $$ = new QualifiedNameList();
    $$->case_idx_ = CASE0;
    $$->qualified_name_ = $1;
} 
 | qualified_name_list OP_COMMA qualified_name {
    $$ = new QualifiedNameList();
    $$->case_idx_ = CASE1;
    $$->qualified_name_list_ = $1;
    $$->qualified_name_ = $3;
} 
 ;

qualified_name:
    error qualified_name { $$ = $2; } |
colid {
    $$ = new QualifiedName();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;

    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }

} 
 | colid indirection {
    $$ = new QualifiedName();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->indirection_ = $2;
    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataTableName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

name_list:
    error name_list { $$ = $2; } |
name {
    $$ = new NameList();
    $$->case_idx_ = CASE0;
    $$->name_ = $1;
} 
 | name_list OP_COMMA name {
    $$ = new NameList();
    $$->case_idx_ = CASE1;
    $$->name_list_ = $1;
    $$->name_ = $3;
} 
 ;

name:
    error name { $$ = $2; } |
colid {
    $$ = new Name();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataColumnName;
                tmp2->scope_ = 2;
                tmp2->data_flag_ = (DATAFLAG)8;
            }
        }
    }


} 
 ;

attr_name:
    error attr_name { $$ = $2; } |
collabel {
    $$ = new AttrName();
    $$->case_idx_ = CASE0;
    $$->collabel_ = $1;
} 
 ;

file_name:
    error file_name { $$ = $2; } |
sconst {
    $$ = new FileName();
    $$->case_idx_ = CASE0;
    $$->sconst_ = $1;
} 
 ;

func_name:
    error func_name { $$ = $2; } |
type_function_name {
    $$ = new FuncName();
    $$->case_idx_ = CASE0;
    $$->type_function_name_ = $1;
} 
 | colid indirection {
    $$ = new FuncName();
    $$->case_idx_ = CASE1;
    $$->colid_ = $1;
    $$->indirection_ = $2;
    if($$){
        auto tmp1= $$->colid_;
        if(tmp1){
            auto tmp2= tmp1->ident_;
            if(tmp2){
                tmp2->data_type__ = kDataFunctionName;
                tmp2->scope_ = 1;
                tmp2->data_flag_ = (DATAFLAG)1;
            }
        }
    }


} 
 ;

aexprconst:
    error aexprconst { $$ = $2; } |
iconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $1;
} 
 | fconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE1;
    $$->fconst_ = $1;
} 
 | sconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE2;
    $$->sconst_ = $1;
} 
 | BCONST {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE3;
} 
 | XCONST {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE4;
} 
 | func_name sconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE5;
    $$->func_name_ = $1;
    $$->sconst_ = $2;
} 
 | func_name OP_LP func_arg_list opt_sort_clause OP_RP sconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE6;
    $$->func_name_ = $1;
    $$->func_arg_list_ = $3;
    $$->opt_sort_clause_ = $4;
    $$->sconst_ = $6;
} 
 | consttypename sconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE7;
    $$->consttypename_ = $1;
    $$->sconst_ = $2;
} 
 | constinterval sconst opt_interval {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE8;
    $$->constinterval_ = $1;
    $$->sconst_ = $2;
    $$->opt_interval_ = $3;
} 
 | constinterval OP_LP iconst OP_RP sconst {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE9;
    $$->constinterval_ = $1;
    $$->iconst_ = $3;
    $$->sconst_ = $5;
} 
 | TRUE {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE10;
} 
 | FALSE {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE11;
} 
 | NULL {
    $$ = new Aexprconst();
    $$->case_idx_ = CASE12;
} 
 ;

param:
    error param { $$ = $2; } |
PARAM{
 $$ = new Param();
 $$->int_val_ = $1;
} 
 ;

ident:
    error ident { $$ = $2; } |
IDENT{
 $$ = new Ident();
 $$->string_val_ = $1;
 free($1);
} 
 ;

fconst:
    error fconst { $$ = $2; } |
FCONST{
 $$ = new Fconst();
 $$->float_val_ = $1;
} 
 ;

iconst:
    error iconst { $$ = $2; } |
ICONST{
 $$ = new Iconst();
 $$->int_val_ = $1;
} 
 ;

sconst:
    error sconst { $$ = $2; } |
SCONST{
 $$ = new Sconst();
 $$->string_val_ = $1;
 free($1);
} 
 ;

signediconst:
    error signediconst { $$ = $2; } |
iconst {
    $$ = new Signediconst();
    $$->case_idx_ = CASE0;
    $$->iconst_ = $1;
} 
 | OP_ADD iconst {
    $$ = new Signediconst();
    $$->case_idx_ = CASE1;
    $$->iconst_ = $2;
} 
 | OP_SUB iconst {
    $$ = new Signediconst();
    $$->case_idx_ = CASE2;
    $$->iconst_ = $2;
} 
 ;

roleid:
    error roleid { $$ = $2; } |
rolespec {
    $$ = new Roleid();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $1;
} 
 ;

rolespec:
    error rolespec { $$ = $2; } |
nonreservedword {
    $$ = new Rolespec();
    $$->case_idx_ = CASE0;
    $$->nonreservedword_ = $1;
} 
 | CURRENT_ROLE {
    $$ = new Rolespec();
    $$->case_idx_ = CASE1;
} 
 | CURRENT_USER {
    $$ = new Rolespec();
    $$->case_idx_ = CASE2;
} 
 | SESSION_USER {
    $$ = new Rolespec();
    $$->case_idx_ = CASE3;
} 
 ;

role_list:
    error role_list { $$ = $2; } |
rolespec {
    $$ = new RoleList();
    $$->case_idx_ = CASE0;
    $$->rolespec_ = $1;
} 
 | role_list OP_COMMA rolespec {
    $$ = new RoleList();
    $$->case_idx_ = CASE1;
    $$->role_list_ = $1;
    $$->rolespec_ = $3;
} 
 ;

plpgsql_expr:
    error plpgsql_expr { $$ = $2; } |
opt_distinct_clause opt_target_list from_clause where_clause group_clause having_clause window_clause opt_sort_clause opt_select_limit opt_for_locking_clause {
    $$ = new PlpgsqlExpr();
    $$->case_idx_ = CASE0;
    $$->opt_distinct_clause_ = $1;
    $$->opt_target_list_ = $2;
    $$->from_clause_ = $3;
    $$->where_clause_ = $4;
    $$->group_clause_ = $5;
    $$->having_clause_ = $6;
    $$->window_clause_ = $7;
    $$->opt_sort_clause_ = $8;
    $$->opt_select_limit_ = $9;
    $$->opt_for_locking_clause_ = $10;
} 
 ;

plassignstmt:
    error plassignstmt { $$ = $2; } |
plassign_target opt_indirection plassign_equals plpgsql_expr {
    $$ = new Plassignstmt();
    $$->case_idx_ = CASE0;
    $$->plassign_target_ = $1;
    $$->opt_indirection_ = $2;
    $$->plassign_equals_ = $3;
    $$->plpgsql_expr_ = $4;
} 
 ;

plassign_target:
    error plassign_target { $$ = $2; } |
colid {
    $$ = new PlassignTarget();
    $$->case_idx_ = CASE0;
    $$->colid_ = $1;
} 
 | param {
    $$ = new PlassignTarget();
    $$->case_idx_ = CASE1;
    $$->param_ = $1;
} 
 ;

plassign_equals:
    error plassign_equals { $$ = $2; } |
COLON_EQUALS {
    $$ = new PlassignEquals();
    $$->case_idx_ = CASE0;
} 
 | OP_EQUAL {
    $$ = new PlassignEquals();
    $$->case_idx_ = CASE1;
} 
 ;

colid:
    error colid { $$ = $2; } |
ident {
    $$ = new Colid();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;

    if($$){
        auto tmp1= $$->ident_;
        if(tmp1){
            tmp1->data_type__ = kDataColumnName;
            tmp1->scope_ = 2;
            tmp1->data_flag_ = (DATAFLAG)8;
        }
    }

} 
 | unreserved_keyword {
    $$ = new Colid();
    $$->case_idx_ = CASE1;
    $$->unreserved_keyword_ = $1;
} 
 | col_name_keyword {
    $$ = new Colid();
    $$->case_idx_ = CASE2;
    $$->col_name_keyword_ = $1;
} 
 ;

type_function_name:
    error type_function_name { $$ = $2; } |
ident {
    $$ = new TypeFunctionName();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | unreserved_keyword {
    $$ = new TypeFunctionName();
    $$->case_idx_ = CASE1;
    $$->unreserved_keyword_ = $1;
} 
 | type_func_name_keyword {
    $$ = new TypeFunctionName();
    $$->case_idx_ = CASE2;
    $$->type_func_name_keyword_ = $1;
} 
 ;

nonreservedword:
    error nonreservedword { $$ = $2; } |
ident {
    $$ = new Nonreservedword();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | unreserved_keyword {
    $$ = new Nonreservedword();
    $$->case_idx_ = CASE1;
    $$->unreserved_keyword_ = $1;
} 
 | col_name_keyword {
    $$ = new Nonreservedword();
    $$->case_idx_ = CASE2;
    $$->col_name_keyword_ = $1;
} 
 | type_func_name_keyword {
    $$ = new Nonreservedword();
    $$->case_idx_ = CASE3;
    $$->type_func_name_keyword_ = $1;
} 
 ;

collabel:
    error collabel { $$ = $2; } |
ident {
    $$ = new Collabel();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | unreserved_keyword {
    $$ = new Collabel();
    $$->case_idx_ = CASE1;
    $$->unreserved_keyword_ = $1;
} 
 | col_name_keyword {
    $$ = new Collabel();
    $$->case_idx_ = CASE2;
    $$->col_name_keyword_ = $1;
} 
 | type_func_name_keyword {
    $$ = new Collabel();
    $$->case_idx_ = CASE3;
    $$->type_func_name_keyword_ = $1;
} 
 | reserved_keyword {
    $$ = new Collabel();
    $$->case_idx_ = CASE4;
    $$->reserved_keyword_ = $1;
} 
 ;

barecollabel:
    error barecollabel { $$ = $2; } |
ident {
    $$ = new Barecollabel();
    $$->case_idx_ = CASE0;
    $$->ident_ = $1;
} 
 | bare_label_keyword {
    $$ = new Barecollabel();
    $$->case_idx_ = CASE1;
    $$->bare_label_keyword_ = $1;
} 
 ;

unreserved_keyword:
    error unreserved_keyword { $$ = $2; } |
ABORT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE0;
} 
 | ABSOLUTE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE1;
} 
 | ACCESS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE2;
} 
 | ACTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE3;
} 
 | ADD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE4;
} 
 | ADMIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE5;
} 
 | AFTER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE6;
} 
 | AGGREGATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE7;
} 
 | ALSO {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE8;
} 
 | ALTER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE9;
} 
 | ALWAYS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE10;
} 
 | ASENSITIVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE11;
} 
 | ASSERTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE12;
} 
 | ASSIGNMENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE13;
} 
 | AT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE14;
} 
 | ATOMIC {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE15;
} 
 | ATTACH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE16;
} 
 | ATTRIBUTE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE17;
} 
 | BACKWARD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE18;
} 
 | BEFORE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE19;
} 
 | BEGIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE20;
} 
 | BREADTH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE21;
} 
 | BY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE22;
} 
 | CACHE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE23;
} 
 | CALL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE24;
} 
 | CALLED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE25;
} 
 | CASCADE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE26;
} 
 | CASCADED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE27;
} 
 | CATALOG {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE28;
} 
 | CHAIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE29;
} 
 | CHARACTERISTICS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE30;
} 
 | CHECKPOINT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE31;
} 
 | CLASS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE32;
} 
 | CLOSE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE33;
} 
 | CLUSTER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE34;
} 
 | COLUMNS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE35;
} 
 | COMMENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE36;
} 
 | COMMENTS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE37;
} 
 | COMMIT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE38;
} 
 | COMMITTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE39;
} 
 | COMPRESSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE40;
} 
 | CONFIGURATION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE41;
} 
 | CONFLICT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE42;
} 
 | CONNECTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE43;
} 
 | CONSTRAINTS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE44;
} 
 | CONTENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE45;
} 
 | CONTINUE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE46;
} 
 | CONVERSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE47;
} 
 | COPY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE48;
} 
 | COST {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE49;
} 
 | CSV {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE50;
} 
 | CUBE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE51;
} 
 | CURRENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE52;
} 
 | CURSOR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE53;
} 
 | CYCLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE54;
} 
 | DATA {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE55;
} 
 | DATABASE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE56;
} 
 | DAY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE57;
} 
 | DEALLOCATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE58;
} 
 | DECLARE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE59;
} 
 | DEFAULTS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE60;
} 
 | DEFERRED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE61;
} 
 | DEFINER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE62;
} 
 | DELETE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE63;
} 
 | DELIMITER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE64;
} 
 | DELIMITERS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE65;
} 
 | DEPENDS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE66;
} 
 | DEPTH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE67;
} 
 | DETACH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE68;
} 
 | DICTIONARY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE69;
} 
 | DISABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE70;
} 
 | DISCARD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE71;
} 
 | DOCUMENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE72;
} 
 | DOMAIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE73;
} 
 | DOUBLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE74;
} 
 | DROP {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE75;
} 
 | EACH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE76;
} 
 | ENABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE77;
} 
 | ENCODING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE78;
} 
 | ENCRYPTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE79;
} 
 | ENUM {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE80;
} 
 | ESCAPE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE81;
} 
 | EVENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE82;
} 
 | EXCLUDE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE83;
} 
 | EXCLUDING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE84;
} 
 | EXCLUSIVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE85;
} 
 | EXECUTE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE86;
} 
 | EXPLAIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE87;
} 
 | EXPRESSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE88;
} 
 | EXTENSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE89;
} 
 | EXTERNAL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE90;
} 
 | FAMILY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE91;
} 
 | FILTER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE92;
} 
 | FINALIZE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE93;
} 
 | FIRST {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE94;
} 
 | FOLLOWING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE95;
} 
 | FORCE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE96;
} 
 | FORWARD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE97;
} 
 | FUNCTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE98;
} 
 | FUNCTIONS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE99;
} 
 | GENERATED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE100;
} 
 | GLOBAL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE101;
} 
 | GRANTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE102;
} 
 | GROUPS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE103;
} 
 | HANDLER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE104;
} 
 | HEADER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE105;
} 
 | HOLD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE106;
} 
 | HOUR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE107;
} 
 | IDENTITY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE108;
} 
 | IF {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE109;
} 
 | IMMEDIATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE110;
} 
 | IMMUTABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE111;
} 
 | IMPLICIT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE112;
} 
 | IMPORT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE113;
} 
 | INCLUDE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE114;
} 
 | INCLUDING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE115;
} 
 | INCREMENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE116;
} 
 | INDEX {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE117;
} 
 | INDEXES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE118;
} 
 | INHERIT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE119;
} 
 | INHERITS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE120;
} 
 | INLINE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE121;
} 
 | INPUT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE122;
} 
 | INSENSITIVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE123;
} 
 | INSERT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE124;
} 
 | INSTEAD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE125;
} 
 | INVOKER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE126;
} 
 | ISOLATION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE127;
} 
 | KEY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE128;
} 
 | LABEL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE129;
} 
 | LANGUAGE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE130;
} 
 | LARGE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE131;
} 
 | LAST {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE132;
} 
 | LEAKPROOF {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE133;
} 
 | LEVEL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE134;
} 
 | LISTEN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE135;
} 
 | LOAD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE136;
} 
 | LOCAL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE137;
} 
 | LOCATION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE138;
} 
 | LOCK {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE139;
} 
 | LOCKED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE140;
} 
 | LOGGED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE141;
} 
 | MAPPING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE142;
} 
 | MATCH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE143;
} 
 | MATERIALIZED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE144;
} 
 | MAXVALUE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE145;
} 
 | METHOD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE146;
} 
 | MINUTE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE147;
} 
 | MINVALUE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE148;
} 
 | MODE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE149;
} 
 | MONTH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE150;
} 
 | MOVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE151;
} 
 | NAME {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE152;
} 
 | NAMES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE153;
} 
 | NEW {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE154;
} 
 | NEXT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE155;
} 
 | NFC {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE156;
} 
 | NFD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE157;
} 
 | NFKC {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE158;
} 
 | NFKD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE159;
} 
 | NO {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE160;
} 
 | NORMALIZED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE161;
} 
 | NOTHING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE162;
} 
 | NOTIFY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE163;
} 
 | NOWAIT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE164;
} 
 | NULLS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE165;
} 
 | OBJECT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE166;
} 
 | OF {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE167;
} 
 | OFF {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE168;
} 
 | OIDS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE169;
} 
 | OLD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE170;
} 
 | OPERATOR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE171;
} 
 | OPTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE172;
} 
 | OPTIONS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE173;
} 
 | ORDINALITY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE174;
} 
 | OTHERS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE175;
} 
 | OVER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE176;
} 
 | OVERRIDING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE177;
} 
 | OWNED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE178;
} 
 | OWNER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE179;
} 
 | PARALLEL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE180;
} 
 | PARSER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE181;
} 
 | PARTIAL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE182;
} 
 | PARTITION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE183;
} 
 | PASSING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE184;
} 
 | PASSWORD {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE185;
} 
 | PLANS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE186;
} 
 | POLICY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE187;
} 
 | PRECEDING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE188;
} 
 | PREPARE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE189;
} 
 | PREPARED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE190;
} 
 | PRESERVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE191;
} 
 | PRIOR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE192;
} 
 | PRIVILEGES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE193;
} 
 | PROCEDURAL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE194;
} 
 | PROCEDURE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE195;
} 
 | PROCEDURES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE196;
} 
 | PROGRAM {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE197;
} 
 | PUBLICATION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE198;
} 
 | QUOTE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE199;
} 
 | RANGE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE200;
} 
 | READ {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE201;
} 
 | REASSIGN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE202;
} 
 | RECHECK {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE203;
} 
 | RECURSIVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE204;
} 
 | REF {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE205;
} 
 | REFERENCING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE206;
} 
 | REFRESH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE207;
} 
 | REINDEX {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE208;
} 
 | RELATIVE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE209;
} 
 | RELEASE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE210;
} 
 | RENAME {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE211;
} 
 | REPEATABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE212;
} 
 | REPLACE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE213;
} 
 | REPLICA {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE214;
} 
 | RESET {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE215;
} 
 | RESTART {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE216;
} 
 | RESTRICT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE217;
} 
 | RETURN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE218;
} 
 | RETURNS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE219;
} 
 | REVOKE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE220;
} 
 | ROLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE221;
} 
 | ROLLBACK {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE222;
} 
 | ROLLUP {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE223;
} 
 | ROUTINE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE224;
} 
 | ROUTINES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE225;
} 
 | ROWS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE226;
} 
 | RULE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE227;
} 
 | SAVEPOINT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE228;
} 
 | SCHEMA {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE229;
} 
 | SCHEMAS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE230;
} 
 | SCROLL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE231;
} 
 | SEARCH {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE232;
} 
 | SECOND {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE233;
} 
 | SECURITY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE234;
} 
 | SEQUENCE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE235;
} 
 | SEQUENCES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE236;
} 
 | SERIALIZABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE237;
} 
 | SERVER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE238;
} 
 | SESSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE239;
} 
 | SET {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE240;
} 
 | SETS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE241;
} 
 | SHARE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE242;
} 
 | SHOW {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE243;
} 
 | SIMPLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE244;
} 
 | SKIP {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE245;
} 
 | SNAPSHOT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE246;
} 
 | SQL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE247;
} 
 | STABLE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE248;
} 
 | STANDALONE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE249;
} 
 | START {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE250;
} 
 | STATEMENT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE251;
} 
 | STATISTICS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE252;
} 
 | STDIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE253;
} 
 | STDOUT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE254;
} 
 | STORAGE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE255;
} 
 | STORED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE256;
} 
 | STRICT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE257;
} 
 | STRIP {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE258;
} 
 | SUBSCRIPTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE259;
} 
 | SUPPORT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE260;
} 
 | SYSID {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE261;
} 
 | SYSTEM {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE262;
} 
 | TABLES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE263;
} 
 | TABLESPACE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE264;
} 
 | TEMP {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE265;
} 
 | TEMPLATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE266;
} 
 | TEMPORARY {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE267;
} 
 | TEXT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE268;
} 
 | TIES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE269;
} 
 | TRANSACTION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE270;
} 
 | TRANSFORM {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE271;
} 
 | TRIGGER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE272;
} 
 | TRUNCATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE273;
} 
 | TRUSTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE274;
} 
 | TYPE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE275;
} 
 | TYPES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE276;
} 
 | UESCAPE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE277;
} 
 | UNBOUNDED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE278;
} 
 | UNCOMMITTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE279;
} 
 | UNENCRYPTED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE280;
} 
 | UNKNOWN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE281;
} 
 | UNLISTEN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE282;
} 
 | UNLOGGED {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE283;
} 
 | UNTIL {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE284;
} 
 | UPDATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE285;
} 
 | VACUUM {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE286;
} 
 | VALID {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE287;
} 
 | VALIDATE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE288;
} 
 | VALIDATOR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE289;
} 
 | VALUE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE290;
} 
 | VARYING {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE291;
} 
 | VERSION {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE292;
} 
 | VIEW {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE293;
} 
 | VIEWS {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE294;
} 
 | VOLATILE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE295;
} 
 | WHITESPACE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE296;
} 
 | WITHIN {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE297;
} 
 | WITHOUT {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE298;
} 
 | WORK {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE299;
} 
 | WRAPPER {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE300;
} 
 | WRITE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE301;
} 
 | XML {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE302;
} 
 | YEAR {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE303;
} 
 | YES {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE304;
} 
 | ZONE {
    $$ = new UnreservedKeyword();
    $$->case_idx_ = CASE305;
} 
 ;

col_name_keyword:
    error col_name_keyword { $$ = $2; } |
BETWEEN {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE0;
} 
 | BIGINT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE1;
} 
 | BIT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE2;
} 
 | BOOLEAN {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE3;
} 
 | CHAR {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE4;
} 
 | CHARACTER {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE5;
} 
 | COALESCE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE6;
} 
 | DEC {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE7;
} 
 | DECIMAL {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE8;
} 
 | EXISTS {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE9;
} 
 | EXTRACT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE10;
} 
 | FLOAT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE11;
} 
 | GREATEST {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE12;
} 
 | GROUPING {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE13;
} 
 | INOUT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE14;
} 
 | INT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE15;
} 
 | INTEGER {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE16;
} 
 | INTERVAL {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE17;
} 
 | LEAST {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE18;
} 
 | NATIONAL {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE19;
} 
 | NCHAR {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE20;
} 
 | NONE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE21;
} 
 | NORMALIZE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE22;
} 
 | NULLIF {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE23;
} 
 | NUMERIC {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE24;
} 
 | OUT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE25;
} 
 | OVERLAY {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE26;
} 
 | POSITION {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE27;
} 
 | PRECISION {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE28;
} 
 | REAL {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE29;
} 
 | ROW {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE30;
} 
 | SETOF {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE31;
} 
 | SMALLINT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE32;
} 
 | SUBSTRING {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE33;
} 
 | TIME {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE34;
} 
 | TIMESTAMP {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE35;
} 
 | TREAT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE36;
} 
 | TRIM {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE37;
} 
 | VALUES {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE38;
} 
 | VARCHAR {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE39;
} 
 | XMLATTRIBUTES {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE40;
} 
 | XMLCONCAT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE41;
} 
 | XMLELEMENT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE42;
} 
 | XMLEXISTS {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE43;
} 
 | XMLFOREST {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE44;
} 
 | XMLNAMESPACES {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE45;
} 
 | XMLPARSE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE46;
} 
 | XMLPI {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE47;
} 
 | XMLROOT {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE48;
} 
 | XMLSERIALIZE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE49;
} 
 | XMLTABLE {
    $$ = new ColNameKeyword();
    $$->case_idx_ = CASE50;
} 
 ;

type_func_name_keyword:
    error type_func_name_keyword { $$ = $2; } |
AUTHORIZATION {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE0;
} 
 | BINARY {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE1;
} 
 | COLLATION {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE2;
} 
 | CONCURRENTLY {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE3;
} 
 | CROSS {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE4;
} 
 | CURRENT_SCHEMA {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE5;
} 
 | FREEZE {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE6;
} 
 | FULL {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE7;
} 
 | ILIKE {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE8;
} 
 | INNER {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE9;
} 
 | IS {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE10;
} 
 | ISNULL {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE11;
} 
 | JOIN {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE12;
} 
 | LEFT {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE13;
} 
 | LIKE {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE14;
} 
 | NATURAL {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE15;
} 
 | NOTNULL {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE16;
} 
 | OUTER {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE17;
} 
 | OVERLAPS {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE18;
} 
 | RIGHT {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE19;
} 
 | SIMILAR {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE20;
} 
 | TABLESAMPLE {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE21;
} 
 | VERBOSE {
    $$ = new TypeFuncNameKeyword();
    $$->case_idx_ = CASE22;
} 
 ;

reserved_keyword:
    error reserved_keyword { $$ = $2; } |
ALL {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE0;
} 
 | ANALYSE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE1;
} 
 | ANALYZE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE2;
} 
 | AND {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE3;
} 
 | ANY {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE4;
} 
 | ARRAY {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE5;
} 
 | AS {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE6;
} 
 | ASC {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE7;
} 
 | ASYMMETRIC {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE8;
} 
 | BOTH {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE9;
} 
 | CASE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE10;
} 
 | CAST {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE11;
} 
 | CHECK {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE12;
} 
 | COLLATE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE13;
} 
 | COLUMN {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE14;
} 
 | CONSTRAINT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE15;
} 
 | CREATE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE16;
} 
 | CURRENT_CATALOG {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE17;
} 
 | CURRENT_DATE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE18;
} 
 | CURRENT_ROLE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE19;
} 
 | CURRENT_TIME {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE20;
} 
 | CURRENT_TIMESTAMP {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE21;
} 
 | CURRENT_USER {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE22;
} 
 | DEFAULT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE23;
} 
 | DEFERRABLE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE24;
} 
 | DESC {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE25;
} 
 | DISTINCT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE26;
} 
 | DO {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE27;
} 
 | ELSE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE28;
} 
 | END {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE29;
} 
 | EXCEPT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE30;
} 
 | FALSE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE31;
} 
 | FETCH {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE32;
} 
 | FOR {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE33;
} 
 | FOREIGN {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE34;
} 
 | FROM {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE35;
} 
 | GRANT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE36;
} 
 | GROUP {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE37;
} 
 | HAVING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE38;
} 
 | IN {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE39;
} 
 | INITIALLY {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE40;
} 
 | INTERSECT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE41;
} 
 | INTO {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE42;
} 
 | LATERAL {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE43;
} 
 | LEADING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE44;
} 
 | LIMIT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE45;
} 
 | LOCALTIME {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE46;
} 
 | LOCALTIMESTAMP {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE47;
} 
 | NOT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE48;
} 
 | NULL {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE49;
} 
 | OFFSET {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE50;
} 
 | ON {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE51;
} 
 | ONLY {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE52;
} 
 | OR {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE53;
} 
 | ORDER {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE54;
} 
 | PLACING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE55;
} 
 | PRIMARY {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE56;
} 
 | REFERENCES {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE57;
} 
 | RETURNING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE58;
} 
 | SELECT {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE59;
} 
 | SESSION_USER {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE60;
} 
 | SOME {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE61;
} 
 | SYMMETRIC {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE62;
} 
 | TABLE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE63;
} 
 | THEN {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE64;
} 
 | TO {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE65;
} 
 | TRAILING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE66;
} 
 | TRUE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE67;
} 
 | UNION {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE68;
} 
 | UNIQUE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE69;
} 
 | USER {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE70;
} 
 | USING {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE71;
} 
 | VARIADIC {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE72;
} 
 | WHEN {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE73;
} 
 | WHERE {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE74;
} 
 | WINDOW {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE75;
} 
 | WITH {
    $$ = new ReservedKeyword();
    $$->case_idx_ = CASE76;
} 
 ;

bare_label_keyword:
    error bare_label_keyword { $$ = $2; } |
ABORT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE0;
} 
 | ABSOLUTE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE1;
} 
 | ACCESS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE2;
} 
 | ACTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE3;
} 
 | ADD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE4;
} 
 | ADMIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE5;
} 
 | AFTER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE6;
} 
 | AGGREGATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE7;
} 
 | ALL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE8;
} 
 | ALSO {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE9;
} 
 | ALTER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE10;
} 
 | ALWAYS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE11;
} 
 | ANALYSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE12;
} 
 | ANALYZE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE13;
} 
 | AND {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE14;
} 
 | ANY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE15;
} 
 | ASC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE16;
} 
 | ASENSITIVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE17;
} 
 | ASSERTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE18;
} 
 | ASSIGNMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE19;
} 
 | ASYMMETRIC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE20;
} 
 | AT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE21;
} 
 | ATOMIC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE22;
} 
 | ATTACH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE23;
} 
 | ATTRIBUTE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE24;
} 
 | AUTHORIZATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE25;
} 
 | BACKWARD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE26;
} 
 | BEFORE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE27;
} 
 | BEGIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE28;
} 
 | BETWEEN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE29;
} 
 | BIGINT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE30;
} 
 | BINARY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE31;
} 
 | BIT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE32;
} 
 | BOOLEAN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE33;
} 
 | BOTH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE34;
} 
 | BREADTH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE35;
} 
 | BY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE36;
} 
 | CACHE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE37;
} 
 | CALL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE38;
} 
 | CALLED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE39;
} 
 | CASCADE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE40;
} 
 | CASCADED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE41;
} 
 | CASE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE42;
} 
 | CAST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE43;
} 
 | CATALOG {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE44;
} 
 | CHAIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE45;
} 
 | CHARACTERISTICS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE46;
} 
 | CHECK {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE47;
} 
 | CHECKPOINT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE48;
} 
 | CLASS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE49;
} 
 | CLOSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE50;
} 
 | CLUSTER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE51;
} 
 | COALESCE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE52;
} 
 | COLLATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE53;
} 
 | COLLATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE54;
} 
 | COLUMN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE55;
} 
 | COLUMNS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE56;
} 
 | COMMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE57;
} 
 | COMMENTS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE58;
} 
 | COMMIT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE59;
} 
 | COMMITTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE60;
} 
 | COMPRESSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE61;
} 
 | CONCURRENTLY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE62;
} 
 | CONFIGURATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE63;
} 
 | CONFLICT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE64;
} 
 | CONNECTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE65;
} 
 | CONSTRAINT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE66;
} 
 | CONSTRAINTS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE67;
} 
 | CONTENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE68;
} 
 | CONTINUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE69;
} 
 | CONVERSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE70;
} 
 | COPY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE71;
} 
 | COST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE72;
} 
 | CROSS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE73;
} 
 | CSV {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE74;
} 
 | CUBE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE75;
} 
 | CURRENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE76;
} 
 | CURRENT_CATALOG {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE77;
} 
 | CURRENT_DATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE78;
} 
 | CURRENT_ROLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE79;
} 
 | CURRENT_SCHEMA {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE80;
} 
 | CURRENT_TIME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE81;
} 
 | CURRENT_TIMESTAMP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE82;
} 
 | CURRENT_USER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE83;
} 
 | CURSOR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE84;
} 
 | CYCLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE85;
} 
 | DATA {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE86;
} 
 | DATABASE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE87;
} 
 | DEALLOCATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE88;
} 
 | DEC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE89;
} 
 | DECIMAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE90;
} 
 | DECLARE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE91;
} 
 | DEFAULT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE92;
} 
 | DEFAULTS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE93;
} 
 | DEFERRABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE94;
} 
 | DEFERRED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE95;
} 
 | DEFINER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE96;
} 
 | DELETE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE97;
} 
 | DELIMITER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE98;
} 
 | DELIMITERS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE99;
} 
 | DEPENDS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE100;
} 
 | DEPTH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE101;
} 
 | DESC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE102;
} 
 | DETACH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE103;
} 
 | DICTIONARY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE104;
} 
 | DISABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE105;
} 
 | DISCARD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE106;
} 
 | DISTINCT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE107;
} 
 | DO {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE108;
} 
 | DOCUMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE109;
} 
 | DOMAIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE110;
} 
 | DOUBLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE111;
} 
 | DROP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE112;
} 
 | EACH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE113;
} 
 | ELSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE114;
} 
 | ENABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE115;
} 
 | ENCODING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE116;
} 
 | ENCRYPTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE117;
} 
 | END {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE118;
} 
 | ENUM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE119;
} 
 | ESCAPE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE120;
} 
 | EVENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE121;
} 
 | EXCLUDE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE122;
} 
 | EXCLUDING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE123;
} 
 | EXCLUSIVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE124;
} 
 | EXECUTE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE125;
} 
 | EXISTS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE126;
} 
 | EXPLAIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE127;
} 
 | EXPRESSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE128;
} 
 | EXTENSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE129;
} 
 | EXTERNAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE130;
} 
 | EXTRACT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE131;
} 
 | FALSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE132;
} 
 | FAMILY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE133;
} 
 | FINALIZE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE134;
} 
 | FIRST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE135;
} 
 | FLOAT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE136;
} 
 | FOLLOWING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE137;
} 
 | FORCE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE138;
} 
 | FOREIGN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE139;
} 
 | FORWARD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE140;
} 
 | FREEZE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE141;
} 
 | FULL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE142;
} 
 | FUNCTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE143;
} 
 | FUNCTIONS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE144;
} 
 | GENERATED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE145;
} 
 | GLOBAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE146;
} 
 | GRANTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE147;
} 
 | GREATEST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE148;
} 
 | GROUPING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE149;
} 
 | GROUPS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE150;
} 
 | HANDLER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE151;
} 
 | HEADER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE152;
} 
 | HOLD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE153;
} 
 | IDENTITY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE154;
} 
 | IF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE155;
} 
 | ILIKE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE156;
} 
 | IMMEDIATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE157;
} 
 | IMMUTABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE158;
} 
 | IMPLICIT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE159;
} 
 | IMPORT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE160;
} 
 | IN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE161;
} 
 | INCLUDE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE162;
} 
 | INCLUDING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE163;
} 
 | INCREMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE164;
} 
 | INDEX {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE165;
} 
 | INDEXES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE166;
} 
 | INHERIT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE167;
} 
 | INHERITS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE168;
} 
 | INITIALLY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE169;
} 
 | INLINE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE170;
} 
 | INNER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE171;
} 
 | INOUT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE172;
} 
 | INPUT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE173;
} 
 | INSENSITIVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE174;
} 
 | INSERT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE175;
} 
 | INSTEAD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE176;
} 
 | INT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE177;
} 
 | INTEGER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE178;
} 
 | INTERVAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE179;
} 
 | INVOKER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE180;
} 
 | IS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE181;
} 
 | ISOLATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE182;
} 
 | JOIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE183;
} 
 | KEY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE184;
} 
 | LABEL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE185;
} 
 | LANGUAGE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE186;
} 
 | LARGE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE187;
} 
 | LAST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE188;
} 
 | LATERAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE189;
} 
 | LEADING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE190;
} 
 | LEAKPROOF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE191;
} 
 | LEAST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE192;
} 
 | LEFT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE193;
} 
 | LEVEL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE194;
} 
 | LIKE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE195;
} 
 | LISTEN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE196;
} 
 | LOAD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE197;
} 
 | LOCAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE198;
} 
 | LOCALTIME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE199;
} 
 | LOCALTIMESTAMP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE200;
} 
 | LOCATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE201;
} 
 | LOCK {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE202;
} 
 | LOCKED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE203;
} 
 | LOGGED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE204;
} 
 | MAPPING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE205;
} 
 | MATCH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE206;
} 
 | MATERIALIZED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE207;
} 
 | MAXVALUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE208;
} 
 | METHOD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE209;
} 
 | MINVALUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE210;
} 
 | MODE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE211;
} 
 | MOVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE212;
} 
 | NAME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE213;
} 
 | NAMES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE214;
} 
 | NATIONAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE215;
} 
 | NATURAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE216;
} 
 | NCHAR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE217;
} 
 | NEW {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE218;
} 
 | NEXT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE219;
} 
 | NFC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE220;
} 
 | NFD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE221;
} 
 | NFKC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE222;
} 
 | NFKD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE223;
} 
 | NO {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE224;
} 
 | NONE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE225;
} 
 | NORMALIZE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE226;
} 
 | NORMALIZED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE227;
} 
 | NOT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE228;
} 
 | NOTHING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE229;
} 
 | NOTIFY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE230;
} 
 | NOWAIT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE231;
} 
 | NULL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE232;
} 
 | NULLIF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE233;
} 
 | NULLS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE234;
} 
 | NUMERIC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE235;
} 
 | OBJECT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE236;
} 
 | OF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE237;
} 
 | OFF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE238;
} 
 | OIDS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE239;
} 
 | OLD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE240;
} 
 | ONLY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE241;
} 
 | OPERATOR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE242;
} 
 | OPTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE243;
} 
 | OPTIONS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE244;
} 
 | OR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE245;
} 
 | ORDINALITY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE246;
} 
 | OTHERS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE247;
} 
 | OUT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE248;
} 
 | OUTER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE249;
} 
 | OVERLAY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE250;
} 
 | OVERRIDING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE251;
} 
 | OWNED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE252;
} 
 | OWNER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE253;
} 
 | PARALLEL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE254;
} 
 | PARSER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE255;
} 
 | PARTIAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE256;
} 
 | PARTITION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE257;
} 
 | PASSING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE258;
} 
 | PASSWORD {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE259;
} 
 | PLACING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE260;
} 
 | PLANS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE261;
} 
 | POLICY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE262;
} 
 | POSITION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE263;
} 
 | PRECEDING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE264;
} 
 | PREPARE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE265;
} 
 | PREPARED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE266;
} 
 | PRESERVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE267;
} 
 | PRIMARY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE268;
} 
 | PRIOR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE269;
} 
 | PRIVILEGES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE270;
} 
 | PROCEDURAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE271;
} 
 | PROCEDURE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE272;
} 
 | PROCEDURES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE273;
} 
 | PROGRAM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE274;
} 
 | PUBLICATION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE275;
} 
 | QUOTE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE276;
} 
 | RANGE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE277;
} 
 | READ {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE278;
} 
 | REAL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE279;
} 
 | REASSIGN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE280;
} 
 | RECHECK {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE281;
} 
 | RECURSIVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE282;
} 
 | REF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE283;
} 
 | REFERENCES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE284;
} 
 | REFERENCING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE285;
} 
 | REFRESH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE286;
} 
 | REINDEX {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE287;
} 
 | RELATIVE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE288;
} 
 | RELEASE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE289;
} 
 | RENAME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE290;
} 
 | REPEATABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE291;
} 
 | REPLACE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE292;
} 
 | REPLICA {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE293;
} 
 | RESET {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE294;
} 
 | RESTART {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE295;
} 
 | RESTRICT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE296;
} 
 | RETURN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE297;
} 
 | RETURNS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE298;
} 
 | REVOKE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE299;
} 
 | RIGHT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE300;
} 
 | ROLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE301;
} 
 | ROLLBACK {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE302;
} 
 | ROLLUP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE303;
} 
 | ROUTINE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE304;
} 
 | ROUTINES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE305;
} 
 | ROW {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE306;
} 
 | ROWS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE307;
} 
 | RULE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE308;
} 
 | SAVEPOINT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE309;
} 
 | SCHEMA {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE310;
} 
 | SCHEMAS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE311;
} 
 | SCROLL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE312;
} 
 | SEARCH {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE313;
} 
 | SECURITY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE314;
} 
 | SELECT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE315;
} 
 | SEQUENCE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE316;
} 
 | SEQUENCES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE317;
} 
 | SERIALIZABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE318;
} 
 | SERVER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE319;
} 
 | SESSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE320;
} 
 | SESSION_USER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE321;
} 
 | SET {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE322;
} 
 | SETOF {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE323;
} 
 | SETS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE324;
} 
 | SHARE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE325;
} 
 | SHOW {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE326;
} 
 | SIMILAR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE327;
} 
 | SIMPLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE328;
} 
 | SKIP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE329;
} 
 | SMALLINT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE330;
} 
 | SNAPSHOT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE331;
} 
 | SOME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE332;
} 
 | SQL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE333;
} 
 | STABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE334;
} 
 | STANDALONE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE335;
} 
 | START {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE336;
} 
 | STATEMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE337;
} 
 | STATISTICS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE338;
} 
 | STDIN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE339;
} 
 | STDOUT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE340;
} 
 | STORAGE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE341;
} 
 | STORED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE342;
} 
 | STRICT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE343;
} 
 | STRIP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE344;
} 
 | SUBSCRIPTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE345;
} 
 | SUBSTRING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE346;
} 
 | SUPPORT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE347;
} 
 | SYMMETRIC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE348;
} 
 | SYSID {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE349;
} 
 | SYSTEM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE350;
} 
 | TABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE351;
} 
 | TABLES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE352;
} 
 | TABLESAMPLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE353;
} 
 | TABLESPACE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE354;
} 
 | TEMP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE355;
} 
 | TEMPLATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE356;
} 
 | TEMPORARY {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE357;
} 
 | TEXT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE358;
} 
 | THEN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE359;
} 
 | TIES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE360;
} 
 | TIME {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE361;
} 
 | TIMESTAMP {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE362;
} 
 | TRAILING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE363;
} 
 | TRANSACTION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE364;
} 
 | TRANSFORM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE365;
} 
 | TREAT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE366;
} 
 | TRIGGER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE367;
} 
 | TRIM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE368;
} 
 | TRUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE369;
} 
 | TRUNCATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE370;
} 
 | TRUSTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE371;
} 
 | TYPE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE372;
} 
 | TYPES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE373;
} 
 | UESCAPE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE374;
} 
 | UNBOUNDED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE375;
} 
 | UNCOMMITTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE376;
} 
 | UNENCRYPTED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE377;
} 
 | UNIQUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE378;
} 
 | UNKNOWN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE379;
} 
 | UNLISTEN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE380;
} 
 | UNLOGGED {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE381;
} 
 | UNTIL {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE382;
} 
 | UPDATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE383;
} 
 | USER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE384;
} 
 | USING {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE385;
} 
 | VACUUM {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE386;
} 
 | VALID {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE387;
} 
 | VALIDATE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE388;
} 
 | VALIDATOR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE389;
} 
 | VALUE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE390;
} 
 | VALUES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE391;
} 
 | VARCHAR {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE392;
} 
 | VARIADIC {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE393;
} 
 | VERBOSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE394;
} 
 | VERSION {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE395;
} 
 | VIEW {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE396;
} 
 | VIEWS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE397;
} 
 | VOLATILE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE398;
} 
 | WHEN {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE399;
} 
 | WHITESPACE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE400;
} 
 | WORK {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE401;
} 
 | WRAPPER {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE402;
} 
 | WRITE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE403;
} 
 | XML {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE404;
} 
 | XMLATTRIBUTES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE405;
} 
 | XMLCONCAT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE406;
} 
 | XMLELEMENT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE407;
} 
 | XMLEXISTS {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE408;
} 
 | XMLFOREST {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE409;
} 
 | XMLNAMESPACES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE410;
} 
 | XMLPARSE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE411;
} 
 | XMLPI {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE412;
} 
 | XMLROOT {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE413;
} 
 | XMLSERIALIZE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE414;
} 
 | XMLTABLE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE415;
} 
 | YES {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE416;
} 
 | ZONE {
    $$ = new BareLabelKeyword();
    $$->case_idx_ = CASE417;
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

floatval:
    error floatval { $$ = $2; } |
FLOATVAL{
 $$ = new Floatval();
 $$->float_val_ = $1;
} 
 ;

intval:
    error intval { $$ = $2; } |
INTVAL{
$$ = new Intval();
 $$->int_val_ = $1;
} 
 ;

string:
    error string { $$ = $2; } |
STRING{
 $$ = new String();
 $$->string_val_ = $1;
 free($1);
} 
 ;


%%
