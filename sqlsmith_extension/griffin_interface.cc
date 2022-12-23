#include "griffin_interface.hh"

#include <algorithm>
#include <boost/format.hpp>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <tuple>

#include "grammar.hh"
#include "griffin_tokens/tokens.hh"
#include "prod.hh"
#include "relmodel.hh"
#include "schema.hh"

using namespace std;

namespace SelectInterfaceV2 {
bool GriffinSelectStmtGenerator::add_schema_info(string const &schema_name) {
    return false;
}

bool GriffinSelectStmtGenerator::add_table_info(string const &table_name,
                                                string const &schema_name) {
    schema.tables.push_back(table(table_name, schema_name, false, false));
    // tabletuple_tableobject_map.insert(
    //     std::pair<std::tuple<table_name_t, schema_name_t>, table &>(
    //         std::make_tuple(table_name, schema_name), schema.tables.back()));
    return true;
}

bool GriffinSelectStmtGenerator::add_col_info(string const &col_name,
                                              string const &col_type,
                                              string const &table_name,
                                              string const &schema_name) {
    // if (tabletuple_tableobject_map.count(
    //         std::make_tuple(table_name, schema_name)) == 0) {
    //     error_msg =
    //         "Table " + schema_name + "." + table_name + "does not exist";
    //     return false;
    // } else {
    schema_table_col_info[schema_name][table_name][col_name] = col_type;
    column c(col_name, sqltype::get(col_type));
    // tabletuple_tableobject_map.at(std::make_tuple(table_name, schema_name))
    //     .columns()
    //     .push_back(c);
    //     return true;
    // }
    return true;
}

bool GriffinSelectStmtGenerator::generate_select(
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();
    auto functions = GriffinTokens::get_function_tokens();
    auto operators = GriffinTokens::get_operator_tokens();

    auto gen_select_stmt_for_func = [](string const &func_name, int argc) {
        string stmt = "SELECT " + func_name;

        if (argc >= 0) {
            stmt.push_back('(');

            for (int i = 0; i < argc; ++i) {
                if (i != 0) {
                    stmt.push_back(',');
                }
                stmt += "0";
            }

            stmt.push_back(')');
        }

        return stmt;
    };

    auto gen_select_stmt_for_operator = [](string const &opt_name) {
        string stmt = "SELECT 1 " + opt_name + " 1";
        return stmt;
    };

    for (auto const &func : functions) {
        for (int i = -1; i < 4; ++i) {
            generated_select_stmts.push_back(gen_select_stmt_for_func(func, i));
            properities_to_check.push_back(Properity(func, i));
        }
    }

    for (auto const &opt : operators) {
        generated_select_stmts.push_back(gen_select_stmt_for_operator(opt));
        properities_to_check.push_back(Properity::fromOperatorInfo(opt));
    }

    return true;
}

bool GriffinSelectStmtGenerator::generate_select(
    int num_of_stmts, vector<string> const &selectable_tables,
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();

    set<string> selectable_table_set(selectable_tables.begin(),
                                     selectable_tables.end());
    this->schema = GriffinSchema();

    this->schema.booltype = sqltype::get("BOOL");
    this->schema.inttype = sqltype::get("INT");
    this->schema.arraytype = sqltype::get("ARRAY");
    this->schema.internaltype = sqltype::get("internal");

    this->schema.true_literal = "1";
    this->schema.false_literal = "0";

    this->schema.types.push_back(sqltype::get("INT"));
    this->schema.types.push_back(sqltype::get("ARRAY"));
    this->schema.types.push_back(sqltype::get("internal"));
    this->schema.types.push_back(sqltype::get("BOOL"));

    map<tuple<table_name_t, schema_name_t>, int> tabletuple_tableindex_map;

    // insert table to sqlsmith interface
    for (auto const &t_table : list_all_tables()) {
        auto const &cur_table_name = this->get_table_name(t_table);

        if (selectable_table_set.count(cur_table_name)) {
            schema.tables.push_back(table(
                cur_table_name, this->get_schema_name(t_table), false, false));
            tabletuple_tableindex_map.insert(
                std::pair<std::tuple<table_name_t, schema_name_t>, int>(
                    std::make_tuple(this->get_table_name(t_table),
                                    this->get_schema_name(t_table)),
                    (int)schema.tables.size() - 1));
        }
    }

    for (auto const &t_col : list_all_columns()) {
        auto const &table_name = this->get_table_name(t_col);
        auto const &schema_name = this->get_schema_name(t_col);
        auto const &col_name = this->get_column_name(t_col);

        column c(col_name, sqltype::get("INT"));
        auto t = std::make_tuple(table_name, schema_name);

        if (tabletuple_tableindex_map.count(t)) {
            schema.tables[tabletuple_tableindex_map[t]].columns().push_back(c);
        }
    }

    for (auto const &properity : this->properities_satisfied) {
        if (properity.is_operator_properity()) {
            // insert operator to sqlsmith interface

            op o(string(properity.function_name), sqltype::get("INT"),
                 sqltype::get("INT"), sqltype::get("INT"));

            this->schema.register_operator(o);
        }
    }

    for (auto const &properity : this->properities_satisfied) {
        if (properity.is_function_properity()) {
            // insert function to sqlsmith interface

            routine proc("", "", sqltype::get("INT"), properity.function_name);
            for (int i = 0; i < properity.argc; ++i) {
                proc.argtypes.push_back(sqltype::get("INT"));
            }

            this->schema.register_routine(proc);
            // this->schema.register_aggregate(proc);
        }
    }

    this->schema.generate_indexes();

    scope scope;
    this->schema.fill_scope(scope);
    for (int i = 0; i < num_of_stmts; ++i) {
        shared_ptr<prod> gen = statement_factory(&scope);
        stringstream ss;
        gen->out(ss);
        generated_select_stmts.push_back(ss.str());
    }

    return true;
}

bool GriffinSelectStmtGenerator::feedback_select_execution_result(
    vector<bool> const &is_generated_select_stmts_executed_successfully) {
    if (is_generated_select_stmts_executed_successfully.size() !=
        properities_to_check.size()) {
        return false;
    }

    for (int i = 0; i < (int)properities_to_check.size(); ++i) {
        if (is_generated_select_stmts_executed_successfully[i]) {
            properities_satisfied.insert(properities_to_check[i]);
        }
    }

    properities_to_check.clear();

    return true;
}

GriffinSelectStmtGenerator::Properity_v2::Properity_v2(
    ObjectType _object_type, string const &_object_name,
    vector<string> const &_arg_types, string const &_ret_v_types,
    vector<bool> const &_arg_types_to_check, bool _ret_v_types_to_check)
    : object_type(_object_type),
      object_name(_object_name),
      arg_types(_arg_types),
      ret_v_type(_ret_v_types),
      arg_types_to_check(_arg_types_to_check),
      ret_v_types_to_check(_ret_v_types_to_check) {}

bool GriffinSelectStmtGenerator::generate_select_v2_unfinished(
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();
    auto functions = GriffinTokens::get_function_tokens();
    auto operators = GriffinTokens::get_operator_tokens();

    vector<string> stmts_format_check_expr_return_bool = {
        "SELECT 1 WHERE %s", "SELECT 1 FROM dual WHERE %s"};
    vector<string> stmts_format_check_expr_return_int = {
        "SELECT 1 WHERE %s = 1", "SELECT 1 FROM dual WHERE %s = 1"};

    auto gen_expr_for_func = [](string const &func_name, int argc) {
        string stmt = func_name;

        if (argc >= 0) {
            stmt.push_back('(');

            for (int i = 0; i < argc; ++i) {
                if (i != 0) {
                    stmt.push_back(',');
                }
                stmt += "0";
            }

            stmt.push_back(')');
        }

        return stmt;
    };

    auto gen_expr_for_opt = [](string const &opt_name) {
        return "1 " + opt_name + " 1";
    };

    vector<string> generated_exprs;
    vector<Properity_v2> properities_no_ret;

    for (auto const &func : functions) {
        for (int i = 0; i < 4; ++i) {
            generated_exprs.push_back(gen_expr_for_func(func, i));
            properities_no_ret.push_back(Properity_v2(
                Properity_v2::FUNCTION, func, vector<string>(i, "INT"), "",
                vector<bool>(i, true), false));
        }
    }

    for (auto const &opt : operators) {
        generated_exprs.push_back(gen_expr_for_opt(opt));
        properities_no_ret.push_back(Properity_v2(Properity_v2::OPERATOR, opt,
                                                  {"INT", "INT"}, "",
                                                  {true, true}, false));
    }

    vector<string> generated_stmts;
    vector<Properity_v2> properities;

    for (int i = 0; i < (int)generated_exprs.size(); ++i) {
        auto expr = generated_exprs[i];
        auto properity = properities_no_ret[i];

        properity.ret_v_type = "BOOL";
        properity.ret_v_types_to_check = true;
        for (auto const &stmt_format : stmts_format_check_expr_return_bool) {
            generated_stmts.push_back(
                (boost::format(stmt_format) % expr).str());
            properities.push_back(properity);
        }

        properity.ret_v_type = "INT";
        properity.ret_v_types_to_check = true;
        for (auto const &stmt_format : stmts_format_check_expr_return_int) {
            generated_stmts.push_back(
                (boost::format(stmt_format) % expr).str());
            properities.push_back(properity);
        }
    }

    generated_select_stmts = generated_stmts;
    properities_to_check_v2 = properities;

    return true;
}

bool GriffinSelectStmtGenerator::generate_select_v2_unfinished(
    int num_of_stmts, vector<string> const &selectable_tables,
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();

    {
        this->schema = GriffinSchema();
        this->schema.booltype = sqltype::get("BOOL");
        this->schema.inttype = sqltype::get("INT");
        this->schema.arraytype = sqltype::get("ARRAY");
        this->schema.internaltype = sqltype::get("internal");

        this->schema.true_literal = "(1=1)";
        this->schema.false_literal = "(1<>1)";

        this->schema.types.push_back(sqltype::get("INT"));
        this->schema.types.push_back(sqltype::get("ARRAY"));
        this->schema.types.push_back(sqltype::get("internal"));
        this->schema.types.push_back(sqltype::get("BOOL"));
    }

    set<string> selectable_table_set(selectable_tables.begin(),
                                     selectable_tables.end());
    map<tuple<table_name_t, schema_name_t>, int> tabletuple_tableindex_map;

    // insert table to sqlsmith interface
    for (auto const &t_table : list_all_tables()) {
        auto const &cur_table_name = this->get_table_name(t_table);

        if (selectable_table_set.count(cur_table_name)) {
            schema.tables.push_back(table(
                cur_table_name, this->get_schema_name(t_table), false, false));
            tabletuple_tableindex_map.insert(
                std::pair<std::tuple<table_name_t, schema_name_t>, int>(
                    std::make_tuple(this->get_table_name(t_table),
                                    this->get_schema_name(t_table)),
                    (int)schema.tables.size() - 1));
        }
    }

    for (auto const &t_col : list_all_columns_with_types()) {
        auto const &table_name = this->get_table_name(t_col);
        auto const &schema_name = this->get_schema_name(t_col);
        auto const &col_name = this->get_column_name(t_col);
        auto const &col_type = this->get_column_type_name(t_col);

        column c(col_name, sqltype::get(col_type));
        auto t = std::make_tuple(table_name, schema_name);

        if (tabletuple_tableindex_map.count(t)) {
            schema.tables[tabletuple_tableindex_map[t]].columns().push_back(c);
        }
    }

    for (auto const &properity_v2 : this->properities_satisfied_v2) {
        if (properity_v2.object_type == properity_v2.OPERATOR) {
            // insert operator to sqlsmith interface

            assert(properity_v2.arg_types.size() == 2);

            op o(properity_v2.object_name,
                 sqltype::get(properity_v2.arg_types[0]),
                 sqltype::get(properity_v2.arg_types[1]),
                 sqltype::get(properity_v2.ret_v_type));

            this->schema.register_operator(o);
        }
    }

    for (auto const &properity_v2 : this->properities_satisfied_v2) {
        if (properity_v2.object_type == properity_v2.FUNCTION) {
            // insert function to sqlsmith interface

            routine proc("", "", sqltype::get(properity_v2.ret_v_type),
                         properity_v2.object_name);
            for (int i = 0; i < (int)properity_v2.arg_types.size(); ++i) {
                proc.argtypes.push_back(
                    sqltype::get(properity_v2.arg_types[i]));
            }

            this->schema.register_routine(proc);
            // this->schema.register_aggregate(proc);
        }
    }

    this->schema.generate_indexes();

    scope scope;
    this->schema.fill_scope(scope);
    for (int i = 0; i < num_of_stmts; ++i) {
        shared_ptr<prod> gen = statement_factory(&scope);
        stringstream ss;
        gen->out(ss);
        generated_select_stmts.push_back(ss.str());
    }

    return true;
}

bool GriffinSelectStmtGenerator::feedback_select_execution_result_v2_unfinished(
    vector<bool> const &is_generated_select_stmts_executed_successfully) {
    if (is_generated_select_stmts_executed_successfully.size() !=
        properities_to_check_v2.size()) {
        return false;
    }

    for (int i = 0; i < (int)properities_to_check_v2.size(); ++i) {
        if (is_generated_select_stmts_executed_successfully[i]) {
            properities_satisfied_v2.insert(properities_to_check_v2[i]);
            // // TODO
            // std::cerr << properities_to_check_v2[i].object_name << " ";
            // std::cerr << (properities_to_check_v2[i].object_type ==
            // properities_to_check_v2[i].FUNCTION? "FUNCTION" : "OPERATOR") <<
            // " " << properities_to_check_v2[i].ret_v_type << std::endl;
        }
    }

    properities_to_check_v2.clear();

    return true;
}

bool GriffinSelectStmtGenerator::generate_select_v3_unfinished(
    int num_of_stmts, vector<string> const &selectable_tables,
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();

    {
        this->schema = GriffinSchema();
        this->schema.booltype = sqltype::get("BOOL");
        this->schema.inttype = sqltype::get("INT");
        this->schema.arraytype = sqltype::get("ARRAY");
        this->schema.internaltype = sqltype::get("internal");

        this->schema.true_literal = "(1=1)";
        this->schema.false_literal = "(1<>1)";

        this->schema.types.push_back(sqltype::get("INT"));
        this->schema.types.push_back(sqltype::get("ARRAY"));
        this->schema.types.push_back(sqltype::get("internal"));
        this->schema.types.push_back(sqltype::get("BOOL"));
    }

    set<string> selectable_table_set(selectable_tables.begin(),
                                     selectable_tables.end());
    map<tuple<table_name_t, schema_name_t>, int> tabletuple_tableindex_map;

    // insert table to sqlsmith interface
    for (auto const &t_table : list_all_tables()) {
        auto const &cur_table_name = this->get_table_name(t_table);

        if (selectable_table_set.count(cur_table_name)) {
            schema.tables.push_back(table(
                cur_table_name, this->get_schema_name(t_table), false, false));
            tabletuple_tableindex_map.insert(
                std::pair<std::tuple<table_name_t, schema_name_t>, int>(
                    std::make_tuple(this->get_table_name(t_table),
                                    this->get_schema_name(t_table)),
                    (int)schema.tables.size() - 1));
        }
    }

    for (auto const &t_col : list_all_columns_with_types()) {
        auto const &table_name = this->get_table_name(t_col);
        auto const &schema_name = this->get_schema_name(t_col);
        auto const &col_name = this->get_column_name(t_col);
        auto const &col_type = this->get_column_type_name(t_col);

        column c(col_name, sqltype::get(col_type));
        auto t = std::make_tuple(table_name, schema_name);

        if (tabletuple_tableindex_map.count(t)) {
            schema.tables[tabletuple_tableindex_map[t]].columns().push_back(c);
        }

        this->schema.types.push_back(sqltype::get(col_type));
    }

    std::sort(this->schema.types.begin(), this->schema.types.end());
    this->schema.types.resize(
        std::unique(this->schema.types.begin(), this->schema.types.end()) -
        this->schema.types.begin());

    for (auto const &properity_v2 : this->properities_satisfied_v2) {
        if (properity_v2.object_type == properity_v2.OPERATOR) {
            // insert operator to sqlsmith interface
            // TODO
            assert(properity_v2.arg_types.size() == 2);

            op o(properity_v2.object_name + "\n-- " + to_string(rand()) + "\n",
                 sqltype::get(properity_v2.arg_types[0]),
                 sqltype::get(properity_v2.arg_types[1]),
                 sqltype::get(properity_v2.ret_v_type));

            this->schema.register_operator(o);
        }
    }

    for (auto const &properity_v2 : this->properities_satisfied_v2) {
        if (properity_v2.object_type == properity_v2.FUNCTION) {
            // insert function to sqlsmith interface
            // TODO
            routine proc(
                "", "", sqltype::get(properity_v2.ret_v_type),
                properity_v2.object_name + "\n-- " + to_string(rand()) + "\n");
            // std::cerr << properity_v2.ret_v_type << std::endl;
            for (int i = 0; i < (int)properity_v2.arg_types.size(); ++i) {
                proc.argtypes.push_back(
                    sqltype::get(properity_v2.arg_types[i]));
            }

            this->schema.register_routine(proc);
            // this->schema.register_aggregate(proc);
        }
    }

    this->schema.generate_indexes();

    scope scope;
    this->schema.fill_scope(scope);
    for (int i = 0; i < num_of_stmts; ++i) {
        shared_ptr<prod> gen = statement_factory(&scope);
        stringstream ss;
        gen->out(ss);
        generated_select_stmts.push_back(ss.str());
    }

    return true;
}

bool GriffinSelectStmtGenerator::generate_select_v3_unfinished(
    vector<string> &generated_select_stmts) {
    generated_select_stmts.clear();

    auto functions = GriffinTokens::get_function_tokens();
    auto operators = GriffinTokens::get_operator_tokens();
    auto cols_with_type = list_all_columns_with_types();
    set<column_type_name_t> existing_types;
    multimap<column_type_name_t, column_with_type_t> types2columns_with_type;

    for (const column_with_type_t &col_with_type : cols_with_type) {
        auto type_name = this->get_column_type_name(col_with_type);
        existing_types.insert(type_name);
        types2columns_with_type.insert(
            std::make_pair(type_name, col_with_type));
    }

    auto gen_expr_for_func = [](string const &func_name,
                                vector<string> const &args_expr) -> string {
        string expr = func_name;

        expr.push_back('(');
        for (int i = 0; i < (int)args_expr.size(); ++i) {
            if (i != 0) {
                expr.push_back(',');
            }
            expr += args_expr[i];
        }
        expr.push_back(')');

        return expr;
    };

    auto gen_expr_for_opt = [](string const &opt_name,
                               vector<string> const &args_expr) -> string {
        assert(args_expr.size() == 2);
        return args_expr[0] + " " + opt_name + " " + args_expr[1];
    };

    auto gen_select_stmt_for_func_or_opt =
        [this, gen_expr_for_func, gen_expr_for_opt](
            string const &func_name, column_with_type_t const &typedcol_for_ret,
            column_with_type_t const &typedcol_for_arg1,
            column_with_type_t const &typedcol_for_arg2,
            bool is_function) -> std::vector<std::tuple<string, Properity_v2>> {
        set<table_t> tables_in_from_clause = {obj2table(typedcol_for_ret),
                                              obj2table(typedcol_for_arg1),
                                              obj2table(typedcol_for_arg2)};

        assert(!tables_in_from_clause.empty());

        string item_str = "SELECT 1";

        string from_clause_str = " FROM ";
        for (const table_t table : tables_in_from_clause) {
            from_clause_str += this->get_table_name_with_prefix(table);
            from_clause_str.push_back(',');
        }
        from_clause_str.pop_back();

        vector<std::tuple<string, Properity_v2>> where_clauses_str;
        // format 1 : func(c1, c2) = c3
        // format 2 : func(c1) = c3
        // format 3 : func(c1, c2)
        // format 4 : func(c1)

        string stmt_format1 =
            (is_function ? gen_expr_for_func : gen_expr_for_opt)(
                func_name, {this->column_with_type2string(typedcol_for_arg1),
                            this->column_with_type2string(typedcol_for_arg2)}) +
            " = " + this->column_with_type2string(typedcol_for_ret);
        Properity_v2 properity_format1 = Properity_v2(
            is_function ? Properity_v2::FUNCTION : Properity_v2::OPERATOR,
            func_name,
            {this->get_column_type_name(typedcol_for_arg1),
             this->get_column_type_name(typedcol_for_arg2)},
            this->get_column_type_name(typedcol_for_ret), {true, true}, {true});

        string stmt_format3 =
            (is_function ? gen_expr_for_func : gen_expr_for_opt)(
                func_name, {this->column_with_type2string(typedcol_for_arg1),
                            this->column_with_type2string(typedcol_for_arg2)});
        Properity_v2 properity_format3 = Properity_v2(
            is_function ? Properity_v2::FUNCTION : Properity_v2::OPERATOR,
            func_name,
            {this->get_column_type_name(typedcol_for_arg1),
             this->get_column_type_name(typedcol_for_arg2)},
            "BOOL", {true, true}, {true});

        where_clauses_str.push_back(
            std::make_tuple(stmt_format1, properity_format1));
        where_clauses_str.push_back(
            std::make_tuple(stmt_format3, properity_format3));

        std::vector<std::tuple<string, Properity_v2>> result;

        for (const auto t : where_clauses_str) {
            string stmt =
                item_str + from_clause_str + " WHERE " + std::get<0>(t);
            result.push_back(std::make_tuple(stmt, std::get<1>(t)));
        }

        return result;
    };

    auto gen_select_stmt_for_func_arg1 =
        [this, gen_expr_for_func, gen_expr_for_opt](
            string const &func_name, column_with_type_t const &typedcol_for_ret,
            column_with_type_t const &typedcol_for_arg1,
            bool is_function) -> std::vector<std::tuple<string, Properity_v2>> {
        set<table_t> tables_in_from_clause = {obj2table(typedcol_for_ret),
                                              obj2table(typedcol_for_arg1)};

        assert(!tables_in_from_clause.empty());

        string item_str = "SELECT 1";

        string from_clause_str = " FROM ";
        for (const table_t table : tables_in_from_clause) {
            from_clause_str += this->get_table_name_with_prefix(table);
            from_clause_str.push_back(',');
        }
        from_clause_str.pop_back();

        vector<std::tuple<string, Properity_v2>> where_clauses_str;
        // format 1 : func(c1, c2) = c3
        // format 2 : func(c1) = c3
        // format 3 : func(c1, c2)
        // format 4 : func(c1)

        string stmt_format2 =
            gen_expr_for_func(
                func_name, {this->column_with_type2string(typedcol_for_arg1)}) +
            " = " + this->column_with_type2string(typedcol_for_ret);
        Properity_v2 properity_format2 = Properity_v2(
            Properity_v2::FUNCTION, func_name,
            {this->get_column_type_name(typedcol_for_arg1)},
            this->get_column_type_name(typedcol_for_ret), {true}, {true});

        string stmt_format4 = gen_expr_for_func(
            func_name, {this->column_with_type2string(typedcol_for_arg1)});
        Properity_v2 properity_format4 =
            Properity_v2(Properity_v2::FUNCTION, func_name,
                         {this->get_column_type_name(typedcol_for_arg1)},
                         "BOOL", {true}, {true});

        if (is_function) {
            where_clauses_str.push_back(
                std::make_tuple(stmt_format4, properity_format4));
            where_clauses_str.push_back(
                std::make_tuple(stmt_format2, properity_format2));
        }

        std::vector<std::tuple<string, Properity_v2>> result;

        for (const auto t : where_clauses_str) {
            string stmt =
                item_str + from_clause_str + " WHERE " + std::get<0>(t);
            result.push_back(std::make_tuple(stmt, std::get<1>(t)));
        }

        return result;
    };

    for (const column_type_name_t &ret_type : existing_types) {
        for (const column_type_name_t &arg1_type : existing_types) {
            column_with_type_t typedcol_for_ret =
                types2columns_with_type.lower_bound(ret_type)->second;
            column_with_type_t typedcol_for_arg1 =
                types2columns_with_type.lower_bound(arg1_type)->second;

            for (const auto &func : functions) {
                // format 2: SELECT * FROM t1, t2, t3 WHERE func(c1) = c3
                // format 4: SELECT * FROM t1, t2, t3 WHERE func(c1)
                auto stmt_properity_t_vector = gen_select_stmt_for_func_arg1(
                    func, typedcol_for_ret, typedcol_for_arg1, true);
                for (const auto &stmt_properity_tuple :
                     stmt_properity_t_vector) {
                    generated_select_stmts.push_back(
                        std::get<0>(stmt_properity_tuple));
                    properities_to_check_v2.push_back(
                        std::get<1>(stmt_properity_tuple));
                }
            }

            for (const column_type_name_t &arg2_type : existing_types) {
                column_with_type_t typedcol_for_arg2 =
                    types2columns_with_type.lower_bound(arg2_type)->second;

                for (const auto &func : functions) {
                    // format 1: SELECT * FROM t1, t2, t3 WHERE func(c1, c2) =
                    // c3 format 3: SELECT * FROM t1, t2, t3 WHERE func(c1, c2)
                    auto stmt_properity_t_vector =
                        gen_select_stmt_for_func_or_opt(
                            func, typedcol_for_ret, typedcol_for_arg1,
                            typedcol_for_arg2, true);
                    for (const auto &stmt_properity_tuple :
                         stmt_properity_t_vector) {
                        generated_select_stmts.push_back(
                            std::get<0>(stmt_properity_tuple));
                        properities_to_check_v2.push_back(
                            std::get<1>(stmt_properity_tuple));
                    }
                }

                for (const auto &opt : operators) {
                    auto stmt_properity_t_vector =
                        gen_select_stmt_for_func_or_opt(
                            opt, typedcol_for_ret, typedcol_for_arg1,
                            typedcol_for_arg2, false);
                    for (const auto &stmt_properity_tuple :
                         stmt_properity_t_vector) {
                        generated_select_stmts.push_back(
                            std::get<0>(stmt_properity_tuple));
                        properities_to_check_v2.push_back(
                            std::get<1>(stmt_properity_tuple));
                    }
                }
            }
        }
    }

    return true;
}

string GriffinSelectStmtGenerator::column_with_type2string(
    column_with_type_t const &col_with_type) {
    return get_col_name_with_prefix(col_with_type);
}

string GriffinSelectStmtGenerator::column2string(column_t const &col) {
    return get_col_name_with_prefix(col);
}

}  // namespace SelectInterfaceV2