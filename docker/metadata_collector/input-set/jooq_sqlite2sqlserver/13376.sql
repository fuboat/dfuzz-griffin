create table tab4 (col0 int, col1 int, col2 int, col3 int, col4 int);
select cor1.* from tab4 cor0 join tab4 cor1 on (cor0.col4 = cor1.col4 and cor0.col3 = cor1.col3 and cor0.col2 = cor1.col2 and cor0.col1 = cor1.col1 and cor0.col0 = cor1.col0);
create table tab1 (col0 int);
create table tab2 (col0 int);
select cor0.* from tab1 join tab2 cor0 on 1 = 1;
