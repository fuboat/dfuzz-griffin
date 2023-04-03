select @@global.gtid_mode;
select @@GLOBAL.GTID_EXECUTED;
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'part1_hash' and TABLE_SCHEMA = 'bug22726732');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'part2_hash' and TABLE_SCHEMA = 'bug22726732');
select count(*) from [INFORMATION_SCHEMA].[VIEWS] where (TABLE_NAME = 'part3_hash' and TABLE_SCHEMA = 'bug22726732');
