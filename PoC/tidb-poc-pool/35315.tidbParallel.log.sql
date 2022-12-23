select  
  ref_4.student_id as c0, 
  (select student_id2 from students)
     as c1, 
  ref_5.student_id3 as c2, 
  subq_0.c1 as c3, 
  subq_0.c2 as c4, 
  ref_5.student_id3 as c5
from 
  students3 as ref_0
    inner join students3 as ref_1
        inner join students as ref_2
        on ((ref_1.student_id4 is not NULL) 
            or (ref_1.ttt /
-- 1148830593
 ref_1.ttt))
      inner join (select  
              ref_3.student_id4 as c0, 
              ref_3.xxxxxxxx as c1, 
              ref_3.student_id4 as c2, 
              ref_3.student_id4 as c3, 
              ref_3.xxxxxxxx as c4, 
              ref_3.student_id4 as c5
            from 
              students3 as ref_3
            where (((select xxxxxxxx from students3)
                     AND
-- 1729887057
 ref_3.xxxxxxxx) 
                or (ref_3.ttt &
-- 1755644008
 ref_3.student_id4)) 
              and (ref_3.student_id4 is NULL)) as subq_0
        left join students as ref_4
          inner join students as ref_5
          on (ref_4.student_id2 = ref_5.student_id )
        on ((select student_id2 from students)
               is not NULL)
      on (ref_1.ttt %
-- 321244823
 ref_1.xxxxxxxx)
    on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
where (subq_0.c1 is NULL) 
  and (VALUES
-- 1232549909
(
      ref_5.student_id2) <
-- 1749024605
 ref_5.student_id3)