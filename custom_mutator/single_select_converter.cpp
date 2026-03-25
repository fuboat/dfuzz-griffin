#include <cstdio>
#include <cctype>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <string>
#include <memory>
#include <stdint.h>

// 包含 SQL 转换相关的头文件
#include "../include/select_only/select_only_convert.hh"

#define ENV_SINGLE_SELECT_DIALECT "SQLSIM_SINGLE_SELECT_DIALECT"

// 全局变量存储 SQLConverter 实例
static std::unique_ptr<SQLConverter> g_converter = nullptr;

namespace {

SQLConverter *ensure_converter() {
    if (!g_converter) {
        const char *dialect_env = getenv(ENV_SINGLE_SELECT_DIALECT);
        const std::string dialect = dialect_env ? dialect_env : "standard";

        try {
            g_converter = std::make_unique<SQLConverter>(dialect);
        } catch (const std::exception &e) {
            fprintf(stderr,
                    "Invalid %s=%s: %s\n",
                    ENV_SINGLE_SELECT_DIALECT,
                    dialect_env ? dialect_env : "<unset>",
                    e.what());
            abort();
        }
    }

    return g_converter.get();
}

std::string normalizeInputForConverter(const unsigned char *buf, size_t buf_size) {
    std::string input_sql(reinterpret_cast<const char *>(buf), buf_size);
    std::replace(input_sql.begin(), input_sql.end(), '\0', '\n');
    return input_sql;
}

void trimTrailingWhitespace(std::string &sql) {
    while (!sql.empty() &&
           isspace(static_cast<unsigned char>(sql.back()))) {
        sql.pop_back();
    }
}

std::string serializeCasesForAFL(const std::vector<std::string> &cases) {
  std::string serialized;

    auto append_case = [&serialized](std::string piece) {
        trimTrailingWhitespace(piece);
        if (piece.empty()) {
            return;
        }
        if (piece.back() != ';') {
            piece.push_back(';');
        }
        serialized += piece;
        serialized.push_back('\0');
        serialized.push_back('\n');
    };

  for (const auto &sql_case : cases) {
    append_case(sql_case);
  }

  return serialized;
}

} // namespace

extern "C" void *afl_custom_init(void *afl) {
    // 初始化 SQLConverter，使用环境变量指定的 SQL 方言。
    return ensure_converter();
}

extern "C" size_t afl_custom_post_process(void *data, unsigned char *buf,
                                          size_t buf_size,
                                          unsigned char **out_buf) {
    // 确保转换器已初始化。
    SQLConverter *converter = ensure_converter();

    std::string input_sql = normalizeInputForConverter(buf, buf_size);
    
    try {
        std::vector<std::string> converted_cases =
            converter->processSQLSequenceToCases(input_sql);
        std::string converted_sql = serializeCasesForAFL(converted_cases);

        if (converted_sql.empty()) {
            fprintf(stderr,
                    "[single_select_converter] no projected cases remained after skipping fatal statements; keeping original input\n");
            *out_buf = buf;
            return buf_size;
        }
        
        // 分配新的缓冲区来存储转换后的 SQL
        size_t new_size = converted_sql.length();
        unsigned char *new_buf = static_cast<unsigned char*>(malloc(new_size));
        
        if (!new_buf) {
            // 内存分配失败，返回原始输入
            *out_buf = buf;
            return buf_size;
        }
        
        // 复制转换后的 SQL 到新缓冲区
        memcpy(new_buf, converted_sql.c_str(), new_size);
        *out_buf = new_buf;
        
        return new_size;
        
    } catch (const std::exception& e) {
        // 异常处理：返回原始输入
        fprintf(stderr, "SQL conversion error: %s\n", e.what());
        *out_buf = buf;
        return buf_size;
    } catch (...) {
        // 未知异常：返回原始输入
        fprintf(stderr, "Unknown error during SQL conversion\n");
        *out_buf = buf;
        return buf_size;
    }
}

extern "C" void afl_custom_deinit(void *data) {
    // 清理资源
    g_converter.reset();
}
