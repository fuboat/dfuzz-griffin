WITH 
jennifer_0 AS (select  
    VALUES
-- 1716929947
(
      subq_0.c2) as c0, 
    ref_0.student_id as c1, 
    subq_1.c5 as c2
  from 
    students as ref_0
      right join (select  
              ref_1.ttt as c0, 
              ref_1.student_id4 as c1, 
              ref_1.ttt as c2, 
              ref_1.ttt as c3, 
              ref_1.ttt as c4, 
              ref_1.student_id4 as c5
            from 
              students3 as ref_1
            where EXISTS (
              select  
                  ref_2.student_id3 as c0, 
                  ref_2.student_id3 as c1, 
                  ref_2.student_id2 as c2
                from 
                  students as ref_2
                where ref_2.student_id3 ||
-- 77162161
 ref_1.ttt)) as subq_0
        left join (select  
              ref_4.student_id3 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id2 as c2, 
              ref_4.student_id2 as c3, 
              ref_3.student_id as c4, 
              ref_4.student_id3 as c5, 
              ref_3.student_id as c6
            from 
              students as ref_3
                right join students as ref_4
                on (ref_4.student_id2 <=
-- 125499895
 (select ttt from students3)
                      )
            where (select xxxxxxxx from students3)
                 !=
-- 334870019
 null) as subq_1
        on (subq_1.c5 |
-- 790104068
 null)
      on ((((select xxxxxxxx from students3)
                 >
-- 2009589844
 subq_0.c3) 
            or (EXISTS (
              select  
                  6 as c0, 
                  subq_1.c5 as c1, 
                  ref_5.student_id as c2, 
                  ref_5.student_id as c3, 
                  ref_0.student_id as c4, 
                  ref_5.student_id3 as c5
                from 
                  students as ref_5
                where (1=1)))) 
          or ((subq_0.c3 MOD
-- 461669460
 subq_0.c0) 
            and (((subq_1.c4 is not NULL) 
                and ((1<>1))) 
              and ((1=1)))))
  where ((subq_1.c0 %
-- 829056151
 subq_0.c4) 
      and (subq_0.c3 <>
-- 298374069
 subq_1.c3)) 
    or (31 ^
-- 1022450290
 coalesce(subq_0.c3,
        subq_0.c2)))
select  
    ref_6.c2 as c0, 
    ref_6.c2 as c1, 
    least
-- 1798675331
(
      ref_6.c1,
      coalesce((select ttt from students3)
          ,
        null)) as c2, 
    ref_6.c1 as c3, 
    (select student_id from students)
       as c4
  from 
    jennifer_0 as ref_6
  where ref_6.c0 <
-- 213576803
 ref_6.c1
