# GRIFFIN 二进制版使用教程

Griffin 二进制版是在没有目标数据库源码，或者不便于对目标数据库源码进行插桩的情况下使用的。该版本的正常运行需要满足以下条件：

 - 测试机器为 x86-64 架构的 linux 系统，最好支持 docker 环境。 
 - 具有目标数据库的二进制可执行文件，架构为 x86-64。目标数据库能够在该测试机器上正常启动。
 - 可以使用 SQL 语句快速清空当前数据库。
 - 目标数据库的可执行文件能够在 QEMU user mode emulation 下正常运行（用于收集覆盖率）。

 建议的配置步骤如下：

## 0. clone
0. clone 下来后进入 dfuzz-griffin 目录

1. clone submodule
```sh
git submodule init
git submodule update
``` 

2. repo 包含大量二进制文件，需要安装 git-lfs 来 clone
```sh
git lfs install
git lfs pull
```
 
## 1. 检查 QEMU 对目标数据库的可执行文件的兼容

QEMU user mode emulation 会使用 QEMU 模拟 CPU，但是该 CPU 会失去很多特性，例如虚拟内存、一些特殊指令集的支持、 Native AIO 等，这些会导致目标数据库的可执行文件无法正常运行。

Griffin 的模糊测试效果非常依赖于代码覆盖率信息。当前的版本还只集成了 QEMU 的二进制fuzzing解决方案，如果目标数据库的二进制文件不能在 QEMU 下正常运行，Griffin 将无法收集到代码覆盖信息，模糊测试将会没有效果。

因此，第一步需要检查目标数据库能否在 QEMU 下正常运行，这是该版本 Griffin 运行的基础。在过去的尝试中，能够正常运行和不能正常运行的数据库大概对半开，
- 可以正常运行的数据库有：MySQL, TiDB, 达梦，神舟通用（关闭 Native AIO）
- 不能正常运行的数据库有：
    - 华腾（binary 中带有 ASAN，但 QEMU 下不支持虚拟内存）
    - 海量（不支持的指令集）
    - MS Sql Server（CPU 特性不支持导致无法启动）
    - Oracle Database （CPU 特性不支持导致无法启动）

在本项目的 `./docker/` 目录下有一个静态链接的可执行文件 `afl-qemu-trace`，我们尝试使用 `afl-qemu-trace` 接管目标可执行文件的启动。如果目标数据库是在 docker 容器中启动的，那么把这个可执行文件拷贝到容器中即可。具体地，假设目标数据库启动的命令中，从可执行文件启动的命令（一般是 bash 脚本的比较靠后一条）是
```bash
/abs/path/to/program_binary arg1 arg2 arg3 ...
```
我们将从可执行文件启动的命令替换为
```bash
/path/to/afl-qemu-trace /abs/path/to/program_binary arg1 arg2 arg3 ...
```
启动脚本的其他地方不需要更改。

修改完成后，执行启动脚本，观察数据库能否正常运行。qemu mode 运行的 overhead 大概是 5 倍，启动可能会变慢许多。如果能正常运行，则可以继续下面的步骤。

## 2. 编译本工具

首先安装依赖

```bash
sudo apt install unixodbc unixodbc-dev odbcinst libboost-serialization-dev libboost-regex-dev libboost-program-options-dev clang-12 llvm-12 lld-12 libpthread-stubs0-dev
```

编译本工具

```bash
mkdir build
cd build
cmake .. -G "Unix Makefiles"
make -j10
```

## 3. 配置 ODBC 环境

GRIFFIN 二进制版使用 ODBC 连接数据库。使用者需要在 `~/.odbc.ini` 目录对 ODBC 进行配置。配置的各项参数和使用的 ODBC Driver 有关。

具体地，以MySQL为例，假设我们要连接的 MySQL 服务器运行在 `localhost:3306` 上，用户名为 root, 密码为 123456，则需要在 `~/.odbc.ini` 中写入如下内容（将 `/path/to/sqlsim` 替换成 sqlsim 文件夹所在的绝对路径）：

```ini
[mysql]
Driver=/path/to/sqlsim/odbc_drivers/mysql-connector-odbc-8.0.31-linux-glibc2.27-x86-64bit/lib/libmyodbc8w.so
PWD=123456
PORT=3306
DATABASE=mysql
USER=root
```

编写完之后，可以尝试使用指令 `isql mysql -v` 来连接指定数据库（isql 是安装 unixodbc 后系统里会带有的命令），检查配置是否正确。如果显示如下内容则表示连接成功：
```
+---------------------------------------+
| Connected!                            |
|                                       |
| sql-statement                         |
| help [tablename]                      |
| quit                                  |
|                                       |
+---------------------------------------+
SQL> 
```

