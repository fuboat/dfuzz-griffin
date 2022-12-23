select  
  subq_0.c2 as c0, 
  subq_0.c2 as c1, 
  ref_3.student_id2 as c2, 
  subq_0.c2 as c3
from 
  (select  
          ref_1.student_id as c0, 
          ref_0.student_id as c1, 
          ref_1.student_id3 as c2
        from 
          students as ref_0
            left join students as ref_1
            on ((1=1))
        where (ref_1.student_id3 LIKE
-- 1143932915
 null) 
          and ((select student_id from students)
               XOR
-- 444298960
 null)) as subq_0
    left join students as ref_2
      left join students as ref_3
      on (ref_2.student_id2 = ref_3.student_id )
    on (((select ttt from students3)
             ||
-- 1183874026
 (select ttt from students3)
            ) 
        or ((null ^
-- 1670325922
 (select xxxxxxxx from students3)
              ) 
          and (null <
-- 1362407396
 null)))
where (ref_2.student_id is NULL) 
  or ((select ttt from students3)
       &&
-- 2108911563
 coalesce(null,
      VALUES
-- 1275803427
(
        ref_2.student_id2)))