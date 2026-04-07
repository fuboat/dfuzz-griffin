# 适配新数据库时，至少要补哪些文件

这份文档只回答一个问题：要把一个新数据库接进 Griffin，并且最终能用标准方式 `start_all.sh` + `run_fuzz.sh` 跑起来，最少需要补哪些文件，哪些文件是按条件补，分别负责什么。

这里不讨论“理论上可以怎么设计”，只按当前仓库实际结构来整理。

## 1. 必需文件

下面这些文件，通常是新数据库适配时必须要有的。

| 路径 | 是否必需 | 作用 |
| --- | --- | --- |
| `docker/<db>/Dockerfile` | 必需 | 构建数据库镜像，并且把 Griffin 二进制、DBMS 本体、ODBC 驱动、脚本、配置都装进去。 |
| `docker/<db>/build.sh` | 必需 | 统一镜像构建入口，供人工构建和 `scripts/run_campaign.sh` 对接。 |
| `docker/<db>/configs/odbc.ini` | 必需 | 定义 DSN。至少要有给 fuzz 驱动用的 DSN，路径、端口、用户名、密码、超时都在这里。 |
| `docker/<db>/scripts/env.sh` | 必需 | 数据库专属环境变量。只放数据库自己的启动参数、重置参数、`start_all.sh` 清理参数、qemu/attach 参数。不要在这里写死 campaign 级变量。 |
| `docker/<db>/scripts/reset_lv1.sh` | 必需 | 轻量 reset。每次 fuzz 过程中数据库状态脏了、连不上了、需要快速恢复时，入口基本都在这里。 |
| `scripts/run_campaign.sh` 中新增 `<db>` 条目 | 必需 | 不加这一层，标准启动链路就不知道这个数据库对应哪个镜像、哪个 build 脚本、哪个 `odbc.ini`。 |

如果你的数据库是“源代码编译型”，`Dockerfile` 里通常还要顺带解决：

- 如何编译 DBMS 本体
- 如何安装或打包 ODBC 驱动。可以手动编译好之后，放到 docker/<db>/libraries 目录下，然后在 Dockerfile 里面 COPY 进去。
- 如何把 Griffin 需要的脚本复制到 `/workspace/scripts/`
- 如何让 `start_all.sh`、`run_fuzz.sh`、`logging_fuzzer_stats.sh` 这些标准入口可以直接用

另外，数据库目录自己的构建结构也要统一：

- `docker/<db>/Dockerfile` 默认以 `docker/<db>/` 作为 build context
- 因此数据库专属资源应按本目录相对路径写 `COPY`
- 推荐统一成：
  - `COPY configs /workspace/configs`
  - `COPY libraries /workspace/libraries`
  - `COPY scripts /workspace/scripts`
  - `COPY seeds /workspace/seeds`
- 不要在数据库自己的 `Dockerfile` 里再写 `COPY ./docker/<db>/...` 这种 repo-root 风格路径

## 2. 强烈建议补的文件

下面这些文件不是所有数据库都强制需要，但绝大多数复杂数据库最后都会补上。

| 路径 | 何时需要 | 作用 |
| --- | --- | --- |
| `docker/<db>/scripts/reset_lv2.sh` | 数据库初始化重、恢复慢、需要全量重建实例时 | 重量级 reset。适合放复杂启动、数据目录重建、bootstrap、全量 kill/restart。 |
| `docker/<db>/scripts/reset_lv3.sh` | 数据库恢复还要再分层时 | 比 `lv2` 更重的兜底恢复。OceanBase 这种复杂系统可能会用到。 |

## 3. QEMU / 官方二进制场景额外需要的文件

如果数据库不是 AFL++ 编译出来的，而是官方二进制、闭源二进制、或者只能用现成产物跑，那通常还要补一套 qemu 路径。

| 路径 | 是否常见 | 作用 |
| --- | --- | --- |
| `docker/<db>/scripts/reset_lv1_qemu_mode.sh` | 常见 | qemu 模式下的轻量 reset。 |
| `docker/<db>/scripts/reset_lv2_qemu_mode.sh` | 常见 | qemu 模式下的重量级 reset。 |
| `docker/<db>/scripts/run_standard_qemu_fuzz_smoke.sh` | 可选 | 先做最小 smoke test，确认 qemu 能启动、能 attach、能拿到覆盖率。 |
| `docker/<db>/scripts/run_official_bin_qemu_crash_smoke.sh` | 可选 | 验证官方二进制在 qemu 下是否真能被追踪。 |
| `docker/<db>/scripts/watch_*_qemu_evidence.sh` | 可选 | 辅助观察 qemu 覆盖率、进程树、证据文件。 |

这类数据库的关键不是“能启动”，而是：

- 必须在正确的 qemu/attach 路径下启动
- 必须确认 AFL 的覆盖率真来自目标二进制
- 必须确认 reset 脚本不会偷偷先起一个没挂在 AFL 路径下的旧进程

## 4. 严格的结构约束

下面这些公共脚本，在数据库目录下不允许再出现同名覆写版本：

- `start_all.sh`
- `run_fuzz.sh`
- `base_env.sh`
- `logrotate_runner.sh`
- `logging_fuzzer_stats.sh`
- `script_after_force_exit.sh`

原因很简单：

- 这些脚本属于 Griffin 的公共执行骨架
- 一旦数据库目录下也放同名版本，就会把结构搞乱
- 最后很容易出现 `/workspace`、镜像拷贝顺序、脚本来源不一致的问题
- 同名覆写还会让排查变得很痛苦，因为你很难第一时间判断容器里实际跑的是哪一份

所以当前结构要求是：

- 公共骨架只保留在 `docker/common/scripts/`
- 数据库目录只放数据库专属脚本，例如 `env.sh`、`reset_lv1.sh`、`reset_lv2.sh`、`reset_lv1_qemu_mode.sh`，等等
- 如果某个公共流程确实需要扩展，就通过环境变量或专用 helper 接入，不要直接复制一份同名脚本

更具体地说：

- `start_all.sh` 的数据库专属清理项，放进 `env.sh`
- `run_fuzz.sh` 相关的数据库专属参数放进 `env.sh`，真正的启动、重绑、reset 动作放进 `reset_lv*.sh` 或数据库专属 helper
- `base_env.sh` 只允许存在于 `docker/common/scripts/`；数据库专属环境变量全部放 `env.sh`
- `logrotate_runner.sh`、`logging_fuzzer_stats.sh`、`script_after_force_exit.sh` 如果要变行为，也应通过公共脚本读取环境变量来扩展，而不是在数据库目录里再放一份

还有一条硬约束：

