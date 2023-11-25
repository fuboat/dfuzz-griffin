# 版本情况
- 本镜像中使用的达梦数据库的版本为：https://download.dameng.com/eco/adapter/DM8/202304/dm8_20230418_x86_rh6_64.zip
- 模糊测试默认的变异模式为：SELECT-single

# 使用说明

## docker 容器创建

1. 导入镜像：`docker load < griffin_dameng_20231116.tar`
2. 创建容器：`docker run --privileged -itd -m 20G --cpus=10 --shm-size=1G --name dameng01 griffin_dameng`

## （补充）环境变量说明

这里的环境变量需要在 container 被创建的时候设置才能生效，例如， `docker run -e SQLSIM_TIMEOUT_MS=2000 -e XXX=xxx ...`

1. **SQLSIM_TIMEOUT_MS**: 单个测例的超时时间设置（单位：毫秒），取决于机器性能，在性能较差的机器上需要相应地设宽。默认值为 1000。
2. **SQLSIM_FUZZ_DSN_TARGET**: 设置测试的模式，默认值为 `dsnForFuzzerSelectOnly`。可选的值有：
    - `dsnForFuzzerSelectOnly`: SELECT-single 模式。**仅执行测例中的 SELECT 语句而忽略其他语句**，因此执行之间不需要清空数据库，SELECT 语句的开销一般也不会太大，速度更快，复现简单。缺点是只能挖掘 单条 SELECT 语句的 bug。
    - `dsnForFuzzer`: 通用的测试模式。会执行变异测例中的所有语句，每个测例之间会清空数据库，因此有着较大的时间开销。再加上 qemu 插桩的时间损耗，会使测试过程极其缓慢 （3测例每秒）。另外，**如果模糊测试变异器使用 Griffin，则必须设置为该模式。**
    - 可以通过改写 `/workspace/configs/odbc.ini` 来调整测试模式的具体细节，或者新增测试模式。这个文件中的 `dsnForFuzzerMutator`, `dsnForFuzzerNoInst`, `dsnForFuzzerSelectOnlyNoInst` 是用于元数据查询和bug复现的，和测试模式无关，无需修改。
3. **AFL_CUSTOM_MUTATOR_LIBRARY**: 默认的模糊测试变异器（默认值为 `/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so`）。可选值有：
    - `/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_mysql.so`: Sedar-Squirrel 的 MySQL 语法变异器。
    - `/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_sqlite.so`: Sedar-Squirrel 的 SQLite 语法变异器。
    - `/workspace/bld_griffin_dynamic/custom_mutator/squirrel_dependencies/libsquirrel_postgres.so`: Sedar-Squirrel 的 PostgreSQL 语法变异器。
    - `/workspace/bld_griffin_dynamic/custom_mutator/libmerge_odbc_ver_dynamic.so`: Griffin 的变异器。Griffin 模式的测试想要出效果的话非常依赖于高质量的官方测例，但通常不具备这样的条件，一般不使用。

另外，`/workspace/seeds` 目录为针对达梦数据库生成的初始种子。如果需要新增、删除初始种子，可以在该目录操作。

## （补充）源码

源码在目录 `/workspace/source` 位置。修改源码后如果需要重新编译，在 `/workspace/bld_griffin` 和 `/workspace/bld_griffin_dynamic` 下重新执行 make 指令。

## 执行模糊测试

1. 进入容器：`docker exec -it dameng01 bash` 。下面的内容如无特殊说明，均为容器内执行的命令
2. 执行模糊测试：`/workspace/scripts/start_all.sh`
3. 查看模糊测试的运行情况：`tmux at -t fuzz`

## 崩溃分析
1. 查看目前已经发现的崩溃日志：`ls -al /workspace/logSaved` 。 如果该文件夹不存在，则代表目前尚未发现崩溃。
    /workspace/logSaved 的目录结构如下：
    ```bash
    |____/workspace/logSaved
      |____id_000017_20230828_12h39m45s
      | |____griffin.log
      |____id_000012_20230826_09h55m03s
      | |____griffin.log
      |____id_000011_20230826_09h55m00s
      | |____griffin.log
      |____id_000013_20230826_09h55m06s
      | |____griffin.log
      |____id_000018_20230828_15h10m18s
        |____griffin.log
    ...
    ``` 
    每个 id 代表一个被发现的崩溃（未去重）。
2. 新建容器：崩溃分析需要在主机上新建一个容器来进行。在主机上执行 `docker run --privileged -itd -m 20G --cpus=10 --shm-size=1G --name dameng_poc griffin_dameng`
3. 拷贝崩溃日志：在主机执行命令，将模糊测试实例中的崩溃日志拷贝到新容器中：
    ```bash
    docker cp dameng01:/workspace/logSaved /tmp/
    docker cp /tmp/logSaved dameng_poc:/
    ```
    拷贝完成后，dameng_poc 容器下会有一个位于根目录的 /logSaved 目录，其内部目录结构与 dameng01 的 /workspace/logSaved 的结构一致。
4. 重跑测例并记录堆栈：因为插桩技术的原因，模糊测试实例中的崩溃日志并不包含详细的堆栈信息，需要在未插桩环境下将崩溃测例重新执行一遍。需要在 dameng_poc 容器下执行如下内容：
    ```bash
    for x in /logSaved/*/griffin.log; do
        cat "$x" | /workspace/scripts/analysis_logs.sh | /workspace/scripts/testt
    done
    ```
    执行完毕后，dameng_poc 容器内的 /workspace/logSaved 目录中会记录带有堆栈信息的崩溃日志。
5. 分析堆栈与去重：进入容器 dameng_poc，执行 `/workspace/scripts/reproduce_crash/reproduce_crashes.sh`，即开始分析堆栈和去重。执行完成后可以在容器里的目录 /pocs 看到根据堆栈去重后的崩溃 PoC。其目录结构形如：
    ```
    /pocs
    |-- xxx
    |-- xxx.~10~
    |-- xxx.~11~
    |-- xxx.~12~
    |-- xxx.~13~
    |-- xxx.~14~
    `-- xxx.~15~
    ```
    其文件内容形如：
    ```sql
    SELECT ( CAST ( '111' AS NUMERIC ) ) GROUP BY ROLLUP ( 'Do' , '' ) 

    /*
    [force_exit_all] #0 0x14e19de (hagr2_dispatch_child_bdta_to_hash_tab_fast_small_grp+0x2ee)
    [force_exit_all] #1 0x14e2078 (hagr2_dispatch_child_bdta_to_hash_tab_fast+0x508)
    [force_exit_all] #2 0x14e87b8 (hagr2_exec_after_fetch+0x1d8)
    [force_exit_all] #3 0x14ea590 (hagr2_exec+0x160)
    [force_exit_all] #4 0x16ae3dd (vm_run_low+0x2dd)
    [force_exit_all] #5 0x16ae900 (vm_run+0x40)
    [force_exit_all] #6 0x16af9fb (vm_run_pln_low+0x20b)
    [force_exit_all] #7 0x16afc2c (vm_run_pln+0x1c)
    [force_exit_all] #8 0x1c184ea (ntsk_process_exec_low+0x27a)
    [force_exit_all] #9 0x1c1cfe0 (ntsk_process_prepare_and_exec+0x170)
    [force_exit_all] #10 0x1c31f78 (ntsk_process_cop+0x1328)
    [force_exit_all] #11 0x1ad0674 (uthr_db_main_for_sess+0x374)
    [force_exit_all] #12 0x7f10f6cfb609 (start_thread+0xd9)
    [force_exit_all] #13 0x7f10f68e9133 (clone+0x43)
    */
    ```
