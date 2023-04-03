select case when @@version_compile_machine = 'i686' then 1 when not (@@version_compile_machine = 'i686') then 0 end;
