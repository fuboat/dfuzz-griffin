create table upsert (key text not null, payload text);
create unique index [upsert_lower_idx] on upsert(lower(key)) include (payload);
drop table upsert;
create table upsert (key text not null, payload text);
create unique index [upsert_lower_idx] on upsert(lower(key)) include (payload);
drop table upsert;
