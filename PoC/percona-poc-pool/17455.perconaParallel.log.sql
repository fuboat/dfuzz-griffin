select  
  subq_1.c2 as c0
from 
  (select  
        ref_0.ttt as c0, 
        ref_0.xxxxxxxx as c1, 
        ref_0.ttt as c2, 
        ref_0.student_id4 as c3, 
        ref_0.ttt as c4, 
        (select student_id2 from students)
           as c5, 
        ref_0.student_id4 as c6, 
        ref_0.xxxxxxxx as c7, 
        subq_0.c0 as c8, 
        subq_0.c0 as c9, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                subq_0.c0 as c1
              from 
                students3 as ref_3
                  right join students as ref_4
                  on (ref_3.student_id4 = ref_4.student_id )
              where ref_3.ttt is not NULL) then 27 else 27 end
           as c10, 
        subq_0.c0 as c11
      from 
        students3 as ref_0
          inner join (select  
                (select ttt from students3)
                   as c0
              from 
                students3 as ref_1
              where EXISTS (
                select  
                    ref_1.student_id4 as c0
                  from 
                    students3 as ref_2
                  where ref_1.student_id4 <=
-- 521057461
 ref_1.student_id4)) as subq_0
          on ((1<>1))
      where ref_0.student_id4 <>
-- 384152734
 ref_0.student_id4) as subq_1
where subq_1.c1 LIKE
-- 366287433
 subq_1.c8