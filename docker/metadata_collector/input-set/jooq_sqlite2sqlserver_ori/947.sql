select name, type from main.sqlite_master where (type in ('table', 'view') and name not like 'sqliteX_%' escape 'X');
create table t1 (a other, b other not null, c other not null, primary key (b, c));
create table t2 (a other, b other, c other);
create table forumpost (fpid int not null, froot int, fprev int, firt int, fmtime real, primary key (fpid));
create index forumthread on forumpost(froot, fmtime);
create table blob (rid int not null, rcvid int, size int, uuid text not null, content varbinary(max), primary key (rid), unique (uuid), check ((len(uuid) >= 40 and rid > 0)));
create table event (type text, mtime datetime2, objid int not null, tagid int, uid int, bgcolor text, euser text, user text, ecomment text, comment text, brief text, omtime datetime2, primary key (objid), foreign key (uid) references user);
create index event_i1 on event(mtime);
create table private (rid int not null, primary key (rid));
