#ifndef SQUIRREL_INTERFACE
#define SQUIRREL_INTERFACE

#include <string>
#include <vector>

using parser_ptr = void *;
using IR_ptr = void *;
using mutator_ptr = void *;

mutator_ptr create_squirrel_mutator();
parser_ptr create_squirrel_parser(const std::string & content);
void delete_parser(parser_ptr program);
std::vector<IR_ptr> parser_to_IRs(parser_ptr program);
void do_library_initialize(mutator_ptr mutator);
void add_ir_to_library_with_deepcopy(mutator_ptr, IR_ptr ir);
void delete_ir(IR_ptr ir);
std::vector<std::string> mutate_all(mutator_ptr mutator_p, std::vector<IR_ptr> IRs);

#endif
