#!/bin/python3

import getopt
import sys
import os
import tempfile
import shutil
import subprocess
import signal

temp_dir = None

def main(argv):

    testcase_dir = None
    output_dir = None
    target_binary = None
    meta_track = False

    def usage():
        print(argv[0] + " --testcase_dir=dir1 --output_dir=dir2 --target_binary=bin1")
        sys.exit(1)

    try:
        opts, args = getopt.getopt(argv[1:],"l:o:",["testcase_dir=", "output_dir=", "target_binary="])
    except getopt.GetoptError:
        usage()

    for opt, arg in opts:
        if opt == '--testcase_dir':
            testcase_dir = arg
        elif opt == '--output_dir':
            output_dir = arg
        elif opt == '--target_binary':
            target_binary = arg

    if testcase_dir == None:
        print("Please set --testcase_dir")
        usage()
    if output_dir == None:
        print("Please set --output_dir")
        usage()
    if target_binary == None:
        print("Please set --binary")
        usage()
    
    # os.makedirs(output_dir, exist_ok=True)
    
    original_testcase_files = os.listdir(testcase_dir)
    original_testcase_files = sorted(original_testcase_files, reverse=True)    

    # test whether the target crashes with the original testcase files
    result = subprocess.run(target_binary, input=bytes(testcase_dir, "utf-8"), stdout=subprocess.PIPE)
    
    if result.returncode < 0:
        exit_signal = os.WTERMSIG(-result.returncode)
        print("Original files pass check. Exit signal: %s" % signal.Signals(exit_signal).name)
    else:
        print("Original files do not pass check.")
        return
    
    # start searching    
    # temp_dir = tempfile.mkdtemp()
    shutil.rmtree(output_dir, ignore_errors=True)
    os.makedirs(output_dir, exist_ok=True)
    for file in original_testcase_files:
        shutil.copy(os.path.join(testcase_dir, file), os.path.join(output_dir, file))


    files_to_test = original_testcase_files[:-1]
    step = len(files_to_test) // 2
    
    while step > 0:
        
        print("step = %d, current size = %d" % (step, len(files_to_test)))
        
        if_remove_files = [False] * len(files_to_test)
        
        for index_to_test_start in range(0, len(files_to_test), step):
            index_to_test_end = min(index_to_test_start + step, len(files_to_test))
            index_to_test_size = index_to_test_end - index_to_test_start
            index_range = range(index_to_test_start, index_to_test_start + index_to_test_size)
            
            for index_to_test in index_range:
                os.remove(os.path.join(output_dir, files_to_test[index_to_test]))
            # test whether still crash.
            result = subprocess.run(target_binary, input=bytes(output_dir, "utf-8"), stdout=subprocess.PIPE)
            if result.returncode < 0:
                # crash. Ok. keep the removing result. 
                if_remove_files[index_to_test_start : index_to_test_end] = [True] * index_to_test_size
            else:
                for index_to_test in index_range:
                    file = files_to_test[index_to_test]
                    shutil.copy(os.path.join(testcase_dir, file), os.path.join(output_dir, file))
        
        files_to_test_new = [files_to_test[i] for i in range(len(files_to_test)) if if_remove_files[i] == False]
        files_to_test = files_to_test_new

        step //= 2

if __name__ == "__main__":
    main(sys.argv)
