SELECT jsonb_object_agg ( DISTINCT 0 , '1.*.4|3|2.0' ) ;

/*
==324220==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x62500003b900 at pc 0x0000004b1d76 bp 0x7fffffffac70 sp 0x7fffffffa430
READ of size 13 at 0x62500003b900 thread T0
    #0 0x4b1d75 in strlen (/root/bin_original_asan/usr/local/pgsql/bin/postgres+0x4b1d75)
    #1 0x1d69658 in MemoryContextStrdup /root/postgres/src/backend/utils/mmgr/mcxt.c:1295:14
    #2 0x1d696ac in pstrdup /root/postgres/src/backend/utils/mmgr/mcxt.c:1307:9
    #3 0x1bde285 in unknownout /root/postgres/src/backend/utils/adt/varlena.c:630:2
    #4 0x1cc87b9 in FunctionCall1Coll /root/postgres/src/backend/utils/fmgr/fmgr.c:1124:11
    #5 0x1ccebde in OutputFunctionCall /root/postgres/src/backend/utils/fmgr/fmgr.c:1561:9
    #6 0x1ccf81e in OidOutputFunctionCall /root/postgres/src/backend/utils/fmgr/fmgr.c:1644:9
    #7 0x18f37d3 in datum_to_jsonb /root/postgres/src/backend/utils/adt/jsonb.c:899:17
    #8 0x18f8a61 in jsonb_object_agg_transfn /root/postgres/src/backend/utils/adt/jsonb.c:1742:2
    #9 0xf324d8 in advance_transition_function /root/postgres/src/backend/executor/nodeAgg.c:775:11
    #10 0xf2fa23 in process_ordered_aggregate_multi /root/postgres/src/backend/executor/nodeAgg.c:993:4
    #11 0xf2e162 in finalize_aggregates /root/postgres/src/backend/executor/nodeAgg.c:1322:5
    #12 0xf26be6 in agg_retrieve_direct /root/postgres/src/backend/executor/nodeAgg.c:2501:3
    #13 0xf1bff5 in ExecAgg /root/postgres/src/backend/executor/nodeAgg.c:2161:14
    #14 0xee0095 in ExecProcNodeFirst /root/postgres/src/backend/executor/execProcnode.c:464:9
    #15 0xec496b in ExecProcNode /root/postgres/src/include/executor/executor.h:262:9
    #16 0xeb71ae in ExecutePlan /root/postgres/src/backend/executor/execMain.c:1636:10
    #17 0xeb6e8f in standard_ExecutorRun /root/postgres/src/backend/executor/execMain.c:363:3
    #18 0xeb6933 in ExecutorRun /root/postgres/src/backend/executor/execMain.c:307:3
    #19 0x16fd160 in PortalRunSelect /root/postgres/src/backend/tcop/pquery.c:924:4
    #20 0x16fc1bc in PortalRun /root/postgres/src/backend/tcop/pquery.c:768:18
    #21 0x16f0493 in exec_simple_query /root/postgres/src/backend/tcop/postgres.c:1250:10
    #22 0x16ee82b in PostgresMain /root/postgres/src/backend/tcop/postgres.c:4598:7
    #23 0x14518ca in BackendRun /root/postgres/src/backend/postmaster/postmaster.c:4511:2
    #24 0x14504d4 in BackendStartup /root/postgres/src/backend/postmaster/postmaster.c:4239:3
    #25 0x144d935 in ServerLoop /root/postgres/src/backend/postmaster/postmaster.c:1806:7
    #26 0x144955e in PostmasterMain /root/postgres/src/backend/postmaster/postmaster.c:1478:11
    #27 0x1072f81 in main /root/postgres/src/backend/main/main.c:202:3
    #28 0x7ffff7c35082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16
    #29 0x49fc0d in _start (/root/bin_original_asan/usr/local/pgsql/bin/postgres+0x49fc0d)

0x62500003b900 is located 0 bytes to the right of 8192-byte region [0x625000039900,0x62500003b900)
allocated by thread T0 here:
    #0 0x51aacd in malloc (/root/bin_original_asan/usr/local/pgsql/bin/postgres+0x51aacd)
    #1 0x1d4ae33 in AllocSetContextCreateInternal /root/postgres/src/backend/utils/mmgr/aset.c:469:19
    #2 0xefacab in CreateExecutorState /root/postgres/src/backend/executor/execUtils.c:100:13
    #3 0xeb376e in standard_ExecutorStart /root/postgres/src/backend/executor/execMain.c:179:11
    #4 0xeb369c in ExecutorStart /root/postgres/src/backend/executor/execMain.c:144:3
    #5 0x16fac57 in PortalStart /root/postgres/src/backend/tcop/pquery.c:517:5
    #6 0x16f019d in exec_simple_query /root/postgres/src/backend/tcop/postgres.c:1211:3
    #7 0x16ee82b in PostgresMain /root/postgres/src/backend/tcop/postgres.c:4598:7
    #8 0x14518ca in BackendRun /root/postgres/src/backend/postmaster/postmaster.c:4511:2
    #9 0x14504d4 in BackendStartup /root/postgres/src/backend/postmaster/postmaster.c:4239:3
    #10 0x144d935 in ServerLoop /root/postgres/src/backend/postmaster/postmaster.c:1806:7
    #11 0x144955e in PostmasterMain /root/postgres/src/backend/postmaster/postmaster.c:1478:11
    #12 0x1072f81 in main /root/postgres/src/backend/main/main.c:202:3
    #13 0x7ffff7c35082 in __libc_start_main /build/glibc-SzIz7B/glibc-2.31/csu/../csu/libc-start.c:308:16

SUMMARY: AddressSanitizer: heap-buffer-overflow (/root/bin_original_asan/usr/local/pgsql/bin/postgres+0x4b1d75) in strlen
Shadow bytes around the buggy address:
  0x0c4a7ffff6d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c4a7ffff6e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c4a7ffff6f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c4a7ffff700: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
  0x0c4a7ffff710: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
=>0x0c4a7ffff720:[fa]fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c4a7ffff730: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c4a7ffff740: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c4a7ffff750: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c4a7ffff760: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
  0x0c4a7ffff770: fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa fa
Shadow byte legend (one shadow byte represents 8 application bytes):
  Addressable:           00
  Partially addressable: 01 02 03 04 05 06 07 
  Heap left redzone:       fa
  Freed heap region:       fd
  Stack left redzone:      f1
  Stack mid redzone:       f2
  Stack right redzone:     f3
  Stack after return:      f5
  Stack use after scope:   f8
  Global redzone:          f9
  Global init order:       f6
  Poisoned by user:        f7
  Container overflow:      fc
  Array cookie:            ac
  Intra object redzone:    bb
  ASan internal:           fe
  Left alloca redzone:     ca
  Right alloca redzone:    cb
  Shadow gap:              cc
==324220==ABORTING
*/