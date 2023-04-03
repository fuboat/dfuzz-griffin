create table node (node_id int not null, primary key (node_id));
create table edge (node_from int, node_to int);
create table sub_nodes (node_id int not null, primary key (node_id));
create index edge_from_to on edge(node_from, node_to);
create index edge_to_from on edge(node_to, node_from);
delete from sqlite_stat1;
insert into sqlite_stat1 values ('sub_nodes', null, '1000000'), ('edge', 'edge_to_from', '20000000 2 2'), ('edge', 'edge_from_to', '20000000 2 2'), ('node', null, '10000000');
