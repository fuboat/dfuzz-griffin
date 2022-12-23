#!/bin/bash

grep -L "\
builtin_cast.go:1852\|\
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
WARN\|\
rule_build_key_info.go:201\|\
rule_build_key_info.go:202" ./*.bt