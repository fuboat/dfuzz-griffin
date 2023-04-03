update bug44032 set c = null where c = 'DDD';
update bug44032 set c = 'DDD' where c is null;
drop table bug44032;
