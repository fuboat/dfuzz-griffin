#!/bin/bash

docker run -m 40gb --cpus=20 --name crdb -d -p 26257:26257 -p 8080:8080 cockroachdb/cockroach:v22.1.10 start-single-node --insecure