- 适配数据库时，不允许为了“配通某个数据库”去修改公共驱动或公共库代码
- 典型地，不应该改 `autodriver_odbc_v5_aflpp.cpp`、`src/` 下公共执行逻辑、公共 ODBC 执行路径来迁就单个数据库
- 数据库适配应该通过 `Dockerfile`、`odbc.ini`、`env.sh`、`reset_lv*.sh`、qemu/reset 辅助脚本来完成
- 如果某个数据库只有通过修改公共驱动才能跑通，优先判断为适配方案有问题，而不是去改公共代码

## 5. 每个文件应该写什么

### 5.1 `Dockerfile`

至少要解决这几件事：

- 数据库本体安装或编译
- ODBC 驱动放到镜像里，并确保运行时可加载
- Griffin 的 `/workspace/scripts/`、`/workspace/configs/`、`/workspace/seeds/` 路径齐全
- 默认工作目录、入口脚本、依赖库路径正确
- 如果是 AFL++ 编译型数据库，要明确哪些目标用 `afl-clang-fast` / `afl-clang-fast++`
- 如果是 qemu 模式，要把 `afl-qemu-trace`、`attaching_all_child` 需要的依赖准备好

最小示例，适合“官方二进制 + Griffin 公共骨架”的数据库：

```dockerfile
FROM griffin_base AS griffin_mydb

RUN apt update && apt -y install unixodbc logrotate tmux

COPY --from=griffin_base_ex /workspace /workspace
COPY configs   /workspace/configs
COPY scripts   /workspace/scripts
COPY seeds     /workspace/seeds
COPY libraries /workspace/libraries

ENV GRIFFIN_CONTAINER=1
```

这个例子要表达的不是“照抄”，而是这几个要点：

- 先有 Griffin 基础镜像
- 再把数据库自己的 `configs/`、`scripts/`、`seeds/`、`libraries/` 放到 `/workspace`
- 最终容器里必须存在公共骨架脚本和 Griffin 二进制
- 数据库自己的 `COPY` 应该使用当前目录相对路径，而不是 repo-root 风格路径

如果是 AFL++ 编译型数据库，还要再多一层“数据库源码编译阶段”。最小示例：

```dockerfile
FROM griffin_base AS mydb_src
RUN git clone --depth 1 https://example.com/mydb.git /root/mydb

FROM mydb_src AS mydb_afl
WORKDIR /root/mydb/build
RUN CC=/root/AFLplusplus/afl-clang-fast \
    CXX=/root/AFLplusplus/afl-clang-fast++ \
    cmake .. -DCMAKE_BUILD_TYPE=RelWithDebInfo
RUN make -j"$(nproc)"

FROM griffin_base AS griffin_mydb
COPY --from=mydb_afl /root/mydb/build/mydb_server /workspace/mydb/bin/mydb_server
COPY --from=griffin_base_ex /workspace /workspace
COPY configs /workspace/configs
COPY scripts /workspace/scripts
ENV GRIFFIN_CONTAINER=1
```

常见坑：

- `COPY scripts /workspace/scripts` 和 `COPY --from=griffin_base_ex /workspace /workspace` 的顺序要想清楚。后 copy 的会覆盖前 copy 的同路径文件。
- 不要让数据库自己的 `scripts/` 里出现公共脚本同名文件，否则你以为在跑公共版，实际容器里跑的是数据库版。
- 如果数据库依赖额外 `.so`，要在镜像里把运行时依赖放好，不然 `odbc.ini` 配对了也会在运行期炸。

### 5.2 `build.sh`

职责很单一：

- 用统一方式构建 `griffin_<db>` 镜像
- 不要把复杂逻辑塞进这里
- 需要两阶段构建时，也要把入口保持稳定，避免外部脚本失效

最小示例：

```bash
#!/bin/bash

SCRIPT_DIR=$(dirname -- "$(readlink -f -- "$0")")
cd "$SCRIPT_DIR"/ || exit 1

DOCKER_BUILDKIT=1 docker build \
  $GRIFFIN_DOCKER_PARAMS \
  --target=griffin_mydb \
  -t griffin_mydb \
  -f ./Dockerfile ./
```

如果数据库 Dockerfile 里有多个 target，就把最终 target 名写清楚，不要在这里做复杂分支。

这里隐含的结构要求是：

- `build.sh` 应该先 `cd` 到 `docker/<db>/`
- 然后用 `docker build -f ./Dockerfile ./`
- 这样 `Dockerfile` 里的 `COPY configs`、`COPY scripts` 等相对路径才是稳定的

常见坑：

- `build.sh` 里加一堆条件分支，最后外部脚本根本不知道实际 build 的是哪个 target
- 构建上下文不对，导致 `COPY ...` 找不到文件
- 为了调试图快，临时改了 build 命令但没同步到这里，也没有重新 build，后续 `run_campaign.sh` 又跑回旧逻辑

### 5.3 `configs/odbc.ini`

至少要明确：

- `Driver` 指向哪个 `.so`
- DSN 名称是什么
- host / port / username / password
- 超时是否够大
- 需要专门的 `dsnForFuzzerSelectOnly`，处理单 select 模式

不要写那种只有连接字段的半成品 DSN。这里应该直接给一组完整示例，至少把 reset、健康检查、黑白名单这些字段补齐。

一个更接近真实可用的 MySQL-compatible 三 DSN 示例是：

