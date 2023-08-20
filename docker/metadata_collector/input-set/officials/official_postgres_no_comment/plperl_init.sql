


LOAD 'plperl';

SET SESSION plperl.on_plperl_init = ' system("/nonesuch"); ';

SHOW plperl.on_plperl_init;

DO $$ warn 42 $$ language plperl;






\c -

CREATE ROLE regress_plperl_user;

SET ROLE regress_plperl_user;


SET SESSION plperl.on_plperl_init = 'test';

RESET ROLE;

LOAD 'plperl';

SHOW plperl.on_plperl_init;

DO $$ warn 42 $$ language plperl;


SET ROLE regress_plperl_user;

SET SESSION plperl.on_plperl_init = 'test';

RESET ROLE;

DROP ROLE regress_plperl_user;
