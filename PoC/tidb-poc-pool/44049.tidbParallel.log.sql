select  
  subq_0.c5 as c0, 
  subq_0.c5 as c1, 
  subq_0.c0 as c2, 
  (select student_id4 from students3)
     as c3, 
  subq_0.c1 as c4, 
  subq_0.c5 as c5, 
  subq_0.c1 as c6, 
  case when subq_0.c6 &&
-- 114928237
 subq_0.c3 then subq_0.c0 else subq_0.c0 end
     as c7
from 
  (select  
        ref_0.student_id3 as c0, 
        VALUES
-- 2130205246
(
          ref_1.ttt) as c1, 
        ref_0.student_id as c2, 
        ref_1.xxxxxxxx as c3, 
        case when ((ref_0.student_id2 is not NULL) 
              and ((ref_0.student_id3 is NULL) 
                and (ref_2.xxxxxxxx is NULL))) 
            or ((1=1)) then ref_0.student_id3 else ref_0.student_id3 end
           as c4, 
        ref_0.student_id2 as c5, 
        ref_1.ttt as c6
      from 
        students as ref_0
          right join students3 as ref_1
            left join students3 as ref_2
            on (ref_1.ttt = ref_2.ttt )
          on (ref_2.ttt <
-- 1560170322
 ref_2.xxxxxxxx)
      where ref_2.xxxxxxxx OR
-- 532934577
 ref_2.ttt) as subq_0
where (subq_0.c1 is NULL) 
  or (subq_0.c4 MOD
-- 1558818427
 subq_0.c6)