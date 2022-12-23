#!/bin/bash

docker pull monetdb/monetdb:Sep2022
docker run -m 40gb --cpus=20 --log-opt max-size=50m -d -p 50000:50000 --name monetdb monetdb/monetdb:Sep2022