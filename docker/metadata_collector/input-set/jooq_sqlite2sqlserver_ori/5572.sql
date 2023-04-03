create table composer (cid int not null, cname text, primary key (cid));
create table album (aid int not null, aname text, primary key (aid));
create table track (tid int not null, cid int, aid int, title text, primary key (tid), foreign key (cid) references composer, foreign key (aid) references album);
create index track_i1 on track(cid);
create index track_i2 on track(aid);
create table t1 (a other, b other, c other, d other, e other, f other, g other, h other, i other, j other, k other, l other, m other, n other, o other, p other, q other, r other, s other, t other);
create index i1 on t1(k, l, m, n, o, p, q, r, s, t);
insert into t1 default values;
create index i2 on t1(a, b, c, d, e, f, g, h, i, j);
