create table composer (cid int not null, cname text, primary key (cid));
create table album (aid int not null, aname text, primary key (aid));
create table track (tid int not null, cid int, aid int, title text, primary key (tid), foreign key (cid) references composer, foreign key (aid) references album);
create index track_i1 on track(cid);
create index track_i2 on track(aid);
create table t1 (a TEXT, b TEXT, c TEXT, d TEXT, e TEXT, f TEXT, g TEXT, h TEXT, i TEXT, j TEXT, k TEXT, l TEXT, m TEXT, n TEXT, o TEXT, p TEXT, q TEXT, r TEXT, s TEXT, t TEXT);
create index i1 on t1(k, l, m, n, o, p, q, r, s, t);
insert into t1 default values;
create index i2 on t1(a, b, c, d, e, f, g, h, i, j);
