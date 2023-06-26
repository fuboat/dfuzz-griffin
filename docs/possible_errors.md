# reset
1. 磁盘空间不足、系统内存不足，reset 失败
2. reset 脚本中使用了 echo 等指令将内容进行输出，但是 griffin 是会关闭管道的，从而导致 SIGPIPE，脚本中的指令被终止。