```ini
[dsnForFuzzer]
Description=MySQL-Compatible Database
Driver=/workspace/libraries/libmyodbc8a.so
PORT=8888
MetaQuery=SELECT name, type, parentname FROM (SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT column_name as name, column_type as type, table_name as parentname FROM information_schema.columns WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT trigger_name as name, 'TRIGGER' as type, null as parentname FROM information_schema.triggers WHERE UPPER(trigger_schema)=(select UPPER(database())) UNION SELECT index_name as name, 'INDEX' as type, null as parentname FROM information_schema.statistics WHERE UPPER(table_schema)=(select UPPER(database()))) AS t
ResetStmts=create database tmp * use tmp * drop database fuck * create database fuck * use fuck
ResetStmtSpliter=*
ResetReconnMode=1
BlackList=((?i)((USE)|(SLEEP)|(SHUTDOWN)|(GRANT)|(GLOBAL)))
DATABASE=mysql
USER=root
ResetTimeoutLevel0=1000
ResetScriptLevel1=/workspace/scripts/reset_lv1.sh 8888 /root/bin_aflpp/usr/local/mysql/bin/mysqld > /dev/null
ResetTimeoutLevel1=10000

[dsnForMutator]
Description=MySQL-Compatible Database
Driver=/workspace/libraries/libmyodbc8a.so
PORT=7777
MetaQuery=SELECT name, type, parentname FROM (SELECT table_name as name, 'TABLE' as type, '' as parentname FROM information_schema.tables WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT column_name as name, column_type as type, table_name as parentname FROM information_schema.columns WHERE UPPER(table_schema)=(select UPPER(database())) UNION SELECT trigger_name as name, 'TRIGGER' as type, null as parentname FROM information_schema.triggers WHERE UPPER(trigger_schema)=(select UPPER(database())) UNION SELECT index_name as name, 'INDEX' as type, null as parentname FROM information_schema.statistics WHERE UPPER(table_schema)=(select UPPER(database()))) AS t
ResetStmts=create database tmp * use tmp * drop database fuck * create database fuck * use fuck
ResetStmtSpliter=*
ResetReconnMode=1
BlackList=((?i)((USE)|(SLEEP)|(SHUTDOWN)|(GRANT)|(GLOBAL)))
DATABASE=mysql
USER=root
ResetTimeoutLevel0=1000
ResetScriptLevel1=/workspace/scripts/reset_lv1.sh 7777 /root/bin_original/usr/local/mysql/bin/mysqld > /dev/null
ResetTimeoutLevel1=10000

[dsnForFuzzerSelectOnly]
Description=MySQL-Compatible Database
Driver=/workspace/libraries/libmyodbc8a.so
PORT=8888
DATABASE=mysql
USER=root

MetaQuery=SELECT '', '', '' WHERE 1=0

ResetStmtsCheck=SELECT 1 %
ResetStmtSpliter=*
ResetStmtSpliterCheck=%

BlackList=((?i)((USE)|(SLEEP)|(SHUTDOWN)|(GRANT)|(GLOBAL)))
whitelist=(?-m)^((?i)(\s*select|\s*with))

ResetTimeoutLevel0=1000
ResetScriptLevel1=/workspace/scripts/reset_lv1.sh 8888 /root/bin_aflpp/usr/local/mysql/bin/mysqld > /dev/null
ResetTimeoutLevel1=10000
```

这三个 DSN 的职责不同：

- `dsnForMutator`
  - 给 mutator / 元信息收集使用
  - 通常连 original 版本端口和 original 二进制
- `dsnForFuzzer`
  - 给普通 fuzz 路径使用
  - 通常连 AFL++ 版本端口和 AFL++ 二进制
- `dsnForFuzzerSelectOnly`
  - 给 single-select / projection-trimmer 路径使用
  - 通常也是 AFL++ 版本端口，但只允许 `SELECT` / `WITH`

这里每个字段都不是装饰。最关键的几类字段如下：

- `MetaQuery=SELECT '', '', '' WHERE 1=0`
  - single-select 场景通常不需要完整 schema 元信息灌入，因此常见做法是返回空 meta
- `MetaQuery=...information_schema...`
  - 普通 `dsnForMutator` / `dsnForFuzzer` 则往往需要完整 schema 元信息
- `ResetStmtsCheck`
  - 数据库还活着时，用什么 SQL 做健康检查
- `ResetStmts`
  - 数据库活着但 schema 脏了时，如何快速清理到可继续 fuzz 的状态
- `ResetStmtSpliterCheck`
  - 健康检查语句的分隔符
- `ResetStmtSpliter`
  - `ResetStmts` 的分隔符
- `ResetReconnMode=1`
  - reset 后要求 driver 重新连接
- `whitelist`
  - 允许真正执行的语句白名单
  - MySQL baseline 的 single-select 常见要求就是只允许 `SELECT` / `WITH`
- `ResetScriptLevel1`
  - 数据库挂掉或健康检查失败时，真正调用哪条 reset/restart 命令
  - 这条命令不是文档示意，实际要能在容器里直接执行成功

对 `ResetScriptLevel1` 的理解要准确：

- 它不是“随便写个占位符”
- 它是 ODBC/driver 在 reset level 1 时真正执行的数据库重启入口
- 所以命令里的端口、二进制路径、重定向，都必须和当前镜像实际布局一致

例如 MySQL 现在的典型写法是：

```ini
ResetScriptLevel1=/workspace/scripts/reset_lv1.sh 8888 /root/bin_aflpp/usr/local/mysql/bin/mysqld > /dev/null
```

这行的含义是：

- 触发 level 1 reset 时，调用公共路径下的 `reset_lv1.sh`
- 把 fuzz 端口 `8888` 传给它
- 把 AFL++ 版本的 `mysqld` 路径传给它
- 标准输出丢弃，避免污染前台

如果数据库是 MySQL-compatible，常见做法是保留三类 DSN：

- `dsnForMutator`
- `dsnForFuzzer`
- `dsnForFuzzerSelectOnly`

这样 mutator、普通 fuzz、single-select baseline 三条路径不会混。

常见坑：

- `Driver` 路径写对了，但依赖库没带齐，最后 unixODBC 报 “file not found”
- DSN 名称和 `env.sh` 里的 `SQLSIM_FUZZ_DSN_TARGET` 不一致
- 端口填了 FE 管理端口，不是真正的 SQL 端口
- 明明要求跑 MySQL baseline，却只配了 `dsnForFuzzer`，没配 `dsnForFuzzerSelectOnly`
- `dsnForMutator` / `dsnForFuzzer` 只写了连接字段，没写 `MetaQuery` / `ResetStmts` / `ResetScriptLevel1`
- `dsnForFuzzerSelectOnly` 只写了连接字段，没写 `whitelist` / `ResetStmtsCheck` / `ResetScriptLevel1`
- `ResetScriptLevel1` 里的路径还是旧镜像路径，容器里实际根本不存在

### 5.4 `scripts/env.sh`

这是适配成败最关键的文件之一。通常要负责：

- 设置数据库专属启动参数
- 声明 AFL 编译型或 qemu 模式各自需要的数据库专属参数
- 承载公共脚本需要读取的数据库专属扩展参数

但这里有一个非常重要的边界：

- `run_campaign.sh` 负责注入 campaign 级别变量
- `env.sh` 负责数据库级别默认值和数据库专属参数
- 所以 `env.sh` 里不能把 campaign 级变量写死覆盖掉

当前应视为“外部 campaign 拥有”的变量，至少包括：

- `AFL_CUSTOM_MUTATOR_LIBRARY`
- `SQLSIM_FUZZ_DSN_TARGET`
- `SQLSIM_TRIM_DSN_NAME`
- `SQLSIM_SINGLE_SELECT_DIALECT`
- `SQLSIM_AFL_MASTER_SLAVE_SETTING`
- `SQLSIM_OFFICIAL_SQUIRREL_DB`
- `SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR`
- `SQLSIM_RUN_FUZZ_CWD`

数据库适配时，推荐做法是：

- `env.sh` 里完全不要写这批变量
- 让 `scripts/run_campaign.sh` 通过 `docker run -e ...` 注入
- 只有在“手工进容器调试且外部没传”的场景下，才考虑在 `env.sh` 里给它们补保守默认值

