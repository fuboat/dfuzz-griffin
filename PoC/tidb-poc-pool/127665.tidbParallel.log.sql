select  
  72 as c0
from 
  (select  
        ref_0.ttt as c0
      from 
        students3 as ref_0
          right join students as ref_1
            right join students3 as ref_2
            on ((ref_1.student_id3 is not NULL) 
                or (null %
-- 527901404
 ref_2.ttt))
          on (EXISTS (
              select  
                  ref_0.xxxxxxxx as c0, 
                  ref_3.ttt as c1, 
                  ref_0.xxxxxxxx as c2, 
                  ref_1.student_id as c3, 
                  ref_2.xxxxxxxx as c4, 
                  ref_3.student_id4 as c5, 
                  ref_1.student_id2 as c6
                from 
                  students3 as ref_3
                where ((1<>1)) 
                  and (ref_2.xxxxxxxx |
-- 896164255
 ref_3.xxxxxxxx)))
      where ref_2.xxxxxxxx =
-- 1170243543
 null) as subq_0
where null =
-- 445173738
 case when subq_0.c0 is not NULL then coalesce(79,
      VALUES
-- 2012287537
(
        subq_0.c0)) else coalesce(79,
      VALUES
-- 2012287537
(
        subq_0.c0)) end
    