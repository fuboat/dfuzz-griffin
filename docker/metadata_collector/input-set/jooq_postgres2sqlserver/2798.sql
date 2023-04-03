create table tab1 (a int not null, b as (a * 2) persisted, primary key (a));
