create table t1 (x text, y text collate nocase);
insert into t1 values ('0', 'abc');
select case when x between 1 and '5' then 1 when not (x between 1 and '5') then 0 end from t1;
select case when ((x) collate binary) between '1' and '5' then 1 when not (((x) collate binary) between '1' and '5') then 0 end from t1;
select case when ((x) collate nocase) between '1' and '5' then 1 when not (((x) collate nocase) between '1' and '5') then 0 end from t1;
select case when y between 'A' and 'B' then 1 when not (y between 'A' and 'B') then 0 end from t1;
select case when ((y) collate nocase) between 'A' and 'B' then 1 when not (((y) collate nocase) between 'A' and 'B') then 0 end from t1;
select case when ((y) collate binary) between 'A' and 'B' then 1 when not (((y) collate binary) between 'A' and 'B') then 0 end from t1;
select case when ((y) collate binary) between 'A' and 'B' then 1 when not (((y) collate binary) between 'A' and 'B') then 0 end from t1;
