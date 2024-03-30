//
// Created by root on 3/7/24.
//

#include "utils_trim/trimmer_braket_replace.hh"
#include "utils_trim/trimmer_ensembler.hh"
#include "utils_trim/trimmer_python.hh"

#include <iostream>
#include <cassert>

int main() {

    Py_Initialize();

    std::string str = "SELECT ( ( ( ( ( ( ( ( ( ( ( ( ( ST_centroid ( ST_AsWKB ( ( ( boundary ( GEOMETRYCOLLECTION ( ST_GeomFromText ( 'Polygon((0 0, 0 7, 0 0))' ) , ( ( ( ( ( ( ( ( ( multipolygon ( ST_GeomFromText ( 'Polygon((0 0))' ) , ( ( ( ( ( ST_GeometryFromText ( 'Polygon((0 0))' ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) )";

//    UtilsTrim::TrimmerPython trimmer(str, "mysql", "/root/jingzhou_workspace/dfuzz-griffin/scripts/python_trimmer/",
//                                      "trimmer");
    UtilsTrim::TrimmerPython trimmer3(str, "mysql", "/root/jingzhou_workspace/dfuzz-griffin/scripts/python_trimmer/",
                                      "trimmer");
    UtilsTrim::TrimmerPython trimmer4(str, "mysql", "/root/jingzhou_workspace/dfuzz-griffin/scripts/python_trimmer/",
                                      "trimmer");
    UtilsTrim::TrimmerBraketReplace tr1(""), tr2("");
    std::vector<UtilsTrim::TrimmerInterface *> vec = {&tr1, &tr2, &trimmer3, &trimmer4};

    UtilsTrim::TrimmerEnsembler trimmer(str, vec);

    while (!trimmer.is_trim_done()) {
        std::cerr << trimmer.get_cur_trim_case() << std::endl;

        auto testcase = trimmer.get_cur_trim_case();
        int l = 0;
        for (auto c : testcase) {
            if (c == '(') ++l;
            if (c == ')') --l;
            assert(l >= 0);
        }

        assert(l == 0);

        trimmer.trim_fail();
    }

    return 0;
}