select  
  (select xxxxxxxx from students3)
     as c0, 
  ref_2.ttt as c1, 
  ref_4.ttt as c2, 
  nullif(2,
    subq_0.c1) as c3, 
  subq_0.c2 as c4, 
  ref_4.student_id4 as c5, 
  ref_2.ttt as c6, 
  ref_2.ttt as c7, 
  (select student_id4 from students3)
     as c8, 
  ref_4.student_id4 as c9, 
  72 as c10
from 
  students as ref_0
        inner join students as ref_1
          left join students3 as ref_2
          on (ref_1.student_id3 = ref_2.student_id4 )
        on (ref_0.student_id3 = ref_2.student_id4 )
      left join (select  
            ref_3.ttt as c0, 
            ref_3.student_id4 as c1, 
            ref_3.xxxxxxxx as c2, 
            ref_3.xxxxxxxx as c3
          from 
            students3 as ref_3
          where ref_3.xxxxxxxx =
-- 2006811972
 ref_3.student_id4) as subq_0
      on (ref_0.student_id = subq_0.c1 )
    inner join students3 as ref_4
    on (ref_2.student_id4 = ref_4.student_id4 )
where (((1=1)) 
    and (VALUES
-- 30817357
(
        ref_0.student_id3) is NULL)) 
  or (ref_4.ttt ||
-- 76593093
 null)