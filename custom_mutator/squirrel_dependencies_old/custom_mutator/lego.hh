#include <string>
#include <vector>
#include <map>

#if !(defined(SQUIRREL_MYSQL) || defined(SQUIRREL_SQLITE) || defined(SQUIRREL_POSTGRES))
#define SQUIRREL_SQLITE
#endif

#ifdef SQUIRREL_POSTGRES
#include "../postgres/include/mutate.h"
#endif

#ifdef SQUIRREL_SQLITE
#include "../sqlite/include/mutator.h"
#endif

#ifdef SQUIRREL_MYSQL
#include "../mysql/include/mutate.h"
#endif

void do_libary_initialize(Mutator & g_mutator);
