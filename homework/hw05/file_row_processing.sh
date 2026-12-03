#!/bin/bash
# 开启错误处理，遇到错误立即停止
set -e

# 定义变量
input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

# 清空输出文件
> "$output_file"

count=0
# 读取行号
while read -r line_num; do
    # 使用 sed 提取特定行，并追加到输出文件
    sed -n "${line_num}p" "$input_text" >> "$output_file"
    count=$((count + 1))
done < "$rows_file"

echo "Processed $count lines."
