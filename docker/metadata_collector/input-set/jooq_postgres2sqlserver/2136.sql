create schema reindex_schema;
create table reindex_schema.tab_locked (a int not null, primary key (a));
create table reindex_schema.tab_dropped (a int not null, primary key (a));
drop schema reindex_schema cascade;
create schema reindex_schema;
create table reindex_schema.tab_locked (a int not null, primary key (a));
create table reindex_schema.tab_dropped (a int not null, primary key (a));
drop schema reindex_schema cascade;
