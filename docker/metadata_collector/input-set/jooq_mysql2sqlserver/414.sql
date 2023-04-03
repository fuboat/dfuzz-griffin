select user_host, command_type, argument from mysql.general_log where command_type = [Connect];
select substring(argument, charindex([Connect], argument), 2147483647) from test_log where argument like [%Connect%on test%];
drop table test_log;
