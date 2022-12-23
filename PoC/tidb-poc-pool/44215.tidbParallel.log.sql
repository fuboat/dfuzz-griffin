select  
  91 as c0, 
  subq_0.c1 as c1, 
  subq_0.c5 as c2, 
  subq_0.c3 as c3
from 
  (select  
        18 as c0, 
        (select student_id3 from students)
           as c1, 
        ref_1.student_id2 as c2, 
        ref_0.student_id as c3, 
        ref_2.xxxxxxxx as c4, 
        ref_0.student_id as c5
      from 
        students as ref_0
            inner join students as ref_1
            on (ref_0.student_id3 LIKE
-- 356359602
 (select ttt from students3)
                  )
          left join students3 as ref_2
          on (ref_2.ttt &
-- 1738982993
 (select xxxxxxxx from students3)
                )
      where ref_0.student_id3 is not NULL) as subq_0
where case when LOCATE
-- 1668025861
(
        (select ttt from students3)
          ,
        null) |
-- 1365468160
 subq_0.c4 then VALUES
-- 833263497
(
      subq_0.c5) else VALUES
-- 833263497
(
      subq_0.c5) end
     *
-- 1166024100
 FIELD
-- 1817289323
(
    subq_0.c4,
    subq_0.c5)