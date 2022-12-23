select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  49 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_0.student_id3 as c1
      from 
        students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id is NULL)
            inner join students as ref_2
            on ((ref_2.student_id XOR
-- 2055825325
 ref_2.student_id2) 
                and (ref_0.student_id <>
-- 1798003979
 ref_1.ttt))
          left join students3 as ref_3
          on (ref_2.student_id2 =
-- 1469269022
 ref_2.student_id2)
      where ref_0.student_id2 LIKE
-- 1543891187
 ref_1.ttt) as subq_0
where subq_0.c0 &
-- 645202512
 case when null XOR
-- 225627540
 subq_0.c0 then coalesce(VALUES
-- 1439046852
(
        subq_0.c0),
      (select ttt from students3)
        ) else coalesce(VALUES
-- 1439046852
(
        subq_0.c0),
      (select ttt from students3)
        ) end
    