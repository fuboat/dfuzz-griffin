select  
  repeat
-- 722656237
(
    subq_0.c5,
    subq_0.c4) as c0, 
  subq_0.c2 as c1
from 
  (select  
        (select student_id2 from students)
           as c0, 
        ref_1.student_id as c1, 
        ref_1.student_id3 as c2, 
        ref_2.student_id3 as c3, 
        (select ttt from students3)
           as c4, 
        ref_0.xxxxxxxx as c5
      from 
        students3 as ref_0
          left join students as ref_1
            inner join students as ref_2
            on (((1<>1)) 
                and ((ref_2.student_id is not NULL) 
                  or ((select xxxxxxxx from students3)
                       LIKE
-- 2051324344
 null)))
          on (ref_0.student_id4 = ref_2.student_id )
      where (1=1)) as subq_0
where ((subq_0.c5 <
-- 395213736
 VALUES
-- 1409367949
(
        subq_0.c5)) 
    or (subq_0.c2 is not NULL)) 
  and ((null <
-- 1551167996
 subq_0.c4) 
    and ((subq_0.c5 !=
-- 820262674
 subq_0.c0) 
      or ((1=1))))