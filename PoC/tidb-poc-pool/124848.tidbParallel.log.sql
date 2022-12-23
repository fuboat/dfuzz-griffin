select  
  subq_0.c4 as c0, 
  subq_0.c3 as c1, 
  subq_0.c2 as c2, 
  case when (null <
-- 929131227
 subq_0.c2) 
      or ((subq_0.c0 ^
-- 1867986153
 null) 
        and (subq_0.c4 AND
-- 1038504159
 null)) then subq_0.c3 else subq_0.c3 end
     as c3, 
  subq_0.c2 as c4, 
  subq_0.c3 as c5, 
  coalesce(subq_0.c2,
    subq_0.c3) as c6
from 
  (select  
        case when (ref_2.xxxxxxxx OR
-- 1739428453
 ref_4.student_id2) 
            and (ref_3.xxxxxxxx <=
-- 1542293981
 ref_1.xxxxxxxx) then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
           as c0, 
        ref_3.student_id4 as c1, 
        ref_0.student_id as c2, 
        ref_3.student_id4 as c3, 
        ref_0.student_id3 as c4
      from 
        students as ref_0
                inner join students3 as ref_1
                on (ref_0.student_id3 /
-- 1217906454
 ref_1.xxxxxxxx)
              left join students3 as ref_2
              on (ref_1.xxxxxxxx <>
-- 1171538404
 ref_1.student_id4)
            right join students3 as ref_3
            on (ref_0.student_id2 OR
-- 1315023418
 ref_0.student_id3)
          left join students as ref_4
            right join students3 as ref_5
            on (ref_4.student_id3 = ref_5.student_id4 )
          on ((ref_2.student_id4 is not NULL) 
              and (ref_2.xxxxxxxx =
-- 1068618951
 ref_0.student_id3))
      where ref_0.student_id <
-- 1707511956
 ref_3.xxxxxxxx) as subq_0
where VALUES
-- 1824792591
(
    subq_0.c2) /
-- 1991439051
 subq_0.c0