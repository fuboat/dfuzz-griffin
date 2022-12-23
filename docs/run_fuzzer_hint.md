1. 注意控制 fuzzer 和 target 的性能。
例如，SQLsmith 默认可能会用所有的核来跑 SQLite 和 DuckDB 这种嵌入式数据库。可以用 taskset 指令绑定 CPU。