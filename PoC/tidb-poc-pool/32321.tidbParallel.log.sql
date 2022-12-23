select  
  subq_0.c5 as c0, 
  subq_0.c6 as c1, 
  subq_0.c3 as c2
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.xxxxxxxx as c1, 
        ref_1.ttt as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.ttt as c4, 
        ref_1.xxxxxxxx as c5, 
        (select student_id3 from students)
           as c6, 
        ref_0.student_id4 as c7, 
        ref_0.xxxxxxxx as c8, 
        ref_2.ttt as c9, 
        ref_1.ttt as c10, 
        83 as c11
      from 
        students3 as ref_0
          left join students3 as ref_1
            right join students3 as ref_2
            on (ref_1.xxxxxxxx = ref_2.xxxxxxxx )
          on ((select student_id from students)
                 is NULL)
      where (ref_2.xxxxxxxx <>
-- 349517445
 ref_2.xxxxxxxx) 
        or (EXISTS (
          select  
              ref_3.ttt as c0, 
              ref_0.ttt as c1, 
              ref_0.xxxxxxxx as c2, 
              ref_0.student_id4 as c3, 
              ref_0.student_id4 as c4, 
              ref_3.ttt as c5, 
              63 as c6, 
              ref_0.ttt as c7
            from 
              students3 as ref_3
            where ref_1.ttt is not NULL))) as subq_0
where subq_0.c9 LIKE
-- 1473144500
 VALUES
-- 1261227241
(
    subq_0.c8)