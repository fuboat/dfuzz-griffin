# 修改 Client 源码，将SQL输出到日志文件

对于 SQLite，在 static int sqlite3Prepare 的声明处 sParse.zTail（有关 pzTail 的部分）添加如下代码：

```c
{ // ADD BY FUBOAT.

static FILE * outf = NULL;

if (outf == NULL)
    outf = fopen("/home/sqlite/log.txt", "a");

// output the value of db pointer in 0xffffffff format to the log file
int n_to_write = sParse.zTail - zSql;
if (n_to_write > 0) {
    fprintf(outf, "<<<<<<<<%p\n", db); 
    // print nBytes bytes of string zSql to the log file
    fprintf(outf, "%.*s\n", n_to_write, zSql);
}

fflush(outf);
}
```