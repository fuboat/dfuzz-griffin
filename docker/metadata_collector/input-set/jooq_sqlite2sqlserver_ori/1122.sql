create table t1 (a other, b other);
create trigger r1 on t1 after insert as begin begin select a, b from t1 intersect select b, a from t1 order by case when b in (select a union select b from t1 order by ((b) collate nocase)) then 1 when not (b in (select a union select b from t1 order by ((b) collate nocase))) then 0 end; end; end;;
