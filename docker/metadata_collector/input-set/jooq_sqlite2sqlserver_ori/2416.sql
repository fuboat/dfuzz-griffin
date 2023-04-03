create table fake_sequence (name text not null, seq other, primary key (name));
update sqlite_master set sql = replace(sql, 'fake_', 'sqlite_'), name = 'sqlite_sequence', tbl_name = 'sqlite_sequence' where name = 'fake_sequence';
