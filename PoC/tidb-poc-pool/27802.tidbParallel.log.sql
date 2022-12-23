select  
  subq_0.c3 as c0, 
  coalesce(ref_5.student_id3,
    subq_0.c3) as c1, 
  subq_0.c1 as c2, 
  PERIOD_DIFF
-- 1350422715
(
    subq_0.c6,
    subq_0.c5) as c3
from 
  (select  
            ref_1.student_id as c0, 
            ref_0.ttt as c1, 
            ref_1.student_id as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_2.student_id2 as c4, 
            ref_1.student_id as c5, 
            ref_2.student_id as c6, 
            ref_2.student_id as c7, 
            ref_1.student_id3 as c8, 
            ref_2.student_id as c9, 
            ref_0.ttt as c10
          from 
            students3 as ref_0
                right join students as ref_1
                on (ref_0.xxxxxxxx is not NULL)
              left join students as ref_2
              on (ref_0.ttt =
-- 774044599
 ref_1.student_id)
          where ref_0.xxxxxxxx =
-- 195740084
 ref_0.ttt) as subq_0
      inner join (select  
            ref_3.student_id4 as c0, 
            ref_3.ttt as c1
          from 
            students3 as ref_3
              left join students as ref_4
              on (((select student_id from students)
                       <
-- 6939507
 ref_3.xxxxxxxx) 
                  and (ref_4.student_id is not NULL))
          where ref_3.student_id4 is NULL) as subq_1
      on (null <>
-- 1057467587
 (select xxxxxxxx from students3)
            )
    right join students as ref_5
    on (EXISTS (
        select  
            ref_5.student_id2 as c0, 
            subq_1.c1 as c1, 
            ref_5.student_id as c2
          from 
            students as ref_6
          where (1=1)))
where case when (((select ttt from students3)
             OR
-- 318561886
 19) 
        or (((ref_5.student_id XOR
-- 1001089438
 subq_0.c0) 
            and (subq_0.c5 <=
-- 776532036
 (select xxxxxxxx from students3)
                )) 
          and ((1=1)))) 
      and (subq_0.c9 XOR
-- 983631233
 (select xxxxxxxx from students3)
          ) then VALUES
-- 311524657
(
      subq_0.c4) else VALUES
-- 311524657
(
      subq_0.c4) end
     !=
-- 336465782
 coalesce(null,
    subq_0.c10)