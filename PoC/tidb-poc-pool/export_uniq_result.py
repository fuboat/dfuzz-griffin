#!/usr/bin/python3

unique_bts = "builtin_cast.go:1852\|\
scalar_function.go:155\|\
builtin_op.go:454\|\
builtin_cast.go:1897\|\
expression.go:1342\|\
builtin_compare.go:1563\|\
builtin_op.go:990\|\
builtin_cast.go:1919\|\
builtin_arithmetic.go:647\|\
builtin_arithmetic.go:500\|\
collation.go:371\|\
builtin_compare.go:386\|\
builtin_compare.go:123\|\
collation.go:381\|\
builtin_time.go:3297\|\
builtin_arithmetic.go:908\|\
builtin_string.go:1708\|\
builtin_cast.go:1971\|\
builtin_control.go:741\|\
builtin_string.go:2547\|\
builtin_math.go:124\|\
builtin_math.go:260\|\
builtin_cast.go:2015\|\
builtin_time.go:4087\|\
builtin_time.go:3292\|\
builtin_math.go:650\|\
rule_build_key_info.go:201\|\
rule_build_key_info.go:202".split("\|")

poc_prefix = '''create table students (student_id INT PRIMARY KEY, student_id2 INT, student_id3 INT REFERENCES students);
create table students3(student_id4 INT PRIMARY KEY REFERENCES students, xxxxxxxx TEXT, ttt real);
'''

poc_suffix = ''';
'''

import glob
import xlsxwriter

workbook = xlsxwriter.Workbook('hello.xlsx')
worksheet = workbook.add_worksheet()

sql_file = glob.glob("*.log.sql")
bt_file = glob.glob("*.log.sql.bt")

row = 0

for uniq_bt in unique_bts:
    for bt_f_name in bt_file:
        with open(bt_f_name, 'r') as f:
            bt_f_content = f.read()
            if uniq_bt in bt_f_content:
                # write content to excel

                poc_file_name = bt_f_name[:-3]
                with open(poc_file_name, 'r') as poc_f:
                    poc_f_content = poc_f.read()
                    worksheet.write(row, 0, poc_prefix + poc_f_content + poc_suffix)
                    worksheet.write(row, 1, bt_f_content)
                    row += 1
                    break

workbook.close()