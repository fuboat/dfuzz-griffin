select  
  subq_0.c0 as c0
from 
  students3 as ref_0
    right join (select  
          ref_2.student_id3 as c0
        from 
          students3 as ref_1
            left join students as ref_2
            on (ref_1.student_id4 = ref_2.student_id )
        where ((select student_id4 from students3)
               MOD
-- 1959603505
 (select ttt from students3)
              ) 
          or ((ref_2.student_id <>
-- 1306393160
 ref_1.student_id4) 
            or (ref_1.xxxxxxxx AND
-- 1958447226
 ref_1.xxxxxxxx))) as subq_0
    on (ref_0.student_id4 = subq_0.c0 )
where VALUES
-- 171959493
(
    ref_0.ttt) OR
-- 335530814
 subq_0.c0