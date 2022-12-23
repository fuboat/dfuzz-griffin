#!/bin/bash

docker run -m 40gb --cpus=20 --name tdengine --log-opt max-size=50m -d -p 6030-6041:6030-6041 -p 6030-6041:6030-6041/udp tdengine/tdengine