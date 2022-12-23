select  
  subq_0.c9 as c0, 
  subq_0.c4 as c1, 
  (select student_id from students)
     as c2, 
  case when EXISTS (
      select  
          ref_3.student_id4 as c0, 
          (select xxxxxxxx from students3)
             as c1, 
          subq_0.c10 as c2, 
          subq_0.c6 as c3, 
          (select student_id4 from students3)
             as c4, 
          subq_0.c0 as c5, 
          subq_0.c4 as c6, 
          ref_3.xxxxxxxx as c7, 
          subq_0.c4 as c8, 
          ref_3.student_id4 as c9, 
          ref_3.ttt as c10, 
          subq_0.c9 as c11, 
          subq_0.c6 as c12
        from 
          students3 as ref_3
        where (1=1)) then subq_0.c6 else subq_0.c6 end
     as c3, 
  subq_0.c5 as c4, 
  subq_0.c0 as c5, 
  (select student_id2 from students)
     as c6, 
  subq_0.c8 as c7, 
  subq_0.c2 as c8, 
  subq_0.c3 as c9
from 
  (select  
        ref_2.student_id4 as c0, 
        ref_1.student_id as c1, 
        ref_0.student_id3 as c2, 
        ref_0.student_id as c3, 
        ref_2.student_id4 as c4, 
        ref_0.student_id2 as c5, 
        ref_0.student_id as c6, 
        ref_1.student_id as c7, 
        (select student_id from students)
           as c8, 
        ref_0.student_id as c9, 
        ref_2.student_id4 as c10
      from 
        students as ref_0
            left join students as ref_1
            on (null <>
-- 1945168126
 (select xxxxxxxx from students3)
                  )
          left join students3 as ref_2
          on (43 AND
-- 165669314
 ref_2.ttt)
      where ref_1.student_id2 is NULL) as subq_0
where (null AND
-- 320177687
 nullif(null,
      VALUES
-- 1893605216
(
        subq_0.c3))) 
  or ((power
-- 754559859
(
        null,
        subq_0.c4) LIKE
-- 1259064611
 subq_0.c5) 
    and (subq_0.c7 is NULL))