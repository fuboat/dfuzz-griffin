#!/usr/bin/env python3

from fuzzywuzzy import process
import pprint

def find_corresponding_strings(s1, s2):
    mapping = {}
    
    s1 = [s.lower() for s in s1]
    
    for string2 in s2:
        # 找到 s1 中与 string2 最相似的字符串
        best_match, score = process.extractOne(string2.lower(), s1)
        
        # 将这个匹配关系存储到映射中
        mapping[string2] = best_match
    
    return mapping


def read_binary_file_and_split(filename):
    with open(filename, 'rb') as file:
        content = file.read()
        # 使用 split 方法按照 \0 字符进行分割
        return [part.decode('ISO-8859-1') for part in content.split(b'\0') if part]

s1 = read_binary_file_and_split('docker/metadata_collector/input-set_with_zero/mysql/id:000004,time:0,execs:0,orig:xb_partition.test')
s2 = read_binary_file_and_split('docker/metadata_collector/input-set/openai_mysql2clickhouse/id:000004,time:0,execs:0,orig:xb_partition.test')

pprint.pprint(find_corresponding_strings(s1, s2), width=1000)
