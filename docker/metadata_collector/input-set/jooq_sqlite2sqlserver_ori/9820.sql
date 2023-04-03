create table x (a other);
create trigger t on x after insert as begin begin select * from x where abc.a = 1; end; end;;
