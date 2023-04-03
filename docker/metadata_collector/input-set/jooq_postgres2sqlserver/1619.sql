create table xmltest (id int, data xml);
insert into xmltest values (1, '<value>one</value>');
insert into xmltest values (2, '<value>two</value>');
select * from xmltest;
select cast((('<!--' + 'test') + '-->') as xml);
select cast((('<!--' + '-test') + '-->') as xml);
select cast((('<!--' + 'te st') + '-->') as xml);
select (select cast((('<!--' + 'hello') + '-->') as xml), (select 1 [tag], null [parent], 'foo' [qux!1] for xml explicit, type), cast((('<!--' + 'world') + '-->') as xml) for xml path (''), type);
select (select cast('hello' as xml), cast('you' as xml) for xml path (''), type);
select (select cast('<foo/>' as xml), cast(null as xml), cast('<?xml version="1.1" standalone="no"?><bar/>' as xml) for xml path (''), type);
select (select cast('<?xml version="1.1"?><foo/>' as xml), cast(null as xml), cast('<?xml version="1.1" standalone="no"?><bar/>' as xml) for xml path (''), type);
select (select cast(null as xml) for xml path (''), type);
select (select cast(null as xml), cast(null as xml) for xml path (''), type);
select (select 1 [tag], null [parent], 1 [element!1!one], 'deuce' [element!1!two], 'content' [element!1] for xml explicit, type);
select (select 1 [tag], null [parent], (select 1 [tag], null [parent], 'stuff' [nested!1] for xml explicit, type) [element!1] for xml explicit, type);
select (select 1 [tag], null [parent], 37 [num!1] for xml explicit, type);
select (select 1 [tag], null [parent], array[1, 2, 3] [foo!1] for xml explicit, type);
select (select 1 [tag], null [parent], 1 [foo!1!bar] for xml explicit, type);
select (select 1 [tag], null [parent], cast('2009-04-09 00:24:37' as datetime2) [foo!1!bar] for xml explicit, type);
select xmlparse(content '');
select xmlparse(content '  ');
select xmlparse(content 'abc');
select xmlparse(content '<abc>x</abc>');
select xmlparse(content '<relativens xmlns=''relative''/>');
select xmlparse(content '<nosuchprefix:tag/>');
select xmlparse(document '<abc>x</abc>');
select xmlparse(document '<relativens xmlns=''relative''/>');
select xmlparse(document '<nosuchprefix:tag/>');
select xmlpi(name foo);
select xmlpi(name xmlstuff);
select xmlpi(name foo, 'bar');
select xmlpi(name foo, null);
select xmlpi(name xmlstuff, null);
select xmlpi(name [xml-stylesheet], 'href="mystyle.css" type="text/css"');
select xmlpi(name foo, '   bar');
select xmlserialize(content data as varchar(20)) from xmltest;
select xmlserialize(content 'good' as char(10));
select xmlagg(data) from xmltest;
select xmlagg(data) from xmltest where id > 10;
select xmlpi(name [:::_xml_abc135.%-&_]);
select xmlpi(name [123]);
select xml [<!-- in SQL:2006+ a doc is content too--> <?y z?> <!DOCTYPE a><a/>];
select xml [<?xml version="1.0"?> <!-- hi--> <!DOCTYPE a><a/>];
select xml [<!DOCTYPE a><a/>];
create view xmlview1 as select cast((('<!--' + 'test') + '-->') as xml);
create view xmlview2 as select (select cast('hello' as xml), cast('you' as xml) for xml path (''), type);
create view xmlview3 as select (select 1 [tag], null [parent], 1 [element!1!:one:], 'deuce' [element!1!two], 'content&' [element!1] for xml explicit, type);
create view xmlview5 as select xmlparse(content '<abc>x</abc>');
create view xmlview6 as select xmlpi(name foo, 'bar');
create view xmlview8 as select xmlserialize(content 'good' as char(10));
create view xmlview9 as select xmlserialize(content 'good' as text);
select table_name, view_definition from information_schema.views where table_name like 'xmlview%' order by 1;
select case when ('<towns><town>Bidford-on-Avon</town><town>Cwmbran</town><town>Bristol</town></towns>'.exist('//town[text() = ''Toronto'']') = 1) then 1 when not ('<towns><town>Bidford-on-Avon</town><town>Cwmbran</town><town>Bristol</town></towns>'.exist('//town[text() = ''Toronto'']') = 1) then 0 end;
select case when ('<towns><town>Bidford-on-Avon</town><town>Cwmbran</town><town>Bristol</town></towns>'.exist('//town[text() = ''Cwmbran'']') = 1) then 1 when not ('<towns><town>Bidford-on-Avon</town><town>Cwmbran</town><town>Bristol</town></towns>'.exist('//town[text() = ''Cwmbran'']') = 1) then 0 end;
select case when ('<root/>'.exist('count(/nosuchtag)') = 1) then 1 when not ('<root/>'.exist('count(/nosuchtag)') = 1) then 0 end;
insert into xmltest values (4, cast('<menu><beers><name>Budvar</name><cost>free</cost><name>Carling</name><cost>lots</cost></beers></menu>' as xml));
insert into xmltest values (5, cast('<menu><beers><name>Molson</name><cost>free</cost><name>Carling</name><cost>lots</cost></beers></menu>' as xml));
insert into xmltest values (6, cast('<myns:menu xmlns:myns="http://myns.com"><myns:beers><myns:name>Budvar</myns:name><myns:cost>free</myns:cost><myns:name>Carling</myns:name><myns:cost>lots</myns:cost></myns:beers></myns:menu>' as xml));
insert into xmltest values (7, cast('<myns:menu xmlns:myns="http://myns.com"><myns:beers><myns:name>Molson</myns:name><myns:cost>free</myns:cost><myns:name>Carling</myns:name><myns:cost>lots</myns:cost></myns:beers></myns:menu>' as xml));
select count(id) from xmltest where (data.exist('/menu/beer') = 1);
select count(id) from xmltest where (data.exist('/menu/beers') = 1);
select count(id) from xmltest where (data.exist('/menu/beers/name[text() = ''Molson'']') = 1);
create table query (expr text);
insert into query values ('/menu/beers/cost[text() = ''lots'']');
select count(id) from xmltest, query where (data.exist(expr) = 1);
create table xmldata (data xml);
insert into xmldata values ('<ROWS>
<ROW id="1">
  <COUNTRY_ID>AU</COUNTRY_ID>
  <COUNTRY_NAME>Australia</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID>
</ROW>
<ROW id="2">
  <COUNTRY_ID>CN</COUNTRY_ID>
  <COUNTRY_NAME>China</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID>
</ROW>
<ROW id="3">
  <COUNTRY_ID>HK</COUNTRY_ID>
  <COUNTRY_NAME>HongKong</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID>
</ROW>
<ROW id="4">
  <COUNTRY_ID>IN</COUNTRY_ID>
  <COUNTRY_NAME>India</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID>
</ROW>
<ROW id="5">
  <COUNTRY_ID>JP</COUNTRY_ID>
  <COUNTRY_NAME>Japan</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID><PREMIER_NAME>Sinzo Abe</PREMIER_NAME>
</ROW>
<ROW id="6">
  <COUNTRY_ID>SG</COUNTRY_ID>
  <COUNTRY_NAME>Singapore</COUNTRY_NAME>
  <REGION_ID>3</REGION_ID><SIZE unit="km">791</SIZE>
</ROW>
</ROWS>');
select * from xmltableview1;
select cast(cast('xmltableview1' as pg_catalog.regclass) as pg_catalog.oid);
select * from xmltableview2;
select * from (select [t2].[x].value('(foo/namespace::node())[1]', 'text') a from (select cast('<foo/>' as xml)) [t1] ([x]) cross apply [t1].[x].nodes('.') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID] from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select row_number() over (order by (select 1)) id, [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID] from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(@id)[1]', 'int') id, [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID] from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(@id)[1]', 'int') id from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select row_number() over (order by (select 1)) id from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(@id)[1]', 'int') id, [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID], [t2].[x].value('(.)[1]', 'xml') rawdata from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(@id)[1]', 'int') id, [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID], [t2].[x].value('(./*)[1]', 'xml') rawdata from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x]));
select * from (select [t2].[x].value('(element)[1]', 'text') element from (select cast('<root><element>a1a<!-- aaaa -->a2a<?aaaaa?> <!--z-->  bbbb<x>xxx</x>cccc</element></root>' as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/root') [t2] ([x]));
select * from (select [t2].[x].value('(c)[1]', 'text') c from (select cast('<d><r><c><![CDATA[<hello> &"<>!<a>foo</a>]]></c></r><r><c>2</c></r></d>' as xml)) [t1] ([x]) cross apply [t1].[x].nodes('d/r') [t2] ([x]));
select xmltable.* from xmldata cross apply (select [t2].[x].value('(COUNTRY_NAME)[1]', 'text') [COUNTRY_NAME], [t2].[x].value('(REGION_ID)[1]', 'int') [REGION_ID] from (select cast(data as xml)) [t1] ([x]) cross apply [t1].[x].nodes('/ROWS/ROW[COUNTRY_NAME="Japan" or COUNTRY_NAME="India"]') [t2] ([x])) where [COUNTRY_NAME] = 'Japan';
insert into xmldata values ('<ROWS>
<ROW id="10">
  <COUNTRY_ID>CZ</COUNTRY_ID>
  <COUNTRY_NAME>Czech Republic</COUNTRY_NAME>
  <REGION_ID>2</REGION_ID><PREMIER_NAME>Milos Zeman</PREMIER_NAME>
</ROW>
<ROW id="11">
  <COUNTRY_ID>DE</COUNTRY_ID>
  <COUNTRY_NAME>Germany</COUNTRY_NAME>
  <REGION_ID>2</REGION_ID>
</ROW>
<ROW id="12">
  <COUNTRY_ID>FR</COUNTRY_ID>
  <COUNTRY_NAME>France</COUNTRY_NAME>
  <REGION_ID>2</REGION_ID>
</ROW>
</ROWS>');
insert into xmldata values ('<ROWS>
<ROW id="20">
  <COUNTRY_ID>EG</COUNTRY_ID>
  <COUNTRY_NAME>Egypt</COUNTRY_NAME>
  <REGION_ID>1</REGION_ID>
</ROW>
<ROW id="21">
  <COUNTRY_ID>SD</COUNTRY_ID>
  <COUNTRY_NAME>Sudan</COUNTRY_NAME>
  <REGION_ID>1</REGION_ID>
</ROW>
</ROWS>');
create table xmltest2 (x xml, _path text);
insert into xmltest2 values ('<d><r><ac>1</ac></r></d>', 'A');
insert into xmltest2 values ('<d><r><bc>2</bc></r></d>', 'B');
insert into xmltest2 values ('<d><r><cc>3</cc></r></d>', 'C');
insert into xmltest2 values ('<d><r><dc>2</dc></r></d>', 'D');
select xmltable.* from xmltest2 cross apply (select [t2].[x].value('(.)[1]', 'int') a from (select cast(x as xml)) [t1] ([x]) cross apply [t1].[x].nodes((('/d/r/' + lower(_path)) + 'c')) [t2] ([x]));
select * from (select [t2].[x].value('(.)[1]', 'xml') a, [t2].[x].value('(.)[1]', 'text') b, [t2].[x].value('("hi")[1]', 'text') c, [t2].[x].value('(. = "a")[1]', 'bit') d, [t2].[x].value('(string-length(.))[1]', 'int') e from (select cast('<a>a</a>' as xml)) [t1] ([x]) cross apply [t1].[x].nodes('*') [t2] ([x]));
select * from (select [t2].[x].value('("<foo/>")[1]', 'varchar(20)') a, [t2].[x].value('("<foo/>")[1]', 'xml') b from (select cast((select 1 [tag], null [parent], null [a!1] for xml explicit, type) as xml)) [t1] ([x]) cross apply [t1].[x].nodes('.') [t2] ([x]));
