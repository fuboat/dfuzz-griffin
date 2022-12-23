select  
  subq_1.c1 as c0, 
  subq_1.c2 as c1, 
  subq_1.c4 as c2
from 
  (select  
        TIMEDIFF
-- 340573924
(
          subq_0.c13,
          null) as c0, 
        ref_1.ttt as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.student_id4 as c3, 
        subq_0.c7 as c4, 
        ref_1.student_id4 as c5, 
        subq_0.c7 as c6, 
        (select student_id3 from students)
           as c7, 
        subq_0.c0 as c8, 
        subq_0.c2 as c9, 
        subq_0.c7 as c10
      from 
        (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id3 as c1, 
                ref_0.student_id as c2, 
                28 as c3, 
                ref_0.student_id as c4, 
                ref_0.student_id2 as c5, 
                ref_0.student_id2 as c6, 
                (select student_id from students)
                   as c7, 
                ref_0.student_id3 as c8, 
                ref_0.student_id3 as c9, 
                ref_0.student_id3 as c10, 
                ref_0.student_id as c11, 
                ref_0.student_id3 as c12, 
                (select xxxxxxxx from students3)
                   as c13
              from 
                students as ref_0
              where 2 is NULL) as subq_0
          right join students3 as ref_1
          on (subq_0.c9 = ref_1.student_id4 )
      where ref_1.student_id4 is not NULL) as subq_1
where subq_1.c2 <>
-- 1799878206
 case when subq_1.c0 ||
-- 1124311574
 VALUES
-- 2070199088
(
        subq_1.c0) then subq_1.c2 else subq_1.c2 end
    