如果一定要出现，只能这样写：

```bash
export SQLSIM_FUZZ_DSN_TARGET="${SQLSIM_FUZZ_DSN_TARGET:-dsnForFuzzerSelectOnly}"
```

否则外部 `run_campaign.sh` 通过 `docker run -e ...` 传进来的值，到了容器里又会被 `env.sh` 覆盖掉。

很多“跑起来了但行为不对”的问题，最后都出在这里：

- 跑错 baseline
- DSN 名不对
- mutator 链不对
- 单条 `SELECT` 转换参数没对齐
- 公共脚本读取不到数据库专属参数

最小示例：

```bash
#!/bin/bash

[[ -n "${GRIFFIN_CONTAINER:-}" ]] || {
  echo "the script should run in griffin docker container."
  exit 1
}

export SQLSIM_DAMENG_SYSDBA_PWD="${SQLSIM_DAMENG_SYSDBA_PWD:-Sysdba123}"
export OBSERVER_RESET_LOCK_FILE="${OBSERVER_RESET_LOCK_FILE:-/tmp/ob_reset_lv1.lock}"
export OBSERVER_ATTACHING_ALL_CHILD_BIN="${OBSERVER_ATTACHING_ALL_CHILD_BIN:-/workspace/binaries/attaching_all_child}"
```

如果数据库还需要给公共 `start_all.sh` 提供额外清理项，可以继续在这个文件里加：

```bash
export GRIFFIN_START_ALL_EXTRA_NAMES="${GRIFFIN_START_ALL_EXTRA_NAMES:-observer}"
export GRIFFIN_START_ALL_RM_FILES="${GRIFFIN_START_ALL_RM_FILES:-/tmp/oceanbase_afl_main_shmid /tmp/oceanbase_wait_for_shmid.ready}"
```

如果数据库是 qemu 模式，也通常会在这里放：

```bash
export STARROCKS_BE_USE_QEMU="${STARROCKS_BE_USE_QEMU:-1}"
export STARROCKS_ATTACH_BIN="${STARROCKS_ATTACH_BIN:-/workspace/binaries/attaching_all_child}"
export STARROCKS_QEMU_BIN="${STARROCKS_QEMU_BIN:-/workspace/binaries/afl-qemu-trace}"
```

更推荐的做法仍然是：

- 让 `run_campaign.sh` 明确传 campaign 级变量
- `env.sh` 不去碰它们

常见坑：

- campaign 想跑 MySQL baseline，但外层没传 `SQLSIM_SINGLE_SELECT_DIALECT=mysql`
- campaign 用的是 `dsnForFuzzerSelectOnly`，但外层没把 `SQLSIM_TRIM_DSN_NAME` 对齐
- 把复杂 shell 逻辑塞进 `env.sh`，结果每次 `source` 都带副作用
- 直接在 `env.sh` 里启动数据库进程，这是边界错误
- 把 `run_campaign.sh` 本来应该控制的变量在 `env.sh` 里写死，导致外部 `-e` 失效

### 5.5 `scripts/reset_lv1.sh`

职责是“快恢复”，不是“把所有复杂逻辑都塞进来”。

它通常应该做：

- 先把当前实例相关进程杀干净
- 清理 pid/socket/data_dir/临时文件等运行态残留
- 重新初始化最小可用实例
- 重新拉起 level 1 对应的数据库进程
- 等待 DSN 真正恢复可用
- 失败时返回非零，让外层 reset 调度机制决定是否升级到 `reset_lv2.sh`

如果数据库初始化非常复杂，做法也不是改 `autodriver`。`autodriver` 禁止作为数据库适配入口；复杂 bootstrap 只能放数据库自己的 `reset_lv2.sh` 或数据库专属 helper。

最小示例：

```bash
#!/bin/bash

set -euo pipefail

port_to_use="${1:-8888}"
exe_orig="${2:-/root/bin_original/usr/local/mysql/bin/mysqld}"
data_dir="/dev/shm/mysql_dir_${port_to_use}/"
exe_name="my_${port_to_use}"
exe_path="/workspace/fuzzing/${exe_name}"
socket_file="/tmp/mysql_${port_to_use}.socket"
log_err_path="/workspace/logs/griffin.log"

# Entering reset_lv1 already means the current instance is broken or unusable.
# Kill the old runtime first so the new level-1 instance starts from a clean state.
killall -9 mysqld >/dev/null 2>&1 || true
while killall -9 "${exe_name}" >/dev/null 2>&1; do
  sleep 0.3
done

# Clean level-1 runtime artifacts before rebuilding the minimal test instance.
rm -rf "${data_dir}"
mkdir -p "${data_dir}"
rm -f "${socket_file}"

# Recreate the level-1 server image and launch it under the normal tracking path.
ln -sf "${exe_orig}" "${exe_path}"
/root/bin_original/usr/local/mysql/bin/mysqld --initialize-insecure --datadir="${data_dir}" -uroot

setsid /workspace/binaries/attaching_all_child \
  "${exe_path}" \
  --datadir="${data_dir}" \
  --log-error="${log_err_path}" \
  --pid-file=fuckpid.pid \
  --disable-log-bin \
  --mysqlx=0 \
  --socket="${socket_file}" \
  --port="${port_to_use}" \
  -uroot &

# Do not add a second timeout here. Keep retrying until the ODBC/reset layer
# decides this level has failed and should be escalated.
while true; do
  if isql dsnForFuzzerSelectOnly < /dev/null > /dev/null 2>&1; then
    exit 0
  fi
  sleep 1
done
```

这类脚本重点不是“先探活再决定是否重启”，而是：

- 一旦进入 `reset_lv1.sh`，就把已有实例视为 broken
- 必须先杀干净旧进程，再进入下一步
- level 1 只负责拉起一个最小可用的新实例
- 快速恢复不行，就直接返回失败，不要自己跳去执行 `reset_lv2.sh`

这里的分层语义一定要守住：

- `reset_lv1.sh` 只负责 level 1
- `reset_lv2.sh` 只负责 level 2
- 要不要从 level 1 升级到 level 2，应由外层 reset 调度逻辑决定
- 不要在 `reset_lv1.sh` 结尾自己 `exec reset_lv2.sh`

否则很容易出现：

- `reset_lv1.sh` 还没超时返回，外层又调度了一次 `reset_lv2.sh`
- 两个 reset 脚本同时跑，互相杀进程、删目录、抢锁
- 最后问题变成脚本互相冲突，而不是数据库本身的问题

常见坑：

