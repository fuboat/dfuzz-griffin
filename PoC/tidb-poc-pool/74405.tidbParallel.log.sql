select  
  subq_0.c4 as c0, 
  (select ttt from students3)
     as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  subq_0.c9 as c3
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id3 as c1, 
        ref_0.student_id2 as c2, 
        ref_0.student_id2 as c3, 
        ref_0.student_id3 as c4, 
        ref_1.student_id4 as c5, 
        ref_0.student_id as c6, 
        ref_0.student_id3 as c7, 
        ref_1.ttt as c8, 
        ref_2.xxxxxxxx as c9
      from 
        students as ref_0
          right join students3 as ref_1
            left join students3 as ref_2
            on (ref_1.ttt <=
-- 1346811305
 ref_1.student_id4)
          on (((ref_0.student_id2 is NULL) 
                and (ref_0.student_id is NULL)) 
              or (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_2.ttt as c1, 
                    ref_1.student_id4 as c2, 
                    ref_1.xxxxxxxx as c3
                  from 
                    students as ref_3
                  where (1=1))))
      where ref_1.ttt is not NULL) as subq_0
where case when (1<>1) then VALUES
-- 540380270
(
      subq_0.c8) else VALUES
-- 540380270
(
      subq_0.c8) end
     !=
-- 233665123
 subq_0.c6