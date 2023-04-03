create table tab1 (a int not null, b as (a * 22) persisted, primary key (a));
