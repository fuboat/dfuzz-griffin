select  
  subq_1.c2 as c0, 
  subq_1.c1 as c1, 
  subq_1.c1 as c2, 
  (select ttt from students3)
     as c3, 
  subq_1.c1 as c4, 
  subq_1.c2 as c5, 
  coalesce(subq_1.c0,
    subq_1.c0) as c6, 
  subq_1.c1 as c7, 
  subq_1.c0 as c8, 
  subq_1.c1 as c9, 
  subq_1.c2 as c10, 
  subq_1.c1 as c11, 
  subq_1.c0 as c12, 
  subq_1.c0 as c13, 
  subq_1.c1 as c14, 
  subq_1.c2 as c15, 
  subq_1.c2 as c16, 
  subq_1.c0 as c17
from 
  (select  
        subq_0.c0 as c0, 
        subq_0.c0 as c1, 
        (select student_id4 from students3)
           as c2
      from 
        (select  
              ref_0.ttt as c0
            from 
              students3 as ref_0
                left join students as ref_1
                on (ref_1.student_id2 is NULL)
            where ref_1.student_id2 OR
-- 1574367745
 ref_0.ttt) as subq_0
      where ((1=1)) 
        and (subq_0.c0 <
-- 1566589325
 subq_0.c0)) as subq_1
where subq_1.c2 <=
-- 1310454176
 case when subq_1.c2 LIKE
-- 771701365
 VALUES
-- 78950892
(
        subq_1.c2) then subq_1.c2 else subq_1.c2 end
    