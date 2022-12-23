select  
  subq_0.c0 as c0, 
  ref_1.student_id2 as c1, 
  subq_0.c1 as c2, 
  ref_0.ttt as c3, 
  ref_0.xxxxxxxx as c4, 
  ref_1.student_id3 as c5
from 
  students3 as ref_0
    left join students as ref_1
      left join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id3 as c2, 
            ref_2.student_id2 as c3, 
            ref_2.student_id3 as c4, 
            ref_3.student_id2 as c5
          from 
            students as ref_2
              right join students as ref_3
              on ((1=1))
          where (select ttt from students3)
               ^
-- 561017848
 null) as subq_0
      on ((1=1))
    on ((1<>1))
where VALUES
-- 386976348
(
    ref_0.xxxxxxxx) >
-- 205406806
 coalesce(ref_0.ttt,
    ref_0.ttt)