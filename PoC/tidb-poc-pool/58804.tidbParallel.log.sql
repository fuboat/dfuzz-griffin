select  
  nullif(subq_0.c0,
    ref_4.student_id2) as c0, 
  ref_4.student_id2 as c1
from 
  (select  
          ref_3.student_id2 as c0, 
          ref_1.student_id2 as c1, 
          ref_0.ttt as c2
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.xxxxxxxx <
-- 1820388464
 ref_0.ttt)
            inner join students3 as ref_2
              left join students as ref_3
              on ((ref_3.student_id3 is not NULL) 
                  or (ref_2.xxxxxxxx LIKE
-- 1543755629
 ref_2.ttt))
            on (ref_1.student_id3 /
-- 76065818
 ref_0.xxxxxxxx)
        where ref_1.student_id3 &&
-- 1947346619
 ref_1.student_id3) as subq_0
    right join students as ref_4
      left join (select  
            (select student_id from students)
               as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id3 as c3
          from 
            students as ref_5
          where ref_5.student_id2 &&
-- 1194953865
 (select ttt from students3)
              ) as subq_1
      on (ref_4.student_id3 %
-- 1734575198
 null)
    on (subq_1.c1 <=
-- 1346811305
 subq_0.c2)
where VALUES
-- 1028676782
(
    subq_0.c2) LIKE
-- 1543755629
 subq_0.c2