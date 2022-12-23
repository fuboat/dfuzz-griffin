WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0, 
    ref_0.student_id2 as c1
  from 
    students as ref_0
  where ref_0.student_id2 LIKE
-- 1189256387
 ref_0.student_id), 

jennifer_1 AS (select  
    ref_2.student_id2 as c0, 
    ref_4.student_id2 as c1, 
    ref_8.student_id as c2
  from 
    students as ref_1
        inner join students as ref_2
            inner join students as ref_3
            on ((1<>1))
          left join students as ref_4
              right join students as ref_5
              on (ref_4.student_id2 LIKE
-- 1189256387
 ref_4.student_id)
            inner join students as ref_6
            on ((ref_4.student_id =
-- 188043983
 ref_5.student_id) 
                or ((1<>1)))
          on (EXISTS (
              select  
                  73 as c0, 
                  (select student_id2 from students)
                     as c1, 
                  ref_7.student_id2 as c2, 
                  (select student_id from students)
                     as c3, 
                  ref_5.student_id2 as c4, 
                  ref_6.student_id as c5, 
                  ref_4.student_id as c6, 
                  (select student_id from students)
                     as c7
                from 
                  students as ref_7
                where ref_7.student_id is not NULL))
        on ((select student_id2 from students)
               LIKE
-- 1189256387
 ref_1.student_id)
      inner join students as ref_8
      on ((((1<>1)) 
            and (ref_4.student_id >=
-- 879683501
 (select student_id from students)
                )) 
          and (ref_3.student_id MOD
-- 355126162
 ref_6.student_id))
  where CHAR
-- 286316151
(
      cast(ref_2.student_id as DOUBLE)) LIKE
-- 1189256387
 ref_4.student_id), 

jennifer_2 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_9.student_id as c0, 
                  ref_9.student_id2 as c1, 
                  ref_9.student_id2 as c2
                from 
                  students as ref_10
                where (select student_id from students)
                     LIKE
-- 890060908
 ref_9.student_id2) then ref_9.student_id else ref_9.student_id end
             as c0
        from 
          students as ref_9
        where (ref_9.student_id <=
-- 2045064825
 ref_9.student_id) 
          or (ref_9.student_id is NULL)) as subq_0
  where ((cast(nullif(subq_0.c0,
          subq_0.c0) as DOUBLE) <>
-- 159897004
 subq_0.c0) 
      or ((subq_0.c0 MOD
-- 355126162
 subq_0.c0) 
        or ((((((cast(null as DOUBLE) MOD
-- 355126162
 subq_0.c0) 
                  or (subq_0.c0 <>
-- 159897004
 subq_0.c0)) 
                and ((select student_id from students)
                     ==
-- 2014126950
 subq_0.c0)) 
              and (((1<>1)) 
                or (cast(null as DOUBLE) MOD
-- 355126162
 subq_0.c0))) 
            and (subq_0.c0 LIKE
-- 890060908
 cast(null as TEXT))) 
          or (subq_0.c0 >=
-- 879683501
 subq_0.c0)))) 
    or (subq_0.c0 >
-- 228698447
 subq_0.c0))
select  
    subq_1.c0 as c0
  from 
    (select  
          ref_11.c1 as c0, 
          ref_13.c2 as c1, 
          ref_12.c0 as c2, 
          ref_13.c0 as c3
        from 
          jennifer_0 as ref_11
                inner join jennifer_2 as ref_12
                on (ref_12.c0 is not NULL)
              left join jennifer_1 as ref_13
              on ((1<>1))
            right join jennifer_0 as ref_14
            on (ref_14.c0 is NULL)
        where (ref_13.c2 <>
-- 159897004
 ref_12.c0) 
          or (ref_12.c0 LIKE
-- 1375552878
 ref_12.c0)) as subq_1
  where subq_1.c3 LIKE
-- 1769615304
 subq_1.c3
