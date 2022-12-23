select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  subq_0.c1 as c2, 
  (select student_id2 from students)
     as c3, 
  (select student_id from students)
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c2 as c6, 
  subq_0.c0 as c7, 
  (select student_id4 from students3)
     as c8, 
  subq_0.c2 as c9, 
  case when (EXISTS (
        select  
            ref_3.student_id2 as c0, 
            ref_3.student_id as c1, 
            subq_0.c0 as c2
          from 
            students as ref_3
          where EXISTS (
            select  
                ref_3.student_id3 as c0, 
                subq_0.c2 as c1
              from 
                students3 as ref_4
              where ref_4.xxxxxxxx /
-- 1974526587
 ref_4.ttt))) 
      and ((1=1)) then subq_0.c1 else subq_0.c1 end
     as c10, 
  subq_0.c0 as c11, 
  subq_0.c0 as c12
from 
  (select  
        ref_2.student_id3 as c0, 
        ref_2.student_id3 as c1, 
        ref_0.student_id4 as c2
      from 
        students3 as ref_0
            left join students3 as ref_1
            on (ref_1.ttt &
-- 1789545183
 ref_1.xxxxxxxx)
          left join students as ref_2
          on (ref_0.ttt >
-- 840764704
 ref_1.xxxxxxxx)
      where VALUES
-- 1941110138
(
          ref_0.ttt) %
-- 98247530
 ref_2.student_id3) as subq_0
where 74 <
-- 751841726
 subq_0.c2