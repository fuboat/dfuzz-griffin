drop index IDX_B on bug47622;
create index idx on bug47622(seq, arg_id);
alter table bug47622 add constraint IDX_X unique (rule_key, else_ind, seq, action);
drop table bug47622;
drop table bug47622;
