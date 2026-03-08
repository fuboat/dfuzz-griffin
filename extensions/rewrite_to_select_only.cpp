#include "../include/select_only/select_only_convert.hh"

// Main function
int main(int argc, char *argv[]) {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);
  
    // Default configuration
    string dialect = "standard";
    string inputFile = "";
    string inputDir = "";
    bool isStdinMode = true;
    bool warningOnly = false;
  
    // Parse command line arguments
    for (int i = 1; i < argc; i++) {
      string arg = argv[i];
      if (arg == "--dialect" && i + 1 < argc) {
        dialect = argv[i + 1];
        i++;
      } else if (arg.substr(0, 10) == "--dialect=") {
        dialect = arg.substr(10);
      } else if (arg == "-i" && i + 1 < argc) {
        inputFile = argv[i + 1];
        isStdinMode = false;
        i++;
      } else if (arg == "-d" && i + 1 < argc) {
        inputDir = argv[i + 1];
        isStdinMode = false;
        i++;
      } else if (arg == "-w") {
        warningOnly = true;
      }
    }
  
    try {
      // Create converter with specified dialect
      SQLConverter converter(dialect);
    
      // if (isStdinMode) {
      //   // Process input from standard input
      //   string input((istreambuf_iterator<char>(cin)), istreambuf_iterator<char>());
      //   string result = converter.processSQLSequence(input, "", warningOnly);
      //   if (!result.empty())
      //     cout << result;
      // } else 
      
      if (!inputFile.empty()) {
        // Process single file
        ifstream file(inputFile);
        if (!file.is_open()) {
          cerr << "Error: Cannot open file " << inputFile << "\n";
          return 1;
        }
        string input((istreambuf_iterator<char>(file)),
                     istreambuf_iterator<char>());
        file.close();
        string result = converter.processSQLSequence(input, inputFile, warningOnly);
        if (!result.empty())
          cout << result;
      } else if (!inputDir.empty()) {
        // Process all files in directory
        try {
          vector<path> allFiles;
          for (const auto &entry : directory_iterator(inputDir)) {
            if (entry.is_regular_file()) {
              allFiles.push_back(entry.path());
            }
          }
    
          // Sort files by name for consistent ordering
          sort(allFiles.begin(), allFiles.end());
    
          bool firstOutput = true;
          for (size_t i = 0; i < allFiles.size(); ++i) {
            ifstream file(allFiles[i]);
            if (!file.is_open()) {
              cerr << "Warning: Cannot open file " << allFiles[i] << "\n";
              continue;
            }
            string input((istreambuf_iterator<char>(file)),
                         istreambuf_iterator<char>());
            file.close();
    
            string result = converter.processSQLSequence(
                input, allFiles[i].filename().string(), warningOnly);
            if (!result.empty()) {
              if (!firstOutput) {
                cout << "\n-- ========================================\n\n";
              }
              cout << result;
              firstOutput = false;
            }
          }
    
          if (allFiles.empty()) {
            cerr << "Error: No files found in directory " << inputDir << "\n";
            return 1;
          }
        } catch (const filesystem_error &e) {
          cerr << "Error accessing directory " << inputDir << ": " << e.what()
               << "\n";
          return 1;
        }
      } else {
        // Show usage information
        cerr << "Usage: " << argv[0] << " [OPTIONS]\n";
        cerr << "  --dialect DIALECT  : Specify dialect (standard, mysql, postgresql)\n";
        cerr << "  -i FILE           : Process single file\n";
        cerr << "  -d DIRECTORY      : Process all files in directory\n";
        cerr << "  -w                : Only output warnings, suppress SQL output\n";
        cerr << "  (no args)         : Read from stdin\n";
        return 1;
      }
    } catch (const exception &e) {
      cerr << "Error: " << e.what() << "\n";
      return 1;
    }
  
    return 0;
  }
  
