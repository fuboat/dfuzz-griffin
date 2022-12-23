select  
  subq_0.c0 as c0, 
  37 as c1
from 
  (select  
        ref_2.ttt as c0
      from 
        students as ref_0
              right join students as ref_1
              on ((null <
-- 6939507
 ref_0.student_id3) 
                  or (ref_1.student_id2 *
-- 439493451
 (select xxxxxxxx from students3)
                      ))
            inner join students3 as ref_2
            on (ref_2.xxxxxxxx >
-- 524688209
 ref_2.ttt)
          inner join students as ref_3
          on (ref_1.student_id = ref_3.student_id )
      where ref_2.student_id4 >=
-- 213801961
 ref_2.ttt) as subq_0
where (subq_0.c0 &
-- 1585990364
 case when VALUES
-- 472493080
(
          subq_0.c0) is NULL then null else null end
      ) 
  and (subq_0.c0 >
-- 619054081
 (select student_id from students)
      )