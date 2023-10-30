#ifndef UTILS_FUNCTION_HOOK_HOOK_MYSQL_HH
#define UTILS_FUNCTION_HOOK_HOOK_MYSQL_HH

#include "hook_interface.hh"

namespace UtilsFunctionStruct {
namespace Hook {

struct HookMysql : HookInterface {
    virtual void hook_function_sqls(
        FunctionSignature const& origin_func, FunctionSignature& hookfunc,
        std::vector<std::string>& stmts_for_hook) override;
};

}
}

#endif