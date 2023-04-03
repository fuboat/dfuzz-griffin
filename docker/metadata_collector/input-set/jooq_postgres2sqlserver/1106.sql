select rolname, regexp_replace(rolpassword, '(SCRAM-SHA-256)\$(\d+):([a-zA-Z0-9+/=]+)\$([a-zA-Z0-9+=/]+):([a-zA-Z0-9+/=]+)', '\1$\2:<salt>$<storedkey>:<serverkey>') rolpassword_masked from pg_authid where rolname like 'regress_passwd%' order by rolname, rolpassword;
select rolname, rolpassword from pg_authid where rolname like 'regress_passwd2_new' order by rolname, rolpassword;
select rolname, regexp_replace(rolpassword, '(SCRAM-SHA-256)\$(\d+):([a-zA-Z0-9+/=]+)\$([a-zA-Z0-9+=/]+):([a-zA-Z0-9+/=]+)', '\1$\2:<salt>$<storedkey>:<serverkey>') rolpassword_masked from pg_authid where rolname like 'regress_passwd%' order by rolname, rolpassword;
select rolpassword from pg_authid where rolname = 'regress_passwd_empty';
select rolname, case when rolpassword not like '%A6xHKoH/494E941doaPOYg==%' then 1 when not (rolpassword not like '%A6xHKoH/494E941doaPOYg==%') then 0 end is_rolpassword_rehashed from pg_authid where rolname like 'regress_passwd_sha_len%' order by rolname;
select rolname, rolpassword from pg_authid where rolname like 'regress_passwd%' order by rolname, rolpassword;
