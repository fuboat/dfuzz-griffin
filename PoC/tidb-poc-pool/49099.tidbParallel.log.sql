select  
  ref_3.student_id3 as c0, 
  ref_3.student_id2 as c1
from 
  (select  
          ref_0.student_id as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id3 as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where (select xxxxxxxx from students3)
             >
-- 524688209
 (select ttt from students3)
            ) as subq_0
    inner join students3 as ref_1
      right join students3 as ref_2
        right join students as ref_3
        on ((select student_id4 from students3)
               %
-- 1734575198
 ref_2.ttt)
      on (ref_1.student_id4 = ref_2.student_id4 )
    on ((ref_2.xxxxxxxx !=
-- 336465782
 ref_1.ttt) 
        or (subq_0.c2 MOD
-- 1402961682
 ref_3.student_id3))
where VALUES
-- 326127303
(
    ref_2.xxxxxxxx) <=
-- 502278611
 coalesce(ref_1.ttt,
    case when ref_1.ttt *
-- 2040332871
 ref_1.ttt then ref_2.ttt else ref_2.ttt end
      )