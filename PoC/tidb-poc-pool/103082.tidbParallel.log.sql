select  
  (select ttt from students3)
     as c0, 
  (select student_id2 from students)
     as c1
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c4 as c1, 
        subq_0.c3 as c2, 
        REPEAT
-- 1968642166
(
          subq_0.c8,
          case when subq_0.c8 &&
-- 1194953865
 (select xxxxxxxx from students3)
                 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) as c3
      from 
        (select  
              ref_0.student_id2 as c0, 
              ref_0.student_id2 as c1, 
              ref_0.student_id3 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id2 as c4, 
              ref_1.student_id4 as c5, 
              ref_0.student_id as c6, 
              ref_0.student_id2 as c7, 
              ref_1.ttt as c8
            from 
              students as ref_0
                right join students3 as ref_1
                on (((1<>1)) 
                    and ((ref_1.xxxxxxxx <
-- 1450573622
 null) 
                      and (ref_1.student_id4 AND
-- 816504794
 (select xxxxxxxx from students3)
                          )))
            where null <=
-- 1665947468
 ref_1.ttt) as subq_0
      where (subq_0.c6 OR
-- 1095966189
 subq_0.c8) 
        and ((1=1))) as subq_1
where (subq_1.c0 is NULL) 
  and (subq_1.c0 <
-- 722308542
 VALUES
-- 30817357
(
      subq_1.c1))