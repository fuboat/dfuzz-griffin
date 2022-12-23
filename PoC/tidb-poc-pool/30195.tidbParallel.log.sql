select  
  subq_0.c1 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2, 
  subq_0.c0 as c3, 
  coalesce((select student_id from students)
      ,
    subq_0.c1) as c4, 
  subq_0.c2 as c5, 
  subq_0.c2 as c6, 
  subq_0.c1 as c7, 
  subq_0.c1 as c8
from 
  (select  
        ref_4.student_id4 as c0, 
        ref_1.student_id as c1, 
        ref_3.xxxxxxxx as c2
      from 
        students3 as ref_0
          left join students as ref_1
              right join students3 as ref_2
              on (ref_1.student_id3 %
-- 2036359196
 ref_2.ttt)
            right join students3 as ref_3
              left join students3 as ref_4
              on (ref_3.xxxxxxxx is NULL)
            on (ref_2.ttt is not NULL)
          on ((ref_3.xxxxxxxx >
-- 1571851391
 ref_0.ttt) 
              and ((ref_0.xxxxxxxx <=
-- 549933150
 ref_2.xxxxxxxx) 
                or (ref_1.student_id2 >
-- 789797141
 ref_0.ttt)))
      where VALUES
-- 691531229
(
          ref_1.student_id2) ||
-- 977992238
 ref_2.ttt) as subq_0
where (select ttt from students3)
     =
-- 1177787814
 subq_0.c2