import argparse
import os
import re

def replace_and_write_file(input_file, output_dir, regex_pattern):
    # Read the input file
    with open(input_file, 'r', encoding='latin1') as file:
        content = file.read()

    # Replace "DataType\w*" with "String" using the pre-compiled regex
    modified_content = regex_pattern.sub('String', content)

    # Write the modified content to a file in the output directory
    output_file = os.path.join(output_dir, os.path.basename(input_file))
    with open(output_file, 'w', encoding='utf-8') as file:
        file.write(modified_content)

def main():
    # Parse command line arguments
    parser = argparse.ArgumentParser()
    parser.add_argument('--input', help='Input directory', required=True)
    parser.add_argument('--output', help='Output directory', required=True)
    args = parser.parse_args()

    input_dir = args.input
    output_dir = args.output

    # Pre-compile the regular expression
    regex_pattern = re.compile(r'DataType\w*', re.IGNORECASE)

    # Create the output directory if it doesn't exist
    if not os.path.exists(output_dir):
        os.makedirs(output_dir)

    # Walk through all files in the input directory
    for root, dirs, files in os.walk(input_dir):
        for file in files:
            input_file = os.path.join(root, file)
            replace_and_write_file(input_file, output_dir, regex_pattern)

if __name__ == '__main__':
    main()
