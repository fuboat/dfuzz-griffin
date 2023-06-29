#!/bin/bash

sed "s/([a-zA-Z0-9_]+):\s*\$/\1:\n    error \1 { \$\$ = \$2; } |/" -r bison.y
