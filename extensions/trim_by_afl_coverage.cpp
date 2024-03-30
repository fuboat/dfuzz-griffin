//
// Created by root on 3/5/24.
//

#include "utils_trim/trim_via_afl_coverage_one_by_one.hh"
#include "utils_trim/trimmer_enable_braket_check.hh"
#include "utils_trim/trimmer_braket_replace.hh"
#include "utils_trim/trimmer_python.hh"
#include "utils_trim/trimmer_ensembler.hh"

#include <boost/program_options.hpp>
#include <iostream>
#include <boost/format.hpp>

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
                ("dsn_name,d", po::value<std::string>()->required(), "The dsn name of the DBMS to run.")
                ("separate_stmt_mode,S",
                 "Use separate statement mode to trim the test cases. Each statement in test cases will be run separately.")
                ("continue_mode,c", "Continue mode. If the output file already exists, skip it and trim the next one.");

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
        bool separate_stmt_mode = vm.count("separate_stmt_mode");
        bool continue_mode = vm.count("continue_mode");

        std::vector<std::string> testcases;
        std::vector<std::string> filenames;

        FileUtils::get_testsuite(input_d, testcases, filenames);

        std::vector<UtilsTrim::t_name_testcase_p> name_testcase_ps;

        for (int i = 0; i < (int) testcases.size(); ++i) {
            if (!separate_stmt_mode) {
                name_testcase_ps.emplace_back(filenames[i], testcases[i]);
            } else {
                std::vector<std::string> stmts;
                int width = std::to_string(stmts.size()).size();

                split_statements_smart(testcases[i], stmts);

                for (int j = 0; j < (int) stmts.size(); ++j) {
                    auto new_file_name = (boost::format("%s.%0" + std::to_string(width) + "d") % filenames[i] %
                                          j).str();
                    name_testcase_ps.emplace_back(new_file_name, stmts[j]);
                }
            }
        }

        auto tr1 = std::make_shared<UtilsTrim::TrimmerBfEnableBraketCheck>("");
        auto tr2 = std::make_shared<UtilsTrim::TrimmerBraketReplace>("");
        auto tr3 = std::make_shared<UtilsTrim::TrimmerBraketReplace>("", true);
        auto tr4 = std::make_shared<UtilsTrim::TrimmerPython>("", "mysql", "/workspace/source/scripts/python_trimmer",
                                                              "trimmer");

        std::vector<UtilsTrim::TrimmerInterface*> trimmers = {
                tr4.get(),
                tr1.get(),
                tr2.get(),
                tr3.get(),
        };

        auto tr_ensemble = std::make_shared<UtilsTrim::TrimmerEnsembler>("", trimmers);
        auto trimmer = UtilsTrim::AFLppTrimmerWithCoverageOneByOne(tr_ensemble.get(), dsn_name, shm_id, map_size);

        system(("mkdir -p " + output_d).c_str());

        for (auto const & [name, testcase] : name_testcase_ps) {
            auto outfile = output_d + "/" + name;

            // check file existance
            bool check_file_exist = ifstream(outfile).good();
            bool run_but_not_trim = check_file_exist && continue_mode;

            auto trimmed_testcase = trimmer.trim_next_one(testcase, name, run_but_not_trim);

            if (!run_but_not_trim &&trimmed_testcase != trimmer.return_no_newcov_testcase(trimmed_testcase)) {
                ofstream(outfile) << trimmed_testcase;
            }
        }

    } catch (const po::error &e) {
        std::cerr << "ERROR: " << e.what() << std::endl << std::endl;
        std::cerr << "Use --help to see available options." << std::endl;
        return 1;
    }

    return 0;
}