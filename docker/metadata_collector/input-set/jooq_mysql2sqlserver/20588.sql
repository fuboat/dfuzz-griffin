select @@GTID_EXECUTED;
select @@GTID_OWNED;
select charindex(']', '"[SELECT @@GTID_EXECUTED]" = "9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"');
select (25 - len(substring_index(substring('"[SELECT @@GTID_EXECUTED]" = "9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"', 1, 25), '[', -1)));
select iif(('SELECT @@GTID_EXECUTED' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT @@GTID_EXECUTED'), 0);
select 'SELECT @@GTID_EXECUTED';
select case when (('SELECT @@GTID_EXECUTED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT @@GTID_EXECUTED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select @@GTID_EXECUTED;
select charindex(']', '"9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1" = "9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"');
select '"9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1" = "9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"';
select case when [9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] = [9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] then 1 when not ([9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] = [9a036222-a158-11ec-9b7f-0242ac110007:1-15,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1]) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '"[SELECT @@GTID_OWNED]" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"');
select (22 - len(substring_index(substring('"[SELECT @@GTID_OWNED]" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"', 1, 22), '[', -1)));
select iif(('SELECT @@GTID_OWNED' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT @@GTID_OWNED'), 0);
select 'SELECT @@GTID_OWNED';
select case when (('SELECT @@GTID_OWNED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT @@GTID_OWNED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select @@GTID_OWNED;
select charindex(']', '"aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"');
select '"aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"';
select case when [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] = [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] then 1 when not ([aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] = [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2]) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '"[SELECT @@GTID_NEXT]" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"');
select (21 - len(substring_index(substring('"[SELECT @@GTID_NEXT]" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"', 1, 21), '[', -1)));
select iif(('SELECT @@GTID_NEXT' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT @@GTID_NEXT'), 0);
select 'SELECT @@GTID_NEXT';
select case when (('SELECT @@GTID_NEXT' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT @@GTID_NEXT' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select @@GTID_NEXT;
select charindex(']', '"aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"');
select '"aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2" = "aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2"';
select case when [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] = [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] then 1 when not ([aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2] = [aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:2]) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select @@GTID_EXECUTED;
select @@GTID_OWNED;
select charindex(']', '"[SELECT @@GTID_EXECUTED]" = "9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"');
select (25 - len(substring_index(substring('"[SELECT @@GTID_EXECUTED]" = "9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"', 1, 25), '[', -1)));
select iif(('SELECT @@GTID_EXECUTED' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT @@GTID_EXECUTED'), 0);
select 'SELECT @@GTID_EXECUTED';
select case when (('SELECT @@GTID_EXECUTED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT @@GTID_EXECUTED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select @@GTID_EXECUTED;
select charindex(']', '"9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1" = "9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"');
select '"9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1" = "9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1"';
select case when [9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] = [9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] then 1 when not ([9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1] = [9a036222-a158-11ec-9b7f-0242ac110007:1-16,
aaaaaaaa-aaaa-aaaa-aaaa-bbbbbbbbbbbb:1]) then 0 end;
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
select charindex(']', '"[SELECT @@GTID_OWNED]" = ""');
select (22 - len(substring_index(substring('"[SELECT @@GTID_OWNED]" = ""', 1, 22), '[', -1)));
select iif(('SELECT @@GTID_OWNED' like_regex '^[a-zA-Z_][a-zA-Z_0-9]*:'), charindex(':', 'SELECT @@GTID_OWNED'), 0);
select 'SELECT @@GTID_OWNED';
select case when (('SELECT @@GTID_OWNED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ') then 1 when not ((('SELECT @@GTID_OWNED' + 'ZZENDZZ') like_regex '[a-zA-Z_][a-zA-Z0-9_]* *, *[0-9][0-9]* *ZZENDZZ')) then 0 end;
select @@GTID_OWNED;
select charindex(']', '"" = ""');
select '"" = ""';
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select substring('11', 1, 1);
select substring('11', 2, 2147483647);
select replicate('.', (2 - 1));
select substring_index('default,default,', ',', 1);
select substring('default,default,', (len('default') + 2), 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select substring('1', 1, 1);
select substring('1', 2, 2147483647);
select replicate('.', (1 - 1));
select substring_index('default,', ',', 1);
select substring('default,', (len('default') + 2), 2147483647);