GRIFFIN 在 `./odbc_drivers` 目录下内置了多个数据库的 ODBC Driver 的动态链接库，例如 PostgreSQL 和 MySQL。如果目标数据库支持 PostgreSQL 或者 MySQL 的协议，则可以直接使用这些 ODBC Driver 链接库。

`./docker/docker-config-odbc.ini` 中给出了各个 ODBC Driver 的配置示例。

其中可在 ResetScriptLevel1 设置为重启数据库的命令，ResetTimeoutLevel1 设定为 5000，做到在 5 秒内无响应时自动重启数据库。

## 4. 配置 GRIFFIN 参数

GRIFFIN 的运行需要编写两个重要参数，追加到目标数据库在 `~/.odbc.ini` 的配置当中，一个是数据库清空语句（ResetStmts)，一个是数据库元数据查询语句（MetaQuery）。这些参数会在 GRIFFIN 启动时自动被读取。

ResetStmts 的所设值应当是清空目标数据库所需要执行的SQL语句。通常来讲，清空数据库所需的语句不止一条。但由于 ini 文件中分号（`;`）后的内容会被视作注释，因此这里追加一个参数 ResetStmtSpliter 来表示语句间的分隔符。

以 MySQL 的配置为例。假设我们执行每个测例前，要清空目标数据库 test1，那么，我们首先需要切换到一个闲置数据库 tmp 上，然后将 test1 给 DROP 再 CREATE，最后再切回 test1。这样就完成了数据库的清空。对应的配置如下：
```ini
ResetStmts=create database tmp * use tmp * drop database test1 * create database test1 * use test1
ResetStmtSpliter=*
```

MetaQuery 的所设值应当是一个 SELECT 语句，该 SELECT 语句返回若干三元组 (object_name, object_type, parent_object_name)，来表示如何查询当前数据库中所包含的数据库对象的信息。数据库对象可以是 TABLE, TRIGGER, COLUMN, INDEX, 等等。

以 MySQL 为例，MySQL 可以使用 information_schema.tables 来查询当前数据库中所包含的表名，因此这里使用下列语句来获得所有的表对应的三元组：
```SQL
SELECT table_name AS name, 'TABLE' AS type, '' AS parentname 
FROM information_schema.tables 
WHERE UPPER(table_schema)=(select UPPER(database()))
```

再以 MySQL 为例，MySQL 可以使用 information_schema.columns 来查询当前数据库中所有的列名及其所属的表名，因此这里使用下列语句来获得所有的列对应的三元组，其中三元组的 type 表示该列的数据类型，三元组中的 parentname 表示该列所属表的表名：
```SQL
SELECT column_name as name, column_type as type, table_name as parentname 
FROM information_schema.columns 
WHERE UPPER(table_schema)=(select UPPER(database()))
```

由上，我们可以写出针对 MySQL 数据库的 MetaQuery 参数，并追加到 `~/.odbc.ini` 文件当中。
```ini
MetaQuery=SELECT name, type, parentname FROM (SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT column_name as name, column_type as type, table_name as parentname FROM information_schema.columns WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT trigger_name as name, 'TRIGGER' as type, null as parentname FROM information_schema.triggers WHERE UPPER(trigger_schema)=(select UPPER(database())) UNION SELECT index_name as name, 'INDEX' as type, null as parentname FROM information_schema.statistics WHERE UPPER(table_schema)=(select UPPER(database()))) AS t
```

## 5. 检查 GRIFFIN 参数是否被正确配置

GRIFFIN 参数配置的正确与否直接决定 GRIFFIN 能否运行。本工具编译完成后，可执行文件 `./build/autodriver_odbc_v2` 可以用来对 GRIFFIN 进行一些初步的调试。该可执行程序的参数为 ODBC DSN 的名称。

假设我们现在要调试 MySQL 的配置是否正确，首先我们应当使用 isql 检查好 ODBC，这个在上文提到过。然后再执行下列命令：
```bash
SQLSIM_DEBUG_LEVEL=5 ./build/autodriver_odbc_v2 mysql
```

预期看到的结果应该如下所示：
```bash
[ODBC conn arg] DATABASE=mysql;Description=MySQL Database;Driver=/mnt/jingzhou_workspace/sqlsim/odbc_drivers/mysql-connector-odbc-8.0.31-linux-glibc2.27-x86-64bit/lib/libmyodbc8w.so;PORT=3306;PWD=123456;USER=root
[SUCCESS]Connection was built.
```

然后，我们往命令行中输入如下内容，依次执行清空数据库、新建表、查询元数据的操作。根据命令行的输出来判断是否正确配置了 GRIFFIN：

```
RESET -- 数据库清空指令
EXE create table x (y int); -- 新建表
META  -- 元数据查询
```

