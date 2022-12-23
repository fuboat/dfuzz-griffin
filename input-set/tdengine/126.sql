create table tb (ts timestamp, c1 int, c2 timestamp);
insert into tb values ('2019-05-05 11:30:00.000', 1, now);
insert into tb values ('2019-05-05 12:00:00.000', 1, now);
import into tb values ('2019-05-05 11:00:00.000', -1, now);
import into tb values ('2019-05-05 11:59:00.000', -1, now);
import into tb values ('2019-05-04 08:00:00.000', -1, now);
import into tb values ('2019-05-04 07:59:00.000', -1, now);
select * from tb;
