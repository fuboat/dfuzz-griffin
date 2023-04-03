create table t1 (a other not null, b other not null, c other not null, d other not null, e other not null, primary key (a, b, c, d, e));
create table [a] ([b] int not null, [c] int not null, primary key ([b], [c]));
create table [d] ([e] int not null, [g] int not null, [f] int not null, [h] int not null, [i] char(10) not null, [j] int, primary key ([e], [g], [f], [h]));
create table [d_to_a] ([f_e] int not null, [f_g] int not null, [f_f] int not null, [f_h] int not null, [t_b] int not null, [t_c] int not null, [r] char not null, [s] int, primary key ([f_e], [f_g], [f_f], [f_h], [t_b], [t_c]));
insert into d (g, e, h, f, j, i) values (1, 1, 1, 1, 1, 1);
insert into a (b, c) values (1, 1);
insert into d_to_a values (1, 1, 1, 1, 1, 1, 1, 1);
delete from d_to_a where (f_g = 1 and f_e = 1 and f_h = 1 and f_f = 1 and t_b = 1 and t_c = 1);
select * from d_to_a;
