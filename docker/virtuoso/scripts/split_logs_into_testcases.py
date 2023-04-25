#!/bin/python3

import getopt
import sys
import os

def main(argv):

    log_dir = None
    output_dir = None

    def usage():
        print(argv[0] + " --log_dir=dir1 --output_dir=dir2")
        sys.exit(1)

    try:
        opts, args = getopt.getopt(argv[1:],"l:o:",["log_dir=", "output_dir="])
    except getopt.GetoptError:
        usage()

    for opt, arg in opts:
        if opt == '--log_dir':
            log_dir = arg
        elif opt == '--output_dir':
            output_dir = arg

    if log_dir == None:
        print("Please set --log_dir")
        usage()
    if output_dir == None:
        print("Please set --output_dir")
        usage()
    
if __name__ == "__main__":
    main(sys.argv)