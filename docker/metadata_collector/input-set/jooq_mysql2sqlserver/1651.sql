create table ref_table1 (id int not null, primary key (id)) engine InnoDB;
create table ref_table2 (id int not null, primary key (id)) engine InnoDB;
create table [main] ([id] int identity(1, 1) not null, [ref_id1] int not null, [ref_id2] int not null, primary key ([id]), constraint [idx_1] unique ([ref_id1], [ref_id2]), constraint [FK_1] foreign key ([ref_id1]) references [ref_table1] ([id]), constraint [FK_2] foreign key ([ref_id2]) references [ref_table2] ([id])) engine InnoDB; create index [FK_set_out_analysis_route_id] on [main]([ref_id2]);;
