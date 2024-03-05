//
// Created by fuboat on 3/4/24.
//

#include <cstdint>
#include <cstddef>
#include <memory>
#include "trimmer_bruteforce.hh"

using TrimmerType = SquirrelTrimmer::TrimmerBurteForce;

struct AFLppCustomTrimmerBf {
    std::shared_ptr<TrimmerType> trimmer;
    std::string cur_trim_case;
};

extern "C" void *afl_custom_init(void *afl) {
    return (void *) new AFLppCustomTrimmerBf();
}

extern "C" int32_t afl_custom_init_trim(AFLppCustomTrimmerBf *data, uint8_t *buf,
                             size_t buf_size) {

    data->trimmer = std::make_shared<TrimmerType>(std::string((char *) buf, buf_size));
    return 1;
}

extern "C" size_t afl_custom_trim(AFLppCustomTrimmerBf *data, uint8_t **out_buf) {

    data->cur_trim_case = data->trimmer->get_cur_trim_case();
    *out_buf = (uint8_t*) data->cur_trim_case.data();
    return data->cur_trim_case.size();
}

extern "C" int32_t afl_custom_post_trim(AFLppCustomTrimmerBf *data, int success) {
    TrimmerType & trimmer = *data->trimmer;
    success? trimmer.trim_succeed() : trimmer.trim_fail();
    return trimmer.is_trim_done()? 1 : 0;
}

extern "C" void afl_custom_deinit(AFLppCustomTrimmerBf *data) { delete data; }
