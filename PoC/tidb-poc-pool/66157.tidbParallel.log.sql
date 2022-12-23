select  
  ref_1.student_id4 as c0, 
  (select student_id3 from students)
     as c1
from 
  students as ref_0
        inner join students3 as ref_1
          inner join students as ref_2
          on ((1<>1))
        on (ref_0.student_id3 is not NULL)
      left join students as ref_3
      on ((1<>1))
    left join (select  
            ref_4.student_id3 as c0
          from 
            students as ref_4
          where (((1=1)) 
              and ((select xxxxxxxx from students3)
                   <>
-- 1706928570
 null)) 
            or ((((select xxxxxxxx from students3)
                     %
-- 1920083750
 ref_4.student_id3) 
                or ((1=1))) 
              or ((select xxxxxxxx from students3)
                   &
-- 1086186434
 (select xxxxxxxx from students3)
                  ))) as subq_0
      left join (select  
            ref_5.xxxxxxxx as c0, 
            ref_5.ttt as c1, 
            ref_5.ttt as c2, 
            ref_5.xxxxxxxx as c3
          from 
            students3 as ref_5
          where ref_5.xxxxxxxx is NULL) as subq_1
      on ((select ttt from students3)
             LIKE
-- 1435014241
 subq_1.c0)
    on (subq_1.c1 &&
-- 1807181353
 subq_1.c1)
where VALUES
-- 348598639
(
    subq_1.c0) OR
-- 1960840507
 ref_1.student_id4