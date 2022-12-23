# hint
the origin: [Source-based Code Coverage](https://clang.llvm.org/docs/SourceBasedCodeCoverage.html)

# basic steps

compile.
```sh
# Step 1: Compile with coverage enabled.
% clang++ -fprofile-instr-generate -fcoverage-mapping foo.cc -o foo
```

running.
```sh
# Step 2: Run the program.
% LLVM_PROFILE_FILE="foo.profraw" ./foo
export LLVM_PROFILE_FILE="/root/default.profraw%9m%c"
```

raw to data.
```sh
# Step 3(a): Index the raw profile.
% llvm-profdata merge -sparse foo.profraw -o foo.profdata
```

data to report.
```sh
# Step 3(c): Create a coverage summary.
% llvm-cov report ./foo -instr-profile=foo.profdata
```

merge data.
```sh
% llvm-profdata merge -sparse foo1.profraw foo2.profdata -o foo3.profdata
```
# for fuzzer?

我们经常要画覆盖率关于时间的变化情况。但是，llvm-cov 是不包含时序信息的。

对于 AFL 系列，可以根据队列文件的时间戳，来判断 fuzz 器每一时刻的代码覆盖率。

对于 SQLsmith 这类生成型的工具，建议的做法是，
每次只跑某个单位时间
（例如一个小时。由于其为生成型工具，
每次跑的时长对 fuzz 效果影响不大），
并且保证每次跑时把结果导出到不同的 profraw 文件中。
这一点可以通过写脚本自动设置 `LLVM_PROFILE_FILE` 来做到。
然后就可以类似 AFL 系列的做法，
利用 profraw 的文件时间戳来计算各个时刻的代码覆盖率。

## SQLsmith example

```sh
# remember to change the taskset core.
i=1; 
while true; do 
LLVM_PROFILE_FILE="$i".profraw taskset -c 99 ./third_party/sqlsmith/sqlsmith --duckdb=":memory:" --max-queries=1000; 
((++i));
done
```