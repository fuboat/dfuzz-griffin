select  
  ref_4.ttt as c0
from 
  (select  
          ref_2.student_id2 as c0, 
          ref_0.student_id4 as c1
        from 
          students3 as ref_0
              inner join students as ref_1
              on ((1=1))
            right join students as ref_2
            on (ref_0.ttt is NULL)
        where EXISTS (
          select  
              ref_3.student_id3 as c0, 
              ref_2.student_id3 as c1, 
              ref_3.student_id as c2
            from 
              students as ref_3
            where (ref_0.ttt <
-- 1445913373
 ref_0.ttt) 
              or (null <>
-- 1443911745
 ref_0.ttt))) as subq_0
    left join students3 as ref_4
      left join students3 as ref_5
      on (ref_5.ttt %
-- 376291125
 ref_4.student_id4)
    on ((1=1))
where (((ref_4.student_id4 ||
-- 867266229
 VALUES
-- 1725317249
(
          subq_0.c1)) 
      and ((ref_4.student_id4 <>
-- 17170620
 ASCII
-- 989032862
(
            ref_5.student_id4)) 
        and (ref_4.xxxxxxxx LIKE
-- 1646400734
 ref_5.ttt))) 
    or ((1<>1))) 
  or ((ref_4.ttt %
-- 376291125
 subq_0.c1) 
    and (ref_5.xxxxxxxx XOR
-- 1357195540
 ref_5.ttt))