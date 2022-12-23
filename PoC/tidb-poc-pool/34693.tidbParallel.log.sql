WITH 
jennifer_0 AS (select  
    (select ttt from students3)
       as c0, 
    ref_0.xxxxxxxx as c1, 
    ref_0.ttt as c2, 
    case when ref_0.student_id4 is NULL then ref_0.ttt else ref_0.ttt end
       as c3, 
    69 as c4
  from 
    students3 as ref_0
  where case when ref_0.xxxxxxxx <>
-- 1647613592
 ref_0.xxxxxxxx then ref_0.student_id4 else ref_0.student_id4 end
       >=
-- 2093469182
 ref_0.ttt)
select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1, 
    subq_0.c3 as c2, 
    case when null MOD
-- 530664456
 null then subq_0.c2 else subq_0.c2 end
       as c3, 
    subq_0.c0 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    subq_0.c2 as c7, 
    subq_0.c0 as c8, 
    subq_0.c1 as c9
  from 
    (select  
          ref_1.student_id2 as c0, 
          ref_3.student_id as c1, 
          ref_3.student_id as c2, 
          ref_3.student_id3 as c3
        from 
          students as ref_1
              right join jennifer_0 as ref_2
              on (ref_1.student_id3 is not NULL)
            left join students as ref_3
            on (ref_1.student_id = ref_3.student_id )
        where ref_3.student_id3 |
-- 1867986153
 ref_2.c1) as subq_0
  where (repeat
-- 63999835
(
        case when subq_0.c1 *
-- 1989510815
 subq_0.c0 then null else null end
          ,
        null) &&
-- 1471012792
 subq_0.c2) 
    or ((subq_0.c1 %
-- 1297089074
 nullif(null,
          VALUES
-- 2128330797
(
            subq_0.c0))) 
      and (((select xxxxxxxx from students3)
             LIKE
-- 847022408
 (select ttt from students3)
            ) 
        or (null OR
-- 639614522
 pow
-- 281870196
(
            (select xxxxxxxx from students3)
              ,
            subq_0.c1))))
