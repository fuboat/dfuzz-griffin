rm -rf /tmp/.s.PGSQL.7000.lock
su - postgres
bash 
cd /home/postgres/cloudberrydb
source /usr/local/cloudberrydb/greenplum_path.sh
make create-demo-cluster

su - postgres

killall -9 postgres
rm -rf /tmp/.s.PGSQL.7000.lock
cd /home/postgres/cloudberrydb/gpAux/gpdemo/datadirs/qddir/demoDataDir-1
export PGPORT=7000
export MAIL=/var/mail/postgres
export USER=postgres
export SHLVL=3
export LD_LIBRARY_PATH=/usr/local/cloudberrydb/lib
export HOME=/home/postgres
export OLDPWD=/home/postgres
export QD_DIR=/home/postgres/cloudberrydb/gpAux/gpdemo/datadirs/dbfast_mirror3/demoDataDir2
export MAKEFLAGS=w
export PG_GRANDPARENT_PID=68421
export MAKE_TERMERR=/dev/pts/3
export LOGNAME=postgres
export _=/usr/local/cloudberrydb/bin/pg_ctl
export TERM=xterm
export PGSYSCONFDIR=/usr/local/cloudberrydb/etc/postgresql
export NUM_PRIMARY_MIRROR_PAIRS=3
export PATH=/usr/local/cloudberrydb/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games:/usr/local/games:/snap/bin
export WITH_MIRRORS=true
export DEFAULT_QD_MAX_CONNECT=150
export MAKELEVEL=2
export GPHOME=/usr/local/cloudberrydb
export SHELL=/bin/sh
export MAKE_TERMOUT=/dev/pts/3
export PWD=/home/postgres/cloudberrydb/gpAux/gpdemo
export BLDWRAP_POSTGRES_CONF_ADDONS=fsync=on 
export DEMO_PORT_BASE=7002
export WITH_STANDBY=true
export PYTHONPATH=/usr/local/cloudberrydb/lib/python
export MFLAGS=-w
export PGDATA=/home/postgres/cloudberrydb/gpAux/gpdemo/datadirs/qddir/demoDataDir-1
export LD_PRELOAD=/root/bld_test/lib/libpostgres.so:/root/bld_test/lib/postgresql/auto_explain.so:/root/bld_test/lib/postgresql/btree_gin.so:/root/bld_test/lib/postgresql/citext.so:/root/bld_test/lib/postgresql/cyrillic_and_mic.so:/root/bld_test/lib/postgresql/dblink.so:/root/bld_test/lib/postgresql/dict_snowball.so:/root/bld_test/lib/postgresql/euc2004_sjis2004.so:/root/bld_test/lib/postgresql/euc_cn_and_mic.so:/root/bld_test/lib/postgresql/euc_jp_and_sjis.so:/root/bld_test/lib/postgresql/euc_kr_and_mic.so:/root/bld_test/lib/postgresql/euc_tw_and_big5.so:/root/bld_test/lib/postgresql/file_fdw.so:/root/bld_test/lib/postgresql/fixedwidth.so:/root/bld_test/lib/postgresql/fuzzystrmatch.so:/root/bld_test/lib/postgresql/gp_ao_co_diagnostics.so:/root/bld_test/lib/postgresql/gp_debug_numsegments.so:/root/bld_test/lib/postgresql/gp_distribution_policy.so:/root/bld_test/lib/postgresql/gp_exttable_fdw.so:/root/bld_test/lib/postgresql/gp_inject_fault.so:/root/bld_test/lib/postgresql/gp_instrument_shmem.so:/root/bld_test/lib/postgresql/gp_legacy_string_agg.so:/root/bld_test/lib/postgresql/gp_replica_check.so:/root/bld_test/lib/postgresql/gp_session_state_memory_stats.so:/root/bld_test/lib/postgresql/gp_svec.so:/root/bld_test/lib/postgresql/gp_toolkit.so:/root/bld_test/lib/postgresql/gp_workfile_mgr.so:/root/bld_test/lib/postgresql/gp_zstd_compression.so:/root/bld_test/lib/postgresql/gpextprotocol.so:/root/bld_test/lib/postgresql/gpformatter.so:/root/bld_test/lib/postgresql/hstore.so:/root/bld_test/lib/postgresql/indexscan.so:/root/bld_test/lib/postgresql/interconnect.so:/root/bld_test/lib/postgresql/latin2_and_win1250.so:/root/bld_test/lib/postgresql/latin_and_mic.so:/root/bld_test/lib/postgresql/pageinspect.so:/root/bld_test/lib/postgresql/passwordcheck.so:/root/bld_test/lib/postgresql/pg_trgm.so:/root/bld_test/lib/postgresql/pgcrypto.so:/root/bld_test/lib/postgresql/pgoutput.so:/root/bld_test/lib/postgresql/plperl.so:/root/bld_test/lib/postgresql/plpgsql.so:/root/bld_test/lib/postgresql/plpython3.so:/root/bld_test/lib/postgresql/pxf_fdw.so:/root/bld_test/lib/postgresql/query_info_hook_test.so:/root/bld_test/lib/postgresql/regress.so:/root/bld_test/lib/postgresql/tablefunc.so:/root/bld_test/lib/postgresql/test_hook.so:/root/bld_test/lib/postgresql/utf8_and_big5.so:/root/bld_test/lib/postgresql/utf8_and_cyrillic.so:/root/bld_test/lib/postgresql/utf8_and_euc2004.so:/root/bld_test/lib/postgresql/utf8_and_euc_cn.so:/root/bld_test/lib/postgresql/utf8_and_euc_jp.so:/root/bld_test/lib/postgresql/utf8_and_euc_kr.so:/root/bld_test/lib/postgresql/utf8_and_euc_tw.so:/root/bld_test/lib/postgresql/utf8_and_gb18030.so:/root/bld_test/lib/postgresql/utf8_and_gbk.so:/root/bld_test/lib/postgresql/utf8_and_iso8859.so:/root/bld_test/lib/postgresql/utf8_and_iso8859_1.so:/root/bld_test/lib/postgresql/utf8_and_johab.so:/root/bld_test/lib/postgresql/utf8_and_sjis.so:/root/bld_test/lib/postgresql/utf8_and_sjis2004.so:/root/bld_test/lib/postgresql/utf8_and_uhc.so:/root/bld_test/lib/postgresql/utf8_and_win.so

/attaching_all_child /usr/local/cloudberrydb/bin/postgres -D /home/postgres/cloudberrydb/gpAux/gpdemo/datadirs/qddir/demoDataDir-1 -i -p 7000 -c gp_role=utility -m

psql -p 7000 postgres -h localhost

