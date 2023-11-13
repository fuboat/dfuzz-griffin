#!/usr/bin/env python3

import numpy as np
import sys

def binary_file_to_uint8_array(file_name):
    with open(file_name, 'rb') as f:
        data = f.read()
    return np.frombuffer(data, dtype=np.uint8)

def uint8_to_bool(uint8_array):
    return uint8_array != 255

def and_bool_arrays(bool_arrays):
    result = np.logical_and.reduce(bool_arrays)
    return result

def or_bool_arrays(bool_arrays):
    result = np.logical_or.reduce(bool_arrays)
    return result

def minus_bool_arrays(bool_arrays):
    if len(bool_arrays) < 2:
        raise ValueError("At least two arrays are needed for 'minus' operation.")
    result = bool_arrays[0]
    for array in bool_arrays[1:]:
        result = np.logical_and(result, np.logical_not(array))
    return result

def non_zero_count(bool_array):
    return np.sum(bool_array)

if __name__ == "__main__":
    if len(sys.argv) < 3 or sys.argv[1] not in ["and", "or", "minus", "show"]:
        print("Usage: script_name.py {and|or|minus|show} <binary_file_path1> [<binary_file_path2> ...]")
        sys.exit(1)

    operation = sys.argv[1]
    file_names = sys.argv[2:]

    bool_arrays = [uint8_to_bool(binary_file_to_uint8_array(f)) for f in file_names]

    # Ensure all boolean arrays are of the same size for operations other than 'show'
    if operation != "show" and not all(arr.size == bool_arrays[0].size for arr in bool_arrays):
        print("All files must have content of the same length for the operations 'and', 'or', and 'minus'.")
        sys.exit(1)

    if operation == "and":
        result = and_bool_arrays(bool_arrays)
        print(np.sum(result))
    elif operation == "or":
        result = or_bool_arrays(bool_arrays)
        print(np.sum(result))
    elif operation == "minus":
        result = minus_bool_arrays(bool_arrays)
        print(np.sum(result))
    elif operation == "show":
        for file_name, array in zip(file_names, bool_arrays):
            print(f"Non-zero count for {file_name}: {non_zero_count(array)}")