create procedure test_procedure @_id int as begin begin insert into t1 (id) select a.id from (select _id id) a; end; end;;
drop procedure test_procedure;
