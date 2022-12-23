select  
  (select student_id from students)
     as c0
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_4.ttt as c1, 
        ref_0.xxxxxxxx as c2
      from 
        students3 as ref_0
              left join students as ref_1
              on ((ref_0.xxxxxxxx ||
-- 417403375
 ref_0.xxxxxxxx) 
                  and (ref_1.student_id3 is NULL))
            right join students as ref_2
                inner join students as ref_3
                on (null ^
-- 2081813252
 ref_3.student_id2)
              right join students3 as ref_4
              on ((ref_4.ttt !=
-- 371371000
 ref_4.ttt) 
                  and ((1<>1)))
            on ((select student_id4 from students3)
                   %
-- 716510225
 ref_4.ttt)
          left join students3 as ref_5
          on (ref_2.student_id is not NULL)
      where ref_4.student_id4 is not NULL) as subq_0
where coalesce(subq_0.c0,
    subq_0.c0) <>
-- 460855525
 case when subq_0.c2 =
-- 464395013
 case when (subq_0.c0 AND
-- 750737802
 subq_0.c0) 
          and (subq_0.c1 is NULL) then subq_0.c2 else subq_0.c2 end
         then VALUES
-- 917627997
(
      subq_0.c1) else VALUES
-- 917627997
(
      subq_0.c1) end
    