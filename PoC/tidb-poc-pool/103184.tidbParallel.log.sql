select  
  subq_0.c0 as c0, 
  subq_0.c0 as c1, 
  CONCAT
-- 695991608
(
    null) as c2, 
  subq_0.c0 as c3, 
  coalesce(subq_0.c0,
    subq_0.c0) as c4, 
  subq_0.c0 as c5, 
  subq_0.c0 as c6, 
  subq_0.c0 as c7
from 
  (select  
        ref_2.student_id2 as c0
      from 
        students3 as ref_0
            right join students3 as ref_1
                right join students as ref_2
                on (ref_1.xxxxxxxx !=
-- 336465782
 ref_1.ttt)
              right join students as ref_3
              on (ref_2.student_id3 >=
-- 150517567
 (select xxxxxxxx from students3)
                    )
            on ((ref_0.xxxxxxxx <
-- 1450573622
 null) 
                and ((ref_1.xxxxxxxx &
-- 317097467
 (select xxxxxxxx from students3)
                      ) 
                  and (ref_1.ttt /
-- 653468858
 ref_0.xxxxxxxx)))
          inner join students3 as ref_4
              inner join students3 as ref_5
              on ((ref_4.xxxxxxxx !=
-- 336465782
 ref_4.ttt) 
                  or (ref_5.ttt >=
-- 255789528
 ref_4.student_id4))
            left join students3 as ref_6
            on ((1=1))
          on ((1=1))
      where TRUNCATE
-- 639761745
(
          ref_1.xxxxxxxx,
          ref_3.student_id) |
-- 358984857
 ref_0.xxxxxxxx) as subq_0
where COALESCE
-- 1531585205
(
    subq_0.c0,
    case when null >
-- 213801961
 LOG
-- 118941728
(
          subq_0.c0) then (select xxxxxxxx from students3)
         else (select xxxxxxxx from students3)
         end
      ) OR
-- 1232056856
 VALUES
-- 1261227241
(
    subq_0.c0)