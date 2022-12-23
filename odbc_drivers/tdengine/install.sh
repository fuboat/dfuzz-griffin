#!/bin/bash

shell_folder=$(cd "$(dirname "$0")";pwd)
cd "$shell_folder"
cp -f ./libtaos.so.3.0.1.6 /usr/lib/libtaos.so.1
