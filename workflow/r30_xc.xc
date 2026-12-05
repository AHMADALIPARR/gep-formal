library: /opt/r30/lib/libr30_xc.so

r30_xc_run_step:   I:ydb_int_t, I:ydb_string_t, O:ydb_string_t[4096], O:ydb_int_t
r30_xc_sha256_file: I:ydb_string_t, O:ydb_string_t[128], O:ydb_int_t
r30_xc_kat_check:  I:ydb_string_t, I:ydb_string_t, O:ydb_int_t
