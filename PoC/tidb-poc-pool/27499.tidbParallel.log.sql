select  
  subq_0.c3 as c0, 
  subq_0.c4 as c1
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        (select xxxxxxxx from students3)
           as c1, 
        ref_3.ttt as c2, 
        ref_0.student_id as c3, 
        ref_1.student_id2 as c4, 
        26 as c5
      from 
        students as ref_0
          left join students as ref_1
              left join students3 as ref_2
              on (ref_1.student_id3 &&
-- 894429689
 ref_2.ttt)
            inner join students3 as ref_3
            on ((ref_3.xxxxxxxx OR
-- 104152274
 ref_3.student_id4) 
                and (ref_2.ttt <>
-- 7684930
 ref_1.student_id2))
          on (ref_3.xxxxxxxx !=
-- 1726956429
 ref_2.ttt)
      where (VALUES
-- 662536258
(
            ref_0.student_id3) <>
-- 824272813
 ref_3.student_id4) 
        and (((ref_0.student_id2 is not NULL) 
            or (ref_3.ttt >
-- 337739299
 ref_3.xxxxxxxx)) 
          or ((1=1)))) as subq_0
where subq_0.c2 <=
-- 1037127828
 subq_0.c2