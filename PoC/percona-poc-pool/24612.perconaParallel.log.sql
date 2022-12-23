select  
  subq_1.c0 as c0
from 
  (select  
        subq_0.c1 as c0, 
        case when EXISTS (
            select  
                subq_0.c0 as c0, 
                ref_1.student_id4 as c1, 
                subq_0.c1 as c2, 
                ref_2.student_id3 as c3, 
                subq_0.c1 as c4, 
                ref_1.student_id4 as c5, 
                ref_2.student_id as c6, 
                ref_2.student_id3 as c7, 
                17 as c8
              from 
                students3 as ref_1
                  left join students as ref_2
                  on (ref_2.student_id XOR
-- 149519712
 ref_1.xxxxxxxx)
              where (subq_0.c1 /
-- 1364554408
 ref_1.xxxxxxxx) 
                and ((1=1))) then 94 else 94 end
           as c1
      from 
        (select  
              (select student_id from students)
                 as c0, 
              (select student_id4 from students3)
                 as c1
            from 
              students3 as ref_0
            where ref_0.xxxxxxxx is NULL) as subq_0
      where subq_0.c0 AND
-- 1654307224
 (select ttt from students3)
          ) as subq_1
where null <=
-- 708068818
 (select ttt from students3)
    