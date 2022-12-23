select  
  subq_0.c0 as c0
from 
  (select  
        ref_1.ttt as c0, 
        ref_0.student_id3 as c1, 
        ref_4.student_id as c2, 
        ref_4.student_id2 as c3, 
        ref_0.student_id2 as c4, 
        ref_1.student_id4 as c5, 
        ref_0.student_id2 as c6, 
        ref_3.student_id4 as c7
      from 
        students as ref_0
            left join students3 as ref_1
            on (ref_1.ttt is NULL)
          inner join students3 as ref_2
            left join students3 as ref_3
              right join students as ref_4
              on ((null !=
-- 1675498940
 ref_3.ttt) 
                  or (ref_3.ttt ||
-- 488059543
 null))
            on (null AND
-- 641888835
 null)
          on ((1=1))
      where ref_3.ttt >=
-- 1638341203
 ref_3.student_id4) as subq_0
where case when subq_0.c0 /
-- 1490865220
 coalesce((select ttt from students3)
          ,
        subq_0.c0) then coalesce(null,
      VALUES
-- 1037999382
(
        subq_0.c5)) else coalesce(null,
      VALUES
-- 1037999382
(
        subq_0.c5)) end
     <
-- 225040072
 subq_0.c0