期望的输出应该如下。如果输出和下面吻合，则说明GRIFFIN的参数配置正确。其他数据库类似。

```
> RESET
[ODBC Client] odbc client dealloc.
[SUCCESS]Connection was built.
[execute]create database tmp 
EMPTY result.
time cost = 0.711694 ms
[execute] use tmp 
EMPTY result.
time cost = 0.133431 ms
[execute] drop database test1 
EMPTY result.
time cost = 0.520733 ms
[execute] create database test1 
EMPTY result.
time cost = 0.393712 ms
[execute] use test1
EMPTY result.
time cost = 0.214422 ms
[execute]
[ERROR MESSAGE] HY000 * 1065 * [MySQL][ODBC 8.0(w) Driver][mysqld-8.0.31]Query was empty * 
EMPTY result.
time cost = 0.142801 ms


> EXE create table x (y int);
[execute]  create table x (y int);
EMPTY result.
time cost = 3.31828 ms
[execute SUCCESS]Execution success.


> META
(,TABLE,x)(x,INT,y)
```

## 6. 检查AFL++的运行情况
模糊测试使用 AFL++ 进行。首先我们测试AFL++能否正常执行。以MySQL为例，首先执行如下命令：
```bash
export AFL_CUSTOM_MUTATOR_LIBRARY=./build/custom_mutator/libprint_shmid.so
./build/aflpp_dependencies/AFLplusplus/bin/afl-fuzz -i ./input-set/duckdb/ -o /tmp/out -t 100000 -- ./build/autodriver_odbc_v5_aflpp mysql
```

执行后，AFL++会暂停，并输出类似于下面的内容：
```
__AFL_SHM_ID=360464, please set the shm id to this number when start afl-qemu-trace.
Input [Y/y] to represent you set the shm id successfully, the other chars for failure.
```

接下来，我们需要重启数据库，注意，重启数据库时需要用 afl-qemu-trace 接管（前文已经提到），并且将环境变量 __AFL_SHM_ID 设置成该值。

或者带着 __AFL_SHM_ID 环境变量启动使用 AFL++ 插桩编译的数据库，并且将环境变量 __AFL_SHM_ID 设置成该值。

docker 环境则更加特殊。我们需要将 docker 容器下的 shared memory 和主机进行共享，因此容器在创建时需要使用 `--ipc=host` 的参数。

当数据库按如上方式启动后，我们再回到 AFL++ 的界面，输入 y 来继续模糊测试。如果各个测例的 map size 是一个大于 100 的值，则 AFL++ 的执行应当就是足够正常的。

## 7. 执行模糊测试
AFL++ 如果也能正常运行了，我们就可以开始正式的模糊测试了。

Griffin 的变异器路径在 ./build/custom_mutator/libmerge_odbc_ver_dynamic.so ，因此我们进行如下配置：

```bash
export AFL_CUSTOM_MUTATOR_LIBRARY=./build/custom_mutator/libprint_shmid.so:./build/custom_mutator/libmerge_odbc_ver_dynamic.so
export AFL_DISABLE_TRIM=1
export AFL_CUSTOM_MUTATOR_ONLY=1
export SQLSIM_DSN_NAME=mysql2 # 这个 DSN 需要和 autodriver_odbc_v5_aflpp 的 DSN 相异，避免 client 之间的干扰。例如，使用另一个数据库名称。
export AFL_CRASH_EXITCODE=88
export SQLSIM_TIMEOUT_MS=1000 
export AFL_FAST_CAL=1

./build/aflpp_dependencies/AFLplusplus/bin/afl-fuzz -i ./input-set/duckdb/ -o /tmp/out -t 100000 -- ./build/autodriver_odbc_v5_aflpp mysql
```

然后像步骤6一样，在启动AFL++后，会有如下的提示信息，
```
__AFL_SHM_ID=360464, please set the shm id to this number when start afl-qemu-trace.
Input [Y/y] to represent you set the shm id successfully, the other chars for failure.
```
根据提示的 __AFL_SHM_ID 值，设置相应的环境变量，在 afl-qemu-trace 的接管下重启数据库。或者带着 __AFL_SHM_ID 环境变量启动使用 AFL++ 插桩编译的数据库。

然后再输入y执行回车，就能够开始 GRIFFIN 模糊测试了。GRIFFIN 会捕捉那些使得 client 断开连接的测例。如果数据库崩溃，需要使用者手动重启数据库。可以考虑写成一个 while 脚本来自动化重启的过程。注意，AFL++ 的 crash 目录下并不全是 crash。那些文件名中带有 `sig:00` 的不是 crash，而是超过了 TIMEOUT 的测例 （如 SQLSIM_TIMEOUT_MS=1000 表示超时设置为 1 秒）。
