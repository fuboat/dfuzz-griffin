select  
  nullif(subq_1.c13,
    subq_1.c8) as c0, 
  subq_1.c15 as c1, 
  subq_1.c13 as c2, 
  subq_1.c6 as c3
from 
  (select  
        subq_0.c3 as c0, 
        subq_0.c1 as c1, 
        subq_0.c2 as c2, 
        subq_0.c4 as c3, 
        subq_0.c0 as c4, 
        subq_0.c1 as c5, 
        subq_0.c1 as c6, 
        case when EXISTS (
            select  
                (select ttt from students3)
                   as c0, 
                ref_1.student_id4 as c1
              from 
                students3 as ref_1
              where subq_0.c2 is not NULL) then 43 else 43 end
           as c7, 
        subq_0.c4 as c8, 
        (select student_id3 from students)
           as c9, 
        subq_0.c1 as c10, 
        subq_0.c2 as c11, 
        subq_0.c3 as c12, 
        coalesce(subq_0.c4,
          subq_0.c4) as c13, 
        subq_0.c3 as c14, 
        (select xxxxxxxx from students3)
           as c15, 
        subq_0.c1 as c16
      from 
        (select  
              ref_0.ttt as c0, 
              ref_0.xxxxxxxx as c1, 
              (select xxxxxxxx from students3)
                 as c2, 
              ref_0.xxxxxxxx as c3, 
              ref_0.student_id4 as c4
            from 
              students3 as ref_0
            where ref_0.ttt OR
-- 1545073913
 ref_0.student_id4) as subq_0
      where subq_0.c0 <>
-- 2063481264
 subq_0.c0) as subq_1
where subq_1.c11 >
-- 263847379
 case when subq_1.c4 &
-- 1549488788
 subq_1.c4 then subq_1.c4 else subq_1.c4 end
    