#include "../include/utils_odbc.hh"

#include <boost/program_options.hpp>

namespace po = boost::program_options;

struct ArgConfig {
    po::options_description desc;

    ArgConfig() : desc("Allowed options") {
        desc.add_options()
        ("help", "Print usage.")
        ("pg_uri", 
        po::value<std::vector<std::string> >()->required(), 
        "The postgres uri s to install metadata isomorphism.");
    }
};


int main(int argc, char ** argv) {
    po::variables_map vm;
    po::store(po::parse_command_line(argc, argv, ArgConfig().desc), vm);
    po::notify(vm);

    auto pg_uris = vm["pg_uri"].as<std::vector<std::string>>();

    for (const auto & pg_uri : pg_uris) {
        MetadataPersistentStorage store;
        store.init(pg_uri);
        store.generate_metadata_isomorphism();
    }

    return 0;
}