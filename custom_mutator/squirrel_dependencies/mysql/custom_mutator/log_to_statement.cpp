#include <fstream>
#include <iostream>

#include <unistd.h>

int main(int argc, char ** argv) {
  if (argc != 3) {
    std::cout << "usage: ./log_to_statement /path/to/log_file /path/to/output_file" << std::endl;
  } else {
    std::ifstream ifs(argv[1]);
    std::ofstream ofs(argv[2]);

    std::string line;

    while (true) {
      sleep(1);

      ifs.clear();

      while (std::getline(ifs, line)) {
	auto pos = line.find("Query");
	
	if (pos != std::string::npos) {
	  pos = line.find_first_not_of(" \t", pos + 5);
	  if (pos != std::string::npos) {
	    ofs << line.data() + pos << ";" << std::endl;
	    ofs.flush();
	  }
	}
      }
    }
  }
}
