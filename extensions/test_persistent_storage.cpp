#include "../include/metadata_persistent_storage_fast.hh"
#include "../include/debug_helper.hh"


int main(int argc, char** argv) {
#define CHECK_RET_SUCCESS(ret_variable)                          \
    {                                                            \
        const auto& ____ret = ret_variable;                      \
                                                                 \
        if (____ret.flag != SUCCESS) {                           \
            std::cerr << "[ERROR] " << ____ret.msg << std::endl; \
            exit(1);                                             \
        }                                                        \
    }

    if (argc != 2) {
        std::cerr << "set $1 as the postgres uri." << std::endl;
        exit(1);
    }
 
    MetadataPersistentStorageFast store;
    MetadataPersistentStorageFast::QueryResult ret;
    const auto & SUCCESS = MetadataPersistentStorageFast::CommonResultFlag::SUCCESS;

    Metadata x;
    x.addMetadataRow(string_to_name(""), string_to_type("TABLE"),
                     string_to_name("tab"));
    x.addMetadataRow(string_to_name(""), string_to_type("TABLE"),
                     string_to_name("tab"));
    x.addMetadataRow(string_to_name(""), string_to_type("TABLE"),
                     string_to_name("tab"));

    std::string testcase = "";
    testcase.push_back('\0');
    testcase.push_back('\0');
    testcase.push_back('a');
    std::vector<std::string> stmts = { "AAA", "BBB" };
    std::vector<Metadata> metadatas = { x, x, x };

    CHECK_RET_SUCCESS(store.init(argv[1]));

    for (int i = 0; i < 1; ++i) {

        if (i % 100 == 0) {
            std::cerr << "i = " << i << std::endl;
        }

        // CHECK_RET_SUCCESS(store.insert_testcase_info(
        //     testcase, std::make_tuple(stmts, metadatas, metadatas, metadatas)));
        auto query_result = store.query_testcase_info(testcase);
        CHECK_RET_SUCCESS(query_result);
        auto& metadatainfo_tuple = query_result.metadatainfo;

        std::cerr << get_debug_for_container(std::get<0>(metadatainfo_tuple))
                  << std::endl
                  << get_debug_for_container(std::get<1>(metadatainfo_tuple))
                  << std::endl
                  << get_debug_for_container(std::get<2>(metadatainfo_tuple))
                  << std::endl
                  << get_debug_for_container(std::get<3>(metadatainfo_tuple))
                  << std::endl;
    }
    return 0;
}