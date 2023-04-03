create table clean_aborted_self (key int, data text);
create index clean_aborted_self_key on clean_aborted_self(key);
insert into clean_aborted_self (key, data) values (-1, 'just to allocate metapage');
rollback;
