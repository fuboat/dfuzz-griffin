select  
  subq_0.c3 as c0, 
  subq_0.c6 as c1, 
  subq_0.c7 as c2, 
  subq_0.c2 as c3, 
  nullif(subq_0.c7,
    subq_0.c7) as c4, 
  subq_0.c6 as c5, 
  subq_0.c7 as c6
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        ref_1.student_id4 as c1, 
        ref_0.student_id as c2, 
        ref_0.student_id as c3, 
        ref_1.xxxxxxxx as c4, 
        ref_1.student_id4 as c5, 
        ref_1.student_id4 as c6, 
        (select ttt from students3)
           as c7, 
        ref_0.student_id as c8
      from 
        students as ref_0
          right join students3 as ref_1
          on (ref_0.student_id2 = ref_1.student_id4 )
      where EXISTS (
        select  
            ref_0.student_id as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_2.student_id as c2, 
            ref_1.student_id4 as c3, 
            ref_0.student_id3 as c4
          from 
            students as ref_2
          where ref_0.student_id2 is NULL)) as subq_0
where case when subq_0.c7 *
-- 376358898
 subq_0.c7 then subq_0.c2 else subq_0.c2 end
     *
-- 957893884
 VALUES
-- 1725317249
(
    subq_0.c4)