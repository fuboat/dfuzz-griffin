#include <iostream>
#include <string>
#include <cstring>

// 声明 AFL++ custom mutator 函数
extern "C" {
    void *afl_custom_init(void *afl);
    size_t afl_custom_post_process(void *data, unsigned char *buf, size_t buf_size, unsigned char **out_buf);
    void afl_custom_deinit(void *data);
}

int main() {
    // 测试 SQL 输入
    std::string test_sql = R"(
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(255)
);

INSERT INTO users (id, name, email) VALUES (1, 'John Doe', 'john@example.com');
INSERT INTO users (id, name, email) VALUES (2, 'Jane Smith', 'jane@example.com');

SELECT * FROM users WHERE id = 1;
)";

    // 初始化 custom mutator
    void *data = afl_custom_init(nullptr);
    if (!data) {
        std::cerr << "Failed to initialize custom mutator" << std::endl;
        return 1;
    }

    // 准备输入缓冲区
    unsigned char *input_buf = const_cast<unsigned char*>(reinterpret_cast<const unsigned char*>(test_sql.c_str()));
    size_t input_size = test_sql.length();
    unsigned char *output_buf = nullptr;

    // 调用 post_process 函数
    size_t output_size = afl_custom_post_process(data, input_buf, input_size, &output_buf);

    if (output_buf && output_size > 0) {
        std::cout << "=== Original SQL ===" << std::endl;
        std::cout << test_sql << std::endl;
        std::cout << "\n=== Converted SQL ===" << std::endl;
        std::cout << std::string(reinterpret_cast<const char*>(output_buf), output_size) << std::endl;
        
        // 释放输出缓冲区
        free(output_buf);
    } else {
        std::cerr << "Post-process failed or returned empty result" << std::endl;
    }

    // 清理资源
    afl_custom_deinit(data);

    return 0;
}
