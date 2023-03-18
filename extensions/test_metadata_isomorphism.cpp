#include "../include/metadata_isomorphism.hh"

int main() {

    Metadata m1;
    Metadata m2;

    m1.addMetadataRow(string_to_name(""), string_to_type("TABLE"), string_to_name("a"));
    m1.addMetadataRow(string_to_name("a"), string_to_type("INT"), string_to_name("b"));

    m1.addMetadataRow(string_to_name(""), string_to_type("TABLE"), string_to_name("x"));
    m1.addMetadataRow(string_to_name("x"), string_to_type("INT"), string_to_name("y"));
    m1.addMetadataRow(string_to_name("x"), string_to_type("INT"), string_to_name("z"));

    m1.addMetadataRow(string_to_name(""), string_to_type("TRIGGER"), string_to_name("tr"));

    m2.addMetadataRow(string_to_name(""), string_to_type("TRIGGER"), string_to_name("trx"));
    m2.addMetadataRow(string_to_name(""), string_to_type("TABLE"), string_to_name("zz"));
    m2.addMetadataRow(string_to_name("zz"), string_to_type("INT"), string_to_name("xx"));

    m2.addMetadataRow(string_to_name(""), string_to_type("table"), string_to_name("cc"));
    m2.addMetadataRow(string_to_name("cc"), string_to_type("int"), string_to_name("bb"));

    m2.addMetadataRow(string_to_name("zz"), string_to_type("int"), string_to_name("yy"));

    using namespace MetadataIsomorphism;

    std::cout << metadata_to_isomorphism_flag(m1) << std::endl;
    std::cout << metadata_to_isomorphism_flag(m2) << std::endl;

    auto m1_tuple = std::make_tuple(m1, m1, m1);
    auto m2_tuple = std::make_tuple(m2, m2, m2);

    std::cout << metadata_to_isomorphism_flag(m1_tuple) << std::endl;
    std::cout << metadata_to_isomorphism_flag(m2_tuple) << std::endl;

    assert(metadata_to_isomorphism_flag(m1_tuple) ==
           metadata_to_isomorphism_flag(m2_tuple));
    
    metadata_add_del_use_t dest;

    MetadataIsomorphism::mapping_metadata(m2_tuple, m1_tuple, dest);

    std::cout << m1 << std::endl;
    std::cout << m2 << std::endl;
    std::cout << std::get<0>(dest) << std::endl;

    return 0;
}