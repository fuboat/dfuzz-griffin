select  
  subq_1.c4 as c0, 
  subq_1.c2 as c1
from 
  (select  
        ref_1.student_id as c0, 
        ref_1.student_id2 as c1, 
        subq_0.c8 as c2, 
        case when (((1<>1)) 
              or (EXISTS (
                select  
                    ref_2.student_id4 as c0, 
                    ref_2.student_id4 as c1, 
                    subq_0.c3 as c2
                  from 
                    students3 as ref_2
                  where ref_2.ttt is not NULL))) 
            or ((1=1)) then 82 else 82 end
           as c3, 
        ref_1.student_id2 as c4
      from 
        (select  
                ref_0.student_id4 as c0, 
                92 as c1, 
                ref_0.xxxxxxxx as c2, 
                (select ttt from students3)
                   as c3, 
                ref_0.student_id4 as c4, 
                ref_0.student_id4 as c5, 
                ref_0.ttt as c6, 
                ref_0.student_id4 as c7, 
                ref_0.xxxxxxxx as c8
              from 
                students3 as ref_0
              where ((1=1)) 
                or (ref_0.xxxxxxxx OR
-- 1487326727
 ref_0.ttt)) as subq_0
          left join students as ref_1
          on ((1=1))
      where ref_1.student_id3 OR
-- 1695059662
 subq_0.c3) as subq_1
where null *
-- 1551950779
 subq_1.c2