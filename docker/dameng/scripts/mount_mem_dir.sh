#!/bin/bash

mkdir -p /dm/data
mount -t tmpfs -o size=10G tmpfs /dm/data