- `reset_lv1.sh` 没有先杀干净旧实例，导致新旧进程并存
- 只杀主进程，不杀包装后的子进程或同名实例，导致端口、socket、data_dir 还被占着
- `reset_lv1.sh` 里直接做完整初始化，导致每次 reset 都极慢
- 没有锁，多个 reset 同时跑时把数据目录互相删坏
- 启动后不等待 DSN 真正可用，只看进程活着就返回
- 在 `reset_lv1.sh` 末尾直接调用 `reset_lv2.sh`，破坏 level 分层

### 5.6 `scripts/reset_lv2.sh`

这里适合放真正重的恢复逻辑：

- 杀干净旧进程
- 重建数据目录
- 初始化 catalog / meta / system db
- 首次启动必须跑的 bootstrap
- 长超时等待
- 最终以正确的 AFL/qemu/attach 方式拉起数据库

OceanBase 这类复杂数据库，复杂启动逻辑应尽量沉到这里，而不是去改公共 `autodriver` 或其他共享执行逻辑。

最小示例：

```bash
#!/bin/bash

set -euo pipefail

pkill -9 -x mydb_server >/dev/null 2>&1 || true
rm -rf /workspace/mydb/store
mkdir -p /workspace/mydb/store

/workspace/mydb/bin/init_store.sh /workspace/mydb/store
/workspace/mydb/bin/start_mydb.sh --store=/workspace/mydb/store >/workspace/logs/mydb_bootstrap.log 2>&1 &

for _ in $(seq 1 120); do
  if isql dsnForFuzzerSelectOnly < /dev/null > /dev/null 2>&1; then
    exit 0
  fi
  sleep 1
done

echo "reset_lv2: database did not become ready in time" >&2
exit 1
```

如果数据库要求“必须带 attach/qemu 才算正确启动”，这里就要把真正的启动命令写成那种形式，而不是先普通起起来再说。

常见坑：

- `reset_lv2.sh` 里先普通起服务，再希望后面 AFL/qemu 去接管，这通常会导致覆盖率链路错
- 删除数据目录时没有串行化保护，两个 reset 同时进来互相踩
- bootstrap 失败了也返回 0，后面所有症状都变成假象

### 5.7 `scripts/reset_lv1_qemu_mode.sh`

这是官方二进制 / 闭源二进制场景里最常见的脚本之一。职责不是“完整初始化”，而是“在 qemu/attach 路径下把目标重新拉起来”。

最小示例：

```bash
#!/bin/bash

set -euo pipefail

pkill -9 -x mydb_server >/dev/null 2>&1 || true

cd /workspace/mydb/bin

if [[ "${__AFL_SHM_ID:-}" =~ ^[0-9]+$ ]]; then
  __AFL_SHM_ID="${__AFL_SHM_ID}" \
    /workspace/binaries/attaching_all_child \
    /workspace/binaries/afl-qemu-trace \
    ./mydb_server >/workspace/logs/mydb_qemu.log 2>&1 &
else
  /workspace/binaries/attaching_all_child \
    /workspace/binaries/afl-qemu-trace \
    ./mydb_server >/workspace/logs/mydb_qemu.log 2>&1 &
fi

while true; do
  if isql dsnForFuzzerSelectOnly < /dev/null > /dev/null 2>&1; then
    exit 0
  fi
  sleep 1
done
```

这个脚本通常会搭配：

- `reset_lv2_qemu_mode.sh`
- `attaching_all_child`
- `afl-qemu-trace`

常见坑：

- 起完 qemu 进程后没有等待 DSN 真正恢复可用
- 真正需要收集覆盖率时，没有把 `__AFL_SHM_ID` 传到目标进程
- 只挂了父进程，实际执行 SQL 的子进程没挂上
- 先用 native 模式起了一个旧进程，qemu 版启动时反而接管不到真正目标

### 5.8 `scripts/reset_lv2_qemu_mode.sh`

这个脚本和普通 `reset_lv2.sh` 的区别在于：它不只负责“重建”，还负责“按 qemu 正确重建”。

最小示例：

```bash
#!/bin/bash

set -euo pipefail

pkill -9 -x mydb_server >/dev/null 2>&1 || true
rm -rf /workspace/mydb/store
mkdir -p /workspace/mydb/store
/workspace/mydb/bin/init_store.sh /workspace/mydb/store

cd /workspace/mydb/bin

__AFL_SHM_ID="${__AFL_SHM_ID:-}" \
  /workspace/binaries/attaching_all_child \
  /workspace/binaries/afl-qemu-trace \
  ./mydb_server >/workspace/logs/mydb_qemu.log 2>&1 &

while true; do
  if isql dsnForFuzzerSelectOnly < /dev/null > /dev/null 2>&1; then
    exit 0
  fi
  sleep 1
done
```

适用场景：

- 原始 store 已损坏
- 需要全量重建系统表
- 旧 qemu 进程已经不可恢复

### 5.9 公共 `start_all.sh`

标准公共版本会起三个 tmux session：

- `logrotate`
- `fuzz`
- `afl_stats_log`

数据库专属清理不要再写一个同名 `start_all.sh`。要做的事情应改成：

- 在 `env.sh` 里设置公共 `start_all.sh` 需要读取的参数
- 或者把更复杂的恢复逻辑放进 `reset_lv1.sh` / `reset_lv2.sh`

最小示例不是数据库专属脚本，而是数据库在 `env.sh` 里提供参数：

```bash
export GRIFFIN_START_ALL_EXTRA_PATTERNS=$'/workspace/binaries/attaching_all_child .*/observer'
export GRIFFIN_START_ALL_EXTRA_NAMES="observer"
export GRIFFIN_START_ALL_RM_FILES="/tmp/oceanbase_afl_main_shmid /tmp/oceanbase_wait_for_shmid.ready"
```

公共 `start_all.sh` 本身不需要数据库再复制一份。

### 5.10 公共 `run_fuzz.sh`

标准公共版本会：

- `source /workspace/scripts/base_env.sh`
- `source /workspace/scripts/env.sh`
- 配 AFL 环境变量
- 最后执行 `afl-fuzz -- /workspace/bld_griffin/autodriver_odbc_v5_aflpp <dsn>`

数据库专属的 prestart、qemu 重绑、启动前 reset，不应该继续放在数据库专属 `run_fuzz.sh` 里，而应该拆去：

- `env.sh`
- `reset_lv1.sh`
- `reset_lv2.sh`
- 必要时新增专用 helper，但不要命名成 `run_fuzz.sh`

最常见的数据库适配动作不是改这个脚本。需要的 campaign 级变量，应由 `run_campaign.sh` 或手工启动命令传入，而不是数据库自己的 `env.sh` 写死。例如：

```bash
bash scripts/run_campaign.sh \
  --dbms mysql \
  --mutator wait-for-shmid \
  --mutator official-squirrel-mysql \
  --mutator single-select \
  --mutator single-select-projection-trimmer \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_TRIM_DSN_NAME=dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=mysql
```

