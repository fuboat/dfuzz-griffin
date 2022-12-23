select  
  43 as c0, 
  subq_0.c9 as c1, 
  ref_3.student_id as c2
from 
  students as ref_0
    left join students as ref_1
          left join students3 as ref_2
            right join students as ref_3
              inner join students3 as ref_4
              on (ref_4.ttt is not NULL)
            on (null |
-- 68822516
 ref_4.ttt)
          on (ref_3.student_id <=
-- 148218652
 ref_1.student_id3)
        right join students as ref_5
        on (90 is not NULL)
      inner join (select  
            ref_6.student_id3 as c0, 
            ref_6.student_id2 as c1, 
            ref_6.student_id2 as c2, 
            (select student_id3 from students)
               as c3, 
            ref_6.student_id3 as c4, 
            ref_6.student_id2 as c5, 
            ref_6.student_id2 as c6, 
            ref_6.student_id2 as c7, 
            ref_6.student_id3 as c8, 
            ref_6.student_id as c9, 
            ref_6.student_id2 as c10, 
            ref_6.student_id3 as c11, 
            ref_6.student_id2 as c12, 
            ref_6.student_id2 as c13, 
            ref_6.student_id3 as c14, 
            ref_6.student_id2 as c15, 
            ref_6.student_id as c16, 
            ref_6.student_id3 as c17
          from 
            students as ref_6
          where ref_6.student_id2 is NULL) as subq_0
      on (VALUES
-- 1275803427
(
            ref_4.xxxxxxxx) %
-- 204439060
 subq_0.c12)
    on ((((select ttt from students3)
               *
-- 1074271246
 ref_4.ttt) 
          and (ref_2.ttt ^
-- 2137798942
 ref_4.ttt)) 
        or (ref_4.ttt &&
-- 1653005979
 ref_2.ttt))
where ref_4.ttt OR
-- 314760620
 ref_4.ttt