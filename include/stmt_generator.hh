#ifndef STMT_GENERATOR_HH
#define STMT_GENERATOR_HH

#include "../include/metadata.hh"
#include <vector>
#include <string>

void drop_stmt_generator(Metadata const& cur, std::vector<std::string>& stmt_generated);

#endif