#!/bin/python3

import getopt
import sys
import os

def main(argv):

    log_dir = None
    output_dir = None
    meta_track = False

    def usage():
        print(argv[0] + " --log_dir=dir1 --output_dir=dir2 [--meta]")
        sys.exit(1)

    try:
        opts, args = getopt.getopt(argv[1:],"l:o:",["log_dir=", "output_dir=", "meta"])
    except getopt.GetoptError:
        usage()

    for opt, arg in opts:
        if opt == '--log_dir':
            log_dir = arg
        elif opt == '--output_dir':
            output_dir = arg
        elif opt == '--meta':
            meta_track = True

    if log_dir == None:
        print("Please set --log_dir")
        usage()
    if output_dir == None:
        print("Please set --output_dir")
        usage()
        
    os.makedirs(output_dir, exist_ok=True)
    
    log_files = os.listdir(log_dir)
    log_files = sorted(log_files, reverse=True)    
    print(log_files)

    
    log_content = ""
    for file in log_files:
        with open(os.path.join(log_dir, file), "r") as f:
            log_content += f.read()
    print(log_content)
    
    
    if meta_track == True:
        flag_bgn = '[GRIFFIN DEBUG][META TESTCASE BEGIN]'
        flag_end = '[GRIFFIN DEBUG][META TESTCASE END]'
    else:
        flag_bgn = '[GRIFFIN DEBUG][TESTCASE BEGIN]'
        flag_end = '[GRIFFIN DEBUG][TESTCASE END]'
    
    testcase_content_list = []
    
    contents_split_by_end = log_content.split(flag_end)
    for content_split_by_end in contents_split_by_end:
        after_split = content_split_by_end.split(flag_bgn)
        if len(after_split) > 1:
            testcase_content_list.append(after_split[-1])
    
    
    output_filename_template = "%06d.sql"
    for output_file_index in range(len(testcase_content_list)):
        testcase_content = testcase_content_list[output_file_index]
        output_filename = output_filename_template % output_file_index
        with open(os.path.join(output_dir, output_filename), 'w') as f:
            f.write(testcase_content)

if __name__ == "__main__":
    main(sys.argv)