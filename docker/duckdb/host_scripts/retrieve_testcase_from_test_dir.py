def main():
    import argparse
    
    # get input dir and output dir from arguments
    
    parser = argparse.ArgumentParser(description='Retrieve testcases from test directory')
    parser.add_argument('-i', '--input_dir', type=str, help='Input directory', required=True)
    parser.add_argument('-o', '--output_dir', type=str, help='Output directory', required=True)
    
    args = parser.parse_args()
    
    input_dir = args.input_dir
    output_dir = args.output_dir

    # mkdir of output_dir
    import os
    os.makedirs(output_dir, exist_ok=True)
    
    # get all the testcases from the input directory

    for root, dirs, files in os.walk(input_dir):
        for file in files:
            content_lines = []
            with open(os.path.join(root, file), 'r', encoding='latin-1') as f:
                content_lines = f.readlines()
            
            # write the content to the output directory
            with open(os.path.join(output_dir, file), 'w', encoding='utf-8') as f:
                for line in content_lines:
                    if line.startswith("statement") or line.startswith("----") or line.startswith("query"):
                        f.write("\n\x00")
                    else:
                        f.write(line)
                        

if __name__ == "__main__":
    main()
