select  
  ref_0.student_id2 as c0, 
  ref_0.student_id2 as c1, 
  (select student_id from students)
     as c2, 
  ref_0.student_id2 as c3, 
  subq_0.c1 as c4, 
  subq_0.c2 as c5, 
  ref_0.student_id as c6, 
  subq_0.c2 as c7
from 
  students as ref_0
    left join (select  
          ref_3.student_id4 as c0, 
          ref_4.ttt as c1, 
          ref_2.student_id3 as c2, 
          ref_1.ttt as c3, 
          ref_5.student_id3 as c4
        from 
          students3 as ref_1
            left join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id2 >
-- 560130791
 null)
              inner join students3 as ref_4
                left join students as ref_5
                on (ref_4.student_id4 >
-- 560130791
 ref_4.xxxxxxxx)
              on (ref_5.student_id2 is NULL)
            on (ref_4.ttt &&
-- 400889327
 ref_1.xxxxxxxx)
        where (1=1)) as subq_0
    on (EXISTS (
        select  
            subq_0.c0 as c0, 
            subq_0.c2 as c1, 
            subq_0.c0 as c2
          from 
            students3 as ref_6
          where (1<>1)))
where VALUES
-- 1439046852
(
    subq_0.c1) XOR
-- 1894120867
 ref_0.student_id2