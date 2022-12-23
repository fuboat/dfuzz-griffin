select  
  subq_0.c6 as c0, 
  subq_0.c0 as c1, 
  subq_0.c5 as c2, 
  (select student_id2 from students)
     as c3, 
  55 as c4, 
  subq_0.c3 as c5, 
  subq_0.c2 as c6, 
  subq_0.c2 as c7
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_2.student_id as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_0.student_id4 as c3, 
        79 as c4, 
        ref_1.xxxxxxxx as c5, 
        (select ttt from students3)
           as c6, 
        ref_2.student_id as c7, 
        ref_2.student_id3 as c8, 
        ref_0.ttt as c9
      from 
        students3 as ref_0
          left join students3 as ref_1
            left join students as ref_2
            on (ref_2.student_id3 is not NULL)
          on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
      where ref_0.ttt %
-- 1501520182
 VALUES
-- 435305452
(
          ref_2.student_id)) as subq_0
where case when subq_0.c7 XOR
-- 436756
 subq_0.c3 then null else null end
     =
-- 1792534373
 null