### 5.11 `configs/logrotate.conf`

虽然它不是前面“最少 5 个文件”里列出来的核心适配文件，但只要你要走标准 `start_all.sh`，这个文件实际上也很常见。

最小示例：

```conf
/workspace/logs/*.log {
    rotate 20
    size 10M
    missingok
    copytruncate
    compress
    notifempty
}
```

作用：

- 避免长时间 fuzz 时日志把磁盘打满
- 让公共 `logrotate_runner.sh` 有可执行配置

常见坑：

- 忘了提供这个文件，结果 `logrotate_runner.sh` 一启动就报错
- 没有 `copytruncate`，导致部分数据库日志句柄行为异常

### 5.12 `configs/allowlist.txt`

这个文件不是所有数据库都需要，但在“源码编译型数据库 + 想控制 AFL 插桩范围”时很常见。

它的作用不是 SQL 白名单，而是编译插桩白名单。也就是说，它决定 AFL++ 更偏向插哪些源文件。

最小示例：

```txt
sql/sql_parse.cc
sql/sql_lex.cc
sql/item.cc
sql/item_func.cc
sql/table.cc
mysys/my_malloc.cc
```

常见用途：

- 数据库源码非常大，默认全插桩太慢
- 你只想先聚焦 SQL 前端、parser、planner、executor 某一段
- 某些库文件太多，导致覆盖率密度被稀释

需要注意两件事：

- 这个 `allowlist.txt` 和 `odbc.ini` 里的 `whitelist` 不是一回事
- 前者是“编译时插桩白名单”，后者是“运行时允许执行的 SQL 白名单”

如果你的数据库适配要用到它，通常还要在 `Dockerfile` 或编译命令里明确接上，例如：

```bash
export AFL_LLVM_ALLOWLIST=/workspace/configs/allowlist.txt
```

或者：

```dockerfile
ENV AFL_LLVM_ALLOWLIST=/workspace/configs/allowlist.txt
```

常见坑：

- 以为 `allowlist.txt` 是 SQL allowlist，结果写进去一堆 `SELECT`
- 文件路径写了，但编译命令根本没读 `AFL_LLVM_ALLOWLIST`
- 白名单写得过窄，把真正执行 SQL 的核心路径排除掉了

## 6. 公共脚本读取的环境变量

这一节很重要。数据库适配时，很多人只知道“把变量写进 `env.sh`”，但不知道公共脚本到底会读哪些变量，也不知道每个变量怎么写才对。

下面按公共脚本分开解释。

### 6.1 公共 `start_all.sh`

这条链当前会读取这些环境变量：

| 变量名 | 读取位置 | 含义 | 常见写法示例 |
| --- | --- | --- | --- |
| `GRIFFIN_CONTAINER` | `start_all.sh` | 标记当前脚本运行在 Griffin 容器内。没有它脚本会直接拒绝执行。 | `export GRIFFIN_CONTAINER=1` |
| `GRIFFIN_START_ALL_EXTRA_PATTERNS` | `start_all.sh` | 额外需要 `pkill -f` 的进程匹配串。每行一个 pattern。适合杀包装器命令行。 | 见下面 OceanBase 例子 |
| `GRIFFIN_START_ALL_EXTRA_NAMES` | `start_all.sh` | 额外需要 `pkill -x` 的进程名。适合杀固定进程名。空格分隔。 | `export GRIFFIN_START_ALL_EXTRA_NAMES=\"observer\"` |
| `GRIFFIN_START_ALL_RM_FILES` | `start_all.sh` | 启动前顺手删掉的临时文件。空格分隔。 | `export GRIFFIN_START_ALL_RM_FILES=\"/tmp/a /tmp/b\"` |
| `GRIFFIN_START_ALL_RM_DIRS` | `start_all.sh` | 启动前顺手删掉的目录或 glob。空格分隔。 | `export GRIFFIN_START_ALL_RM_DIRS=\"/workspace/fuzzing/fuzz_out_dir/default /workspace/fuzzing/fuzz_out_dir/default.*\"` |

需要注意的点：

- `GRIFFIN_START_ALL_EXTRA_PATTERNS` 是“按行切分”，不是按空格切分
- `GRIFFIN_START_ALL_EXTRA_NAMES`、`GRIFFIN_START_ALL_RM_FILES`、`GRIFFIN_START_ALL_RM_DIRS` 是“按空格切分”
- 这些变量应该在数据库自己的 `env.sh` 里设置，而不是去复制一份数据库专属 `start_all.sh`

OceanBase 的写法示例：

```bash
export GRIFFIN_START_ALL_EXTRA_PATTERNS=$'/workspace/binaries/attaching_all_child .*/observer'
export GRIFFIN_START_ALL_EXTRA_NAMES="observer"
export GRIFFIN_START_ALL_RM_FILES="/tmp/oceanbase_afl_main_shmid /tmp/oceanbase_wait_for_shmid.ready"
export GRIFFIN_START_ALL_RM_DIRS="/workspace/fuzzing/fuzz_out_dir/default /workspace/fuzzing/fuzz_out_dir/default.* /workspace/fuzzing/fuzz_out_dir/default_*"
```

StarRocks 当前如果只需要公共清理，就完全不用设置这组变量。

### 6.2 公共 `base_env.sh`

这条脚本会给整条 fuzz 链路提供默认值。数据库不应该复制它，但需要知道它读哪些变量。

| 变量名 | 含义 | 默认值 | 什么时候需要改 |
| --- | --- | --- | --- |
| `GRIFFIN_CONTAINER` | 容器内运行标记 | 由 Dockerfile 或公共入口补成 `1` | 所有 Griffin 容器都要有 |
| `GRIFFIN_AFLPP_PATH` | AFL++ 二进制目录 | `/workspace/binaries/AFLplusplus_modified/` | 不允许修改 |
| `GRIFFIN_LOG_PATH` | Griffin 主日志文件 | `/workspace/logs/griffin.log` | 不允许修改 |
| `GRIFFIN_INPUT_PATH` | AFL 输入种子目录 | `/workspace/seeds/` | 不允许修改 |
| `GRIFFIN_OUTPUT_PATH` | AFL 输出目录 | `/workspace/fuzzing/fuzz_out_dir/` | 不允许修改 |
| `SQLSIM_TESTCASE_OUTPUT_PATH` | testcase 输出路径 | 跟 `GRIFFIN_LOG_PATH` 一样 | 不允许修改 |
| `SCRIPT_AFTER_FORCE_EXIT` | force-exit 后执行的公共收尾脚本 | `/workspace/scripts/script_after_force_exit.sh` | 不允许修改 |
| `OUTPUT_PATH_OF_FORCE_EXIT` | force-exit 输出路径 | 跟 `GRIFFIN_LOG_PATH` 一样 | 不允许修改 |
| `AFL_MAP_SIZE` | AFL bitmap 大小 | `8388608` | 目标二进制边数更多时 |

