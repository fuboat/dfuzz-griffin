select  
  DEGREES
-- 1407155919
(
    ref_1.student_id3) as c0, 
  subq_0.c4 as c1, 
  subq_1.c0 as c2, 
  subq_1.c3 as c3, 
  subq_0.c0 as c4
from 
  (select  
            ref_0.student_id as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2, 
            ref_0.student_id3 as c3, 
            (select ttt from students3)
               as c4
          from 
            students as ref_0
          where ref_0.student_id3 >
-- 72778596
 (select ttt from students3)
              ) as subq_0
      left join students as ref_1
      on (coalesce(subq_0.c3,
            ref_1.student_id3) is not NULL)
    inner join (select  
          ref_2.ttt as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_2.ttt as c2, 
          ref_2.student_id4 as c3, 
          ref_2.xxxxxxxx as c4, 
          ref_2.student_id4 as c5
        from 
          students3 as ref_2
        where ref_2.student_id4 %
-- 350573633
 ref_2.student_id4) as subq_1
    on ((1=1))
where coalesce(subq_1.c1,
    VALUES
-- 1947093000
(
      ref_1.student_id2)) &&
-- 2053532090
 subq_1.c0