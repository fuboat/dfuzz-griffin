#!/bin/bash

# 检查是否提供了输入文件
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <inputfile>"
    exit 1
fi

inputfile=$1

# 获取输入文件的行数
total_lines=$(wc -l < "$inputfile")

# 计算每个小文件应包含的行数
lines_per_file=$((total_lines / 3000))

# 使用split命令进行拆分
split -l "$lines_per_file" "$inputfile" part_

echo "文件已拆分成3000个小文件，前缀为part_"