数据库适配时，重点是理解这些默认值由公共脚本提供，而不是再写一份数据库专属 `base_env.sh`。大多数数据库适配不需要动这一层。

### 6.3 公共 `run_fuzz.sh`

这条脚本会读取下面这批变量。很多数据库接入问题，本质上就是这些变量没配对。

| 变量名 | 含义 | 默认值 | 示例 |
| --- | --- | --- | --- |
| `AFL_CUSTOM_MUTATOR_LIBRARY` | mutator 链 | `libmerge_odbc_ver_dynamic.so` | `export AFL_CUSTOM_MUTATOR_LIBRARY=\"/a.so;/b.so;/c.so\"` |
| `SQLSIM_FUZZ_DSN_TARGET` | fuzz 时真正使用的 DSN | `dsnForFuzzer` | `export SQLSIM_FUZZ_DSN_TARGET=dsnForFuzzerSelectOnly` |
| `SQLSIM_DSN_NAME` | mutator/trim 阶段 DSN | `dsnForMutator` | 一般不用显式改 |
| `SQLSIM_TIMEOUT_MS` | 单次执行超时 | `1000` | `export SQLSIM_TIMEOUT_MS=3000` |
| `SQLSIM_AFL_MASTER_SLAVE_SETTING` | AFL 主从参数 | `-M default` | `export SQLSIM_AFL_MASTER_SLAVE_SETTING=\"-S worker1\"` |
| `SQLSIM_RUN_FUZZ_CWD` | 启动 `afl-fuzz` 前切换的工作目录 | 空 | `export SQLSIM_RUN_FUZZ_CWD=/workspace/starrocks/current/be` |
| `NO_AFL_SHUFFLE_QUEUE` | 禁止自动设置 `AFL_SHUFFLE_QUEUE=1` | 空 | `export NO_AFL_SHUFFLE_QUEUE=1` |
| `SQLSIM_OFFICIAL_SQUIRREL_DB` | 官方 Squirrel 数据库类型 | 空 | `export SQLSIM_OFFICIAL_SQUIRREL_DB=mysql` |
| `SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR` | 官方 Squirrel 根目录 | 空 | `export SQLSIM_OFFICIAL_SQUIRREL_MUTATOR_DIR=/workspace/.../squirrel_original/squirrel` |
| `SQUIRREL_CONFIG` | 手工指定 raw Squirrel 配置文件 | 空 | `export SQUIRREL_CONFIG=/tmp/config_mysql.yml` |

公共 `run_fuzz.sh` 自己还会强制设置一些值：

- `AFL_DISABLE_TRIM=1`
- `AFL_CUSTOM_MUTATOR_ONLY=1`
- `AFL_CRASH_EXITCODE=88`
- `AFL_FAST_CAL=1`
- `AFL_NO_AFFINITY=1`

所以数据库适配时，不要再在数据库目录里复制一个 `run_fuzz.sh` 去重复设置这些默认值。

这批变量的 ownership 也要分清：

- 如果是通过 `run_campaign.sh` 启动 campaign，这些值通常应该由 `run_campaign.sh` 传入
- `env.sh` 不应直接硬编码覆盖
- 数据库只在确实需要“默认值”时，才使用 `${VAR:-default}` 形式补一个保守缺省

MySQL baseline 风格的常见 campaign 传参示例：

```bash
bash scripts/run_campaign.sh \
  --dbms mysql \
  --mutator official-squirrel-mysql \
  --mutator single-select \
  --mutator single-select-projection-trimmer \
  --dsn-target dsnForFuzzerSelectOnly \
  -e SQLSIM_TRIM_DSN_NAME=dsnForFuzzerSelectOnly \
  -e SQLSIM_SINGLE_SELECT_DIALECT=mysql
```

如果不用 `run_campaign.sh`，而是手工进容器跑，这时你才需要自己 export 这些变量。

### 6.4 公共 `logrotate_runner.sh`

它目前只读取一个前提条件：

| 变量名 | 含义 | 说明 |
| --- | --- | --- |
| `GRIFFIN_CONTAINER` | 容器内运行标记 | 没有就拒绝执行 |

它默认直接读取 `/workspace/configs/logrotate.conf`。这意味着：

- 适配数据库时要补 `docker/<db>/configs/logrotate.conf`
- 不要再写数据库专属 `logrotate_runner.sh`

### 6.5 公共 `logging_fuzzer_stats.sh`

它只依赖公共目录结构，不读取数据库专属变量。默认行为是：

- 前 600 秒每秒采一份 `fuzzer_stats`
- 之后每分钟采一份
- 输出到 `/workspace/fuzzerStatLogging/`

所以数据库适配时，不需要再复制一份同名脚本。

### 6.6 公共 `script_after_force_exit.sh`

它也几乎不读数据库专属变量。默认行为是：

- 清掉 `LD_PRELOAD` / `LD_LIBRARY_PATH`
- 把 `/workspace/logs/*` 拷到 `/workspace/logSaved/id_xxx_timestamp/`
- 清空当前 `/workspace/logs/*`

这意味着：

- 它只处理当前公共日志目录下已经存在的内容
- 数据库适配不要因为某个数据库想多存一点东西，就去改这个公共脚本
- 数据库专属取证应放到独立分析脚本里，不要动 `script_after_force_exit.sh`

### 6.7 `env.sh` 应该怎么写

推荐思路不是“把所有逻辑堆在一个大文件里”，而是按职责放变量：

1. 连接和 ODBC 相关变量
2. `start_all.sh` 读取的清理变量
3. `reset_lv1.sh` / `reset_lv2.sh` 读取的恢复变量
4. qemu 模式相关变量

一个更像样的示例：

```bash
#!/bin/bash

export GRIFFIN_START_ALL_EXTRA_PATTERNS="${GRIFFIN_START_ALL_EXTRA_PATTERNS:-$'/workspace/binaries/attaching_all_child .*/observer'}"
export GRIFFIN_START_ALL_EXTRA_NAMES="${GRIFFIN_START_ALL_EXTRA_NAMES:-observer}"
export GRIFFIN_START_ALL_RM_FILES="${GRIFFIN_START_ALL_RM_FILES:-/tmp/oceanbase_afl_main_shmid /tmp/oceanbase_wait_for_shmid.ready}"

export OBSERVER_RESET_LOCK_FILE="${OBSERVER_RESET_LOCK_FILE:-/tmp/ob_reset_lv1.lock}"
export OBSERVER_ATTACHING_ALL_CHILD_BIN="${OBSERVER_ATTACHING_ALL_CHILD_BIN:-/workspace/binaries/attaching_all_child}"
export STARROCKS_ATTACH_BIN="${STARROCKS_ATTACH_BIN:-/workspace/binaries/attaching_all_child}"
export STARROCKS_QEMU_BIN="${STARROCKS_QEMU_BIN:-/workspace/binaries/afl-qemu-trace}"
```

