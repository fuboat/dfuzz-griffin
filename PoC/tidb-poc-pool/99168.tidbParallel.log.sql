select  
  (select student_id from students)
     as c0, 
  ref_2.student_id4 as c1, 
  ref_3.student_id4 as c2
from 
  students3 as ref_0
      inner join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.xxxxxxxx as c1, 
            (select student_id4 from students3)
               as c2, 
            ref_1.student_id4 as c3, 
            ref_1.ttt as c4, 
            ref_1.ttt as c5, 
            ref_1.student_id4 as c6, 
            ref_1.student_id4 as c7, 
            ref_1.xxxxxxxx as c8, 
            ref_1.xxxxxxxx as c9, 
            ref_1.ttt as c10, 
            ref_1.xxxxxxxx as c11
          from 
            students3 as ref_1
          where (1<>1)) as subq_0
      on (subq_0.c1 !=
-- 336465782
 subq_0.c10)
    inner join students3 as ref_2
      left join students3 as ref_3
        left join students3 as ref_4
        on (ref_3.xxxxxxxx ||
-- 217871137
 ref_4.ttt)
      on ((1=1))
    on (subq_0.c4 >
-- 1197352298
 ref_3.ttt)
where (subq_0.c6 XOR
-- 470591100
 case when ((1<>1)) 
        or ((select student_id2 from students)
             is NULL) then VALUES
-- 998171884
(
        subq_0.c0) else VALUES
-- 998171884
(
        subq_0.c0) end
      ) 
  and (subq_0.c4 ||
-- 765326717
 case when EXISTS (
        select  
            ref_3.xxxxxxxx as c0, 
            ref_2.student_id4 as c1, 
            (select student_id2 from students)
               as c2, 
            ref_0.student_id4 as c3
          from 
            students3 as ref_5
              inner join students as ref_6
              on ((select student_id from students)
                     is not NULL)
          where ref_3.xxxxxxxx is not NULL) then subq_0.c5 else subq_0.c5 end
      )