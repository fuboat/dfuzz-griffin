create table example (A int not null, B int not null, C int, primary key (A, B));
create index example_idx_00000042 on example(B);
create index example_idx_0000cb3f on example(B, A);
