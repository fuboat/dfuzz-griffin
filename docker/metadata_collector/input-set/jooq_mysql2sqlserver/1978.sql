create table u1 (a int) engine InnoDB; create index [u1_a_idx] on u1(a);;
create table u2 (b int, vb as b, foreign key (b) references u1 (a) on delete cascade) engine InnoDB; create index [u2_vb_idx] on u2(vb);;
insert into u1 (a) values (1);
insert into u2 (b) values (1);
delete from u1;
select * from u2;
