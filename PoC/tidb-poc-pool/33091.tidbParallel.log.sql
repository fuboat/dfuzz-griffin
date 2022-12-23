select  
  ref_5.student_id4 as c0
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_0.student_id3 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where (1<>1)) as subq_0
      right join students3 as ref_1
        inner join students3 as ref_2
          left join students3 as ref_3
          on ((ref_3.student_id4 <
-- 1564682684
 ref_3.ttt) 
              or (ref_3.ttt <=
-- 2001910442
 ref_2.xxxxxxxx))
        on ((1<>1))
      on (ref_3.student_id4 is NULL)
    left join students3 as ref_4
      left join students3 as ref_5
      on (ref_4.xxxxxxxx is not NULL)
    on ((ref_1.xxxxxxxx >=
-- 571137384
 ref_4.xxxxxxxx) 
        or (88 LIKE
-- 967803346
 ref_1.ttt))
where (ref_4.ttt is not NULL) 
  and (case when ref_2.ttt <>
-- 1230293640
 VALUES
-- 1725131496
(
          subq_0.c0) then ref_4.student_id4 else ref_4.student_id4 end
       <>
-- 55339813
 ref_1.xxxxxxxx)