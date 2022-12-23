#include "../include/utils_odbc.hh"

using namespace std;

int main(int argc, char ** argv) {

    if (argc != 2) {
        std::cerr << "Please set $1 as ODBC Data Source Name." << endl;
        exit(1);
    }

    set_debug_verbose_level(0);

    auto dsn = string(argv[1]);
    UtilsODBC::ShellManager shell;
    UtilsODBC::init_shell_manager(dsn, shell, true);
    
    return 0;
}
