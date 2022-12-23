select  
  JSON_REMOVE
-- 900874211
(
    ref_3.student_id2,
    subq_1.c1) as c0, 
  coalesce(ref_4.xxxxxxxx,
    subq_1.c0) as c1, 
  ref_0.student_id3 as c2
from 
  students as ref_0
      right join students as ref_1
        left join students as ref_2
          left join students as ref_3
            inner join students3 as ref_4
            on (ref_4.ttt OR
-- 696947386
 ref_4.xxxxxxxx)
          on (ref_2.student_id = ref_4.student_id4 )
        on (ref_4.ttt =
-- 1469262009
 ref_2.student_id3)
      on (ref_4.xxxxxxxx &
-- 1843993368
 ref_4.ttt)
    inner join (select  
          subq_0.c0 as c0, 
          subq_0.c0 as c1, 
          subq_0.c0 as c2
        from 
          (select  
                ref_5.xxxxxxxx as c0
              from 
                students3 as ref_5
              where ref_5.xxxxxxxx ^
-- 1302539390
 ref_5.student_id4) as subq_0
        where subq_0.c0 <>
-- 1876855542
 (select student_id from students)
            ) as subq_1
    on ((ref_4.ttt ||
-- 29777560
 subq_1.c1) 
        and ((1=1)))
where ((nullif(ref_1.student_id,
        ref_3.student_id) >
-- 1782280524
 subq_1.c1) 
    or (POWER
-- 1593740418
(
        subq_1.c2,
        VALUES
-- 917073764
(
          ref_4.xxxxxxxx)) /
-- 653468858
 ref_3.student_id2)) 
  or (ref_4.xxxxxxxx <>
-- 638422090
 ref_4.ttt)