#!/bin/bash

export SQLSIM_POSTGRES_URI="postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres?options=-c%20search_path%3Dvirtuoso"
psql postgres://postgres:mysecretpassword@172.17.0.1:5432/postgres -c "create schema virtuoso;" || true