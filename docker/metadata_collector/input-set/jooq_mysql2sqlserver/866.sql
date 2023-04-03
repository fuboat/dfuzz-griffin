create table trx.info (id int not null, info varchar(20), primary key (id));
use trx;
begin transaction;
insert into info values (1, 'foo');
commit;
begin transaction;
insert into info values (2, 'bar');
commit;
drop database trx;