反例是这种：

- 在 `env.sh` 里直接写长循环、轮询、后台进程编排
- 在 `env.sh` 里做真正的数据库启动
- 在 `env.sh` 里硬编码 `AFL_CUSTOM_MUTATOR_LIBRARY`、`SQLSIM_FUZZ_DSN_TARGET`、`SQLSIM_TRIM_DSN_NAME`
- 为了传一个变量就再复制公共 `run_fuzz.sh`

`env.sh` 应该负责“声明参数”，不应该变成第二个 orchestrator。

## 7. 推荐的适配顺序

按这个顺序推进，返工最少：

1. 先把数据库本体在容器里手工启动成功。
2. 再把 ODBC 打通，确认 `select 1` 能执行。
3. 再补 `env.sh` 和 `odbc.ini`，确认用正确 DSN 能走通 `autodriver`。
4. 再写 `reset_lv1.sh` / `reset_lv2.sh`，确认标准 reset 链能恢复实例。
5. 再接进 `start_all.sh` / `run_fuzz.sh` 标准链路。
6. 最后再看覆盖率是否真的来自目标二进制，而不是“表面在跑”。 

不要一开始就反复改 Dockerfile 重建整个镜像。先在容器里把流程调通，再固化进 Dockerfile，效率高很多。

## 8. 这次适配过程中反复踩到的坑

### 8.1 缺配置时不要偷偷 fallback

例如 `logrotate.conf`、ODBC 驱动路径、关键 env，如果缺了就应该直接报错。静默 fallback 很容易把问题藏起来，最后变成“在跑，但其实跑错配置”。

### 8.2 “数据库能启动”不等于“覆盖率链路是对的”

经常会出现：

- 数据库先被普通方式起起来了
- 后面 AFL / qemu 只是附着在外层脚本上
- 真正的目标二进制没被覆盖率链路接管

所以必须区分：

- 能不能启动
- 能不能以正确的 AFL / qemu / `attaching_all_child` 路径启动

### 8.3 多进程数据库要考虑子进程 attach

像 OceanBase、StarRocks、Dameng 这种，经常不是一个简单单进程模型。父进程被挂上不代表真正执行 SQL 的子进程被挂上了。

需要明确：

- 必须要用 `attaching_all_child`
- 目标进程是否会 fork / exec
- AFL/qemu 是否真的跟到了最终执行 SQL 的那个进程

### 8.4 适配数据库不要修改 `autodriver`

`autodriver` 的职责是喂 SQL、收状态、配合 AFL。它是公共驱动，不是数据库适配层。

适配数据库时，禁止通过修改 `autodriver` 来解决问题。尤其不应为了单个数据库去往里面塞这些逻辑：

- 长时间等待数据库 bootstrap
- 通过中间文件同步复杂 reset 状态
- 代替 reset 脚本做数据库编排

这些逻辑都应该放到数据库自己的 `reset_lv2.sh`、`reset_lv1_qemu_mode.sh`、`reset_lv2_qemu_mode.sh` 或其他数据库专属 helper 中。

这里不要把语义理解成“实在不行也可以去改一下 `autodriver`”。正确理解只有一句话：

- 配数据库时，不允许改 `autodriver`

更直接地说：

- `autodriver` 不是数据库适配入口
- 配数据库时，不允许改 `autodriver`
- 文档里如果出现“不要把某某逻辑塞进 autodriver”，语义应理解为“禁止通过修改 autodriver 来适配数据库”

### 8.5 不要复制公共脚本到数据库目录

这次已经反复踩过：

- `start_all.sh`
- `run_fuzz.sh`
- `base_env.sh`
- `logrotate_runner.sh`
- `logging_fuzzer_stats.sh`
- `script_after_force_exit.sh`

这些公共脚本一旦被数据库目录复制一份同名版本，就会马上引出两个问题：

- 结构上很难判断当前容器里跑的是哪一份
- 数据库专属逻辑会不断往公共骨架里渗透，最后整套系统失去边界

正确做法是：

- 保持这些名字只在 `docker/common/scripts/` 下存在
- 数据库专属逻辑只写进 `env.sh`、`reset_lv*.sh`、`reset_lv*_qemu_mode.sh` 或专用 helper

### 8.6 reset 脚本里不要偷偷起“无覆盖率”的预热进程

比如为了“先把数据库起起来”而单独起一个普通进程，这通常会污染现场：

- 后面 AFL/qemu 接管不到真正进程
- 旧进程没杀干净，新的覆盖率链路失效
- 看起来服务可用，但覆盖率始终不对

### 8.7 broad kill helper 很危险

像按脚本名一刀切 `pkill`、`kill_samename_script.sh` 这类写法，很容易误杀自己、误杀 tmux、误杀 reset 链中的其他进程。没有足够理由，不要加这种 helper。

### 8.8 ODBC 连通性必须单独验证

至少要确认：

- `odbc.ini` 的 `Driver` 路径真存在
- 运行时依赖库可加载
- DSN 名和 `env.sh` 里使用的名字一致
- 用同一套环境变量时 `select 1` 真能执行成功

### 8.9 baseline 配置很容易跑错

特别是 StarRocks / OceanBase 这种方言接近 MySQL 的数据库，用户往往要求直接复用 MySQL baseline。

这时要重点核对：

- 是否真的用的是 MySQL baseline 的 mutator 配置
- 是否用了单 `SELECT` 转换链
- `SQLSIM_SINGLE_SELECT_BACKEND` 是否对齐
- DSN target 是否是预期那个

### 8.10 诊断日志不要默认刷屏

额外 ODBC 诊断信息有用，但默认就大量输出会污染 tmux 和 AFL 前台。能加开关就加开关；如果必须常驻，就至少保证输出足够克制。

## 9. 最小落地检查清单

新数据库接完后，至少要逐项确认：

- `docker/<db>/build.sh` 能构建出镜像
- `scripts/run_campaign.sh` 能识别 `<db>`
- 容器里 ODBC `select 1` 成功
- `start_all.sh` 能起 tmux 的 `fuzz` 窗口
- `reset_lv1.sh` 失效时能自动走到 `reset_lv2.sh`
- 目标二进制确实在 AFL 或 qemu 的覆盖率路径下运行
- `fuzzer_stats`、`logSaved`、数据库自身日志三者能互相对上

如果这几条还没全打通，就不要说“这个数据库已经适配好了”。
