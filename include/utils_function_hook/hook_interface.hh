#ifndef UTILS_FUNCTION_HOOK_HOOK_INTERFACE_HH
#define UTILS_FUNCTION_HOOK_HOOK_INTERFACE_HH

#include "../utils_function_struct.hh"

namespace UtilsFunctionStruct {
namespace Hook {

struct HookInterface {
    /**
     * @brief Generate the SQL statements for hooking a given function.
     * 
     * @param origin_func the function to hook.
     * @param hookfunc the signature of the hook function which can be created by the statements in stmts_for_hook.
     * @param stmts_for_hook the SQL statements to create the hook function.
     */
    virtual void hook_function_sqls(
        FunctionSignature const& origin_func, FunctionSignature& hookfunc,
        std::vector<std::string>& stmts_for_hook) = 0;
};

}
}

#endif