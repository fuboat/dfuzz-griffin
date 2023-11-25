#!/bin/env python3

import sys

def main():
    argc = len(sys.argv)
    argv = sys.argv

    if argc != 4:
        print('''Please set $1 as the log filename path, $2 as the dir to export test cases, $3 as the split str, such as '<<<<<<<<'
For example, if the log file is like:
```
<<<<<<<<0x123123123
SELECT 1;
SELECT 2;
<<<<<<<<0x666666666
SELECT 5;
```

Then set $3 as '<<<<<<<<', the script will write two files in the out dir, with filename 0x123123123.sql and 0x666666666.sql.
''')
        exit(1)

    logfilename = argv[1]
    dir = argv[2]
    splitter = argv[3]
    #convert splitter to binary string data type
    splitter = splitter.encode('utf-8')
    log_f = open(logfilename, 'rb')
    lines_str = log_f.readlines()
    
    # make the dir
    import os
    if not os.path.exists(dir):
        os.makedirs(dir)
    
    testcase = b""
    filename = None
    
    opened_files = set()
    opened_count = {}
    
    for line_str in lines_str:
        # if the line starts with splitter, then it's a new file
        if line_str.startswith(splitter):
            testcase += b'\0'
            next_filename = (line_str[len(splitter):].strip()).decode()

            # the previous file is finished. Write it.
            if filename != next_filename:
                
                if filename:
                    # if is opened_file, use 'a' mode, else use 'w' mode, and always use binary mode
                    if filename in opened_files:
                        opened_count[filename] += 1
                        testcase_f = open(dir + '/' + filename + "." + str(opened_count[filename]) + ".sql", 'ab')
                    else:
                        opened_count[filename] = 1
                        opened_files.add(filename)
                        testcase_f = open(dir + '/' + filename + "." + str(opened_count[filename]) + ".sql", 'wb')
                    testcase_f.write(testcase)
                    testcase_f.close()

                # reset testcase and filename
                testcase = b""
                filename = next_filename
                print('exporting to ' + filename)
                                
        else:
            testcase += line_str
    
    # write the last file
    testcase += b'\0'
    if filename:
        # if is opened_file, use 'a' mode, else use 'w' mode, and always use binary mode
        if filename in opened_files:
            opened_count[filename] += 1
            testcase_f = open(dir + '/' + filename + "." + str(opened_count[filename]) + ".sql", 'ab')
        else:
            opened_count[filename] = 1
            opened_files.add(filename)
            testcase_f = open(dir + '/' + filename + "." + str(opened_count[filename]) + ".sql", 'wb')
        testcase_f.write(testcase)
        testcase_f.close()
    

if __name__ == "__main__":
    main()
