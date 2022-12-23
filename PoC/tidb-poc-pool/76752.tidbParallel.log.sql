WITH 
jennifer_0 AS (select  
    subq_1.c1 as c0, 
    ref_0.student_id4 as c1
  from 
    students3 as ref_0
      inner join (select  
              ref_1.ttt as c0, 
              ref_1.student_id4 as c1, 
              ref_1.student_id4 as c2
            from 
              students3 as ref_1
            where ref_1.ttt <=
-- 1015256865
 ref_1.ttt) as subq_0
        right join (select  
              ref_2.student_id2 as c0, 
              35 as c1, 
              ref_2.student_id3 as c2, 
              ref_2.student_id2 as c3, 
              ref_2.student_id2 as c4, 
              ref_2.student_id3 as c5, 
              69 as c6, 
              ref_2.student_id as c7
            from 
              students as ref_2
            where null ^
-- 356758725
 (select xxxxxxxx from students3)
                ) as subq_1
        on (((select xxxxxxxx from students3)
                 &&
-- 1925838089
 subq_0.c1) 
            and (subq_1.c6 <>
-- 5579006
 subq_1.c1))
      on (subq_1.c2 <>
-- 5579006
 subq_1.c1)
  where (ref_0.xxxxxxxx LIKE
-- 1070611706
 subq_1.c0) 
    and (VALUES
-- 1031578777
(
        ref_0.xxxxxxxx) <
-- 332581582
 ref_0.xxxxxxxx))
select  
    (select student_id2 from students)
       as c0, 
    ref_3.c0 as c1, 
    ref_3.c1 as c2, 
    ref_3.c0 as c3, 
    ref_3.c0 as c4, 
    ref_3.c0 as c5, 
    nullif(concat_ws
-- 872306766
(
        null,
        ref_3.c1),
      (select xxxxxxxx from students3)
        ) as c6, 
    ref_3.c0 as c7
  from 
    jennifer_0 as ref_3
  where ref_3.c1 %
-- 405991003
 ref_3.c1
