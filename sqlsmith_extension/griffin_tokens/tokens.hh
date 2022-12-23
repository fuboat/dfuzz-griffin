#ifndef GRIFFIN_TOKENS
#define GRIFFIN_TOKENS

#include <vector>
#include <string>

namespace GriffinTokens
{

    using namespace std;

    extern const char *operator_tokens, *function_tokens, *aggregate_tokens, *null_tokens, *true_tokens, *false_tokens;

    vector<string> get_operator_tokens();
    vector<string> get_aggregate_tokens();
    vector<string> get_function_tokens();

    vector<string> get_null_tokens();
    vector<string> get_true_tokens();
    vector<string> get_false_tokens();
}

#endif