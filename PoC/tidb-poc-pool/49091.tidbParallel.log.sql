select  
  subq_0.c1 as c0
from 
  (select  
        coalesce(ref_0.student_id4,
          ref_1.student_id3) as c0, 
        ref_0.xxxxxxxx as c1, 
        43 as c2, 
        ref_0.xxxxxxxx as c3, 
        case when (1=1) then ref_2.student_id2 else ref_2.student_id2 end
           as c4, 
        ref_1.student_id2 as c5, 
        ref_3.student_id3 as c6
      from 
        students3 as ref_0
            inner join students as ref_1
              right join students as ref_2
              on (ref_1.student_id3 = ref_2.student_id )
            on (ref_2.student_id3 is not NULL)
          right join students as ref_3
            right join students3 as ref_4
            on (ref_4.ttt <>
-- 1673314871
 null)
          on (ref_4.student_id4 &&
-- 1226717044
 ref_0.ttt)
      where (1=1)) as subq_0
where VALUES
-- 1774443701
(
    subq_0.c4) XOR
-- 662156191
 subq_0.c1