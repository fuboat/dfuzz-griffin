1. Griffin 每个实例在运行结束后会在目录 `/workspace/logSaved` 保存有相应的运行日志，内含有历史运行的 sql 语句和相对应的堆栈信息。
2. 将收集到的 sql 测例放到一个新容器的同一个目录中，例如 `/logs` 目录中。
3. 在新容器中执行 `/workspace/scripts/reproduce_crash/reproduce_crashes.sh /logs` 指令。（需要确保有 `/workspace/scripts/testt` 这个脚本）
4. 如果是 select_only 的模式，则枚举 `/crashes_trim/*` 目录的每个文件 `$x`，执行如下脚本来得到其 final_trim 的版本。
    ```bash
    source /workspace/scripts/base_env.sh
    source /workspace/scripts/env.sh
    set +e
    mkdir -p /crashes_final_trim/

    for x in /crashes_trim/*
    do
        filename="$(basename "$x")"
        echo "$filename"
        SQLSIM_DSN_NAME=dsnForFuzzerSelectOnly /workspace/bld_griffin/custom_mutator/squirrel_dependencies/tester_sqlite test_trim_bf "$x" > /crashes_final_trim/"$filename"
    done
    ```
    单次 trim 可能不准确，甚至可以多次：
    ```bash
    source /workspace/scripts/base_env.sh
    source /workspace/scripts/env.sh
    set +e
    mkdir -p /crashes_final_trim_1/

    for x in /crashes_final_trim/*
    do
        filename="$(basename "$x")"
        echo "$filename"
        SQLSIM_DSN_NAME=dsnForFuzzerSelectOnly /workspace/bld_griffin/custom_mutator/squirrel_dependencies/tester_sqlite test_trim_bf "$x" > /crashes_final_trim_1/"$filename"
    done
    ```
5. 对于 select_only 的模式，还可以进一步枚举 `/crash_final_trim` 中的内容并获得其堆栈信息。具体地，执行如下脚本：
    ```bash
    mkdir -p /final_pocs/
    for x in /crashes_final_trim/*
    do
        pocfile=/final_pocs/"$(basename "$x")"
        test -e "$pocfile" && continue

        mv /workspace/logSaved /workspace/logSavedBackup --backup=numbered
        /workspace/scripts/testt < "$x" || {
            cat "$x"
            echo "/*"
            grep "force_exit_all" -r -h /workspace/logSaved --binary-files=text
            echo "*/"
        } > "$pocfile"

    done
    ```
    同样地也可以二次计算 poc:
    ```bash
    mkdir -p /final_pocs_1/
    for x in /crashes_final_trim_1/*
    do
        pocfile=/final_pocs_1/"$(basename "$x")"
        test -e "$pocfile" && continue

        mv /workspace/logSaved /workspace/logSavedBackup --backup=numbered
        /workspace/scripts/testt < "$x" || {
            cat "$x"
            echo "/*"
            grep "force_exit_all" -r -h /workspace/logSaved --binary-files=text
            echo "*/"
        } > "$pocfile"

    done
    ```
