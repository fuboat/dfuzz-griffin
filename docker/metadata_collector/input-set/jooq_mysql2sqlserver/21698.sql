select (300 * 10);
select case when count(*) = 1 then 1 when not (count(*) = 1) then 0 end from INFORMATION_SCHEMA.INNODB_TRX;
select (300 * 10);
select case when trx_unique_checks = 0 then 1 when not (trx_unique_checks = 0) then 0 end from INFORMATION_SCHEMA.INNODB_TRX;
select case when trx_unique_checks = 0 then 1 when not (trx_unique_checks = 0) then 0 end from INFORMATION_SCHEMA.INNODB_TRX;
select (300 * 10);
select case when trx_unique_checks = 1 then 1 when not (trx_unique_checks = 1) then 0 end from INFORMATION_SCHEMA.INNODB_TRX;
select case when trx_unique_checks = 1 then 1 when not (trx_unique_checks = 1) then 0 end from INFORMATION_SCHEMA.INNODB_TRX;
