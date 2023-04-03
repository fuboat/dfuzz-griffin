begin try drop table pktab end try begin catch if error_number() != 3701 throw; end catch;
create table pktab (id int not null, data int identity(1, 1) not null, primary key (id));
insert into pktab values (1, default);
drop table pktab;
