//
// Created by root on 3/5/24.
//

#include "utils_trim/trim_via_afl_coverage.hh"

#include <boost/program_options.hpp>
#include <iostream>

namespace po = boost::program_options;

int main(int argc, char **argv) {

    try {
        po::options_description desc("Allowed options");
        desc.add_options()
                ("help,h", "produce help message")
                ("input_testcase_dir,i", po::value<std::string>()->required(),
                 "The directory of the test cases to trim.")
                ("output_testcase_dir,o", po::value<std::string>()->required(),
                 "The directory to store the trimmed test cases.")
                ("afl_shm_id,s", po::value<int>()->required(),
                 "The shm id of AFL bitmap. It should already exist in the ipcs.")
                ("afl_map_size,m", po::value<int>()->required(), "The map size of AFL bitmap.")
                ("dsn_name,d", po::value<std::string>()->required(), "The dsn name of the DBMS to run.");

        po::variables_map vm;
        po::store(po::parse_command_line(argc, argv, desc), vm);

        if (vm.count("help")) {
            std::cout << desc << std::endl;
            return 1;
        }

        po::notify(vm);

        auto input_d = vm["input_testcase_dir"].as<std::string>();
        auto output_d = vm["output_testcase_dir"].as<std::string>();
        auto shm_id = vm["afl_shm_id"].as<int>();
        auto map_size = vm["afl_map_size"].as<int>();
        auto dsn_name = vm["dsn_name"].as<std::string>();

        std::vector<std::string> testcases;
        std::vector<std::string> filenames;

        FileUtils::get_testsuite(input_d, testcases, filenames);

        std::vector<UtilsTrim::t_name_testcase_p> name_testcase_ps;

        for (int i = 0; i < (int) testcases.size(); ++i) {
            name_testcase_ps.emplace_back(filenames[i], testcases[i]);
        }

        auto trimmer = UtilsTrim::AFLppTrimmerWithCoverage(name_testcase_ps, dsn_name, shm_id, map_size);
        auto trimmed_testcases = trimmer.trim();

        system(("mkdir -d " + output_d).c_str());

        for (auto const & [name, testcase] : trimmed_testcases) {
            ofstream of(output_d + "/" + name);
            of << testcase;
            of.close();
        }
    } catch (const po::error &e) {
        std::cerr << "ERROR: " << e.what() << std::endl << std::endl;
        std::cerr << "Use --help to see available options." << std::endl;
        return 1;
    }

    return 0;
}