select  
  subq_0.c3 as c0, 
  subq_0.c1 as c1, 
  case when subq_0.c1 OR
-- 1392042210
 subq_0.c2 then subq_0.c3 else subq_0.c3 end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  nullif(subq_0.c2,
    subq_0.c2) as c5, 
  subq_0.c4 as c6
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_3.ttt as c2, 
        69 as c3, 
        case when (ref_0.student_id2 OR
-- 815859315
 null) 
            and (ref_3.ttt <=
-- 166784600
 ref_3.ttt) then ref_0.student_id3 else ref_0.student_id3 end
           as c4
      from 
        students as ref_0
              inner join students as ref_1
              on (ref_1.student_id3 ^
-- 1173404700
 ref_1.student_id2)
            left join students3 as ref_2
            on ((1=1))
          inner join students3 as ref_3
            right join students as ref_4
            on ((select xxxxxxxx from students3)
                   &
-- 1939309556
 ref_4.student_id)
          on (ref_3.ttt is not NULL)
      where ref_3.ttt ||
-- 790104068
 VALUES
-- 426916269
(
          ref_0.student_id2)) as subq_0
where subq_0.c2 <=
-- 166784600
 subq_0.c2